----------------------------------------------------------------------------------
-- ShotZombie - AXI4-Lite SLAVE wrapper (register file)
--
-- Offset  Name        Access  Description
-- 0x00    CTRL        RW      [0] ENABLE   [1] IRQ_EN   [2] DMA_EN
--                             write-1 pulses: [8] FIFO_CLR [9] LOCK [10] DMA_RST
-- 0x04    STATUS      RO      [2:0] buttons  [3] locked  [4] fifo empty
--                             [5] fifo full  [6] overflow [7] dma busy
--                             [8] dma error  [20:16] fifo count
-- 0x08    EVENT       RO      pop one event from FIFO (FIFO mode only)
--                             [31] valid [29:28] lane [27:0] time(ms); 0 = empty
-- 0x0C    IRQ_STAT    RW1C    [0] event interrupt pending
-- 0x10    LOCK_MS     RW      [15:0] lockout length in ms (reset 500)
-- 0x14    DMA_ADDR    RW      physical base address of the DDR ring buffer
-- 0x18    DMA_MASK    RW      ring entries - 1 (power of two - 1, reset 255)
-- 0x1C    DMA_WR_IDX  RO      number of events written to DDR by the master
-- 0x20    LED         RW      [7:0] value  [8] software override
-- 0x24    TIME_MS     RO      [27:0] free running ms counter
-- 0x28    VERSION     RO      0x5A0B0100
-- 0x2C    SCRATCH     RW      test register
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shotzombie_v1_0_S00_AXI is
    generic (
        C_S_AXI_DATA_WIDTH : integer := 32;
        C_S_AXI_ADDR_WIDTH : integer := 6
    );
    port (
        -- user side: control outputs
        enable      : out std_logic;
        irq_en      : out std_logic;
        dma_en      : out std_logic;
        fifo_clr    : out std_logic;
        lock_trig   : out std_logic;
        dma_rst     : out std_logic;
        lock_ms     : out std_logic_vector(15 downto 0);
        dma_addr    : out std_logic_vector(31 downto 0);
        dma_mask    : out std_logic_vector(15 downto 0);
        led_ctrl    : out std_logic_vector(8 downto 0);
        ev_pop      : out std_logic;
        irq         : out std_logic;
        -- user side: status inputs
        ev_dout     : in  std_logic_vector(31 downto 0);
        ev_empty    : in  std_logic;
        ev_full     : in  std_logic;
        ev_count    : in  std_logic_vector(4 downto 0);
        overflow    : in  std_logic;
        btn_level   : in  std_logic_vector(2 downto 0);
        locked      : in  std_logic;
        ts_ms       : in  std_logic_vector(27 downto 0);
        dma_busy    : in  std_logic;
        dma_err     : in  std_logic;
        dma_wr_idx  : in  std_logic_vector(31 downto 0);
        irq_set     : in  std_logic;

        -- AXI4-Lite slave
        S_AXI_ACLK    : in  std_logic;
        S_AXI_ARESETN : in  std_logic;
        S_AXI_AWADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_AWPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_AWVALID : in  std_logic;
        S_AXI_AWREADY : out std_logic;
        S_AXI_WDATA   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_WSTRB   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
        S_AXI_WVALID  : in  std_logic;
        S_AXI_WREADY  : out std_logic;
        S_AXI_BRESP   : out std_logic_vector(1 downto 0);
        S_AXI_BVALID  : out std_logic;
        S_AXI_BREADY  : in  std_logic;
        S_AXI_ARADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_ARPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_ARVALID : in  std_logic;
        S_AXI_ARREADY : out std_logic;
        S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_RRESP   : out std_logic_vector(1 downto 0);
        S_AXI_RVALID  : out std_logic;
        S_AXI_RREADY  : in  std_logic
    );
end shotzombie_v1_0_S00_AXI;

architecture rtl of shotzombie_v1_0_S00_AXI is
    constant C_VERSION : std_logic_vector(31 downto 0) := x"5A0B0100";

    constant R_CTRL     : integer := 0;
    constant R_STATUS   : integer := 1;
    constant R_EVENT    : integer := 2;
    constant R_IRQ_STAT : integer := 3;
    constant R_LOCK_MS  : integer := 4;
    constant R_DMA_ADDR : integer := 5;
    constant R_DMA_MASK : integer := 6;
    constant R_DMA_IDX  : integer := 7;
    constant R_LED      : integer := 8;
    constant R_TIME     : integer := 9;
    constant R_VERSION  : integer := 10;
    constant R_SCRATCH  : integer := 11;

    signal rst : std_logic;

    -- AXI handshake registers
    signal axi_awready : std_logic := '0';
    signal axi_wready  : std_logic := '0';
    signal axi_bvalid  : std_logic := '0';
    signal axi_arready : std_logic := '0';
    signal axi_rvalid  : std_logic := '0';
    signal axi_rdata   : std_logic_vector(31 downto 0) := (others => '0');
    signal araddr_q    : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');

    -- registers
    signal reg_ctrl    : std_logic_vector(2 downto 0)  := (others => '0');
    signal reg_lock_ms : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(500, 16));
    signal reg_dma_adr : std_logic_vector(31 downto 0) := (others => '0');
    signal reg_dma_msk : std_logic_vector(15 downto 0) := std_logic_vector(to_unsigned(255, 16));
    signal reg_led     : std_logic_vector(8 downto 0)  := (others => '0');
    signal reg_scratch : std_logic_vector(31 downto 0) := (others => '0');
    signal irq_pending : std_logic := '0';

    signal p_fifo_clr, p_lock, p_dma_rst, p_pop : std_logic := '0';

    function apply_strb(old_v : std_logic_vector(31 downto 0);
                        new_v : std_logic_vector(31 downto 0);
                        strb  : std_logic_vector(3 downto 0)) return std_logic_vector is
        variable r : std_logic_vector(31 downto 0) := old_v;
    begin
        for b in 0 to 3 loop
            if strb(b) = '1' then
                r(b*8+7 downto b*8) := new_v(b*8+7 downto b*8);
            end if;
        end loop;
        return r;
    end function;
begin
    rst <= not S_AXI_ARESETN;

    S_AXI_AWREADY <= axi_awready;
    S_AXI_WREADY  <= axi_wready;
    S_AXI_BRESP   <= "00";
    S_AXI_BVALID  <= axi_bvalid;
    S_AXI_ARREADY <= axi_arready;
    S_AXI_RDATA   <= axi_rdata;
    S_AXI_RRESP   <= "00";
    S_AXI_RVALID  <= axi_rvalid;

    ------------------------------------------------------------------ write channel
    process (S_AXI_ACLK)
        variable idx  : integer;
        variable wval : std_logic_vector(31 downto 0);
        variable irq_clr : std_logic;
    begin
        if rising_edge(S_AXI_ACLK) then
            if rst = '1' then
                axi_awready <= '0';
                axi_wready  <= '0';
                axi_bvalid  <= '0';
                reg_ctrl    <= (others => '0');
                reg_lock_ms <= std_logic_vector(to_unsigned(500, 16));
                reg_dma_adr <= (others => '0');
                reg_dma_msk <= std_logic_vector(to_unsigned(255, 16));
                reg_led     <= (others => '0');
                reg_scratch <= (others => '0');
                irq_pending <= '0';
                p_fifo_clr  <= '0';
                p_lock      <= '0';
                p_dma_rst   <= '0';
            else
                p_fifo_clr <= '0';
                p_lock     <= '0';
                p_dma_rst  <= '0';
                irq_clr    := '0';

                -- accept address and data together (one outstanding write)
                if axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and axi_bvalid = '0' then
                    axi_awready <= '1';
                    axi_wready  <= '1';
                else
                    axi_awready <= '0';
                    axi_wready  <= '0';
                end if;

                if axi_awready = '1' and S_AXI_AWVALID = '1' and axi_wready = '1' and S_AXI_WVALID = '1' then
                    idx := to_integer(unsigned(S_AXI_AWADDR(C_S_AXI_ADDR_WIDTH-1 downto 2)));
                    case idx is
                        when R_CTRL =>
                            if S_AXI_WSTRB(0) = '1' then
                                reg_ctrl <= S_AXI_WDATA(2 downto 0);
                            end if;
                            if S_AXI_WSTRB(1) = '1' then
                                p_fifo_clr <= S_AXI_WDATA(8);
                                p_lock     <= S_AXI_WDATA(9);
                                p_dma_rst  <= S_AXI_WDATA(10);
                            end if;
                        when R_IRQ_STAT =>
                            if S_AXI_WSTRB(0) = '1' and S_AXI_WDATA(0) = '1' then
                                irq_clr := '1';
                            end if;
                        when R_LOCK_MS =>
                            wval := apply_strb(x"0000" & reg_lock_ms, S_AXI_WDATA, S_AXI_WSTRB);
                            reg_lock_ms <= wval(15 downto 0);
                        when R_DMA_ADDR =>
                            wval := apply_strb(reg_dma_adr, S_AXI_WDATA, S_AXI_WSTRB);
                            reg_dma_adr <= wval(31 downto 2) & "00";      -- word aligned
                        when R_DMA_MASK =>
                            wval := apply_strb(x"0000" & reg_dma_msk, S_AXI_WDATA, S_AXI_WSTRB);
                            reg_dma_msk <= wval(15 downto 0);
                        when R_LED =>
                            wval := apply_strb("00000000000000000000000" & reg_led, S_AXI_WDATA, S_AXI_WSTRB);
                            reg_led <= wval(8 downto 0);
                        when R_SCRATCH =>
                            reg_scratch <= apply_strb(reg_scratch, S_AXI_WDATA, S_AXI_WSTRB);
                        when others =>
                            null;                                       -- read-only / unused
                    end case;
                    axi_bvalid <= '1';
                elsif S_AXI_BREADY = '1' and axi_bvalid = '1' then
                    axi_bvalid <= '0';
                end if;

                -- interrupt pending flag: a new event wins over a simultaneous clear
                if irq_set = '1' then
                    irq_pending <= '1';
                elsif irq_clr = '1' then
                    irq_pending <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------ read channel
    process (S_AXI_ACLK)
        variable idx : integer;
        variable rv  : std_logic_vector(31 downto 0);
    begin
        if rising_edge(S_AXI_ACLK) then
            if rst = '1' then
                axi_arready <= '0';
                axi_rvalid  <= '0';
                axi_rdata   <= (others => '0');
                araddr_q    <= (others => '0');
                p_pop       <= '0';
            else
                p_pop <= '0';

                if axi_arready = '0' and S_AXI_ARVALID = '1' and axi_rvalid = '0' then
                    axi_arready <= '1';
                    araddr_q    <= S_AXI_ARADDR;
                else
                    axi_arready <= '0';
                end if;

                if axi_arready = '1' and S_AXI_ARVALID = '1' and axi_rvalid = '0' then
                    idx := to_integer(unsigned(araddr_q(C_S_AXI_ADDR_WIDTH-1 downto 2)));
                    rv  := (others => '0');
                    case idx is
                        when R_CTRL =>
                            rv(2 downto 0) := reg_ctrl;
                        when R_STATUS =>
                            rv(2 downto 0)   := btn_level;
                            rv(3)            := locked;
                            rv(4)            := ev_empty;
                            rv(5)            := ev_full;
                            rv(6)            := overflow;
                            rv(7)            := dma_busy;
                            rv(8)            := dma_err;
                            rv(20 downto 16) := ev_count;
                        when R_EVENT =>
                            -- register pop is only allowed in FIFO mode
                            if ev_empty = '0' and reg_ctrl(2) = '0' then
                                rv    := ev_dout;
                                p_pop <= '1';
                            end if;
                        when R_IRQ_STAT =>
                            rv(0) := irq_pending;
                        when R_LOCK_MS =>
                            rv(15 downto 0) := reg_lock_ms;
                        when R_DMA_ADDR =>
                            rv := reg_dma_adr;
                        when R_DMA_MASK =>
                            rv(15 downto 0) := reg_dma_msk;
                        when R_DMA_IDX =>
                            rv := dma_wr_idx;
                        when R_LED =>
                            rv(8 downto 0) := reg_led;
                        when R_TIME =>
                            rv(27 downto 0) := ts_ms;
                        when R_VERSION =>
                            rv := C_VERSION;
                        when R_SCRATCH =>
                            rv := reg_scratch;
                        when others =>
                            null;
                    end case;
                    axi_rdata  <= rv;
                    axi_rvalid <= '1';
                elsif axi_rvalid = '1' and S_AXI_RREADY = '1' then
                    axi_rvalid <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------ outputs to user logic
    enable    <= reg_ctrl(0);
    irq_en    <= reg_ctrl(1);
    dma_en    <= reg_ctrl(2);
    fifo_clr  <= p_fifo_clr;
    lock_trig <= p_lock;
    dma_rst   <= p_dma_rst;
    lock_ms   <= reg_lock_ms;
    dma_addr  <= reg_dma_adr;
    dma_mask  <= reg_dma_msk;
    led_ctrl  <= reg_led;
    ev_pop    <= p_pop;
    irq       <= irq_pending and reg_ctrl(1);
end rtl;
