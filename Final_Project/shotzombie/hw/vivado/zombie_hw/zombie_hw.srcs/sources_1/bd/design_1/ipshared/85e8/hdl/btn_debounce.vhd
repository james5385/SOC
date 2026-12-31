----------------------------------------------------------------------------------
-- ShotZombie - btn_debounce
-- 2-FF synchronizer + counter debouncer + rising-edge (press) detector.
-- One instance per push button.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity btn_debounce is
    generic (
        G_DEBOUNCE_CYCLES : integer := 1_000_000;  -- 20 ms @ 50 MHz
        G_ACTIVE_LOW      : boolean := false       -- EGO-XZ7 push buttons are active high
    );
    port (
        clk       : in  std_logic;
        rst       : in  std_logic;                  -- synchronous, active high
        btn_in    : in  std_logic;                  -- raw pin
        btn_level : out std_logic;                  -- debounced level ('1' = pressed)
        btn_press : out std_logic                   -- 1-cycle pulse on press
    );
end btn_debounce;

architecture rtl of btn_debounce is
    signal sync_0, sync_1 : std_logic := '0';
    signal stable         : std_logic := '0';
    signal stable_d       : std_logic := '0';
    signal cnt            : integer range 0 to G_DEBOUNCE_CYCLES := 0;
    signal btn_norm       : std_logic;
begin
    btn_norm <= not btn_in when G_ACTIVE_LOW else btn_in;

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                sync_0   <= '0';
                sync_1   <= '0';
                stable   <= '0';
                stable_d <= '0';
                cnt      <= 0;
            else
                sync_0   <= btn_norm;
                sync_1   <= sync_0;
                stable_d <= stable;

                if sync_1 = stable then
                    cnt <= 0;                       -- no change -> restart window
                elsif cnt >= G_DEBOUNCE_CYCLES - 1 then
                    stable <= sync_1;               -- input stayed different long enough
                    cnt    <= 0;
                else
                    cnt <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    btn_level <= stable;
    btn_press <= stable and not stable_d;
end rtl;
