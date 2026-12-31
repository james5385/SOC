# ShotZombie — EGO-XZ7 三按鈕打殭屍

殭屍在三列中隨機排成一疊，**只有最下面那隻可以打**：按下它所在那一列的按鈕（BTNL / BTNC / BTNR）就會把它消滅，上面的殭屍往下補。
按錯時殭屍會跳起來 0.5 秒，這段時間按鈕失效（PC 遊戲端和 FPGA 硬體都會鎖住）。限時 30 秒，結束時顯示消滅了幾隻殭屍，分數也會用 LED 以二進位顯示。

## 系統架構

```
 BTNL/BTNC/BTNR ─► [ PL: shotzombie_v1_0 IP ]                         PC (Windows)
                    btn_debounce x3 ─► lockout_timer                    python/shotzombie.py
                    ms 計時器 ─► event_fifo ─┬─ S00_AXI (AXI-Lite 從端) ◄─ GP0 ─┐   (pygame)
                                             └─ M00_AXI (AXI4 主端) ── HP0 ─► DDR 環形緩衝區
                    irq ───────────────────────────────────────► IRQ_F2P      │
                                                                               │
 [ PS: PetaLinux ]  shotzombie.ko (/dev/shotzombie) ◄── zombie_bridge ── TCP 5555 / UART ──► PC
```

| 層 | 檔案 |
|---|---|
| RTL 模組 | `hw/hdl/btn_debounce.vhd`、`lockout_timer.vhd`、`event_fifo.vhd`、`game_core.vhd` |
| AXI 從端 wrapper（暫存器） | `hw/hdl/shotzombie_v1_0_S00_AXI.vhd` |
| AXI 主端 wrapper（DMA 寫入 DDR） | `hw/hdl/shotzombie_v1_0_M00_AXI.vhd` |
| IP 頂層 | `hw/hdl/shotzombie_v1_0.vhd` → 封裝到 `../ip_repo/shotzombie_1.0` |
| 測試平台 | `hw/sim/tb_shotzombie.vhd`、`run_sim.bat` |
| 腳位約束 | `hw/constraints/shotzombie.xdc` |
| Vivado 腳本 | `hw/scripts/package_ip.tcl`、`ps7_config.tcl`、`build_hw.tcl`、`build_all.bat` |
| Linux 驅動 | `sw/linux/driver/shotzombie.c`、`shotzombie_uapi.h`、`Makefile`、`system-user.dtsi` |
| 板端橋接程式 | `sw/linux/app/zombie_bridge.c` |
| PetaLinux 建置 | `sw/linux/petalinux_build.sh` |
| Bare-metal 快速測試 | `sw/baremetal/src/zombie_bridge_bm.c`、`build_bm.tcl`、`run_bm.tcl` |
| PC 遊戲 | `../python/shotzombie.py`、`test_shotzombie.py`、`requirements.txt` |

## 腳位（EGO-XZ7，與 ZedBoard 相同腳位）

| 訊號 | 腳位 | 用途 |
|---|---|---|
| btn[0] | N15 (BTNL) | 左列 |
| btn[1] | P16 (BTNC) | 中列 |
| btn[2] | R18 (BTNR) | 右列 |
| led[2:0] | T22 T21 U22 | 按鈕按下 |
| led[6] | U19 | 遊戲啟用 |
| led[7] | U14 | 按錯鎖定中 |

遊戲結束後 LED 會改成以二進位顯示消滅的殭屍數。

## 暫存器表（S00_AXI，基底位址 0x43C0_0000）

| 位移 | 名稱 | 說明 |
|---|---|---|
| 0x00 | CTRL | [0] ENABLE [1] IRQ_EN [2] DMA_EN；寫 1 觸發：[8] FIFO_CLR [9] LOCK [10] DMA_RST |
| 0x04 | STATUS | [2:0] 按鈕 [3] 鎖定 [4] FIFO 空 [5] 滿 [6] 溢位 [7] DMA 忙碌 [8] DMA 錯誤 [20:16] 數量 |
| 0x08 | EVENT | 讀取即彈出一筆（只在 FIFO 模式）：[31] 有效 [29:28] 列 [27:0] 毫秒時間戳 |
| 0x0C | IRQ_STAT | [0] 中斷待處理，寫 1 清除 |
| 0x10 | LOCK_MS | 鎖定時間，預設 500 |
| 0x14 | DMA_ADDR | DDR 環形緩衝區實體位址（AXI 主端寫入） |
| 0x18 | DMA_MASK | 環形緩衝區筆數 − 1 |
| 0x1C | DMA_WR_IDX | 主端已寫入的事件數 |
| 0x20 | LED | [7:0] 圖樣 [8] 軟體覆寫 |
| 0x24 | TIME_MS | 毫秒計數器 |
| 0x28 | VERSION | 0x5A0B0100 |
| 0x2C | SCRATCH | 讀寫測試用 |

## 建置

1. **RTL 模擬**：`hw\sim\run_sim.bat` → 結果應為 `ALL TESTS PASSED`
2. **IP 封裝 + bitstream + HDF**：`hw\scripts\build_all.bat`（約 10 分鐘）
   → 產生 `hw\out\shotzombie.bit` 與 `hw\out\shotzombie.hdf`
3. **Linux 映像檔**（在 Ubuntu 上，安裝 PetaLinux 2018.3）：
   ```bash
   source /opt/petalinux/2018.3/settings.sh
   ./sw/linux/petalinux_build.sh hw/out/shotzombie.hdf
   ```
   把 `BOOT.BIN`、`image.ub` 複製到 SD 卡，板子切到 SD 開機。

## 執行

### A. PetaLinux（完整流程：驅動 + 中斷 + AXI 主端 DMA）
在板子的序列埠終端機上：
```sh
modprobe shotzombie          # dmesg: "ShotZombie ready ... mode AXI-master DMA"
ifconfig eth0                # 記下板子的 IP
zombie-bridge &              # 監聽 TCP 5555
```
在 PC 上：
```powershell
python shotzombie.py --tcp <板子IP>:5555
```
（或在板子上執行 `zombie-bridge -s`，然後在 PC 上用 `--serial COMx`。）

### 重新開機後一鍵啟動（目前的 Demo 方式）
1. 板子開機，等 Linux 開好；用 PuTTY（COM5，115200）以 root 登入一次，然後**把 PuTTY 視窗關掉**。
2. 雙擊專案根目錄的 `start_shotzombie.bat`。它會依序：
   - 用 JTAG 燒錄 `shotzombie.bit`（每次斷電後 FPGA 的內容都會消失）
   - 在板子上啟動橋接程式（如果板子上沒有這個檔案，會自動重新上傳）
   - 開啟遊戲；關掉遊戲視窗後，會自動停止橋接程式，板子回到 bash
3. 如果 COM port 不是 COM5：`start_shotzombie.bat COM7`

### A2. 現有 SD 卡 Debian 8（kernel 4.0，沒有 kernel 原始碼）— 手動步驟
這個映像檔沒辦法編譯 `shotzombie.ko`，所以改用 `/dev/mem` 的 user space 版本（FIFO 輪詢模式，不使用 IRQ/DMA）。
請先關掉 PuTTY，然後在 PC 上執行：
```powershell
xsct shotzombie\tools\program_pl.tcl                     # 只透過 JTAG 燒錄 PL，Linux 會繼續執行
python shotzombie\tools\board_console.py put shotzombie\sw\linux\app\zombie_bridge_devmem.py /root/zombie_bridge_devmem.py
python shotzombie\tools\board_console.py run "python3 /root/zombie_bridge_devmem.py --test 10"
python shotzombie\tools\start_bridge.py                  # 在板子的 console 上啟動橋接程式
python python\shotzombie.py --serial COM5
python shotzombie\tools\start_bridge.py --stop           # 回到 bash 提示字元
```
橋接程式會把 FCLK0 設成 50 MHz（開機載入程式預設是 100 MHz）。
板子斷電後 PL 的內容會消失，需要重新執行 `program_pl.tcl`。

### B. Bare-metal 快速測試（不需要 PetaLinux，透過 JTAG）
板子切到 JTAG 開機模式，接上 USB-JTAG 與 USB-UART：
```powershell
xsct sw\baremetal\build_bm.tcl
xsct sw\baremetal\run_bm.tcl
python ..\python\shotzombie.py --serial COM5
```

射擊只能用板子上的按鈕，所以執行 `shotzombie.py` 時一定要加 `--tcp` 或 `--serial`。

PC 端需要安裝：`pip install -r python/requirements.txt`（pygame、pyserial）。

## 通訊協定（ASCII，每行以 `\n` 結尾）

| 方向 | 訊息 |
|---|---|
| 板子 → PC | `HELLO SHOTZOMBIE 1`、`BTN <列 0..2> <毫秒>`、`PONG` |
| PC → 板子 | `START`、`STOP`、`LOCK <毫秒>`、`LED <0..255>`、`LEDAUTO`、`PING` |

## 驗證結果
- xsim 測試平台：28 項檢查全部通過（FIFO 讀取、中斷產生與清除、鎖定 / 解鎖、AXI 主端 DMA 環形緩衝區繞回、LED）
- Vivado 2018.3 實作：0 個 critical warning，WNS +12.96 ns @ 50 MHz，約使用 2.2k LUT
- `zombie_bridge.c` 用 arm-linux-gnueabihf-gcc 編譯，開 `-Wall -Wextra` 沒有警告；bare-metal ELF 建置成功
- Python 遊戲規則與 TCP 協定的單元測試：6/6 通過
