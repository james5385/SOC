----------------------------------------------------------------------------------
-- ShotZombie - AXI4 MASTER wrapper
--
-- Writes one 32-bit event word to DDR (through the Zynq S_AXI_HP0 port).
-- The user side pulses `start` with `wr_addr` / `wr_data`; the master
-- performs a single-beat INCR write (AWLEN = 0) and pulses `done` once the
-- write response arrives. `error` pulses together with `done` when
-- BRESP is SLVERR/DECERR.
--
-- The read channel is present so the IP packager infers a full AXI4
-- interface; it is tied off (never issues reads).
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity shotzombie_v1_0_M00_AXI is
    generic (
        C_M_AXI_ADDR_WIDTH : integer := 32;
        C_M_AXI_DATA_WIDTH : integer := 32
    );
    port (
        -- user side
        start    : in  std_logic;
        wr_addr  : in  std_logic_vector(C_M_AXI_ADDR_WIDTH-1 downto 0);
        wr_data  : in  std_logic_vector(C_M_AXI_DATA_WIDTH-1 downto 0);
        busy     : out std_logic;
        done     : out std_logic;
        error    : out std_logic;

        -- AXI4 master
        M_AXI_ACLK    : in  std_logic;
        M_AXI_ARESETN : in  std_logic;
        M_AXI_AWADDR  : out std_logic_vector(C_M_AXI_ADDR_WIDTH-1 downto 0);
        M_AXI_AWLEN   : out std_logic_vector(7 downto 0);
        M_AXI_AWSIZE  : out std_logic_vector(2 downto 0);
        M_AXI_AWBURST : out std_logic_vector(1 downto 0);
        M_AXI_AWLOCK  : out std_logic;
        M_AXI_AWCACHE : out std_logic_vector(3 downto 0);
        M_AXI_AWPROT  : out std_logic_vector(2 downto 0);
        M_AXI_AWQOS   : out std_logic_vector(3 downto 0);
        M_AXI_AWVALID : out std_logic;
        M_AXI_AWREADY : in  std_logic;
        M_AXI_WDATA   : out std_logic_vector(C_M_AXI_DATA_WIDTH-1 downto 0);
        M_AXI_WSTRB   : out std_logic_vector(C_M_AXI_DATA_WIDTH/8-1 downto 0);
        M_AXI_WLAST   : out std_logic;
        M_AXI_WVALID  : out std_logic;
        M_AXI_WREADY  : in  std_logic;
        M_AXI_BRESP   : in  std_logic_vector(1 downto 0);
        M_AXI_BVALID  : in  std_logic;
        M_AXI_BREADY  : out std_logic;
        M_AXI_ARADDR  : out std_logic_vector(C_M_AXI_ADDR_WIDTH-1 downto 0);
        M_AXI_ARLEN   : out std_logic_vector(7 downto 0);
        M_AXI_ARSIZE  : out std_logic_vector(2 downto 0);
        M_AXI_ARBURST : out std_logic_vector(1 downto 0);
        M_AXI_ARLOCK  : out std_logic;
        M_AXI_ARCACHE : out std_logic_vector(3 downto 0);
        M_AXI_ARPROT  : out std_logic_vector(2 downto 0);
        M_AXI_ARQOS   : out std_logic_vector(3 downto 0);
        M_AXI_ARVALID : out std_logic;
        M_AXI_ARREADY : in  std_logic;
        M_AXI_RDATA   : in  std_logic_vector(C_M_AXI_DATA_WIDTH-1 downto 0);
        M_AXI_RRESP   : in  std_logic_vector(1 downto 0);
        M_AXI_RLAST   : in  std_logic;
        M_AXI_RVALID  : in  std_logic;
        M_AXI_RREADY  : out std_logic
    );
end shotzombie_v1_0_M00_AXI;

architecture rtl of shotzombie_v1_0_M00_AXI is
    type state_t is (S_IDLE, S_ADDR_DATA, S_RESP);
    signal state   : state_t := S_IDLE;

    signal awaddr  : std_logic_vector(C_M_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal wdata   : std_logic_vector(C_M_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
    signal awvalid : std_logic := '0';
    signal wvalid  : std_logic := '0';
    signal bready  : std_logic := '0';
    signal s_done  : std_logic := '0';
    signal s_err   : std_logic := '0';
begin
    -- fixed write attributes: single 32-bit beat, INCR, normal non-cacheable bufferable
    M_AXI_AWADDR  <= awaddr;
    M_AXI_AWLEN   <= (others => '0');
    M_AXI_AWSIZE  <= std_logic_vector(to_unsigned(2, 3));     -- 4 bytes
    M_AXI_AWBURST <= "01";
    M_AXI_AWLOCK  <= '0';
    M_AXI_AWCACHE <= "0011";
    M_AXI_AWPROT  <= "000";
    M_AXI_AWQOS   <= "0000";
    M_AXI_AWVALID <= awvalid;
    M_AXI_WDATA   <= wdata;
    M_AXI_WSTRB   <= (others => '1');
    M_AXI_WLAST   <= '1';
    M_AXI_WVALID  <= wvalid;
    M_AXI_BREADY  <= bready;

    -- read channel unused
    M_AXI_ARADDR  <= (others => '0');
    M_AXI_ARLEN   <= (others => '0');
    M_AXI_ARSIZE  <= std_logic_vector(to_unsigned(2, 3));
    M_AXI_ARBURST <= "01";
    M_AXI_ARLOCK  <= '0';
    M_AXI_ARCACHE <= "0011";
    M_AXI_ARPROT  <= "000";
    M_AXI_ARQOS   <= "0000";
    M_AXI_ARVALID <= '0';
    M_AXI_RREADY  <= '1';

    busy  <= '0' when state = S_IDLE else '1';
    done  <= s_done;
    error <= s_err;

    process (M_AXI_ACLK)
        variable aw_ok, w_ok : std_logic;
    begin
        if rising_edge(M_AXI_ACLK) then
            if M_AXI_ARESETN = '0' then
                state   <= S_IDLE;
                awvalid <= '0';
                wvalid  <= '0';
                bready  <= '0';
                s_done  <= '0';
                s_err   <= '0';
            else
                s_done <= '0';
                s_err  <= '0';
                case state is
                    when S_IDLE =>
                        if start = '1' then
                            awaddr  <= wr_addr;
                            wdata   <= wr_data;
                            awvalid <= '1';
                            wvalid  <= '1';
                            state   <= S_ADDR_DATA;
                        end if;

                    when S_ADDR_DATA =>
                        -- AW and W are independent; drop each VALID after its handshake
                        aw_ok := not awvalid or M_AXI_AWREADY;
                        w_ok  := not wvalid  or M_AXI_WREADY;
                        if awvalid = '1' and M_AXI_AWREADY = '1' then
                            awvalid <= '0';
                        end if;
                        if wvalid = '1' and M_AXI_WREADY = '1' then
                            wvalid <= '0';
                        end if;
                        if aw_ok = '1' and w_ok = '1' then
                            bready <= '1';
                            state  <= S_RESP;
                        end if;

                    when S_RESP =>
                        if M_AXI_BVALID = '1' then
                            bready <= '0';
                            s_done <= '1';
                            s_err  <= M_AXI_BRESP(1);
                            state  <= S_IDLE;
                        end if;
                end case;
            end if;
        end if;
    end process;
end rtl;
