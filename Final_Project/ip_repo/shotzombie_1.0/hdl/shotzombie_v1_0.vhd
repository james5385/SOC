----------------------------------------------------------------------------------
-- ShotZombie IP top (packaged as xilinx.com:user:shotzombie:1.0)
--
--   S00_AXI (AXI4-Lite slave)  : register file, driven by the Linux driver
--   M00_AXI (AXI4 master)      : pushes button events into a DDR ring buffer
--   irq                        : level-high interrupt to the PS (IRQ_F2P)
--   btn[2:0] / led[7:0]        : board I/O
--
-- NOTE: s00_axi_aclk and m00_axi_aclk must be the same clock (FCLK_CLK0).
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shotzombie_v1_0 is
    generic (
        G_CLK_FREQ_HZ         : integer := 50_000_000;
        G_DEBOUNCE_CYCLES     : integer := 1_000_000;   -- 20 ms @ 50 MHz
        C_S00_AXI_DATA_WIDTH  : integer := 32;
        C_S00_AXI_ADDR_WIDTH  : integer := 6;
        C_M00_AXI_ADDR_WIDTH  : integer := 32;
        C_M00_AXI_DATA_WIDTH  : integer := 32
    );
    port (
        -- user ports
        btn  : in  std_logic_vector(2 downto 0);
        led  : out std_logic_vector(7 downto 0);
        irq  : out std_logic;

        -- AXI4-Lite slave S00_AXI
        s00_axi_aclk    : in  std_logic;
        s00_axi_aresetn : in  std_logic;
        s00_axi_awaddr  : in  std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
        s00_axi_awprot  : in  std_logic_vector(2 downto 0);
        s00_axi_awvalid : in  std_logic;
        s00_axi_awready : out std_logic;
        s00_axi_wdata   : in  std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
        s00_axi_wstrb   : in  std_logic_vector((C_S00_AXI_DATA_WIDTH/8)-1 downto 0);
        s00_axi_wvalid  : in  std_logic;
        s00_axi_wready  : out std_logic;
        s00_axi_bresp   : out std_logic_vector(1 downto 0);
        s00_axi_bvalid  : out std_logic;
        s00_axi_bready  : in  std_logic;
        s00_axi_araddr  : in  std_logic_vector(C_S00_AXI_ADDR_WIDTH-1 downto 0);
        s00_axi_arprot  : in  std_logic_vector(2 downto 0);
        s00_axi_arvalid : in  std_logic;
        s00_axi_arready : out std_logic;
        s00_axi_rdata   : out std_logic_vector(C_S00_AXI_DATA_WIDTH-1 downto 0);
        s00_axi_rresp   : out std_logic_vector(1 downto 0);
        s00_axi_rvalid  : out std_logic;
        s00_axi_rready  : in  std_logic;

        -- AXI4 master M00_AXI
        m00_axi_aclk    : in  std_logic;
        m00_axi_aresetn : in  std_logic;
        m00_axi_awaddr  : out std_logic_vector(C_M00_AXI_ADDR_WIDTH-1 downto 0);
        m00_axi_awlen   : out std_logic_vector(7 downto 0);
        m00_axi_awsize  : out std_logic_vector(2 downto 0);
        m00_axi_awburst : out std_logic_vector(1 downto 0);
        m00_axi_awlock  : out std_logic;
        m00_axi_awcache : out std_logic_vector(3 downto 0);
        m00_axi_awprot  : out std_logic_vector(2 downto 0);
        m00_axi_awqos   : out std_logic_vector(3 downto 0);
        m00_axi_awvalid : out std_logic;
        m00_axi_awready : in  std_logic;
        m00_axi_wdata   : out std_logic_vector(C_M00_AXI_DATA_WIDTH-1 downto 0);
        m00_axi_wstrb   : out std_logic_vector(C_M00_AXI_DATA_WIDTH/8-1 downto 0);
        m00_axi_wlast   : out std_logic;
        m00_axi_wvalid  : out std_logic;
        m00_axi_wready  : in  std_logic;
        m00_axi_bresp   : in  std_logic_vector(1 downto 0);
        m00_axi_bvalid  : in  std_logic;
        m00_axi_bready  : out std_logic;
        m00_axi_araddr  : out std_logic_vector(C_M00_AXI_ADDR_WIDTH-1 downto 0);
        m00_axi_arlen   : out std_logic_vector(7 downto 0);
        m00_axi_arsize  : out std_logic_vector(2 downto 0);
        m00_axi_arburst : out std_logic_vector(1 downto 0);
        m00_axi_arlock  : out std_logic;
        m00_axi_arcache : out std_logic_vector(3 downto 0);
        m00_axi_arprot  : out std_logic_vector(2 downto 0);
        m00_axi_arqos   : out std_logic_vector(3 downto 0);
        m00_axi_arvalid : out std_logic;
        m00_axi_arready : in  std_logic;
        m00_axi_rdata   : in  std_logic_vector(C_M00_AXI_DATA_WIDTH-1 downto 0);
        m00_axi_rresp   : in  std_logic_vector(1 downto 0);
        m00_axi_rlast   : in  std_logic;
        m00_axi_rvalid  : in  std_logic;
        m00_axi_rready  : out std_logic
    );
end shotzombie_v1_0;

architecture arch_imp of shotzombie_v1_0 is
    signal clk, rst : std_logic;

    -- slave <-> core
    signal enable, irq_en, dma_en         : std_logic;
    signal fifo_clr, lock_trig, dma_rst   : std_logic;
    signal lock_ms                        : std_logic_vector(15 downto 0);
    signal dma_addr                       : std_logic_vector(31 downto 0);
    signal dma_mask                       : std_logic_vector(15 downto 0);
    signal led_ctrl                       : std_logic_vector(8 downto 0);
    signal slv_pop                        : std_logic;
    signal ev_dout                        : std_logic_vector(31 downto 0);
    signal ev_empty, ev_full, ev_push     : std_logic;
    signal ev_count                       : std_logic_vector(4 downto 0);
    signal overflow, locked               : std_logic;
    signal btn_level                      : std_logic_vector(2 downto 0);
    signal ts_ms                          : std_logic_vector(27 downto 0);
    signal ev_rd_en, irq_set              : std_logic;

    -- DMA glue <-> master
    signal m_start, m_busy, m_done, m_err : std_logic;
    signal m_addr                         : std_logic_vector(31 downto 0);
    signal m_data                         : std_logic_vector(31 downto 0);
    signal dma_pop                        : std_logic;
    signal inflight                       : std_logic := '0';
    signal wr_idx                         : unsigned(31 downto 0) := (others => '0');
    signal dma_err_q                      : std_logic := '0';
begin
    clk <= s00_axi_aclk;
    rst <= not s00_axi_aresetn;

    ------------------------------------------------------------------ AXI4-Lite slave
    u_slave : entity work.shotzombie_v1_0_S00_AXI
        generic map (C_S_AXI_DATA_WIDTH => C_S00_AXI_DATA_WIDTH,
                     C_S_AXI_ADDR_WIDTH => C_S00_AXI_ADDR_WIDTH)
        port map (
            enable => enable, irq_en => irq_en, dma_en => dma_en,
            fifo_clr => fifo_clr, lock_trig => lock_trig, dma_rst => dma_rst,
            lock_ms => lock_ms, dma_addr => dma_addr, dma_mask => dma_mask,
            led_ctrl => led_ctrl, ev_pop => slv_pop, irq => irq,
            ev_dout => ev_dout, ev_empty => ev_empty, ev_full => ev_full,
            ev_count => ev_count, overflow => overflow, btn_level => btn_level,
            locked => locked, ts_ms => ts_ms, dma_busy => inflight,
            dma_err => dma_err_q, dma_wr_idx => std_logic_vector(wr_idx),
            irq_set => irq_set,
            S_AXI_ACLK => s00_axi_aclk, S_AXI_ARESETN => s00_axi_aresetn,
            S_AXI_AWADDR => s00_axi_awaddr, S_AXI_AWPROT => s00_axi_awprot,
            S_AXI_AWVALID => s00_axi_awvalid, S_AXI_AWREADY => s00_axi_awready,
            S_AXI_WDATA => s00_axi_wdata, S_AXI_WSTRB => s00_axi_wstrb,
            S_AXI_WVALID => s00_axi_wvalid, S_AXI_WREADY => s00_axi_wready,
            S_AXI_BRESP => s00_axi_bresp, S_AXI_BVALID => s00_axi_bvalid,
            S_AXI_BREADY => s00_axi_bready, S_AXI_ARADDR => s00_axi_araddr,
            S_AXI_ARPROT => s00_axi_arprot, S_AXI_ARVALID => s00_axi_arvalid,
            S_AXI_ARREADY => s00_axi_arready, S_AXI_RDATA => s00_axi_rdata,
            S_AXI_RRESP => s00_axi_rresp, S_AXI_RVALID => s00_axi_rvalid,
            S_AXI_RREADY => s00_axi_rready);

    ------------------------------------------------------------------ RTL game core
    u_core : entity work.game_core
        generic map (G_CLK_FREQ_HZ => G_CLK_FREQ_HZ, G_DEBOUNCE_CYCLES => G_DEBOUNCE_CYCLES)
        port map (
            clk => clk, rst => rst, btn_in => btn, led_out => led,
            enable => enable, lock_trig => lock_trig, lock_ms => lock_ms,
            fifo_clr => fifo_clr, led_ctrl => led_ctrl,
            ev_rd_en => ev_rd_en, ev_dout => ev_dout, ev_empty => ev_empty,
            ev_full => ev_full, ev_count => ev_count, ev_push => ev_push,
            overflow => overflow, btn_level => btn_level, locked => locked,
            ts_ms => ts_ms);

    ------------------------------------------------------------------ DMA glue
    -- In DMA mode every queued event is written by the AXI master to
    --   DMA_ADDR + 4 * (wr_idx & DMA_MASK)
    -- and the interrupt is raised once the write response returned.
    m_start <= '1' when dma_en = '1' and ev_empty = '0' and inflight = '0' and m_busy = '0' else '0';
    dma_pop <= m_start;
    m_data  <= ev_dout;
    m_addr  <= std_logic_vector(unsigned(dma_addr) +
               shift_left(resize(wr_idx(15 downto 0) and unsigned(dma_mask), 32), 2));

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' or dma_rst = '1' then
                inflight  <= '0';
                wr_idx    <= (others => '0');
                dma_err_q <= '0';
            else
                if m_start = '1' then
                    inflight <= '1';
                elsif m_done = '1' then
                    inflight <= '0';
                    wr_idx   <= wr_idx + 1;
                    if m_err = '1' then
                        dma_err_q <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    ev_rd_en <= slv_pop or dma_pop;
    irq_set  <= (ev_push and not dma_en) or m_done;

    ------------------------------------------------------------------ AXI4 master
    u_master : entity work.shotzombie_v1_0_M00_AXI
        generic map (C_M_AXI_ADDR_WIDTH => C_M00_AXI_ADDR_WIDTH,
                     C_M_AXI_DATA_WIDTH => C_M00_AXI_DATA_WIDTH)
        port map (
            start => m_start, wr_addr => m_addr, wr_data => m_data,
            busy => m_busy, done => m_done, error => m_err,
            M_AXI_ACLK => m00_axi_aclk, M_AXI_ARESETN => m00_axi_aresetn,
            M_AXI_AWADDR => m00_axi_awaddr, M_AXI_AWLEN => m00_axi_awlen,
            M_AXI_AWSIZE => m00_axi_awsize, M_AXI_AWBURST => m00_axi_awburst,
            M_AXI_AWLOCK => m00_axi_awlock, M_AXI_AWCACHE => m00_axi_awcache,
            M_AXI_AWPROT => m00_axi_awprot, M_AXI_AWQOS => m00_axi_awqos,
            M_AXI_AWVALID => m00_axi_awvalid, M_AXI_AWREADY => m00_axi_awready,
            M_AXI_WDATA => m00_axi_wdata, M_AXI_WSTRB => m00_axi_wstrb,
            M_AXI_WLAST => m00_axi_wlast, M_AXI_WVALID => m00_axi_wvalid,
            M_AXI_WREADY => m00_axi_wready, M_AXI_BRESP => m00_axi_bresp,
            M_AXI_BVALID => m00_axi_bvalid, M_AXI_BREADY => m00_axi_bready,
            M_AXI_ARADDR => m00_axi_araddr, M_AXI_ARLEN => m00_axi_arlen,
            M_AXI_ARSIZE => m00_axi_arsize, M_AXI_ARBURST => m00_axi_arburst,
            M_AXI_ARLOCK => m00_axi_arlock, M_AXI_ARCACHE => m00_axi_arcache,
            M_AXI_ARPROT => m00_axi_arprot, M_AXI_ARQOS => m00_axi_arqos,
            M_AXI_ARVALID => m00_axi_arvalid, M_AXI_ARREADY => m00_axi_arready,
            M_AXI_RDATA => m00_axi_rdata, M_AXI_RRESP => m00_axi_rresp,
            M_AXI_RLAST => m00_axi_rlast, M_AXI_RVALID => m00_axi_rvalid,
            M_AXI_RREADY => m00_axi_rready);
end arch_imp;
