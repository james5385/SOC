/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
/*
 * ShotZombie - user space interface of /dev/shotzombie
 *
 *   read()  returns an array of struct shotzombie_event (blocking / O_NONBLOCK)
 *   poll()  POLLIN when at least one event is queued
 *   ioctl() see SZ_IOC_*
 */
#ifndef _SHOTZOMBIE_UAPI_H
#define _SHOTZOMBIE_UAPI_H

#ifdef __KERNEL__
#include <linux/types.h>
#include <linux/ioctl.h>
#else
#include <stdint.h>
#include <sys/ioctl.h>
typedef uint32_t __u32;
#endif

#define SZ_LANE_LEFT   0
#define SZ_LANE_MID    1
#define SZ_LANE_RIGHT  2

struct shotzombie_event {
	__u32 lane;          /* 0 = BTNL, 1 = BTNC, 2 = BTNR          */
	__u32 timestamp_ms;  /* hardware ms counter at the press       */
};

struct shotzombie_status {
	__u32 status;        /* raw STATUS register                    */
	__u32 dma_wr_idx;    /* events written to DDR by the AXI master */
	__u32 irq_count;     /* interrupts handled by the driver        */
	__u32 dropped;       /* events lost (ring / queue overrun)      */
	__u32 use_dma;       /* 1 = AXI master ring, 0 = register FIFO  */
};

#define SZ_IOC_MAGIC 'z'
#define SZ_IOC_START      _IO(SZ_IOC_MAGIC, 1)                 /* clear queue, enable buttons  */
#define SZ_IOC_STOP       _IO(SZ_IOC_MAGIC, 2)                 /* disable buttons              */
#define SZ_IOC_LOCK       _IOW(SZ_IOC_MAGIC, 3, __u32)         /* lock buttons for N ms        */
#define SZ_IOC_SET_LED    _IOW(SZ_IOC_MAGIC, 4, __u32)         /* bit8=override, [7:0]=pattern */
#define SZ_IOC_GET_STATUS _IOR(SZ_IOC_MAGIC, 5, struct shotzombie_status)

#endif /* _SHOTZOMBIE_UAPI_H */
