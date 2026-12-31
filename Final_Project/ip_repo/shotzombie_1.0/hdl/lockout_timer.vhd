----------------------------------------------------------------------------------
-- ShotZombie - lockout_timer
-- After a wrong shot the game asks the hardware to lock the buttons
-- (default 500 ms). While locked, button presses are discarded in hardware.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lockout_timer is
    port (
        clk       : in  std_logic;
        rst       : in  std_logic;
        tick_ms   : in  std_logic;                      -- 1-cycle pulse every 1 ms
        lock_trig : in  std_logic;                      -- start / restart lock
        lock_ms   : in  std_logic_vector(15 downto 0);  -- lock length in ms
        locked    : out std_logic
    );
end lockout_timer;

architecture rtl of lockout_timer is
    signal remaining : unsigned(15 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                remaining <= (others => '0');
            elsif lock_trig = '1' then
                remaining <= unsigned(lock_ms);
            elsif tick_ms = '1' and remaining /= 0 then
                remaining <= remaining - 1;
            end if;
        end if;
    end process;

    locked <= '1' when remaining /= 0 else '0';
end rtl;
