----------------------------------------------------------------------------------
-- ShotZombie - event_fifo
-- Small synchronous first-word-fall-through FIFO for button events.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity event_fifo is
    generic (
        G_WIDTH      : integer := 32;
        G_DEPTH_LOG2 : integer := 4             -- 16 entries
    );
    port (
        clk   : in  std_logic;
        rst   : in  std_logic;                  -- synchronous clear
        wr_en : in  std_logic;
        din   : in  std_logic_vector(G_WIDTH-1 downto 0);
        rd_en : in  std_logic;
        dout  : out std_logic_vector(G_WIDTH-1 downto 0);   -- valid when empty = '0'
        empty : out std_logic;
        full  : out std_logic;
        count : out std_logic_vector(G_DEPTH_LOG2 downto 0)
    );
end event_fifo;

architecture rtl of event_fifo is
    constant C_DEPTH : integer := 2**G_DEPTH_LOG2;
    type mem_t is array (0 to C_DEPTH-1) of std_logic_vector(G_WIDTH-1 downto 0);
    signal mem    : mem_t := (others => (others => '0'));
    signal wr_ptr : unsigned(G_DEPTH_LOG2-1 downto 0) := (others => '0');
    signal rd_ptr : unsigned(G_DEPTH_LOG2-1 downto 0) := (others => '0');
    signal cnt    : unsigned(G_DEPTH_LOG2 downto 0)   := (others => '0');
    signal s_empty, s_full : std_logic;
    signal do_wr, do_rd    : std_logic;
begin
    s_empty <= '1' when cnt = 0 else '0';
    s_full  <= '1' when cnt = C_DEPTH else '0';
    do_wr   <= wr_en and not s_full;
    do_rd   <= rd_en and not s_empty;

    process (clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                wr_ptr <= (others => '0');
                rd_ptr <= (others => '0');
                cnt    <= (others => '0');
            else
                if do_wr = '1' then
                    mem(to_integer(wr_ptr)) <= din;
                    wr_ptr <= wr_ptr + 1;
                end if;
                if do_rd = '1' then
                    rd_ptr <= rd_ptr + 1;
                end if;
                if do_wr = '1' and do_rd = '0' then
                    cnt <= cnt + 1;
                elsif do_wr = '0' and do_rd = '1' then
                    cnt <= cnt - 1;
                end if;
            end if;
        end if;
    end process;

    dout  <= mem(to_integer(rd_ptr));
    empty <= s_empty;
    full  <= s_full;
    count <= std_logic_vector(cnt);
end rtl;
