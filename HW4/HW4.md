# HW4: 將 HW2.2 (RTL IP) 掛載到 Embedded Linux 並安裝 Driver Module (EGO-XZ7)

本作業延續 HW3 的 SD 卡開機 Linux 環境，在 **E-Elements EGO-XZ7 (Xilinx Zynq-7000 XC7Z020-CLG484-1)** 開發板上，把 HW2.2 的自訂 RTL IP（LED 跑馬燈 + 按鈕中斷）放進 PL（FPGA），並完成以下工作：
- 撰寫 Linux **Driver Module**（`hw2_driver.ko`），用 `insmod` 安裝。
- 撰寫 user space 程式 `main()`，開啟裝置檔 `/dev/hw2_ip` 進行讀寫。

這樣就把 HW2.2 在 SDK（bare-metal）中用 `Xil_Out32` / `Xil_In32` / `XScuGic` 做的事，改由 Linux 的 kernel driver 與 user 程式完成。

```
 user space   hw2_app: open("/dev/hw2_ip") → write() / read() / ioctl() / poll() → close()
──────────────────────────────────────────────────────────────────────────────────────
 kernel       hw2_driver.ko (insmod) ── misc device /dev/hw2_ip ── ISR (GIC ID 61)
──────────────────────────────────────────────────────────────────────────────────────
 PL (FPGA)    HW2.2 IP  S00_AXI    @ 0x43C00000 : REG0 = start, REG1 = led_index
                        S_AXI_INTR @ 0x43C10000 : irq ← 按鈕 (P16)
                        led[7:0] → 板上 8 顆 LED
```

---

## 一、 基本要求與繳交檔案說明

放在 SD 卡 FAT32 分割區（`/dev/mmcblk0p1`）的檔案：

| 專案項目 | 檔案名稱 | 功能說明 |
| :--- | :--- | :--- |
| **Bootloader** | `BOOT.BIN` | FSBL + **HW2.2 的 bitstream（`hw2_wrapper.bit`）** + `u-boot.elf`。開機時由 FSBL 把 HW2.2 燒進 PL。 |
| **image.ub** | `image.ub` | FIT 映像檔，內含 Kernel Image 與**新的 Device Tree**（加入 `hw2@43c00000` 節點）。 |
| **Driver Module** | `hw2_driver.ko` | HW2.2 IP 的 Linux 驅動程式，`insmod` 後建立 `/dev/hw2_ip`。 |
| **User Program** | `hw2_app` | `main()`：開啟裝置檔 → 讀寫 → 關閉。靜態連結的 ARM 執行檔。 |
| **執行腳本** | `run_hw4.sh` | 設定 PL 時脈 → `insmod` → 執行 `hw2_app`。 |
| 備用 | `hw2.bit.bin` | PCAP 格式 bitstream，可在 Linux 下用 `/dev/xdevcfg` 載入（備案）。 |
| 原檔備份 | `orig/` | SD 卡原本的 `BOOT.BIN`、`image.ub`、`system.dtb`。 |

內含在 image.ub 的檔案：

| 專案項目 | 內容 | 功能說明 |
| :--- | :--- | :--- |
| **Kernel Image** | `kernel@1`（gzip） | Linux 4.0.0（SMP PREEMPT，`CONFIG_MODVERSIONS=y`）。與原本完全相同，沒有重新編譯。 |
| **Device Tree** | `fdt@1` | 移除原本 PL 端的 ADI HDMI/VDMA/音訊節點，新增 HW2.2 IP 節點（位址 + 中斷）。 |

> Root File System 在 SD 卡第二分割區 `/dev/mmcblk0p2`（ext4，Debian 8）。kernel 參數為 `root=/dev/mmcblk0p2 rw rootwait`。

原始碼與工具（作業資料夾）：

| 路徑 | 說明 |
| :--- | :--- |
| `driver/hw2_driver.c` | Driver：platform driver + misc device + 中斷處理 |
| `driver/hw2_ioctl.h` | driver 與 user 程式共用的暫存器 / ioctl 定義 |
| `driver/Makefile` | 交叉編譯 kernel module |
| `app/hw2_app.c` | user 程式 `main()` |
| `kernel/board.config` | 從板子 kernel 取出的 `.config` |
| `kernel/Module.symvers` | 從板子 kernel 取出的 7418 個 export symbol CRC |
| `build.sh` | 在 Linux VM 編譯 `.ko` 與 `hw2_app` |
| `run_hw4.sh` | 板子上執行的腳本 |
| `tools/Make-Hw4BootFiles.ps1` | 產生新的 `BOOT.BIN` / `image.ub` / `system.dtb` |
| `tools/Test-Module.ps1` | 檢查 `.ko` 能否被板子 kernel 接受（vermagic 與 CRC） |

---

## 二、 硬體配置與開機設定 (EGO-XZ7)

### 1. 開機模式指撥開關 (`SW8`)
與 HW3 相同，設定為 **MicroSD 卡啟動模式 (`SW8[4:2] = 110`)**：
* `Switch 1 (MIO[2])`：**下 (`1`)**，Independent JTAG
* `Switch 2 (MIO[3])`：**上 (`0`)**，Mode bit 0
* `Switch 3 (MIO[4])`：**下 (`1`)**，Mode bit 1
* `Switch 4 (MIO[5])`：**下 (`1`)**，Mode bit 2
* `Switch 5 (MIO[6])`：**上 (`0`)**，Enable PS internal PLL

### 2. 硬體連接與序列埠 (UART) 設定
1. MicroSD 卡插入 **`J15`** 卡槽。
2. Micro-USB 線接到 **`J1` (USB-JTAG&UART)**。電腦會出現一個 FTDI 的 `USB Serial Port (COMx)`；本機是 **`COM7`**。
3. PuTTY 設定：`Serial`、**`COM7`**（依裝置管理員顯示）、`115200`、8-N-1、Flow control `None`。

> ⚠️ 電腦主機板內建的 `COM1`（通訊連接埠）不是板子的 UART。PuTTY 連到 `COM1` 會一直是黑畫面。
> ⚠️ HDMI 不會有畫面：原本 SD 卡的 HDMI 輸出靠 PL 裡的 ADI HDMI 電路，PL 換成 HW2.2 後就沒有了，只能從 UART 看。

### 3. 檔案載入先後順序
1. **FSBL**（`BOOT.BIN` 第 1 段）初始化 PS（DDR、時脈、MIO），再把 **HW2.2 bitstream**（第 2 段）經由 PCAP 燒進 PL。燒好後板上的 **DONE 燈亮起**。
2. FSBL 載入並跳到 **U-Boot**（第 3 段）。U-Boot 從 SD 卡讀入 `image.ub`，驗證 kernel 與 device tree 的 crc32 後執行 `bootm`。
3. **Kernel** 解析 Device Tree，在 `/fpga-axi@0` 底下看到 `hw2@43c00000`，建立對應的 platform device（此時還沒有 driver）。
4. Kernel 掛載 `/dev/mmcblk0p2` 為根檔案系統，啟動 systemd，在 PuTTY 印出 `zynq login:`。
5. 登入後執行 `insmod hw2_driver.ko`。driver 與 device tree 節點配對（probe），映射暫存器、註冊中斷，並建立 `/dev/hw2_ip`。
6. `hw2_app` 開啟 `/dev/hw2_ip`，透過 `write()` / `read()` / `ioctl()` / `poll()` 控制 HW2.2 IP。

---

## 三、 HW2.2 IP 與 Linux 的對應

### 1. HW2.2 IP 暫存器與中斷（從 Vivado 專案查得）

| 介面 | 位址 | 內容 |
| :--- | :--- | :--- |
| `S00_AXI` REG0 | `0x43C00000 + 0x00` | bit0 = `start`。RTL 偵測 0→1 上升緣，LED 移一格（`led = 1 << index`） |
| `S00_AXI` REG1 | `0x43C00000 + 0x04` | `led_index[2:0]`，硬體每個 clock 都會更新 |
| `S00_AXI` REG2/3 | `+0x08`、`+0x0C` | 未使用 |
| `S_AXI_INTR` | `0x43C10000` | Xilinx 中斷範本。RTL 裡 `irq = irq_source`，所以這組暫存器不會擋住或清除中斷 |
| `irq` | `IRQ_F2P[0]` | 按鈕上升緣產生**一個 clock 寬的脈波**，進入 GIC **ID 61**（SPI 29） |

### 2. HW2.2 (SDK) 與 HW4 (Linux) 寫法對照

| HW2.2 bare-metal (SDK) | HW4 Linux |
| :--- | :--- |
| `Xil_Out32(HW2_BASEADDR + 0x00, v)` | `write(fd, &v, 4)` |
| `Xil_In32(HW2_BASEADDR + 0x04)` | `read(fd, &v, 4)` |
| `XScuGic_Connect(..., HW2_ISR)` | driver 中 `devm_request_irq(..., hw2_isr)` |
| ISR 設 `StopFlag = 1` | ISR 喚醒等待者，user 端用 `poll()` 得知 |
| UART 收到字元就停止 | 在 console 按 Enter 停止（軟體停止） |
| 實體位址直接存取 | `ioremap` 後存取，user 程式只碰裝置檔 |

---

## 四、 實作步驟詳解

### Step 1：分析原本 SD 卡（找出必須修改的地方）

| 檢查項目 | 結果 | 影響 |
| :--- | :--- | :--- |
| `BOOT.BIN` 的 PL 分割區 | `top.bit` = ADI HDMI 參考設計，**不是 HW2.2** | 需把 bitstream 換成 `hw2_wrapper.bit` |
| Device Tree `/fpga-axi@0` | ADI 的 I2C / VDMA / HDMI / I2S 節點 | PL 換掉後這些位址不存在，開機時 driver 會存取到空位址 → external abort |
| U-Boot 開機指令 | `fatload image.ub` + `bootm` | Device Tree 用的是 **image.ub 內嵌那份**，SD 根目錄的 `system.dtb` 不會被讀 |
| Kernel 版本 | `Linux version 4.0.0 ... #1 SMP PREEMPT` | module 必須針對 4.0.0 編譯 |
| Kernel 設定 | `CONFIG_MODVERSIONS=y` | module 的 vermagic 要有 `modversions`，每個 symbol 的 CRC 也要跟 kernel 一致，否則 insmod 拒絕 |

### Step 2：產生新的開機檔（`tools/Make-Hw4BootFiles.ps1`）

1. **BOOT.BIN：** 保留原本的 FSBL 與 U-Boot，只把 PL 分割區換成 `hw2_wrapper.bit`。
   * 先去掉 `.bit` 檔頭，再把每個 32-bit word 做 byte swap，轉成 PCAP 格式。
   * 兩個 bitstream 都是 7z020，大小相同（4,045,564 bytes），放進原分割區（4,045,568 bytes）後，剩下的 4 bytes 補 NOOP。
   * 這個分割區沒有 checksum，所以不需要重跑 bootgen。
2. **Device Tree：** 刪除 `/fpga-axi@0` 底下原本的 9 個 ADI 節點，加入 HW2.2 節點：
   ```dts
   hw2@43c00000 {
       compatible = "xlnx,hw2-1.0";
       reg = <0x43c00000 0x10000 0x43c10000 0x10000>;
       reg-names = "s00_axi", "s_axi_intr";
       interrupt-parent = <&intc>;     /* GIC */
       interrupts = <0 29 1>;          /* SPI 29 = GIC ID 61 (IRQ_F2P[0])，1 = rising edge */
   };
   ```
   * `29`：IRQ_F2P[0] 在 GIC 的 ID 是 61，SPI 編號 = 61 − 32 = 29。
   * `1`：RTL 的 irq 是一個 clock 的脈波，所以用上升緣觸發（HW2.2 SDK 也是設成 Rising Edge）。
3. **image.ub：** 把 FIT 映像中的 `fdt@1` 換成新的 Device Tree，並重算 crc32（U-Boot 開機時會驗證）。kernel 部分逐位元組不變。

### Step 3：讓 module 能被板子的 kernel 接受

板子的 kernel 開了 `CONFIG_MODVERSIONS`，`insmod` 會檢查兩件事：
* **vermagic：** 必須是 `4.0.0 SMP preempt mod_unload modversions ARMv7 p2v8`。
* **symbol CRC：** module 用到的每個 kernel 函式（例如 `module_layout` = `0x229322c3`），CRC 都要和板子 kernel 一樣。

做法：
1. 從 `image.ub` 解壓 kernel，取出內嵌的 `.config`（`CONFIG_IKCONFIG`），存成 `kernel/board.config`。
2. 從 kernel Image 的 `__ksymtab` / `__kcrctab` 讀出 7418 個 export symbol 的 CRC，存成 `kernel/Module.symvers`。
3. 編譯時用這兩個檔準備 kernel tree，編出的 `.ko` 就會跟板子 kernel 完全相符。

### Step 4：Driver Module（`driver/hw2_driver.c`）

用 **platform driver** 與 Device Tree 的 `compatible` 配對，再註冊 **misc device**。misc device 會由 devtmpfs 自動建立 `/dev/hw2_ip`，不用 `mknod`。

```c
static const struct of_device_id hw2_of_match[] = {
    { .compatible = "xlnx,hw2-1.0" },          /* 對應 Device Tree 節點 */
    { }
};

static int hw2_probe(struct platform_device *pdev)
{
    res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
    hw2->base = devm_ioremap_resource(&pdev->dev, res);       /* 0x43C00000 → kernel 虛擬位址 */
    hw2->irq  = platform_get_irq(pdev, 0);                    /* GIC ID 61 → Linux IRQ */
    devm_request_irq(&pdev->dev, hw2->irq, hw2_isr, 0, "hw2_ip", hw2);
    hw2->misc.name = "hw2_ip";                                /* → /dev/hw2_ip */
    misc_register(&hw2->misc);
}

static irqreturn_t hw2_isr(int irq, void *data)             /* 按鈕中斷 */
{
    index = ioread32(hw2->base + HW2_REG1) & 0x7;             /* 記下當下 LED 位置 */
    /* 50 ms 內的重複中斷視為按鈕彈跳，忽略 */
    hw2->btn_count++;
    wake_up_interruptible(&hw2->wq);                          /* 喚醒 poll()/ioctl 等待者 */
    return IRQ_HANDLED;
}
```

裝置檔提供的操作：

| 操作 | 動作 |
| :--- | :--- |
| `write(fd, &v, 4)` | `iowrite32(v, base + 0x00)`，寫 REG0（start） |
| `read(fd, &v, 4)` | `ioread32(base + 0x04)`，讀 REG1（led_index） |
| `ioctl(HW2_IOC_STEP)` | REG0 寫 1 再寫 0，產生一個 start 脈波 |
| `poll()` POLLIN | 有新的按鈕中斷時回報可讀 |
| `ioctl(HW2_IOC_GET_BTN / WAIT_BTN)` | 讀取（或睡到）按鈕中斷次數與當時的 led_index |
| `ioctl(HW2_IOC_REG_READ / REG_WRITE)` | 存取任意 REG0~REG3 |

### Step 5：User 程式 `main()`（`app/hw2_app.c`）

與 HW2.2 的 `helloworld.c` 行為相同：每 0.5 秒送一個 start 脈波讓 LED 前進，直到按鈕中斷（硬體）或鍵盤輸入（軟體）為止。

```c
int main(void)
{
    fd = open("/dev/hw2_ip", O_RDWR);                 /* 1. 開啟裝置檔 */

    for (;;) {                                        /* 2. 讀寫 */
        v = 1; write(fd, &v, 4);                      /*    start = 1 → LED 前進 */
        usleep(100000);
        v = 0; write(fd, &v, 4);
        read(fd, &idx, 4);                            /*    讀 led_index */

        poll(pfd, 2, 400);                            /*    等 400 ms：按鈕中斷 or 鍵盤 */
        if (pfd[0].revents & POLLIN) { ioctl(fd, HW2_IOC_GET_BTN, &btn); break; }
        if (pfd[1].revents & POLLIN) break;
    }

    close(fd);                                        /* 3. 關閉 */
}
```

其他模式：`hw2_app step [n]`、`read`、`write <v>`、`wait`、`regs`。

### Step 6：在 Linux VM 交叉編譯

VM 中 `/mnt/hgfs/hw4` 是 Windows 的作業資料夾（VMware 共用資料夾）。

```bash
# (1) VM 重開機後要重新掛載共用資料夾
sudo mkdir -p /mnt/hgfs
sudo vmhgfs-fuse .host:/ /mnt/hgfs -o allow_other

# (2) 準備 Linux 4.0 原始碼（板子 kernel 版本）
sudo apt install -y build-essential bc flex bison
cd ~ && wget https://cdn.kernel.org/pub/linux/kernel/v4.x/linux-4.0.tar.xz
tar xf linux-4.0.tar.xz && mv linux-4.0 linux-xlnx

# (3) 編譯 driver 與 app
bash /mnt/hgfs/hw4/build.sh
```

`build.sh` 依序做這些事：
1. 把 `kernel/board.config` 複製成 `~/linux-xlnx/.config`，執行 `olddefconfig` 與 `modules_prepare`。
2. 放入 `kernel/Module.symvers`。
3. 編譯 `hw2_driver.ko`（`ARCH=arm CROSS_COMPILE=arm-linux-gnueabihf-`），編完用 `strip --strip-debug` 去掉除錯資訊。
4. 用 `-static` 編譯 `hw2_app`。
5. 把成品複製到 `SD_hw4/`。

為了配合新版編譯器（Ubuntu gcc 15）編 4.0 kernel，有做這些調整：

| 調整 | 原因 |
| :--- | :--- |
| `HOSTCFLAGS="-O2 -fcommon -std=gnu11 ..."` | 新版 host gcc 預設 C23 與 `-fno-common`，4.0 的 host 工具會編不過 |
| 複製 `compiler-gcc5.h` → `compiler-gcc15.h` | Linux 4.0 只認得 gcc 3/4/5 |
| module 加 `-fno-pie -fno-PIE` | 新版 gcc 預設產生 PIE，會多出 `_GLOBAL_OFFSET_TABLE_`，kernel 不認得 |

### Step 7：放進 SD 卡並開機

1. 把 SD 卡原本的 `BOOT.BIN`、`image.ub`、`system.dtb` 備份到 `orig/`。
2. 把 `SD_hw4/` 的檔案全部複製到 SD 卡根目錄。
3. SD 卡插回板子，上電。DONE 燈亮代表 HW2.2 已燒進 PL；在 PuTTY（COM7）登入。

### Step 8：在板子上安裝 Driver 並執行

```sh
mkdir -p /mnt/sd
mount /dev/mmcblk0p1 /mnt/sd
cd /mnt/sd && sh run_hw4.sh
```

`run_hw4.sh` 內容：

```sh
# 0. PL 時脈 FCLK0 設回 50 MHz（HW2.2 設計時脈；開機的 FSBL 給 100 MHz）
D=/sys/devices/soc0/amba/f8007000.devcfg
[ -d $D/fclk/fclk0 ] || echo fclk0 > $D/fclk_export
echo 50000000 > $D/fclk/fclk0/set_rate

# 1. 安裝 Driver Module
insmod ./hw2_driver.ko
ls -l /dev/hw2_ip
grep hw2_ip /proc/interrupts

# 2. 執行 user 程式（按鈕 = 硬體中斷停止，Enter = 軟體停止）
cp ./hw2_app /tmp/hw2_app && /tmp/hw2_app
```

> **為什麼要設 FCLK0？** 原本 SD 卡的 FSBL 把 PL 時脈設成 100 MHz，但 HW2.2 是以 50 MHz 設計的。時序上 100 MHz 也能過（50 MHz 時 WNS = 13.12 ns），但按鈕中斷只有一個 clock 寬，所以改回設計值 50 MHz。按鈕中斷是在 50 MHz 下實測成功的。

---

## 五、 實驗結果與驗證

### 1. 開機：U-Boot 驗證新 image.ub 並啟動 Linux

<!-- 請將開機截圖上傳，並替換下方圖片 -->

```
U-Boot 2016.07 (Mar 19 2017 - 19:24:55 -0700)
reading image.ub
4179780 bytes read in 407 ms (9.8 MiB/s)
## Loading kernel from FIT Image at 10000000 ...
   Verifying Hash Integrity ... crc32+ OK
## Loading fdt from FIT Image at 10000000 ...
     Data Size:    10231 Bytes = 10 KiB
     Hash value:   2efc717d
   Verifying Hash Integrity ... crc32+ OK
Starting kernel ...
Linux version 4.0.0 (tom@localhost.localdomain) ... #1 SMP PREEMPT Sun Mar 19 19:23:32 PDT 2017
Machine model: zed
EXT4-fs (mmcblk0p2): mounted filesystem with ordered data mode.
Welcome to Debian GNU/Linux 8 (jessie)!
zynq login:
```

### 2. 安裝 Driver Module

```
root@zynq:/mnt/sd# insmod ./hw2_driver.ko
hw2_ip 43c00000.hw2: HW2.2 IP at 0x43c00000, irq 166 -> /dev/hw2_ip
hw2_ip: module loaded
root@zynq:/mnt/sd# lsmod | grep hw2
hw2_driver              4297  0
root@zynq:/mnt/sd# ls -l /dev/hw2_ip
crw-rw-rw- 1 root root 10, 58 Mar 29 18:28 /dev/hw2_ip
root@zynq:/mnt/sd# grep hw2 /proc/interrupts
166:          0          0       GIC  61  hw2_ip
```

* driver 與 Device Tree 的 `43c00000.hw2` 配對成功。
* `/dev/hw2_ip` 為 misc 字元裝置（major 10, minor 58），自動建立。
* 中斷註冊在 **GIC 61**，Linux IRQ 編號 166。

### 3. 開啟裝置檔讀寫

```
root@zynq:/mnt/sd# /tmp/hw2_app read
Device /dev/hw2_ip opened
LED index 0  [.......*]

root@zynq:/mnt/sd# /tmp/hw2_app step 3
Device /dev/hw2_ip opened
LED index 1  [......*.]
LED index 2  [.....*..]
LED index 3  [....*...]

root@zynq:/mnt/sd# /tmp/hw2_app regs
Device /dev/hw2_ip opened
REG0 (+0x00) = 0x00000000
REG1 (+0x04) = 0x00000003
REG2 (+0x08) = 0x00000000
REG3 (+0x0C) = 0x00000000
```

每送一個 start 脈波，板上 LED 就前進一格；讀回的 REG1（led_index）與 LED 位置一致。

### 4. 跑馬燈 + 按鈕硬體中斷停止

<!-- 請將跑馬燈 / 按鈕中斷截圖或照片上傳，並替換下方圖片 -->

```
root@zynq:/mnt/sd# /tmp/hw2_app
Device /dev/hw2_ip opened
LED running light started. Press BTNC (hardware interrupt) or Enter (software stop).
LED index 4  [...*....]
LED index 5  [..*.....]
...
LED index 0  [.......*]
[IRQ] Hardware interrupt (button) #1, LED index 1
LED stopped at index 1
root@zynq:/mnt/sd# grep hw2 /proc/interrupts
166:          1          0       GIC  61  hw2_ip
```

按下按鈕後：
1. RTL 產生 irq，經 GIC 61 進到 kernel。
2. driver 的 `hw2_isr()` 記下 led_index，並喚醒 `poll()`。
3. `hw2_app` 收到後停止跑馬燈；`/proc/interrupts` 的中斷計數從 0 變成 1。

<img width="1305" height="1259" alt="image" src="https://github.com/user-attachments/assets/cc56e5b5-07fa-4ad4-9232-20a31598cbfa" />

---

## 六、 遇到的問題與解決

| 問題 | 原因 | 解決 |
| :--- | :--- | :--- |
| 舊的 `.ko` 會被 insmod 拒絕 | vermagic 少了 `modversions`，kernel tree 設定與板子不同 | 用板子 kernel 的 `.config` 與 symbol CRC 重新編譯 |
| 原本 PL 不是 HW2.2 | SD 卡 `BOOT.BIN` 內是 ADI HDMI 設計 | 把 bitstream 換成 `hw2_wrapper.bit` |
| 改了 `system.dtb` 也沒用 | U-Boot 用的是 `image.ub` 內嵌的 Device Tree | 直接修改 `image.ub` 內的 fdt 並更新 crc32 |
| `/mnt/hgfs/hw4/build.sh: No such file` | VM 重開後共用資料夾沒掛載 | `sudo vmhgfs-fuse .host:/ /mnt/hgfs -o allow_other` |
| `kernel tree not found` | VM 中沒有 4.0 原始碼 | 下載 kernel.org 的 `linux-4.0.tar.xz` |
| `Unknown symbol _GLOBAL_OFFSET_TABLE_` | Ubuntu gcc 預設 PIE | `driver/Makefile` 加 `-fno-pie -fno-PIE` |
| PuTTY 一直黑畫面 | 連到主機板的 `COM1`，不是板子的 UART | 改連 FTDI 的 `COM7` |
| HDMI 沒畫面 | PL 已沒有 ADI HDMI 電路 | 正常現象，改看 UART |
| FCLK0 = 100 MHz | 沿用原本 FSBL 的時脈設定 | `run_hw4.sh` 用 devcfg 介面設回 50 MHz |

---

## 七、 作業資料夾結構

```
hw4/
├── HW4.md                  本說明文件
├── README.md               操作手冊（簡要版）
├── driver/                 hw2_driver.c, hw2_ioctl.h, Makefile
├── app/                    hw2_app.c
├── kernel/                 board.config, Module.symvers
├── build.sh                VM 編譯腳本
├── run_hw4.sh              板子執行腳本
├── tools/                  開機檔產生、module 檢查、序列埠工具 (PowerShell)
├── SD_hw4/                 放進 SD 卡的全部檔案
└── IP/hw2/                 HW2.2 Vivado 專案 (hw2_wrapper.bit 來源)
```

## 八、 Demo 影片
https://youtube.com/shorts/v4z6O3NVyjo?si=2Gj-6x8IzAYOg0d5
