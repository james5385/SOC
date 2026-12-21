# ShotZombie：在 FPGA 上掛載 Linux 的打殭屍小遊戲

> 參考手機小遊戲「打殭屍」的玩法，用 EGO-XZ7（Zynq-7020）的三顆實體按鈕當槍。
> PL 用 RTL 做按鈕偵測與時間戳記，透過 **AXI4-Lite 從端 / AXI4 主端 / 中斷** 交給 PS 上的 **Linux**，
> 再由橋接程式送到 PC 上的 **Python（pygame）遊戲畫面**。

#### 組員 & 分工




#### 目錄
- [0. 遊戲玩法與成果](#0-遊戲玩法與成果)
- [一、Specifications 規格](#一specifications-規格)
- [二、Analysis（Breakdown）](#二analysisbreakdown)
- [三、Design 設計](#三design-設計)
  - [1. 架構](#1-架構根據-breakdown-定義子模組間的-input--output-關係)
  - [2. FSMs](#2-fsms)
  - [3. 流程圖（AOV）](#3-流程圖aov)
  - [4. APIs](#4-apis)
- [四、Verification 測試報告（期待 vs. 量測）](#四verification-測試報告期待-vs-量測)
- [附錄：檔案位置與建置方式](#附錄檔案位置與建置方式)

---

## 0. 遊戲玩法與成果

- 畫面上有三列（左 / 中 / 右），殭屍隨機疊成 6 層，**只有最下面那一隻可以打**。
- 按下它所在那一列的按鈕（BTNL / BTNC / BTNR）就會消滅它，上面的殭屍往下補一隻。
- **按錯**：殭屍跳起 0.5 秒，這段時間按鈕失效。PC 遊戲端和 FPGA 硬體會**同時**鎖住。
- 限時 **30 秒**。結束時畫面顯示消滅數、失誤數與命中率，板子的 LED 也會用**二進位**顯示消滅數。

| 標題畫面 | 擊殺 | 按錯（鎖定 0.5 秒） | 時間到 |
|---|---|---|---|
| ![title](<img width="900" height="760" alt="image" src="https://github.com/user-attachments/assets/0601ae0c-757d-44a2-83c3-90472d5ee247" />
) | ![kill](<img width="900" height="760" alt="image" src="https://github.com/user-attachments/assets/22a9f94a-c253-4964-be35-629105fe8cda" />
) | ![miss](<img width="900" height="760" alt="image" src="https://github.com/user-attachments/assets/be987fc4-064b-4dae-a38c-0480f33afda7" />
) | ![over](<img width="900" height="760" alt="image" src="https://github.com/user-attachments/assets/ddb7ba53-6547-4a5c-a8d8-370718eb2031" />
) |

| 顯示在哪裡 | 顯示什麼 |
|---|---|
| PC 的 pygame 視窗 | 殭屍、準心、子彈軌跡、爆血粒子、倒數時間條、擊殺/失誤數、按鈕是否鎖定、連線狀態 |
| 板上 LED LD0~LD2 | 哪一顆按鈕正在被按（硬體直接顯示） |
| 板上 LED LD6 / LD7 | 遊戲進行中 / 按錯鎖定中 |
| 板上 LED LD0~LD7（遊戲結束後） | 消滅數的二進位 |
| 板子 Linux console（PuTTY） | 自我測試結果、驅動 `dmesg` 訊息 |

---

## 一、Specifications 規格

### 1. 功能（Functional Requirements）

| 編號 | 功能 |
|---|---|
| F1 | 三顆按鈕對應三列射擊（BTNL=左、BTNC=中、BTNR=右） |
| F2 | 按鈕在硬體內做同步化與消抖（20 ms），每按一次只產生一筆事件 |
| F3 | 每筆事件帶有硬體毫秒時間戳記（28 bit） |
| F4 | 事件先存進硬體 FIFO，PS 可用兩種方式取得：**暫存器讀取**（FIFO 模式），或由 **AXI 主端寫進 DDR 環形緩衝區**（DMA 模式） |
| F5 | 有新事件時發出中斷（IRQ_F2P），Linux 驅動在中斷中收資料 |
| F6 | 按錯時，硬體依 `LOCK_MS`（預設 500 ms）鎖住按鈕 |
| F7 | Linux 上提供 `/dev/shotzombie`（read / poll / ioctl） |
| F8 | 板端橋接程式把事件轉成文字協定，經 **TCP 5555** 或 **UART** 送給 PC |
| F9 | PC 端遊戲判斷命中/失誤、計分、計時 30 秒、畫出動畫與音效 |
| F10 | 遊戲結束後把消滅數送回板子，用 LED 顯示 |
| F11 | 沒接板子時可以只用鍵盤玩（A/S/D、←↓→） |

### 2. 效能（Performance）

| 項目 | 規格 | 依據 |
|---|---|---|
| PL 時脈 | 50 MHz（FCLK_CLK0） | `ps7_config.tcl` |
| 消抖時間 | 20 ms（1,000,000 個 clock） | `btn_debounce.vhd` |
| 時間戳記解析度 / 範圍 | 1 ms / 28 bit，約 74.6 小時才繞回 | `game_core.vhd` |
| 硬體事件 FIFO | 16 筆 × 32 bit | `event_fifo.vhd` |
| DDR 環形緩衝區 | 256 筆 × 32 bit（1 KB） | `shotzombie.c` |
| 鎖定時間 | 0 ~ 65,535 ms 可設，預設 500 ms | `LOCK_MS` 暫存器 |
| 按下到畫面反應 | 設計值 < 50 ms（消抖 20 ms + 橋接輪詢 ≤ 2 ms + UART 約 1.3 ms + 畫面一格 16.7 ms） | 推估 |
| 畫面更新率 | 60 FPS | `shotzombie.py` |
| 時序 | WNS ≥ 0 | 實測 +12.956 ns，見第四節 |

### 3. 介面（Interface）與腳位

**內部介面（PS ↔ PL）**

| 介面 | 方向 | 用途 |
|---|---|---|
| M_AXI_GP0 → `S00_AXI`（AXI4-Lite） | PS → PL | 讀寫暫存器，基底位址 `0x43C0_0000`，64 KB |
| `M00_AXI`（AXI4）→ S_AXI_HP0 | PL → DDR | IP 主動把事件寫進 DDR 環形緩衝區 |
| `irq` → IRQ_F2P[0] | PL → PS | 準位觸發中斷（GIC SPI 29） |

**外部介面**

| 介面 | 規格 | 用途 |
|---|---|---|
| USB-UART（UART1） | 115200 8N1 | Linux console，也可以當遊戲連線 |
| Ethernet（ENET0） | TCP port 5555 | PetaLinux 版的遊戲連線 |
| GPIO：按鈕 / LED | LVCMOS33 | 見下表 |

**腳位（`hw/constraints/shotzombie.xdc`）**

| 訊號 | 腳位 | 用途 |
|---|---|---|
| btn[0] | N15（BTNL） | 左列 |
| btn[1] | P16（BTNC） | 中列 |
| btn[2] | R18（BTNR） | 右列 |
| led[0..2] | T22 / T21 / U22 | 按鈕按下 |
| led[3..5] | U21 / V22 / W22 | 遊戲結束時顯示分數 |
| led[6] | U19 | 遊戲進行中 |
| led[7] | U14 | 按錯鎖定中 |

**文字協定（每行以 `\n` 結尾）**

| 方向 | 訊息 | 意義 |
|---|---|---|
| 板子 → PC | `HELLO SHOTZOMBIE 1` | 連線成功 |
| 板子 → PC | `BTN <列 0..2> <毫秒>` | 按鈕事件 |
| 板子 → PC | `PONG` | 回應 PING |
| PC → 板子 | `START` / `STOP` | 開始（清空 FIFO、致能按鈕）/ 停止 |
| PC → 板子 | `LOCK <ms>` | 按錯，鎖住按鈕 |
| PC → 板子 | `LED <0..255>` / `LEDAUTO` | LED 顯示分數 / 回到自動顯示 |
| PC → 板子 | `PING` | 測試連線 |

### 4. 驗證需求（Verification）與測試腳本

| 編號 | 驗證項目 | 驗證的功能 | 測試腳本 / 工具 |
|---|---|---|---|
| V1 | RTL + AXI 自我檢查測試平台 | F2~F6、F10 | `shotzombie/hw/sim/tb_shotzombie.vhd`、`run_sim.bat`（xsim） |
| V2 | 遊戲規則與 TCP 協定單元測試 | F8、F9 | `python/test_shotzombie.py`（unittest） |
| V3 | 合成 / 實作：時序與資源 | 效能 | `shotzombie/hw/scripts/build_hw.tcl` → `timing_summary.rpt`、`utilization.rpt` |
| V4 | 實機暫存器自我測試 | F1~F3、F10 | `zombie_bridge_devmem.py --test` |
| V5 | 實機整合 Demo | 全部 | `start_shotzombie.bat` |

V1~V3 的實際執行結果填在第四節；V4、V5 需要實機，Demo 時填入。

### 5. 限制（Limitations）

- 只有單人、三顆按鈕；同時按兩顆時只記錄編號最小的那一列（優先權編碼器）。
- 遊戲畫面在 PC 上，板子本身沒有螢幕輸出（沒有用 HDMI/VGA）。
- 現有 SD 卡是 Debian 8（kernel 4.0），沒有 kernel 原始碼，無法編譯 `shotzombie.ko`；
  目前 Demo 用 `/dev/mem` 的 user space 橋接程式（FIFO 輪詢模式），**中斷與 AXI 主端 DMA 路徑在模擬中驗證**，實機要用 PetaLinux 2018.3 映像才會用到。
- 板子斷電後 PL 的內容會消失，每次開機都要用 JTAG 重新燒錄 bitstream。
- 沒有存檔與排行榜功能，「最佳成績」只保存在這次執行。

---

## 二、Analysis（Breakdown）

把「打殭屍」拆成「輸入 → 事件傳遞 → 作業系統 → 遊戲 → 輸出顯示」五個子功能，每個子功能再對應到實作的模組：

```mermaid
flowchart LR
    G["ShotZombie"] --> A["1 按鈕輸入"]
    G --> B["2 事件傳遞 PL→PS"]
    G --> C["3 Linux 系統"]
    G --> D["4 遊戲邏輯 PC"]
    G --> E["5 輸出顯示"]

    A --> A1["同步化 + 消抖<br/>btn_debounce ×3"]
    A --> A2["毫秒時間戳<br/>game_core: ms tick"]
    A --> A3["按錯鎖定<br/>lockout_timer"]

    B --> B1["事件暫存<br/>event_fifo"]
    B --> B2["暫存器介面<br/>S00_AXI AXI4-Lite"]
    B --> B3["寫入 DDR<br/>M00_AXI AXI4 Master"]
    B --> B4["中斷通知<br/>irq → IRQ_F2P"]

    C --> C1["核心驅動<br/>shotzombie.ko"]
    C --> C2["橋接程式<br/>zombie_bridge / devmem.py"]

    D --> D1["規則<br/>ZombieGame"]
    D --> D2["連線<br/>TcpLink / SerialLink"]

    E --> E1["pygame 畫面 + 音效"]
    E --> E2["板上 LED"]
```

| 子功能 | 硬體（PL） | 軟體（PS / PC） |
|---|---|---|
| 1 按鈕輸入 | `btn_debounce.vhd`、`game_core.vhd`、`lockout_timer.vhd` | — |
| 2 事件傳遞 | `event_fifo.vhd`、`shotzombie_v1_0_S00_AXI.vhd`、`shotzombie_v1_0_M00_AXI.vhd`、`shotzombie_v1_0.vhd` | — |
| 3 Linux 系統 | Block Design：PS7 + AXI Interconnect + HP0 | `shotzombie.c`、`zombie_bridge.c`、`zombie_bridge_devmem.py` |
| 4 遊戲邏輯 | — | `python/shotzombie.py`（`ZombieGame`、`BoardLink`） |
| 5 輸出顯示 | LED 多工（`game_core.vhd`） | pygame 畫面、`LED` 指令 |

---

## 三、Design 設計

### 1. 架構（根據 Breakdown 定義子模組間的 input / output 關係）

```mermaid
flowchart LR
    subgraph BOARD["EGO-XZ7 板子"]
        BTN["BTNL/BTNC/BTNR"]
        LED["LED[7:0]"]
        subgraph PL["PL：shotzombie_v1_0 IP"]
            DB["btn_debounce ×3"]
            TICK["1 ms tick<br/>28-bit ms 計數器"]
            LOCK["lockout_timer"]
            FIFO["event_fifo<br/>16 × 32 bit"]
            SLV["S00_AXI<br/>AXI4-Lite 暫存器"]
            GLUE["DMA glue<br/>位址 / wr_idx"]
            MST["M00_AXI<br/>AXI4 Master FSM"]
        end
        subgraph PS["PS：ARM Cortex-A9 + Linux"]
            DDR[("DDR<br/>環形緩衝區 256 筆")]
            DRV["shotzombie.ko<br/>/dev/shotzombie"]
            BR["zombie_bridge"]
        end
    end
    subgraph PC["PC (Windows)"]
        GAME["shotzombie.py<br/>pygame"]
    end

    BTN -->|"btn[2:0]"| DB
    DB -->|"press[2:0]"| FIFO
    TICK -->|"ts_ms"| FIFO
    TICK -->|"tick_ms"| LOCK
    LOCK -->|"locked：擋掉按鍵"| FIFO
    FIFO -->|"ev_dout / empty"| SLV
    FIFO -->|"ev_dout / empty"| GLUE
    GLUE -->|"start, addr, data"| MST
    MST -->|"AXI4 寫入 HP0"| DDR
    MST -->|"done → irq_set"| SLV
    SLV -->|"enable / lock_trig / lock_ms / led_ctrl"| LOCK
    SLV -->|"irq"| DRV
    DRV <-->|"GP0 讀寫暫存器"| SLV
    DDR -->|"讀取事件"| DRV
    DRV -->|"read() 事件"| BR
    BR <-->|"TCP 5555 / UART：BTN、LOCK、LED"| GAME
    SLV -->|"led_ctrl"| LED
```

**子模組 I/O 關係表**

| 來源 → 目的 | 訊號 | 寬度 | 說明 |
|---|---|---|---|
| 板子 → `btn_debounce` | `btn_in` | 1 ×3 | 未同步的按鈕腳位 |
| `btn_debounce` → `game_core` | `btn_press` / `btn_level` | 1 ×3 | 按下瞬間 1 個 clock 的脈衝 / 穩定的按住狀態 |
| `game_core` → `lockout_timer` | `tick_ms`、`lock_trig`、`lock_ms` | 1、1、16 | 每 1 ms 的脈衝、開始鎖定、鎖定長度 |
| `lockout_timer` → `game_core` | `locked` | 1 | 鎖定中，按鍵不會進 FIFO |
| `game_core` → `event_fifo` | `wr_en`、`din` | 1、32 | `push = enable & !locked & 有按鍵`；事件字 |
| `event_fifo` → `S00_AXI` | `dout`、`empty`、`full`、`count` | 32、1、1、5 | 讀 EVENT 暫存器時彈出一筆 |
| `S00_AXI` → `game_core` | `enable`、`fifo_clr`、`lock_trig`、`lock_ms`、`led_ctrl` | — | 由 CTRL / LOCK_MS / LED 暫存器產生 |
| DMA glue → `M00_AXI` | `start`、`wr_addr`、`wr_data` | 1、32、32 | `addr = DMA_ADDR + 4 × (wr_idx & DMA_MASK)` |
| `M00_AXI` → DMA glue | `busy`、`done`、`error` | 1 | 寫入完成 → `wr_idx + 1`、觸發中斷 |
| `S00_AXI` → PS | `irq` | 1 | `irq_pending AND IRQ_EN` |

**事件字格式（32 bit）**

| bit | 31 | 30 | 29:28 | 27:0 |
|---|---|---|---|---|
| 意義 | valid（固定 1） | 保留 0 | 列 0/1/2 | 毫秒時間戳 |

**暫存器表（S00_AXI，基底 `0x43C0_0000`）**

| 位移 | 名稱 | 存取 | 說明 |
|---|---|---|---|
| 0x00 | CTRL | RW | [0] ENABLE [1] IRQ_EN [2] DMA_EN；寫 1 觸發：[8] FIFO_CLR [9] LOCK [10] DMA_RST |
| 0x04 | STATUS | RO | [2:0] 按鈕 [3] 鎖定 [4] FIFO 空 [5] 滿 [6] 溢位 [7] DMA 忙碌 [8] DMA 錯誤 [20:16] 數量 |
| 0x08 | EVENT | RO | 讀取即彈出一筆（只在 FIFO 模式）；空的時候讀到 0 |
| 0x0C | IRQ_STAT | RW1C | [0] 中斷待處理，寫 1 清除 |
| 0x10 | LOCK_MS | RW | 鎖定時間（ms），預設 500 |
| 0x14 | DMA_ADDR | RW | DDR 環形緩衝區實體位址 |
| 0x18 | DMA_MASK | RW | 環形緩衝區筆數 − 1，預設 255 |
| 0x1C | DMA_WR_IDX | RO | AXI 主端已寫入的事件數 |
| 0x20 | LED | RW | [7:0] 圖樣 [8] 軟體覆寫 |
| 0x24 | TIME_MS | RO | 毫秒計數器 |
| 0x28 | VERSION | RO | `0x5A0B0100` |
| 0x2C | SCRATCH | RW | 讀寫測試用 |

### 2. FSMs

**(a) AXI4 主端寫入 FSM（`shotzombie_v1_0_M00_AXI.vhd`）**

```mermaid
stateDiagram-v2
    [*] --> S_IDLE
    S_IDLE --> S_ADDR_DATA: start=1 / 鎖存 addr,data；AWVALID=WVALID=1
    S_ADDR_DATA --> S_ADDR_DATA: AW 或 W 還沒握手（各自握手後拉低 VALID）
    S_ADDR_DATA --> S_RESP: AW 與 W 都握手完成 / BREADY=1
    S_RESP --> S_RESP: 等待 BVALID
    S_RESP --> S_IDLE: BVALID=1 / done 脈衝，error=BRESP[1]
```

**(b) 鎖定計時器（`lockout_timer.vhd`）**

```mermaid
stateDiagram-v2
    [*] --> UNLOCKED
    UNLOCKED --> LOCKED: lock_trig / remaining = LOCK_MS
    LOCKED --> LOCKED: tick_ms / remaining - 1
    LOCKED --> LOCKED: lock_trig / 重新計時
    LOCKED --> UNLOCKED: remaining = 0
```

**(c) 按鈕消抖（`btn_debounce.vhd`）**

```mermaid
stateDiagram-v2
    [*] --> STABLE
    STABLE --> COUNTING: 同步後的輸入 ≠ stable
    COUNTING --> STABLE: 輸入又變回來 / cnt = 0（視為彈跳）
    COUNTING --> COUNTING: 輸入維持不同 / cnt + 1
    COUNTING --> STABLE: cnt = 20 ms / stable 更新；若由 0→1 輸出 btn_press 脈衝
```

**(d) AXI4-Lite 從端握手（`shotzombie_v1_0_S00_AXI.vhd`）**

```mermaid
stateDiagram-v2
    state WriteChannel {
        [*] --> W_IDLE
        W_IDLE --> W_ACCEPT: AWVALID & WVALID & !BVALID / AWREADY=WREADY=1
        W_ACCEPT --> W_RESP: 寫入暫存器、產生觸發脈衝 / BVALID=1
        W_RESP --> W_IDLE: BREADY=1
    }
    state ReadChannel {
        [*] --> R_IDLE
        R_IDLE --> R_ADDR: ARVALID & !RVALID / ARREADY=1、鎖存位址
        R_ADDR --> R_DATA: 依位址選資料；讀 EVENT 時送出 pop / RVALID=1
        R_DATA --> R_IDLE: RREADY=1
    }
```

**(e) 遊戲狀態機（`python/shotzombie.py` 的 `ZombieGame`）**

```mermaid
stateDiagram-v2
    [*] --> title
    title --> play: 任一按鈕 / start()：產生 6 隻殭屍、計時 30 s
    play --> play: 按對 / kill：kills+1、殭屍下移
    play --> play: 按錯 / miss：鎖 0.5 s、送 LOCK 500
    play --> play: 鎖定中按鈕 / locked（忽略）
    play --> over: 時間到 / 送 LED <kills>
    over --> play: 1.5 s 後任一按鈕 / 重新開始、送 LEDAUTO
```

### 3. 流程圖（AOV）

**(a) 系統啟動到一局遊戲（AOV：每個節點是一個活動，箭頭是先後順序）**

```mermaid
flowchart TD
    S1["板子上電、Linux 開機"] --> S2["JTAG 燒錄 shotzombie.bit<br/>program_pl.tcl"]
    S2 --> S3{"使用哪一種 Linux 映像？"}
    S3 -->|"PetaLinux"| S4a["modprobe shotzombie<br/>配置 DDR 環形緩衝區、註冊中斷"]
    S4a --> S5a["zombie-bridge 監聽 TCP 5555"]
    S3 -->|"Debian 8 現有 SD 卡"| S4b["start_bridge.py 上傳 + 啟動<br/>zombie_bridge_devmem.py -s"]
    S4b --> S5b["設定 FCLK0 = 50 MHz、檢查 VERSION"]
    S5a --> S6["PC 執行 shotzombie.py<br/>收到 HELLO SHOTZOMBIE 1"]
    S5b --> S6
    S6 --> S7["PC 送 START、LEDAUTO<br/>清空 FIFO、致能按鈕"]
    S7 --> S8["標題畫面：按任一按鈕開始"]
    S8 --> S9["遊戲中 30 秒：處理按鈕事件"]
    S9 --> S10["時間到：顯示結果<br/>PC 送 LED kills"]
    S10 --> S11{"再玩一次？"}
    S11 -->|"按按鈕"| S7b["送 LEDAUTO、重新開始"] --> S9
    S11 -->|"關閉視窗"| S12["PC 送 STOP；橋接程式停止"]
```

**(b) 一次按鈕事件的資料路徑**

```mermaid
sequenceDiagram
    participant P as 玩家
    participant PL as PL (RTL)
    participant AXI as AXI (Lite / Master)
    participant L as Linux 驅動 / 橋接
    participant G as PC 遊戲
    P->>PL: 按下 BTNC
    PL->>PL: 同步化 + 消抖 20 ms → press 脈衝
    PL->>PL: 沒鎖定且已致能 → 事件字 {1,0,01,ms} 寫入 FIFO
    alt DMA 模式（PetaLinux 驅動）
        PL->>AXI: M00_AXI 把事件寫進 DDR ring[wr_idx]
        AXI-->>PL: BRESP OK → wr_idx+1，IRQ
        L->>AXI: 中斷中讀 DMA_WR_IDX、讀 DDR ring、寫 IRQ_STAT 清除
    else FIFO 模式（devmem / bare-metal）
        L->>AXI: 輪詢讀 EVENT 暫存器（讀取即彈出）
    end
    L->>G: "BTN 1 123456"
    G->>G: shoot(1)：命中 → kill / 失誤 → miss
    opt 按錯
        G->>L: "LOCK 500"
        L->>AXI: 寫 LOCK_MS=500、CTRL.LOCK=1
        AXI->>PL: lockout_timer 鎖 500 ms、LED7 亮
    end
```

### 4. APIs

格式依照：**輸入（inputs）／輸出（outputs）／參數（parameters，設定）／方法（method：① 演算法步驟、② use case：期待的 input data set 與 output、在哪裡被呼叫）**。

#### 4.1 `btn_debounce`（RTL）
- **inputs**：`clk`、`rst`、`btn_in`（按鈕腳位）
- **outputs**：`btn_level`（穩定狀態）、`btn_press`（按下瞬間 1 clock 脈衝）
- **parameters**：`G_DEBOUNCE_CYCLES = 1_000_000`（20 ms @ 50 MHz）、`G_ACTIVE_LOW = false`
- **method**
  1. 演算法：兩級正反器同步化 → 與 `stable` 比較，不同就計數，連續不同滿 `G_DEBOUNCE_CYCLES` 才更新 `stable` → `btn_press = stable AND NOT stable_d`（上升緣）。
  2. use case：期待 input = 按鈕彈跳 5 ms 後穩定按住 100 ms；output = 一個 `btn_press` 脈衝，`btn_level` 在穩定 20 ms 後變 1。由 `game_core` 用 `for generate` 產生 3 個。

#### 4.2 `lockout_timer`（RTL）
- **inputs**：`tick_ms`、`lock_trig`、`lock_ms[15:0]`
- **outputs**：`locked`
- **parameters**：無（長度由 `LOCK_MS` 暫存器設定）
- **method**
  1. 演算法：`lock_trig` 時載入 `remaining = lock_ms`；每個 `tick_ms` 減 1；`locked = (remaining ≠ 0)`。
  2. use case：期待 input = `lock_ms = 500`、觸發一次；output = `locked` 維持 500 ms 後回 0。由驅動 `ioctl(SZ_IOC_LOCK)` 或橋接程式收到 `LOCK 500` 時寫 CTRL[9] 觸發。

#### 4.3 `event_fifo`（RTL）
- **inputs**：`wr_en`、`din[31:0]`、`rd_en`、`rst`
- **outputs**：`dout[31:0]`（first-word-fall-through）、`empty`、`full`、`count[4:0]`
- **parameters**：`G_WIDTH = 32`、`G_DEPTH_LOG2 = 4`（16 筆）
- **method**
  1. 演算法：環形陣列 + 讀/寫指標；`do_wr = wr_en AND NOT full`、`do_rd = rd_en AND NOT empty`；同時讀寫時 `count` 不變。
  2. use case：期待 input = 連續寫入 3 筆再讀 1 筆；output = `count = 2`，`dout` 為第 2 筆。由 `game_core` 寫入，`S00_AXI`（讀 EVENT）或 DMA glue 讀出。

#### 4.4 `game_core`（RTL 頂層）
- **inputs**：`btn_in[2:0]`、`enable`、`lock_trig`、`lock_ms`、`fifo_clr`、`led_ctrl[8:0]`、`ev_rd_en`
- **outputs**：`led_out[7:0]`、`ev_dout`、`ev_empty`、`ev_full`、`ev_count`、`ev_push`、`overflow`、`btn_level`、`locked`、`ts_ms[27:0]`
- **parameters**：`G_CLK_FREQ_HZ = 50_000_000`、`G_DEBOUNCE_CYCLES`
- **method**
  1. 演算法：3 個消抖 → 每 50,000 clock 產生 `tick_ms` 並讓 `ms_cnt + 1` → 優先權編碼取得列號 → `push = enable AND NOT locked AND 有按鍵` → 事件字寫進 FIFO；FIFO 滿時設定溢位旗標；LED 預設顯示 `{locked, enable, 000, level}`，`led_ctrl[8] = 1` 時改成軟體值。
  2. use case：期待 input = `enable = 1`，按 BTNR；output = FIFO 多一筆 `0xA0000000 | ms`，`ev_push` 脈衝一次，LED2 亮。

#### 4.5 `shotzombie_v1_0_S00_AXI`（AXI4-Lite 從端）
- **inputs**：AXI4-Lite 五個通道（AW/W/B/AR/R）；狀態訊號（`ev_dout`、`btn_level`、`locked`、`ts_ms`、`dma_wr_idx`、`irq_set`…）
- **outputs**：控制訊號（`enable`、`irq_en`、`dma_en`、`fifo_clr`、`lock_trig`、`dma_rst`、`lock_ms`、`dma_addr`、`dma_mask`、`led_ctrl`、`ev_pop`）、`irq`
- **parameters**：`C_S_AXI_DATA_WIDTH = 32`、`C_S_AXI_ADDR_WIDTH = 6`（12 個暫存器）
- **method**
  1. 演算法：寫入時 AW 與 W 同時到才接收（一次一筆），依 `WSTRB` 寫入對應 byte；CTRL 的 bit 8~10 只產生 1 clock 觸發脈衝；讀 EVENT 且 FIFO 不空且不在 DMA 模式時送出 `ev_pop`；`irq_pending` 由 `irq_set` 設定、寫 IRQ_STAT 清除（同時發生時新事件優先）。
  2. use case：期待 input = 寫 `CTRL = 0x103`（ENABLE+IRQ_EN+FIFO_CLR）→ 按 BTNC → 讀 EVENT；output = 讀到 `0x9xxxxxxx`（列 1），再讀一次得到 0；`irq` 在按下後拉高。由 Linux 驅動、`zombie_bridge_devmem.py`、bare-metal 程式呼叫。

#### 4.6 `shotzombie_v1_0_M00_AXI`（AXI4 主端）
- **inputs**：`start`、`wr_addr[31:0]`、`wr_data[31:0]`；AXI `AWREADY`、`WREADY`、`BVALID`、`BRESP`
- **outputs**：`busy`、`done`、`error`；AXI `AWADDR`、`AWVALID`、`WDATA`、`WVALID`、`WLAST`、`BREADY`…
- **parameters**：`C_M_AXI_ADDR_WIDTH = 32`、`C_M_AXI_DATA_WIDTH = 32`；固定 `AWLEN = 0`（單拍）、`AWSIZE = 4 bytes`、`AWBURST = INCR`、`AWCACHE = 0011`
- **method**
  1. 演算法：FSM `IDLE → ADDR_DATA → RESP → IDLE`（見 FSM (a)）；AW 與 W 各自握手，兩者都完成才等 B 回應；`error = BRESP[1]`（SLVERR/DECERR）。讀取通道接死不用。
  2. use case：期待 input = `start` 脈衝、`wr_addr = 0x1000_0004`、`wr_data = 0x9000_0123`；output = DDR 位址 0x1000_0004 被寫入該值，`done` 脈衝一次。由 `shotzombie_v1_0` 的 DMA glue 在 `DMA_EN = 1` 且 FIFO 不空時呼叫。

#### 4.7 `shotzombie_v1_0`（IP 頂層 + DMA glue）
- **inputs**：`btn[2:0]`、`S00_AXI`、`M00_AXI` 的回應訊號
- **outputs**：`led[7:0]`、`irq`、`M00_AXI` 的請求訊號
- **parameters**：`G_CLK_FREQ_HZ`、`G_DEBOUNCE_CYCLES`、AXI 位址 / 資料寬度
- **method**
  1. 演算法：`m_start = DMA_EN AND NOT empty AND NOT inflight AND NOT busy`，同一個 clock 從 FIFO 彈出；寫入位址 `DMA_ADDR + 4 × (wr_idx AND DMA_MASK)`；完成後 `wr_idx + 1`；`irq_set = (ev_push AND NOT DMA_EN) OR m_done`。
  2. use case：期待 input = `DMA_MASK = 3`（4 筆 ring），連按 5 次；output = `DMA_WR_IDX = 5`，第 5 筆繞回 ring[0]。由 Vivado Block Design 實例化成 `shotzombie_0`。

#### 4.8 Linux 驅動 `/dev/shotzombie`（`shotzombie.c` + `shotzombie_uapi.h`）
- **inputs**：裝置樹節點（`reg = 0x43c00000`、`interrupts = <0 29 4>`）、ioctl 參數
- **outputs**：`read()` 回傳 `struct shotzombie_event { lane; timestamp_ms; }` 陣列
- **parameters**：模組參數 `use_dma`（預設 1）、`RING_ENTRIES = 256`、`QUEUE_ENTRIES = 64`
- **method**
  1. 演算法：
     - `probe`：映射暫存器、確認 VERSION、清 FIFO，再配置 DMA coherent 環形緩衝區並寫入 `DMA_ADDR` / `DMA_MASK`，最後註冊中斷與 misc device。
     - 中斷：讀 IRQ_STAT、寫 1 清除。DMA 模式讀 `DMA_WR_IDX`，把 `rd_idx..hw_idx` 的 ring 內容放進 kfifo；FIFO 模式則一直讀 EVENT 到空為止。最後喚醒等待中的 read。
     - `read` 會阻塞，或在 `O_NONBLOCK` 時回 `-EAGAIN`；`poll` 在有事件時回 POLLIN。
     - ioctl：`SZ_IOC_START`、`SZ_IOC_STOP`、`SZ_IOC_LOCK(ms)`、`SZ_IOC_SET_LED(v)`、`SZ_IOC_GET_STATUS`。
  2. use case：期待 input = `ioctl(fd, SZ_IOC_START)` 後按 BTNL；output = `read()` 回傳 `{lane=0, timestamp_ms=…}`，`dmesg` 開機時印出 `ShotZombie ready ... mode AXI-master DMA`。由 `zombie_bridge` 呼叫。

#### 4.9 板端橋接程式 `zombie_bridge`（C） / `zombie_bridge_devmem.py`（Python）
- **inputs**：`/dev/shotzombie` 事件（或 `/dev/mem` 直接讀 EVENT 暫存器）；PC 送來的指令行
- **outputs**：送給 PC 的 `HELLO`、`BTN <lane> <ms>`、`PONG`
- **parameters**：`-p <port>`（預設 5555）、`-s`（改用 stdin/stdout = UART）；devmem 版本有 `--test <秒>`
- **method**
  1. 演算法：`poll()` 同時等待「裝置有事件 / 有新 TCP 連線 / PC 有指令」→ 事件轉成 `BTN` 文字行送出；指令行用 `sscanf` 解析後呼叫 ioctl（devmem 版改成直接寫暫存器）。PC 斷線時自動 STOP。
  2. use case：期待 input = PC 送 `LOCK 500`；output = 硬體鎖 500 ms、LED7 亮。期待 input = 按 BTNR；output = PC 收到 `BTN 2 <ms>`。由開機後手動或 `start_bridge.py` 啟動。

#### 4.10 PC 遊戲 `ZombieGame`（`python/shotzombie.py`）
- **inputs**：`start(now)`、`shoot(lane, now)`、`update(now)`
- **outputs**：`shoot()` 回傳 `'kill'`、`'miss'`、`'locked'` 或 `'ignored'`；屬性 `kills`、`misses`、`state`、`target_lane`、`time_left()`
- **parameters**：`rows = 6`、`duration = 30.0`、`lock_time = 0.5`、`rng`（可固定亂數種子測試）
- **method**
  1. 演算法：`zombies[0]` 是最下面那隻；按對就 pop 並在最上面補一隻隨機列的殭屍；按錯就 `misses + 1`、`lock_until = now + 0.5`；`update()` 檢查時間到了沒有，到了就轉到 `over`。
  2. use case：期待 input = `start(100.0)` 後 `shoot(錯的列, 101.0)` 再 `shoot(對的列, 101.3)`；output = `'miss'` 然後 `'locked'`；到 `101.51` 時再打才是 `'kill'`。由 `run()` 的主迴圈在收到鍵盤或板子事件時呼叫，`test_shotzombie.py` 也直接呼叫。

#### 4.11 PC 連線 `BoardLink` / `TcpLink` / `SerialLink`
- **inputs**：板子送來的文字行
- **outputs**：`events` queue（列號 0..2）、`connected`、`hello`；`send(cmd)` 送出指令
- **parameters**：`--tcp HOST:PORT` 或 `--serial COMx --baud 115200`
- **method**
  1. 演算法：背景執行緒連線（斷線每 1 秒重試）→ 連上就送 `START`、`LEDAUTO` → 逐行解析，`BTN` 的列號合法（0..2）才放進 queue。
  2. use case：期待 input = `"BTN 2 100\r\nGARBAGE\nBTN 0 150\nBTN 7 1\n"`；output = queue 依序為 `[2, 0]`（無效列 7 被丟掉）。由 `run()` 建立，測試在 `test_shotzombie.Protocol`。

---

## 四、Verification 測試報告（期待 vs. 量測）

### V1：RTL + AXI 模擬（xsim 2018.3，`tb_shotzombie.vhd`）
測試平台裡有一個 AXI4-Lite BFM（扮演 Linux 驅動）和一個 AXI4 記憶體模型（扮演 DDR / HP0）。為了縮短模擬時間，1 ms 縮成 100 個 clock，消抖縮成 10 個 clock。

| # | 測試項目 | 期待 | 量測 | 結果 |
|---|---|---|---|---|
| 1 | VERSION 暫存器 | `0x5A0B0100` | `0x5A0B0100` | ✅ |
| 2 | SCRATCH 讀回 | `0xDEADBEEF` | `0xDEADBEEF` | ✅ |
| 3 | 未致能時按鈕 | FIFO 仍為空 | STATUS[4] = 1 | ✅ |
| 4 | 致能後 LED6 | 亮 | 1 | ✅ |
| 5 | FIFO 模式按下按鈕 | IRQ 拉高 | IRQ = 1 | ✅ |
| 6 | FIFO 筆數 | 1 | 1 | ✅ |
| 7 | 讀 EVENT | valid = 1、列 = 1 | 列 1 | ✅ |
| 8 | 再讀 EVENT | 0（空） | `0x00000000` | ✅ |
| 9 | 寫 1 清除 IRQ | IRQ = 0 | 0 | ✅ |
| 10 | 送出 LOCK 指令 | STATUS[3] = 1 | 1 | ✅ |
| 11 | LED7 顯示鎖定 | 亮 | 1 | ✅ |
| 12 | 鎖定中按鈕 | 不產生事件 | FIFO 空 | ✅ |
| 13 | LOCK_MS（3 ms）後 | 解鎖 | STATUS[3] = 0 | ✅ |
| 14 | 解鎖後按 BTNR | 事件列 = 2 | 列 2 | ✅ |
| 15 | DMA 模式連按 5 次 | DMA_WR_IDX = 5 | 5 | ✅ |
| 16 | 記憶體模型收到寫入 | 5 次 | 5 次 | ✅ |
| 17~20 | 4 筆 ring 繞回 | ring = [列1, 列1, 列2, 列0] | 相同 | ✅ |
| 21 | DMA 完成中斷 | IRQ = 1 | 1 | ✅ |
| 22 | DMA 模式讀 EVENT | 不彈出（讀到 0） | 0 | ✅ |
| 23 | 時間戳 | 遞增 | ring[3] > ring[1] | ✅ |
| 24 | LED 軟體覆寫 | LED = `0xA5` | `0xA5` | ✅ |

**結果：24 / 24 通過（`==== ALL TESTS PASSED ====`，見 `shotzombie/hw/sim/xsim.log`）**

### V2：Python 單元測試（`python -m unittest test_shotzombie -v`）

| 測試 | 期待 | 量測 |
|---|---|---|
| `test_initial_state` | 6 隻殭屍、列號 0..2、剩 30 秒 | ✅ ok |
| `test_correct_lane_kills_bottom_zombie` | kill、第二隻往下補、總數仍 6 | ✅ ok |
| `test_wrong_lane_locks_for_half_second` | miss，之後 0.49 s 內 locked，0.51 s 時 kill | ✅ ok |
| `test_game_ends_after_30_seconds` | 129.9 s 未結束，130.0 s 結束，之後 ignored | ✅ ok |
| `test_shot_after_deadline_does_not_count` | 時間到之後的射擊不算分 | ✅ ok |
| `test_tcp_link` | 收到 `[2, 0]`（丟掉無效列）、hello = True、板子收到 START 與 LOCK 500 | ✅ ok |

**結果：`Ran 6 tests ... OK`（6 / 6 通過）**

### V3：實作結果（Vivado 2018.3，xc7z020clg484-1，整個 Block Design）

| 項目 | 期待 | 量測 |
|---|---|---|
| 時序 WNS（setup） | ≥ 0 ns @ 50 MHz | **+12.956 ns** |
| 時序 WHS（hold） | ≥ 0 ns | **+0.037 ns** |
| 失敗路徑 | 0 | 0 / 8738 |
| Slice LUTs | < 10 % | 2215 / 53200（**4.16 %**） |
| Slice Registers | < 10 % | 2735 / 106400（**2.57 %**） |
| LUT as Memory | — | 298 |
| BRAM / DSP | 0 | 0 / 0 |
| Bonded IOB | 11（3 按鈕 + 8 LED） | 11 |

### V4、V5：實機測試（EGO-XZ7）

| # | 測試項目 | 期待 | 量測 |
|---|---|---|---|
| 1 | `zombie_bridge_devmem.py --test`：VERSION | `0x5A0B0100 OK` | （Demo 時填寫） |
| 2 | SCRATCH 寫 `0x12345678` 讀回 | OK | （Demo 時填寫） |
| 3 | TIME_MS 1 秒的增加量 | 約 1000 | （Demo 時填寫） |
| 4 | LED 跑馬燈 | LD0→LD7 依序亮 | （Demo 時填寫） |
| 5 | 按三顆按鈕 | 印出 `press BTNL/BTNC/BTNR t=… ms` | （Demo 時填寫） |
| 6 | `start_bridge.py` | `bridge OK - board buttons ready` | （Demo 時填寫） |
| 7 | 按對的列 | 畫面殭屍爆開、擊殺 +1 | （Demo 時填寫） |
| 8 | 按錯的列 | 殭屍跳起、畫面紅框、LD7 亮 0.5 秒，期間按鈕無效 | （Demo 時填寫） |
| 9 | 30 秒結束 | 結果畫面；LED 顯示消滅數的二進位 | （Demo 時填寫） |
| 10 | 關閉遊戲視窗 | 橋接程式停止，console 回到 `#` | （Demo 時填寫） |

---

## 附錄：檔案位置與建置方式

| 層 | 檔案 |
|---|---|
| RTL | [`btn_debounce.vhd`](shotzombie/hw/hdl/btn_debounce.vhd)、[`lockout_timer.vhd`](shotzombie/hw/hdl/lockout_timer.vhd)、[`event_fifo.vhd`](shotzombie/hw/hdl/event_fifo.vhd)、[`game_core.vhd`](shotzombie/hw/hdl/game_core.vhd) |
| AXI 從端 | [`shotzombie_v1_0_S00_AXI.vhd`](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd) |
| AXI 主端 | [`shotzombie_v1_0_M00_AXI.vhd`](shotzombie/hw/hdl/shotzombie_v1_0_M00_AXI.vhd) |
| IP 頂層 | [`shotzombie_v1_0.vhd`](shotzombie/hw/hdl/shotzombie_v1_0.vhd) |
| 測試平台 | [`tb_shotzombie.vhd`](shotzombie/hw/sim/tb_shotzombie.vhd) |
| 腳位 | [`shotzombie.xdc`](shotzombie/hw/constraints/shotzombie.xdc) |
| Vivado 腳本（Block Design） | [`build_hw.tcl`](shotzombie/hw/scripts/build_hw.tcl)、[`package_ip.tcl`](shotzombie/hw/scripts/package_ip.tcl)、[`ps7_config.tcl`](shotzombie/hw/scripts/ps7_config.tcl) |
| Linux 驅動 | [`shotzombie.c`](shotzombie/sw/linux/driver/shotzombie.c)、[`shotzombie_uapi.h`](shotzombie/sw/linux/driver/shotzombie_uapi.h)、[`system-user.dtsi`](shotzombie/sw/linux/driver/system-user.dtsi) |
| 板端橋接 | [`zombie_bridge.c`](shotzombie/sw/linux/app/zombie_bridge.c)、[`zombie_bridge_devmem.py`](shotzombie/sw/linux/app/zombie_bridge_devmem.py) |
| Bare-metal 測試 | [`zombie_bridge_bm.c`](shotzombie/sw/baremetal/src/zombie_bridge_bm.c) |
| PC 遊戲 | [`shotzombie.py`](python/shotzombie.py)、[`test_shotzombie.py`](python/test_shotzombie.py) |
| 一鍵啟動 | [`start_shotzombie.bat`](start_shotzombie.bat) |
| 詳解 PDF | [`docs/ShotZombie_詳解.pdf`](docs/ShotZombie_詳解.pdf) |

建置與執行的詳細步驟見 [`shotzombie/README.md`](shotzombie/README.md)。簡要流程：

1. RTL 模擬：`shotzombie\hw\sim\run_sim.bat` → `ALL TESTS PASSED`
2. IP 封裝 + bitstream：`shotzombie\hw\scripts\build_all.bat`
3. （選用）PetaLinux：`./sw/linux/petalinux_build.sh hw/out/shotzombie.hdf`
4. Demo：板子開機並登入 root 後關掉 PuTTY → 執行 `start_shotzombie.bat`
5. 不接板子：`python python/shotzombie.py`（A/S/D 或 ←↓→）

舊題目（音樂節奏遊戲）的文件保留在 [`README_rhythm_game.md`](README_rhythm_game.md)。
