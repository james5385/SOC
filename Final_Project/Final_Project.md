# ShotZombie 打殭屍

用 FPGA 板子上的三顆按鈕打殭屍，遊戲畫面顯示在電腦上。

- **板子**：EGO-XZ7（Zynq-7020），上面跑 Linux
- **FPGA 電路（VHDL）**：偵測按鈕、記錄按下的時間
- **電腦（Python）**：顯示遊戲畫面、判斷有沒有打中、計分

#### 組員與分工

| 學號 | 姓名 | 分工 |
|---|---|---|
| F115112117 | 林子翔 | RTL、AXI、PL端 |
| F115112123 | 林于翔 | Python、Pygame |

#### 目錄

1. [怎麼玩](#1-怎麼玩)
2. [怎麼執行](#2-怎麼執行)
3. [規格 Specifications](#3-規格-specifications)
4. [設計 Design](#4-設計-design)
5. [系統分析 Breakdown](#5-系統分析-breakdown)
6. [每個程式在做什麼 APIs](#6-每個程式在做什麼-apis)
7. [測試結果 Verification](#7-測試結果-verification)
8. [檔案在哪裡](#8-檔案在哪裡)

---

## 1. 怎麼玩

1. 殭屍排成左、中、右三列，**只能打最下面那一隻**。
2. 牠在哪一列，就按哪一顆按鈕：

   | 按鈕 | 打哪一列 |
   |---|---|
   | BTNL | 左 |
   | BTNC | 中 |
   | BTNR | 右 |

3. **打中**：殭屍消失，上面的往下補。
4. **按錯**：殭屍跳起來，按鈕鎖住 0.5 秒。
5. 一局 **30 秒**，看你能打幾隻。

只能用板子上的按鈕打，電腦鍵盤不能打（鍵盤只有 Esc，用來關閉遊戲）。

---

## 2. 怎麼執行

### 需要準備

- EGO-XZ7 板子，和裝好 Debian Linux 的 SD 卡
- 兩條 USB 線：一條接 JTAG（燒錄用），一條接 UART（傳資料用）
- Windows 電腦，裝好 Xilinx SDK 2018.3 和 Python 3.12
- Python 套件：

```powershell
pip install -r python/requirements.txt
```

### 步驟

1. 接好線，板子用 SD 卡開機。
2. 用 PuTTY 連上板子（速率 115200），以 root 登入，看到 `#` 之後**把 PuTTY 關掉**。
3. 在專案資料夾執行下面的指令，`COM5` 換成你的 COM port：

```powershell
.\start_shotzombie.bat COM5
```

這個檔案（[`start_shotzombie.bat`](start_shotzombie.bat)）會自動做三件事：

1. 把電路燒進 FPGA
2. 啟動板子上的橋接程式
3. 打開遊戲

看到標題畫面後，按板子上任一顆按鈕就開始。板子斷電後電路會消失，所以每次重開機都要再執行一次。

---

## 3. 規格 Specifications

### 功能

| 編號 | 功能 |
|---|---|
| F1 | 三顆按鈕分別打左、中、右三列 |
| F2 | 按一下只算一次，不會因為按鈕彈跳而重複計算 |
| F3 | 每次按下都記錄時間（毫秒） |
| F4 | 按錯時鎖住按鈕 0.5 秒，電腦和 FPGA 會一起鎖 |
| F5 | 電腦顯示畫面、播放音效、計分、倒數 30 秒 |
| F6 | 遊戲結束後，板子的 LED 用二進位顯示打了幾隻 |

### 效能

| 項目 | 數值 |
|---|---|
| FPGA 時脈 | 50 MHz |
| 按鈕消抖時間 | 20 ms |
| 時間精度 | 1 ms |
| FPGA 最多暫存幾次按鈕 | 16 次 |
| 遊戲畫面 | 每秒 60 張 |
| 按下到畫面反應 | 50 ms 以內（估算值，未實測） |

### 介面

| 從哪裡到哪裡 | 用什麼傳 |
|---|---|
| 按鈕、LED ↔ FPGA 電路 | 板子上的腳位 |
| FPGA 電路 ↔ Linux | AXI4-Lite，位址 `0x43C00000` |
| 板子 ↔ 電腦 | USB-UART，115200 |

**LED 代表什麼**

| LED | 意思 |
|---|---|
| LD0 ~ LD2 | 左、中、右按鈕正在被按 |
| LD6 | 遊戲連線中，按鈕可以用 |
| LD7 | 按錯了，按鈕鎖住中 |
| LD0 ~ LD7（遊戲結束後） | 用二進位顯示打了幾隻 |

### 限制

- 一定要接板子才能玩，只支援一個人。
- 三顆按鈕如果在同一瞬間按下，只算一顆，順序是左、中、右。
- 遊戲畫面在電腦上，板子沒有接螢幕。
- 我們也寫了「中斷」和「DMA」兩種傳資料的方式，但目前 SD 卡的 Linux 不能編譯我們的驅動程式，所以**這兩個只在模擬中測過，Demo 沒有用到**。

---

## 4. 設計 Design

### 4.1 架構

```mermaid
flowchart TD
    BTN["按鈕"] --> DB
    subgraph FPGA["FPGA 電路"]
        DB["消抖<br/>btn_debounce"] --> CORE["檢查有沒有鎖住<br/>加上列號和時間<br/>game_core"]
        LOCK["鎖定計時<br/>lockout_timer"] --> CORE
        CORE --> FIFO["排隊暫存<br/>event_fifo"]
        FIFO --> AXI["暫存器<br/>S00_AXI"]
        AXI --> LOCK
    end
    subgraph LINUX["板子上的 Linux"]
        BR["橋接程式<br/>zombie_bridge_devmem.py"]
    end
    subgraph PC["電腦"]
        GAME["遊戲<br/>shotzombie.py"]
    end
    AXI <-->|"AXI4-Lite"| BR
    BR <-->|"USB-UART"| GAME
    CORE --> LED["LED"]
    GAME --> SCREEN["遊戲畫面"]
```

### 4.2 按一下按鈕會發生什麼事

以按下中間的 BTNC 為例：

1. **消抖**：等訊號穩定 20 ms，確定是真的按下。
2. **打包**：FPGA 把「中間列」和「現在時間」包成一筆 32 bit 的資料。
3. **排隊**：資料放進 FIFO，等 Linux 來拿。
4. **讀取**：橋接程式透過 AXI4-Lite 把資料讀走。
5. **傳送**：橋接程式送出一行文字 `BTN 1 123456` 給電腦（1 是中間列，123456 是毫秒）。
6. **判斷**：遊戲看最下面的殭屍是不是在中間。
   - 是：殭屍消失，加一分。
   - 不是：電腦送 `LOCK 500` 回板子，FPGA 把按鈕鎖住 500 ms，LD7 亮。

**一筆資料的內容**

| 位元 | 31 | 30 | 29 ~ 28 | 27 ~ 0 |
|---|---|---|---|---|
| 意思 | 1 = 有資料 | 沒用到 | 哪一列（0 左、1 中、2 右） | 按下的時間（毫秒） |

### 4.3 狀態機 FSM

**遊戲**

```mermaid
stateDiagram-v2
    state "標題畫面" as T
    state "遊戲中（打中加分，按錯鎖 0.5 秒）" as P
    state "結果畫面" as O
    [*] --> T
    T --> P: 按任一按鈕
    P --> O: 30 秒到
    O --> P: 等 1.5 秒後按任一按鈕
```

**按鈕消抖**

```mermaid
stateDiagram-v2
    state "穩定" as S
    state "計時中" as C
    [*] --> S
    S --> C: 按鈕訊號改變
    C --> S: 不到 20 ms 又變回去，當作雜訊
    C --> S: 維持滿 20 ms，確認改變
```

**按錯鎖定**

```mermaid
stateDiagram-v2
    state "可以按" as U
    state "鎖住" as L
    [*] --> U
    U --> L: 收到鎖定命令
    L --> U: 時間到
```

### 4.4 流程圖

```mermaid
flowchart TD
    A["板子開機"] --> B["把電路燒進 FPGA"]
    B --> C["啟動橋接程式"]
    C --> D["打開遊戲"]
    D --> E["按任一按鈕開始"]
    E --> F{"30 秒到了嗎？"}
    F -->|"還沒"| G["等玩家按按鈕"]
    G --> H{"按對了嗎？"}
    H -->|"對"| I["殭屍消失，加一分"]
    H -->|"錯"| J["按鈕鎖 0.5 秒"]
    I --> F
    J --> F
    F -->|"到了"| K["畫面和 LED 顯示結果"]
    K --> L{"再玩一次？"}
    L -->|"按任一按鈕"| E2["重新開始"]
    E2 --> F
    L -->|"關閉視窗"| M["結束"]
```

---

## 5. 系統分析 Breakdown

### 5.1 系統拆解

設計完成後，把整個系統由上往下拆成三個子系統，每個子系統再拆成幾個部分：

```mermaid
flowchart TD
    S["ShotZombie 系統"] --> A["FPGA 電路"]
    S --> B["板子上的 Linux"]
    S --> C["電腦"]
    A --> A1["按鈕消抖<br/>btn_debounce"]
    A --> A2["鎖按鈕<br/>lockout_timer"]
    A --> A3["暫存資料<br/>event_fifo"]
    A --> A4["打包按鈕資料、控制 LED<br/>game_core"]
    A --> A5["和 Linux 溝通<br/>S00_AXI"]
    B --> B1["轉送按鈕資料和命令<br/>zombie_bridge_devmem.py"]
    C --> C1["連線<br/>SerialLink"]
    C --> C2["遊戲規則<br/>ZombieGame"]
    C --> C3["畫面和音效<br/>run()"]
```

最下層共有 9 個部分，每個部分在第 6 節都有對應的 API 說明。點程式名稱可以直接看原始碼：

| 子系統 | 數量 | 對應第 6 節的 API |
|---|---|---|
| FPGA 電路 | 5 | [`btn_debounce`](shotzombie/hw/hdl/btn_debounce.vhd#L10)、[`lockout_timer`](shotzombie/hw/hdl/lockout_timer.vhd#L10)、[`event_fifo`](shotzombie/hw/hdl/event_fifo.vhd#L9)、[`game_core`](shotzombie/hw/hdl/game_core.vhd#L22)、[`S00_AXI`](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L26) |
| 板子上的 Linux | 1 | [`zombie_bridge_devmem.py`](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L95) |
| 電腦 | 3 | [`SerialLink`](python/shotzombie.py#L184)、[`ZombieGame`](python/shotzombie.py#L33)、[`run()`](python/shotzombie.py#L232) |
| **合計** | **9** | |

### 5.2 每個子系統負責什麼

| 子系統 | 負責什麼 | 收到什麼 | 交出什麼 |
|---|---|---|---|
| FPGA 電路 | 讀按鈕、記錄時間、鎖按鈕、控制 LED | 按鈕訊號、Linux 寫入的命令 | 按鈕資料、LED 顯示 |
| 板子上的 Linux | 在 FPGA 和電腦之間轉送資料 | FPGA 的按鈕資料、電腦的命令 | 給電腦的文字、給 FPGA 的命令 |
| 電腦 | 判斷有沒有打中、計分、倒數、顯示畫面 | 板子送來的文字 | 遊戲畫面、音效、給板子的命令 |

### 5.3 每個功能由誰完成

功能編號見第 3 節。

| 功能 | FPGA 電路 | 板子上的 Linux | 電腦 |
|---|---|---|---|
| F1 三顆按鈕打三列 | 分辨是哪一顆按鈕 | 傳給電腦 | 判斷有沒有打中 |
| F2 按一下只算一次 | 消抖 | — | — |
| F3 記錄按下的時間 | 加上毫秒時間 | 傳給電腦 | — |
| F4 按錯鎖 0.5 秒 | 鎖住按鈕 | 把鎖定命令寫進 FPGA | 判斷按錯、送出鎖定命令，遊戲也一起鎖 |
| F5 畫面、音效、計分、倒數 | — | — | 全部在電腦完成 |
| F6 LED 顯示打了幾隻 | 點亮 LED | 把分數寫進 FPGA | 送出分數 |

### 5.4 各部分之間怎麼溝通

這 9 個部分透過四種介面互相溝通：

| 介面 | 誰提供 | 誰使用 | 例子 |
|---|---|---|---|
| VHDL 模組的輸入/輸出 | `btn_debounce`、`lockout_timer`、`event_fifo`、`game_core` | `game_core`、`S00_AXI` | 按鈕「剛按下」的通知 |
| AXI 暫存器 | `S00_AXI` | `zombie_bridge_devmem.py` | 讀 `0x43C00008` 拿一筆按鈕資料 |
| UART 文字命令 | `zombie_bridge_devmem.py` | `SerialLink` | `BTN 1 123456`、`LOCK 500` |
| Python 類別 | `ZombieGame`、`SerialLink` | `run()` | 傳入按了哪一列，得到 `kill` 或 `miss` |

其中 AXI 暫存器和 UART 文字命令負責連接三個子系統：

```mermaid
flowchart LR
    F["FPGA 電路<br/>VHDL"] <-->|"AXI 暫存器"| L["橋接程式<br/>Linux"]
    L <-->|"UART 文字命令"| P["電腦遊戲<br/>Python"]
```

橋接程式負責翻譯，把其中一種介面轉成另一種。

**電腦 → FPGA**

| 電腦送的文字 | 橋接程式操作的暫存器 | FPGA 的反應 |
|---|---|---|
| `START` / `STOP` | `CTRL`（+0x00） | 開啟 / 關閉按鈕 |
| `LOCK 500` | `LOCK_MS`（+0x10）填 500，再用 `CTRL` 觸發 | `lockout_timer` 開始倒數 |
| `LED 12` | `LED`（+0x20） | LED 顯示 12 的二進位 |

**FPGA → 電腦**

| FPGA 的資料 | 橋接程式操作的暫存器 | 電腦收到的文字 |
|---|---|---|
| 一筆按鈕資料（列號和時間） | 讀 `EVENT`（+0x08） | `BTN <列> <毫秒>` |

---

## 6. 每個程式在做什麼 APIs

以下 9 個 API 和第 5 節拆出的 9 個部分一一對應，它們之間怎麼溝通見 5.4 節。每張表的「程式位置」可以點進去看原始碼。

### 6.1 FPGA 電路

用 VHDL 撰寫，共 5 個。

**`btn_debounce`：按鈕消抖**

| 項目 | 內容 |
|---|---|
| 輸入 | 按鈕的原始訊號 |
| 輸出 | 按鈕有沒有被按住、「剛按下」的一次通知 |
| 設定 | 消抖時間 20 ms |
| 做法 | 訊號要連續穩定 20 ms 才算數，按下的瞬間只通知一次 |
| 例子 | 按住 1 秒，也只會通知一次 |
| 程式位置 | [輸入和輸出](shotzombie/hw/hdl/btn_debounce.vhd#L10-L22)、[計時 20 ms](shotzombie/hw/hdl/btn_debounce.vhd#L47-L54)、[只通知一次](shotzombie/hw/hdl/btn_debounce.vhd#L60) |

**`lockout_timer`：鎖按鈕**

| 項目 | 內容 |
|---|---|
| 輸入 | 鎖定命令、要鎖幾毫秒 |
| 輸出 | 現在有沒有鎖住 |
| 設定 | 預設 500 ms |
| 做法 | 收到命令後開始倒數，每 1 ms 減 1，減到 0 就解鎖 |
| 例子 | 收到 500，按鈕鎖 0.5 秒 |
| 程式位置 | [輸入和輸出](shotzombie/hw/hdl/lockout_timer.vhd#L10-L19)、[倒數](shotzombie/hw/hdl/lockout_timer.vhd#L29-L32)、[有沒有鎖住](shotzombie/hw/hdl/lockout_timer.vhd#L37) |

**`event_fifo`：暫存資料**

| 項目 | 內容 |
|---|---|
| 輸入 | 一筆按鈕資料 |
| 輸出 | 最早放進來的那一筆 |
| 設定 | 最多放 16 筆 |
| 做法 | 先進先出，滿了就不再收新的 |
| 例子 | 依序按左、中、右，讀出來也是左、中、右 |
| 程式位置 | [輸入和輸出](shotzombie/hw/hdl/event_fifo.vhd#L9-L25)、[滿了就不收](shotzombie/hw/hdl/event_fifo.vhd#L37-L40)、[放入和取出](shotzombie/hw/hdl/event_fifo.vhd#L50-L61) |

**`game_core`：打包按鈕資料、控制 LED**

| 項目 | 內容 |
|---|---|
| 輸入 | 三顆按鈕、Linux 給的控制訊號 |
| 輸出 | 按鈕資料、8 顆 LED |
| 設定 | 時脈 50 MHz |
| 做法 | 把上面三個模組組合起來。按鈕可用而且沒鎖住時，把列號和時間包成一筆資料放進 FIFO；同時控制 8 顆 LED 顯示按鈕、連線、鎖定狀態或分數 |
| 例子 | 按 BTNR，FIFO 就多一筆「右列 + 時間」 |
| 程式位置 | [輸入和輸出](shotzombie/hw/hdl/game_core.vhd#L22-L52)、[毫秒計時](shotzombie/hw/hdl/game_core.vhd#L79-L97)、[打包資料](shotzombie/hw/hdl/game_core.vhd#L106-L110)、[控制 LED](shotzombie/hw/hdl/game_core.vhd#L137-L138) |

**`S00_AXI`：和 Linux 溝通**

| 項目 | 內容 |
|---|---|
| 輸入 | Linux 的讀寫要求 |
| 輸出 | 按鈕資料、狀態、控制訊號 |
| 設定 | 12 個暫存器，起始位址 `0x43C00000` |
| 做法 | Linux 讀寫某個位址，就等於讀寫 FPGA 裡對應的暫存器 |
| 例子 | 讀 `0x43C00008` 會拿走一筆按鈕資料，沒資料時讀到 0 |
| 程式位置 | [12 個暫存器的說明](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L4-L20)、[輸入和輸出](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L26-L82)、[寫入暫存器](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L184-L214)、[讀取暫存器](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L255-L293) |

Demo 會用到的暫存器：

| 位址 | 名稱 | 用途 | 程式位置 |
|---|---|---|---|
| +0x00 | CTRL | 開啟按鈕、清空 FIFO、觸發鎖定 | [第 185 行](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L185-L193) |
| +0x08 | EVENT | 讀一筆按鈕資料 | [第 267 行](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L267-L272) |
| +0x10 | LOCK_MS | 要鎖幾毫秒 | [第 198 行](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L198-L200) |
| +0x20 | LED | 控制 LED | [第 207 行](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L207-L209) |
| +0x28 | VERSION | 確認電路有沒有燒對，正確是 `0x5A0B0100` | [第 287 行](shotzombie/hw/hdl/shotzombie_v1_0_S00_AXI.vhd#L287-L288) |

> **不列入 9 個 API**：另外還有 [`M00_AXI`](shotzombie/hw/hdl/shotzombie_v1_0_M00_AXI.vhd#L17)，它可以讓 FPGA 自己把資料寫進記憶體（DMA）。這個只在模擬中測過，Demo 沒有用到。

### 6.2 板子上的 Linux

用 Python 撰寫，共 1 個。

**`zombie_bridge_devmem.py`：轉送按鈕資料和命令**

| 項目 | 內容 |
|---|---|
| 輸入 | FPGA 的按鈕資料、電腦送來的命令 |
| 輸出 | 給電腦的文字、寫進 FPGA 的命令 |
| 設定 | `-s` 開始橋接，`--test` 測試板子 |
| 做法 | 大約每 2 ms 檢查一次，有新的按鈕資料就傳給電腦，有命令就寫進 FPGA |
| 例子 | 按 BTNR，電腦收到 `BTN 2 <毫秒>` |
| 程式位置 | [橋接主程式](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L95-L160)、[命令轉成暫存器](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L104-L127)、[測試板子](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L65-L92)、[設定時脈 50 MHz](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L41-L50) |

板子和電腦之間傳的文字：

| 方向 | 文字 | 意思 | 程式位置 |
|---|---|---|---|
| 板子 → 電腦 | `HELLO SHOTZOMBIE 1` | 橋接程式準備好了 | [第 135 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L135) |
| 板子 → 電腦 | `BTN <列> <毫秒>` | 有人按按鈕 | [第 152 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L152-L155) |
| 板子 → 電腦 | `PONG` | 回覆 `PING` | [第 124 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L124) |
| 電腦 → 板子 | `START` / `STOP` | 開啟 / 關閉按鈕 | [第 109 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L109-L115) |
| 電腦 → 板子 | `LOCK <毫秒>` | 按錯了，鎖住按鈕 | [第 116 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L116-L118) |
| 電腦 → 板子 | `LED <數字>` / `LEDAUTO` | LED 顯示分數 / 恢復平常的顯示 | [第 119 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L119-L122) |
| 電腦 → 板子 | `PING` | 測試有沒有連上 | [第 123 行](shotzombie/sw/linux/app/zombie_bridge_devmem.py#L123-L124) |

### 6.3 電腦

用 Python 撰寫，共 3 個，都在 [`shotzombie.py`](python/shotzombie.py) 裡。

**`SerialLink`：連線**

| 項目 | 內容 |
|---|---|
| 輸入 | 板子送來的文字、遊戲要送出的命令 |
| 輸出 | 按了哪一列、送給板子的文字 |
| 設定 | `--serial COM5` 指定用哪個 COM port |
| 做法 | 在背景一直收資料，斷線會自動重連 |
| 例子 | 收到 `BTN 1 123456`，得到「中間列」 |
| 程式位置 | [整個類別](python/shotzombie.py#L184-L228)、[背景收資料](python/shotzombie.py#L194-L216)、[解析 `BTN`](python/shotzombie.py#L112-L121)、[送出命令](python/shotzombie.py#L218-L224) |

**`ZombieGame`：遊戲規則**

| 項目 | 內容 |
|---|---|
| 輸入 | 按了哪一列、現在時間 |
| 輸出 | `kill` 打中、`miss` 按錯、`locked` 鎖住中、`ignored` 不算 |
| 設定 | `--time 30` 指定一局幾秒 |
| 做法 | 比對按的列和最下面殭屍的列 |
| 例子 | 最下面的殭屍在左邊，按 BTNL 得到 `kill`，按 BTNC 得到 `miss` |
| 程式位置 | [整個類別](python/shotzombie.py#L33-L94)、[判斷打中或按錯](python/shotzombie.py#L79-L94)、[30 秒到](python/shotzombie.py#L73-L77) |

**`run()`：畫面和音效**

| 項目 | 內容 |
|---|---|
| 輸入 | 遊戲狀態 |
| 輸出 | 畫面和音效 |
| 設定 | 每秒 60 張 |
| 做法 | 用 pygame 依遊戲狀態重畫畫面、播放音效 |
| 例子 | 打中時，殭屍從畫面上消失 |
| 程式位置 | [函式開頭](python/shotzombie.py#L232)、[收到按鈕後的處理](python/shotzombie.py#L355-L379)、[每秒 60 張](python/shotzombie.py#L382)、[送出分數給 LED](python/shotzombie.py#L394-L398) |

---

## 7. 測試結果 Verification

### 7.1 FPGA 電路模擬：24 項全部通過

用 Vivado 的模擬器 xsim 測試，測試程式是 [`tb_shotzombie.vhd`](shotzombie/hw/sim/tb_shotzombie.vhd)。

| 測什麼 | 期待 | 結果 |
|---|---|---|
| 讀寫暫存器 | 寫什麼就讀到什麼 | ✅ |
| 還沒開啟時按按鈕 | 沒有反應 | ✅ |
| 按一下中間按鈕 | FIFO 剛好多一筆，列號是 1 | ✅ |
| 資料讀完後再讀 | 讀到 0 | ✅ |
| 鎖定中按按鈕 | 沒有反應，LD7 亮 | ✅ |
| 鎖定時間到 | 按鈕恢復正常 | ✅ |
| 中斷 | 有資料時發出，清除後消失 | ✅ |
| DMA 連續寫 5 筆（空間只有 4 格） | 收到 5 筆，第 5 筆繞回第 1 格 | ✅ |
| 用軟體控制 LED | LED 顯示指定的值 | ✅ |

### 7.2 遊戲程式測試：6 項全部通過

測試程式是 [`test_shotzombie.py`](python/test_shotzombie.py)。

```powershell
python -m unittest discover -s python -p "test_*.py"
```

| 測什麼 | 期待 | 結果 |
|---|---|---|
| 剛開始 | 6 隻殭屍，剩 30 秒 | ✅ |
| 按對 | 加一分，殭屍往下補 | ✅ |
| 按錯 | 鎖 0.5 秒，之後可以再打 | ✅ |
| 30 秒到 | 遊戲結束 | ✅ |
| 時間到之後才按 | 不算分 | ✅ |
| 和板子連線（用模擬的板子） | 收送的文字正確，錯誤的資料會丟掉 | ✅ |

### 7.3 電路實作結果

| 項目 | 期待 | 結果 |
|---|---|---|
| 時序（WNS） | 大於或等於 0 | +12.956 ns，50 MHz 跑得動 |
| 邏輯用量（LUT） | 低於 10% | 4.16% |
| 暫存器用量 | 低於 10% | 2.57% |

### 7.4 實際接板子測試

| 測什麼 | 期待 | 結果 |
|---|---|---|
| 啟動橋接程式 | 出現 `bridge OK - board buttons ready` | （Demo 時填寫） |
| 按三顆按鈕 | 左、中、右都對應正確 | （Demo 時填寫） |
| 打中 | 殭屍消失，擊殺加 1 | （Demo 時填寫） |
| 按錯 | 殭屍跳起來，LD7 亮 0.5 秒 | （Demo 時填寫） |
| 30 秒到 | 畫面顯示結果，LED 用二進位顯示打了幾隻 | （Demo 時填寫） |

---

## 8. 檔案在哪裡

| 內容 | 位置 |
|---|---|
| 一鍵啟動 | [`start_shotzombie.bat`](start_shotzombie.bat) |
| 電腦遊戲 | [`python/shotzombie.py`](python/shotzombie.py) |
| 遊戲測試 | [`python/test_shotzombie.py`](python/test_shotzombie.py) |
| FPGA 電路 | [`shotzombie/hw/hdl/`](shotzombie/hw/hdl) |
| 電路模擬 | [`shotzombie/hw/sim/tb_shotzombie.vhd`](shotzombie/hw/sim/tb_shotzombie.vhd) |
| 腳位設定 | [`shotzombie/hw/constraints/shotzombie.xdc`](shotzombie/hw/constraints/shotzombie.xdc) |
| 板子上的橋接程式 | [`shotzombie/sw/linux/app/zombie_bridge_devmem.py`](shotzombie/sw/linux/app/zombie_bridge_devmem.py) |
| Linux 驅動（Demo 沒用到） | [`shotzombie/sw/linux/driver/`](shotzombie/sw/linux/driver) |
