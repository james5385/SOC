----------------------------------------------------------------------------------
-- ShotZombie self-checking testbench
--   * AXI4-Lite BFM drives the slave (like the Linux driver would)
--   * a tiny AXI4 memory model answers the master (like DDR via HP0)
-- Timing is scaled down: 1 ms = 100 clocks, debounce = 10 clocks.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_shotzombie is
end tb_shotzombie;

architecture sim of tb_shotzombie is
    constant T_CLK : time := 10 ns;

    signal clk     : std_logic := '0';
    signal aresetn : std_logic := '0';
    signal btn     : std_logic_vector(2 downto 0) := "000";
    signal led     : std_logic_vector(7 downto 0);
    signal irq     : std_logic;

    -- slave bus
    signal awaddr, araddr : std_logic_vector(5 downto 0) := (others => '0');
    signal awvalid, wvalid, bready, arvalid, rready : std_logic := '0';
    signal awready, wready, bvalid, arready, rvalid : std_logic;
    signal wdata, rdata : std_logic_vector(31 downto 0) := (others => '0');
    signal wstrb : std_logic_vector(3 downto 0) := "1111";
    signal bresp, rresp : std_logic_vector(1 downto 0);

    -- master bus
    signal m_awaddr  : std_logic_vector(31 downto 0);
    signal m_awvalid, m_wvalid, m_bready, m_wlast : std_logic;
    signal m_awready, m_wready, m_bvalid : std_logic := '0';
    signal m_wdata   : std_logic_vector(31 downto 0);
    signal m_wstrb   : std_logic_vector(3 downto 0);

    type mem_t is array (0 to 15) of std_logic_vector(31 downto 0);
    signal mem : mem_t := (others => (others => '0'));
    signal mem_writes : integer := 0;

    -- register offsets
    constant A_CTRL    : integer := 16#00#;
    constant A_STATUS  : integer := 16#04#;
    constant A_EVENT   : integer := 16#08#;
    constant A_IRQ     : integer := 16#0C#;
    constant A_LOCK_MS : integer := 16#10#;
    constant A_DMA_ADR : integer := 16#14#;
    constant A_DMA_MSK : integer := 16#18#;
    constant A_DMA_IDX : integer := 16#1C#;
    constant A_LED     : integer := 16#20#;
    constant A_VERSION : integer := 16#28#;
    constant A_SCRATCH : integer := 16#2C#;
begin
    clk <= not clk after T_CLK / 2;

    dut : entity work.shotzombie_v1_0
        generic map (G_CLK_FREQ_HZ => 100_000, G_DEBOUNCE_CYCLES => 10)
        port map (
            btn => btn, led => led, irq => irq,
            s00_axi_aclk => clk, s00_axi_aresetn => aresetn,
            s00_axi_awaddr => awaddr, s00_axi_awprot => "000",
            s00_axi_awvalid => awvalid, s00_axi_awready => awready,
            s00_axi_wdata => wdata, s00_axi_wstrb => wstrb,
            s00_axi_wvalid => wvalid, s00_axi_wready => wready,
            s00_axi_bresp => bresp, s00_axi_bvalid => bvalid, s00_axi_bready => bready,
            s00_axi_araddr => araddr, s00_axi_arprot => "000",
            s00_axi_arvalid => arvalid, s00_axi_arready => arready,
            s00_axi_rdata => rdata, s00_axi_rresp => rresp,
            s00_axi_rvalid => rvalid, s00_axi_rready => rready,
            m00_axi_aclk => clk, m00_axi_aresetn => aresetn,
            m00_axi_awaddr => m_awaddr, m00_axi_awlen => open, m00_axi_awsize => open,
            m00_axi_awburst => open, m00_axi_awlock => open, m00_axi_awcache => open,
            m00_axi_awprot => open, m00_axi_awqos => open,
            m00_axi_awvalid => m_awvalid, m00_axi_awready => m_awready,
            m00_axi_wdata => m_wdata, m00_axi_wstrb => m_wstrb, m00_axi_wlast => m_wlast,
            m00_axi_wvalid => m_wvalid, m00_axi_wready => m_wready,
            m00_axi_bresp => "00", m00_axi_bvalid => m_bvalid, m00_axi_bready => m_bready,
            m00_axi_araddr => open, m00_axi_arlen => open, m00_axi_arsize => open,
            m00_axi_arburst => open, m00_axi_arlock => open, m00_axi_arcache => open,
            m00_axi_arprot => open, m00_axi_arqos => open, m00_axi_arvalid => open,
            m00_axi_arready => '0', m00_axi_rdata => (others => '0'),
            m00_axi_rresp => "00", m00_axi_rlast => '0', m00_axi_rvalid => '0',
            m00_axi_rready => open);

    ------------------------------------------------------------------ DDR model
    -- AW and W accepted in different cycles on purpose (exercise the master)
    ddr : process (clk)
        variable got_aw, got_w : boolean := false;
        variable a : std_logic_vector(31 downto 0);
        variable d : std_logic_vector(31 downto 0);
    begin
        if rising_edge(clk) then
            m_awready <= '0';
            m_wready  <= '0';
            if m_awvalid = '1' and m_awready = '0' and not got_aw then
                m_awready <= '1';
            end if;
            if m_awvalid = '1' and m_awready = '1' then
                got_aw := true;
                a := m_awaddr;
            end if;
            if m_wvalid = '1' and m_wready = '0' and got_aw and not got_w then
                m_wready <= '1';
            end if;
            if m_wvalid = '1' and m_wready = '1' then
                got_w := true;
                d := m_wdata;
                assert m_wlast = '1' report "WLAST missing" severity error;
            end if;
            if got_aw and got_w and m_bvalid = '0' then
                m_bvalid <= '1';
                mem(to_integer(unsigned(a(5 downto 2)))) <= d;
                mem_writes <= mem_writes + 1;
                assert a(31 downto 16) = x"1000" and unsigned(a(15 downto 4)) = 0
                    report "DMA address outside ring" severity error;
            end if;
            if m_bvalid = '1' and m_bready = '1' then
                m_bvalid <= '0';
                got_aw := false;
                got_w  := false;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------ stimulus
    stim : process
        variable errors : integer := 0;

        procedure axi_write(addr : integer; data : std_logic_vector(31 downto 0)) is
        begin
            wait until rising_edge(clk);
            awaddr  <= std_logic_vector(to_unsigned(addr, 6));
            wdata   <= data;
            awvalid <= '1';
            wvalid  <= '1';
            bready  <= '1';
            loop
                wait until rising_edge(clk);
                if awready = '1' then
                    awvalid <= '0';
                    wvalid  <= '0';
                end if;
                exit when bvalid = '1';
            end loop;
            bready <= '0';
            awvalid <= '0';
            wvalid  <= '0';
        end procedure;

        procedure axi_read(addr : integer; data : out std_logic_vector(31 downto 0)) is
        begin
            wait until rising_edge(clk);
            araddr  <= std_logic_vector(to_unsigned(addr, 6));
            arvalid <= '1';
            rready  <= '1';
            loop
                wait until rising_edge(clk);
                if arready = '1' then
                    arvalid <= '0';
                end if;
                exit when rvalid = '1';
            end loop;
            data := rdata;
            rready  <= '0';
            arvalid <= '0';
        end procedure;

        procedure check(cond : boolean; msg : string) is
        begin
            if not cond then
                errors := errors + 1;
                report "FAIL: " & msg severity error;
            else
                report "pass: " & msg severity note;
            end if;
        end procedure;

        procedure press(lane : integer) is
        begin
            btn(lane) <= '1';
            wait for 30 * T_CLK;
            btn(lane) <= '0';
            wait for 30 * T_CLK;
        end procedure;

        variable r : std_logic_vector(31 downto 0);
    begin
        aresetn <= '0';
        wait for 20 * T_CLK;
        aresetn <= '1';
        wait for 5 * T_CLK;

        -- 1. ID / scratch
        axi_read(A_VERSION, r);
        check(r = x"5A0B0100", "VERSION register");
        axi_write(A_SCRATCH, x"DEADBEEF");
        axi_read(A_SCRATCH, r);
        check(r = x"DEADBEEF", "SCRATCH read back");

        -- 2. presses ignored while disabled
        press(1);
        axi_read(A_STATUS, r);
        check(r(4) = '1', "no event while game disabled");

        -- 3. FIFO mode: enable + irq_en + fifo_clr
        axi_write(A_CTRL, x"00000103");
        check(led(6) = '1', "LED6 shows game enabled");
        press(1);
        wait for 5 * T_CLK;
        check(irq = '1', "IRQ raised on press (FIFO mode)");
        axi_read(A_STATUS, r);
        check(r(4) = '0' and unsigned(r(20 downto 16)) = 1, "FIFO holds 1 event");
        axi_read(A_EVENT, r);
        check(r(31) = '1' and r(29 downto 28) = "01", "EVENT = lane 1");
        axi_read(A_EVENT, r);
        check(r = x"00000000", "EVENT empty after pop");
        axi_write(A_IRQ, x"00000001");
        wait for 2 * T_CLK;
        check(irq = '0', "IRQ cleared by W1C");

        -- 4. lockout after wrong shot (3 ms)
        axi_write(A_LOCK_MS, x"00000003");
        axi_write(A_CTRL, x"00000203");
        axi_read(A_STATUS, r);
        check(r(3) = '1', "locked after LOCK command");
        check(led(7) = '1', "LED7 shows lock");
        press(0);
        axi_read(A_STATUS, r);
        check(r(4) = '1', "press ignored while locked");
        wait for 400 * T_CLK;
        axi_read(A_STATUS, r);
        check(r(3) = '0', "lock released after LOCK_MS");
        press(2);
        axi_read(A_EVENT, r);
        check(r(31) = '1' and r(29 downto 28) = "10", "EVENT = lane 2 after unlock");
        axi_write(A_IRQ, x"00000001");

        -- 5. DMA mode through the AXI master
        axi_write(A_DMA_ADR, x"10000000");
        axi_write(A_DMA_MSK, x"00000003");                -- 4-entry ring
        axi_write(A_CTRL, x"00000507");                   -- enable|irq|dma + fifo_clr + dma_rst
        press(0); press(1); press(2); press(0); press(1);
        wait for 50 * T_CLK;
        axi_read(A_DMA_IDX, r);
        check(unsigned(r) = 5, "DMA_WR_IDX = 5");
        check(mem_writes = 5, "5 AXI master writes reached memory");
        check(mem(0)(31) = '1' and mem(0)(29 downto 28) = "01", "ring[0] = lane 1 (wrapped)");
        check(mem(1)(29 downto 28) = "01", "ring[1] = lane 1");
        check(mem(2)(29 downto 28) = "10", "ring[2] = lane 2");
        check(mem(3)(29 downto 28) = "00", "ring[3] = lane 0");
        check(irq = '1', "IRQ raised by DMA completion");
        axi_read(A_EVENT, r);
        check(r = x"00000000", "EVENT register not popped in DMA mode");
        -- ring[1] = 2nd press, ring[3] = 4th press (120 clocks = 1.2 ms later)
        check(unsigned(mem(3)(27 downto 0)) > unsigned(mem(1)(27 downto 0)),
              "timestamps increase");

        -- 6. LED override
        axi_write(A_LED, x"000001A5");
        wait for 2 * T_CLK;
        check(led = x"A5", "LED software override");

        if errors = 0 then
            report "==== ALL TESTS PASSED ====" severity note;
        else
            report "==== " & integer'image(errors) & " TEST(S) FAILED ====" severity error;
        end if;
        std.env.stop;
        wait;
    end process;
end sim;
