----------------------------------------------------------------------------------
-- ShotZombie - game_core (RTL top of the user logic)
--
--   btn(0) = left lane, btn(1) = middle lane, btn(2) = right lane
--
--   3 x btn_debounce  -> press pulses
--   ms tick generator -> 28-bit millisecond timestamp
--   lockout_timer     -> buttons disabled for LOCK_MS after a wrong shot
--   event_fifo        -> queued events, consumed by the AXI slave (register
--                        read) or by the AXI master (DMA to DDR)
--
-- Event word format (32 bit):
--   [31]    valid (always '1' for a real event)
--   [30]    reserved '0'
--   [29:28] lane 0/1/2
--   [27:0]  timestamp in ms since reset
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity game_core is
    generic (
        G_CLK_FREQ_HZ     : integer := 50_000_000;
        G_DEBOUNCE_CYCLES : integer := 1_000_000      -- 20 ms @ 50 MHz
    );
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;
        -- board I/O
        btn_in     : in  std_logic_vector(2 downto 0);
        led_out    : out std_logic_vector(7 downto 0);
        -- control (from AXI slave registers)
        enable     : in  std_logic;
        lock_trig  : in  std_logic;
        lock_ms    : in  std_logic_vector(15 downto 0);
        fifo_clr   : in  std_logic;
        led_ctrl   : in  std_logic_vector(8 downto 0);   -- [8]=software override, [7:0]=value
        -- event FIFO read side
        ev_rd_en   : in  std_logic;
        ev_dout    : out std_logic_vector(31 downto 0);
        ev_empty   : out std_logic;
        ev_full    : out std_logic;
        ev_count   : out std_logic_vector(4 downto 0);
        ev_push    : out std_logic;                      -- 1-cycle pulse: new event queued
        -- status
        overflow   : out std_logic;                      -- sticky, cleared by fifo_clr
        btn_level  : out std_logic_vector(2 downto 0);
        locked     : out std_logic;
        ts_ms      : out std_logic_vector(27 downto 0)
    );
end game_core;

architecture rtl of game_core is
    constant C_TICKS_PER_MS : integer := G_CLK_FREQ_HZ / 1000;

    signal press       : std_logic_vector(2 downto 0);
    signal level       : std_logic_vector(2 downto 0);
    signal tick_cnt    : integer range 0 to C_TICKS_PER_MS - 1 := 0;
    signal tick_ms     : std_logic := '0';
    signal ms_cnt      : unsigned(27 downto 0) := (others => '0');
    signal s_locked    : std_logic;
    signal push        : std_logic;
    signal lane        : std_logic_vector(1 downto 0);
    signal ev_word     : std_logic_vector(31 downto 0);
    signal s_full      : std_logic;
    signal s_overflow  : std_logic := '0';
    signal fifo_rst    : std_logic;
begin
    ------------------------------------------------------------------ debounce
    gen_btn : for i in 0 to 2 generate
        u_db : entity work.btn_debounce
            generic map (G_DEBOUNCE_CYCLES => G_DEBOUNCE_CYCLES, G_ACTIVE_LOW => false)
            port map (clk => clk, rst => rst, btn_in => btn_in(i),
                      btn_level => level(i), btn_press => press(i));
    end generate;

    ------------------------------------------------------------------ 1 ms tick + timestamp
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                tick_cnt <= 0;
                tick_ms  <= '0';
                ms_cnt   <= (others => '0');
            else
                if tick_cnt = C_TICKS_PER_MS - 1 then
                    tick_cnt <= 0;
                    tick_ms  <= '1';
                    ms_cnt   <= ms_cnt + 1;
                else
                    tick_cnt <= tick_cnt + 1;
                    tick_ms  <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------ lockout
    u_lock : entity work.lockout_timer
        port map (clk => clk, rst => rst, tick_ms => tick_ms,
                  lock_trig => lock_trig, lock_ms => lock_ms, locked => s_locked);

    ------------------------------------------------------------------ event generation
    -- priority encoder (simultaneous presses are practically impossible after debounce)
    lane <= "00" when press(0) = '1' else
            "01" when press(1) = '1' else
            "10";
    push    <= '1' when enable = '1' and s_locked = '0' and press /= "000" else '0';
    ev_word <= '1' & '0' & lane & std_logic_vector(ms_cnt);

    fifo_rst <= rst or fifo_clr;

    u_fifo : entity work.event_fifo
        generic map (G_WIDTH => 32, G_DEPTH_LOG2 => 4)
        port map (clk => clk, rst => fifo_rst, wr_en => push, din => ev_word,
                  rd_en => ev_rd_en, dout => ev_dout, empty => ev_empty,
                  full => s_full, count => ev_count);

    process (clk)
    begin
        if rising_edge(clk) then
            if fifo_rst = '1' then
                s_overflow <= '0';
            elsif push = '1' and s_full = '1' then
                s_overflow <= '1';
            end if;
        end if;
    end process;

    ev_push  <= push and not s_full;
    ev_full  <= s_full;
    overflow <= s_overflow;

    ------------------------------------------------------------------ LEDs
    -- default: LD0..LD2 = buttons, LD6 = game enabled, LD7 = locked (wrong shot)
    led_out <= led_ctrl(7 downto 0) when led_ctrl(8) = '1' else
               s_locked & enable & "000" & level(2 downto 0);

    btn_level <= level;
    locked    <= s_locked;
    ts_ms     <= std_logic_vector(ms_cnt);
end rtl;
