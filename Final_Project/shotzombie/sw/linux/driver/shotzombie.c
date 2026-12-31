// SPDX-License-Identifier: GPL-2.0
/*
 * ShotZombie - Linux platform driver for the shotzombie_v1_0 PL IP
 *
 *  - maps the AXI4-Lite register file (S00_AXI)
 *  - allocates a DMA-coherent ring buffer that the IP's AXI4 master (M00_AXI)
 *    fills through S_AXI_HP0 (use_dma=1, default), or pops the register FIFO
 *    (use_dma=0)
 *  - handles the level interrupt and queues events in a kfifo
 *  - exposes /dev/shotzombie  (read / poll / ioctl, see shotzombie_uapi.h)
 *
 * Tested against kernel 4.14 (PetaLinux 2018.3) APIs.
 */
#include <linux/module.h>
#include <linux/kernel.h>
#include <linux/platform_device.h>
#include <linux/of.h>
#include <linux/io.h>
#include <linux/interrupt.h>
#include <linux/miscdevice.h>
#include <linux/fs.h>
#include <linux/uaccess.h>
#include <linux/poll.h>
#include <linux/wait.h>
#include <linux/kfifo.h>
#include <linux/spinlock.h>
#include <linux/mutex.h>
#include <linux/dma-mapping.h>

#include "shotzombie_uapi.h"

#define DRV_NAME "shotzombie"

/* register map (see shotzombie_v1_0_S00_AXI.vhd) */
#define REG_CTRL        0x00
#define REG_STATUS      0x04
#define REG_EVENT       0x08
#define REG_IRQ_STAT    0x0C
#define REG_LOCK_MS     0x10
#define REG_DMA_ADDR    0x14
#define REG_DMA_MASK    0x18
#define REG_DMA_WR_IDX  0x1C
#define REG_LED         0x20
#define REG_TIME_MS     0x24
#define REG_VERSION     0x28
#define REG_SCRATCH     0x2C

#define CTRL_ENABLE     BIT(0)
#define CTRL_IRQ_EN     BIT(1)
#define CTRL_DMA_EN     BIT(2)
#define CTRL_FIFO_CLR   BIT(8)
#define CTRL_LOCK       BIT(9)
#define CTRL_DMA_RST    BIT(10)

#define EV_VALID        BIT(31)
#define EV_LANE(w)      (((w) >> 28) & 0x3)
#define EV_TIME(w)      ((w) & 0x0FFFFFFF)

#define SZ_VERSION      0x5A0B0100
#define RING_ENTRIES    256               /* power of two */
#define QUEUE_ENTRIES   64                /* power of two */

static bool use_dma = true;
module_param(use_dma, bool, 0444);
MODULE_PARM_DESC(use_dma, "Use the IP's AXI master + DDR ring (default) instead of register FIFO reads");

struct sz_dev {
	struct device *dev;
	void __iomem *regs;
	int irq;

	/* DMA ring written by the AXI master */
	u32 *ring;
	dma_addr_t ring_phys;
	u32 rd_idx;

	u32 ctrl;                      /* shadow of the persistent CTRL bits */
	struct mutex ctrl_lock;        /* serialises CTRL / LED / LOCK writes */

	DECLARE_KFIFO(queue, struct shotzombie_event, QUEUE_ENTRIES);
	spinlock_t qlock;
	wait_queue_head_t wq;

	u32 irq_count;
	u32 dropped;

	struct miscdevice misc;
};

static inline u32 sz_rd(struct sz_dev *sz, u32 off)
{
	return ioread32(sz->regs + off);
}

static inline void sz_wr(struct sz_dev *sz, u32 off, u32 val)
{
	iowrite32(val, sz->regs + off);
}

static void sz_queue_word(struct sz_dev *sz, u32 w)
{
	struct shotzombie_event ev = {
		.lane = EV_LANE(w),
		.timestamp_ms = EV_TIME(w),
	};

	if (!(w & EV_VALID))
		return;
	if (!kfifo_put(&sz->queue, ev))
		sz->dropped++;
}

/* ------------------------------------------------------------------ IRQ */
static irqreturn_t sz_irq(int irq, void *data)
{
	struct sz_dev *sz = data;
	unsigned long flags;

	if (!(sz_rd(sz, REG_IRQ_STAT) & 1))
		return IRQ_NONE;

	/* acknowledge first: an event arriving later re-raises the line */
	sz_wr(sz, REG_IRQ_STAT, 1);
	sz->irq_count++;

	spin_lock_irqsave(&sz->qlock, flags);
	if (use_dma) {
		u32 hw_idx = sz_rd(sz, REG_DMA_WR_IDX);

		rmb();  /* index read before ring contents */
		if (hw_idx - sz->rd_idx > RING_ENTRIES) {
			sz->dropped += hw_idx - sz->rd_idx - RING_ENTRIES;
			sz->rd_idx = hw_idx - RING_ENTRIES;
		}
		while (sz->rd_idx != hw_idx) {
			u32 w = READ_ONCE(sz->ring[sz->rd_idx & (RING_ENTRIES - 1)]);

			sz_queue_word(sz, w);
			sz->rd_idx++;
		}
	} else {
		u32 w;
		int guard = 32;

		while (guard-- && ((w = sz_rd(sz, REG_EVENT)) & EV_VALID))
			sz_queue_word(sz, w);
	}
	spin_unlock_irqrestore(&sz->qlock, flags);

	wake_up_interruptible(&sz->wq);
	return IRQ_HANDLED;
}

/* ------------------------------------------------------------------ control helpers */
static void sz_start(struct sz_dev *sz)
{
	unsigned long flags;

	mutex_lock(&sz->ctrl_lock);
	/* stop, flush hardware FIFO, reset DMA write index */
	sz_wr(sz, REG_CTRL, CTRL_FIFO_CLR | CTRL_DMA_RST);
	sz_wr(sz, REG_IRQ_STAT, 1);

	spin_lock_irqsave(&sz->qlock, flags);
	kfifo_reset(&sz->queue);
	sz->rd_idx = 0;
	spin_unlock_irqrestore(&sz->qlock, flags);

	sz->ctrl = CTRL_ENABLE | CTRL_IRQ_EN | (use_dma ? CTRL_DMA_EN : 0);
	sz_wr(sz, REG_CTRL, sz->ctrl);
	mutex_unlock(&sz->ctrl_lock);
}

static void sz_stop(struct sz_dev *sz)
{
	mutex_lock(&sz->ctrl_lock);
	sz->ctrl &= ~CTRL_ENABLE;
	sz_wr(sz, REG_CTRL, sz->ctrl);
	mutex_unlock(&sz->ctrl_lock);
}

static void sz_lock(struct sz_dev *sz, u32 ms)
{
	mutex_lock(&sz->ctrl_lock);
	sz_wr(sz, REG_LOCK_MS, ms & 0xFFFF);
	sz_wr(sz, REG_CTRL, sz->ctrl | CTRL_LOCK);
	mutex_unlock(&sz->ctrl_lock);
}

/* ------------------------------------------------------------------ file ops */
static struct sz_dev *to_sz(struct file *f)
{
	return container_of(f->private_data, struct sz_dev, misc);
}

static ssize_t sz_read(struct file *f, char __user *buf, size_t len, loff_t *off)
{
	struct sz_dev *sz = to_sz(f);
	struct shotzombie_event evs[16];
	size_t want = min_t(size_t, len / sizeof(evs[0]), ARRAY_SIZE(evs));
	unsigned int n;
	unsigned long flags;
	int ret;

	if (want == 0)
		return -EINVAL;

	for (;;) {
		spin_lock_irqsave(&sz->qlock, flags);
		n = kfifo_out(&sz->queue, evs, want);
		spin_unlock_irqrestore(&sz->qlock, flags);
		if (n)
			break;
		if (f->f_flags & O_NONBLOCK)
			return -EAGAIN;
		ret = wait_event_interruptible(sz->wq, !kfifo_is_empty(&sz->queue));
		if (ret)
			return ret;
	}

	if (copy_to_user(buf, evs, n * sizeof(evs[0])))
		return -EFAULT;
	return n * sizeof(evs[0]);
}

static unsigned int sz_poll(struct file *f, poll_table *wait)
{
	struct sz_dev *sz = to_sz(f);

	poll_wait(f, &sz->wq, wait);
	return kfifo_is_empty(&sz->queue) ? 0 : (POLLIN | POLLRDNORM);
}

static long sz_ioctl(struct file *f, unsigned int cmd, unsigned long arg)
{
	struct sz_dev *sz = to_sz(f);
	u32 v;

	switch (cmd) {
	case SZ_IOC_START:
		sz_start(sz);
		return 0;
	case SZ_IOC_STOP:
		sz_stop(sz);
		return 0;
	case SZ_IOC_LOCK:
		if (get_user(v, (u32 __user *)arg))
			return -EFAULT;
		sz_lock(sz, v);
		return 0;
	case SZ_IOC_SET_LED:
		if (get_user(v, (u32 __user *)arg))
			return -EFAULT;
		mutex_lock(&sz->ctrl_lock);
		sz_wr(sz, REG_LED, v & 0x1FF);
		mutex_unlock(&sz->ctrl_lock);
		return 0;
	case SZ_IOC_GET_STATUS: {
		struct shotzombie_status st = {
			.status     = sz_rd(sz, REG_STATUS),
			.dma_wr_idx = sz_rd(sz, REG_DMA_WR_IDX),
			.irq_count  = sz->irq_count,
			.dropped    = sz->dropped,
			.use_dma    = use_dma,
		};

		if (copy_to_user((void __user *)arg, &st, sizeof(st)))
			return -EFAULT;
		return 0;
	}
	default:
		return -ENOTTY;
	}
}

static const struct file_operations sz_fops = {
	.owner          = THIS_MODULE,
	.read           = sz_read,
	.poll           = sz_poll,
	.unlocked_ioctl = sz_ioctl,
	.llseek         = noop_llseek,
};

/* ------------------------------------------------------------------ probe / remove */
static int sz_probe(struct platform_device *pdev)
{
	struct sz_dev *sz;
	struct resource *res;
	u32 ver;
	int ret;

	sz = devm_kzalloc(&pdev->dev, sizeof(*sz), GFP_KERNEL);
	if (!sz)
		return -ENOMEM;
	sz->dev = &pdev->dev;
	INIT_KFIFO(sz->queue);
	spin_lock_init(&sz->qlock);
	mutex_init(&sz->ctrl_lock);
	init_waitqueue_head(&sz->wq);

	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
	sz->regs = devm_ioremap_resource(&pdev->dev, res);
	if (IS_ERR(sz->regs))
		return PTR_ERR(sz->regs);

	ver = sz_rd(sz, REG_VERSION);
	if (ver != SZ_VERSION) {
		dev_err(&pdev->dev, "unexpected VERSION 0x%08x (bitstream loaded?)\n", ver);
		return -ENODEV;
	}

	/* quiesce the IP */
	sz_wr(sz, REG_CTRL, CTRL_FIFO_CLR | CTRL_DMA_RST);
	sz_wr(sz, REG_IRQ_STAT, 1);
	sz_wr(sz, REG_LOCK_MS, 500);
	sz_wr(sz, REG_LED, 0);

	if (use_dma) {
		ret = dma_set_mask_and_coherent(&pdev->dev, DMA_BIT_MASK(32));
		if (ret)
			return ret;
		sz->ring = dmam_alloc_coherent(&pdev->dev, RING_ENTRIES * sizeof(u32),
					       &sz->ring_phys, GFP_KERNEL);
		if (!sz->ring)
			return -ENOMEM;
		memset(sz->ring, 0, RING_ENTRIES * sizeof(u32));
		sz_wr(sz, REG_DMA_ADDR, (u32)sz->ring_phys);
		sz_wr(sz, REG_DMA_MASK, RING_ENTRIES - 1);
	}

	sz->irq = platform_get_irq(pdev, 0);
	if (sz->irq < 0) {
		dev_err(&pdev->dev, "no interrupt in device tree\n");
		return sz->irq;
	}
	ret = devm_request_irq(&pdev->dev, sz->irq, sz_irq, 0, DRV_NAME, sz);
	if (ret)
		return ret;

	sz->misc.minor  = MISC_DYNAMIC_MINOR;
	sz->misc.name   = DRV_NAME;
	sz->misc.fops   = &sz_fops;
	sz->misc.parent = &pdev->dev;
	sz->misc.mode   = 0666;
	ret = misc_register(&sz->misc);
	if (ret)
		return ret;

	platform_set_drvdata(pdev, sz);
	dev_info(&pdev->dev, "ShotZombie ready: regs %pa irq %d mode %s ring@%pad\n",
		 &res->start, sz->irq, use_dma ? "AXI-master DMA" : "register FIFO",
		 &sz->ring_phys);
	return 0;
}

static int sz_remove(struct platform_device *pdev)
{
	struct sz_dev *sz = platform_get_drvdata(pdev);

	sz_wr(sz, REG_CTRL, 0);                /* stop DMA + IRQ before memory is freed */
	sz_wr(sz, REG_IRQ_STAT, 1);
	sz_wr(sz, REG_LED, 0);
	misc_deregister(&sz->misc);
	return 0;
}

static const struct of_device_id sz_of_match[] = {
	{ .compatible = "xlnx,shotzombie-1.0" },   /* generated by PetaLinux DTG */
	{ .compatible = "final_project,shotzombie" },
	{ }
};
MODULE_DEVICE_TABLE(of, sz_of_match);

static struct platform_driver sz_driver = {
	.probe  = sz_probe,
	.remove = sz_remove,
	.driver = {
		.name = DRV_NAME,
		.of_match_table = sz_of_match,
	},
};
module_platform_driver(sz_driver);

MODULE_AUTHOR("final_project");
MODULE_DESCRIPTION("ShotZombie 3-button PL IP driver (AXI-Lite + AXI master DMA)");
MODULE_LICENSE("GPL");
