-- Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
-- Date        : Thu Dec 17 14:43:55 2026
-- Host        : F223-PC10 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/user/Desktop/final_project/shotzombie/hw/vivado/zombie_hw/zombie_hw.srcs/sources_1/bd/design_1/ip/design_1_shotzombie_0_0/design_1_shotzombie_0_0_sim_netlist.vhdl
-- Design      : design_1_shotzombie_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_btn_debounce is
  port (
    stable_d : out STD_LOGIC;
    stable_reg_0 : out STD_LOGIC;
    s_overflow2 : out STD_LOGIC;
    DIC : out STD_LOGIC_VECTOR ( 0 to 0 );
    rst : in STD_LOGIC;
    btn : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    \wdata_reg[25]\ : in STD_LOGIC;
    stable_d_0 : in STD_LOGIC;
    stable_d_1 : in STD_LOGIC;
    \cnt[0]_i_2\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_btn_debounce : entity is "btn_debounce";
end design_1_shotzombie_0_0_btn_debounce;

architecture STRUCTURE of design_1_shotzombie_0_0_btn_debounce is
  signal \cnt[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_3__0_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_4_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_5_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_6_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_7_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \cnt_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \^stable_d\ : STD_LOGIC;
  signal stable_i_1_n_0 : STD_LOGIC;
  signal \^stable_reg_0\ : STD_LOGIC;
  signal sync_0 : STD_LOGIC;
  signal sync_1 : STD_LOGIC;
  signal \NLW_cnt_reg[16]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
begin
  stable_d <= \^stable_d\;
  stable_reg_0 <= \^stable_reg_0\;
\cnt[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA8A8FFFFFFFFFF"
    )
        port map (
      I0 => \cnt[0]_i_3__0_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_4_n_0\,
      I3 => \^stable_reg_0\,
      I4 => sync_1,
      I5 => s00_axi_aresetn,
      O => \cnt[0]_i_1__0_n_0\
    );
\cnt[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"22F2FFFF22F222F2"
    )
        port map (
      I0 => \^stable_reg_0\,
      I1 => \^stable_d\,
      I2 => \wdata_reg[25]\,
      I3 => stable_d_0,
      I4 => stable_d_1,
      I5 => \cnt[0]_i_2\,
      O => s_overflow2
    );
\cnt[0]_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => cnt_reg(17),
      I1 => cnt_reg(16),
      I2 => cnt_reg(19),
      I3 => cnt_reg(18),
      O => \cnt[0]_i_3__0_n_0\
    );
\cnt[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => cnt_reg(14),
      I1 => cnt_reg(10),
      I2 => cnt_reg(13),
      I3 => cnt_reg(12),
      I4 => cnt_reg(11),
      I5 => \cnt[0]_i_6_n_0\,
      O => \cnt[0]_i_4_n_0\
    );
\cnt[0]_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \cnt[0]_i_5_n_0\
    );
\cnt[0]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => cnt_reg(9),
      I1 => \cnt[0]_i_7_n_0\,
      I2 => cnt_reg(7),
      I3 => cnt_reg(6),
      I4 => cnt_reg(8),
      O => \cnt[0]_i_6_n_0\
    );
\cnt[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(5),
      I5 => cnt_reg(4),
      O => \cnt[0]_i_7_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2_n_7\,
      Q => cnt_reg(0),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \cnt_reg[0]_i_2_n_0\,
      CO(2) => \cnt_reg[0]_i_2_n_1\,
      CO(1) => \cnt_reg[0]_i_2_n_2\,
      CO(0) => \cnt_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \cnt_reg[0]_i_2_n_4\,
      O(2) => \cnt_reg[0]_i_2_n_5\,
      O(1) => \cnt_reg[0]_i_2_n_6\,
      O(0) => \cnt_reg[0]_i_2_n_7\,
      S(3 downto 1) => cnt_reg(3 downto 1),
      S(0) => \cnt[0]_i_5_n_0\
    );
\cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1_n_5\,
      Q => cnt_reg(10),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1_n_4\,
      Q => cnt_reg(11),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1_n_7\,
      Q => cnt_reg(12),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[8]_i_1_n_0\,
      CO(3) => \cnt_reg[12]_i_1_n_0\,
      CO(2) => \cnt_reg[12]_i_1_n_1\,
      CO(1) => \cnt_reg[12]_i_1_n_2\,
      CO(0) => \cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[12]_i_1_n_4\,
      O(2) => \cnt_reg[12]_i_1_n_5\,
      O(1) => \cnt_reg[12]_i_1_n_6\,
      O(0) => \cnt_reg[12]_i_1_n_7\,
      S(3 downto 0) => cnt_reg(15 downto 12)
    );
\cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1_n_6\,
      Q => cnt_reg(13),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1_n_5\,
      Q => cnt_reg(14),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1_n_4\,
      Q => cnt_reg(15),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1_n_7\,
      Q => cnt_reg(16),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[12]_i_1_n_0\,
      CO(3) => \NLW_cnt_reg[16]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \cnt_reg[16]_i_1_n_1\,
      CO(1) => \cnt_reg[16]_i_1_n_2\,
      CO(0) => \cnt_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[16]_i_1_n_4\,
      O(2) => \cnt_reg[16]_i_1_n_5\,
      O(1) => \cnt_reg[16]_i_1_n_6\,
      O(0) => \cnt_reg[16]_i_1_n_7\,
      S(3 downto 0) => cnt_reg(19 downto 16)
    );
\cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1_n_6\,
      Q => cnt_reg(17),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1_n_5\,
      Q => cnt_reg(18),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1_n_4\,
      Q => cnt_reg(19),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2_n_6\,
      Q => cnt_reg(1),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2_n_5\,
      Q => cnt_reg(2),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2_n_4\,
      Q => cnt_reg(3),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1_n_7\,
      Q => cnt_reg(4),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[0]_i_2_n_0\,
      CO(3) => \cnt_reg[4]_i_1_n_0\,
      CO(2) => \cnt_reg[4]_i_1_n_1\,
      CO(1) => \cnt_reg[4]_i_1_n_2\,
      CO(0) => \cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[4]_i_1_n_4\,
      O(2) => \cnt_reg[4]_i_1_n_5\,
      O(1) => \cnt_reg[4]_i_1_n_6\,
      O(0) => \cnt_reg[4]_i_1_n_7\,
      S(3 downto 0) => cnt_reg(7 downto 4)
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1_n_6\,
      Q => cnt_reg(5),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1_n_5\,
      Q => cnt_reg(6),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1_n_4\,
      Q => cnt_reg(7),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1_n_7\,
      Q => cnt_reg(8),
      R => \cnt[0]_i_1__0_n_0\
    );
\cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[4]_i_1_n_0\,
      CO(3) => \cnt_reg[8]_i_1_n_0\,
      CO(2) => \cnt_reg[8]_i_1_n_1\,
      CO(1) => \cnt_reg[8]_i_1_n_2\,
      CO(0) => \cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[8]_i_1_n_4\,
      O(2) => \cnt_reg[8]_i_1_n_5\,
      O(1) => \cnt_reg[8]_i_1_n_6\,
      O(0) => \cnt_reg[8]_i_1_n_7\,
      S(3 downto 0) => cnt_reg(11 downto 8)
    );
\cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1_n_6\,
      Q => cnt_reg(9),
      R => \cnt[0]_i_1__0_n_0\
    );
mem_reg_0_15_24_29_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DD0D"
    )
        port map (
      I0 => \^stable_reg_0\,
      I1 => \^stable_d\,
      I2 => \wdata_reg[25]\,
      I3 => stable_d_0,
      O => DIC(0)
    );
stable_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \^stable_reg_0\,
      Q => \^stable_d\,
      R => rst
    );
stable_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF1FE000"
    )
        port map (
      I0 => \cnt[0]_i_4_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_3__0_n_0\,
      I3 => sync_1,
      I4 => \^stable_reg_0\,
      O => stable_i_1_n_0
    );
stable_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => stable_i_1_n_0,
      Q => \^stable_reg_0\,
      R => rst
    );
sync_0_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => btn(0),
      Q => sync_0,
      R => rst
    );
sync_1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sync_0,
      Q => sync_1,
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_btn_debounce_0 is
  port (
    stable_d : out STD_LOGIC;
    stable_reg_0 : out STD_LOGIC;
    DIC : out STD_LOGIC_VECTOR ( 0 to 0 );
    stable_d_reg_0 : out STD_LOGIC;
    rst : in STD_LOGIC;
    btn : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    stable_d_0 : in STD_LOGIC;
    btn_level : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aresetn : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_btn_debounce_0 : entity is "btn_debounce";
end design_1_shotzombie_0_0_btn_debounce_0;

architecture STRUCTURE of design_1_shotzombie_0_0_btn_debounce_0 is
  signal \cnt[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_3__1_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_4__0_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_5__0_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_6__0_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_7__0_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \cnt_reg[0]_i_2__0_n_0\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_1\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_2\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_3\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_4\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_5\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_6\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__0_n_7\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_0\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_1\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_2\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_3\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_4\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_5\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_6\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__0_n_7\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_1\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_2\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_3\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_4\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_5\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_6\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__0_n_7\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_1\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_2\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_3\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_4\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_5\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_6\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__0_n_7\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_0\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_1\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_2\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_3\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_4\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_5\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_6\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__0_n_7\ : STD_LOGIC;
  signal \^stable_d\ : STD_LOGIC;
  signal \stable_i_1__0_n_0\ : STD_LOGIC;
  signal \^stable_reg_0\ : STD_LOGIC;
  signal sync_0_reg_n_0 : STD_LOGIC;
  signal sync_1_reg_n_0 : STD_LOGIC;
  signal \NLW_cnt_reg[16]_i_1__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
begin
  stable_d <= \^stable_d\;
  stable_reg_0 <= \^stable_reg_0\;
\cnt[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA8A8FFFFFFFFFF"
    )
        port map (
      I0 => \cnt[0]_i_3__1_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_4__0_n_0\,
      I3 => \^stable_reg_0\,
      I4 => sync_1_reg_n_0,
      I5 => s00_axi_aresetn,
      O => \cnt[0]_i_1__1_n_0\
    );
\cnt[0]_i_3__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => cnt_reg(17),
      I1 => cnt_reg(16),
      I2 => cnt_reg(19),
      I3 => cnt_reg(18),
      O => \cnt[0]_i_3__1_n_0\
    );
\cnt[0]_i_4__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => cnt_reg(14),
      I1 => cnt_reg(10),
      I2 => cnt_reg(13),
      I3 => cnt_reg(12),
      I4 => cnt_reg(11),
      I5 => \cnt[0]_i_6__0_n_0\,
      O => \cnt[0]_i_4__0_n_0\
    );
\cnt[0]_i_5__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \cnt[0]_i_5__0_n_0\
    );
\cnt[0]_i_6__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => cnt_reg(9),
      I1 => \cnt[0]_i_7__0_n_0\,
      I2 => cnt_reg(7),
      I3 => cnt_reg(6),
      I4 => cnt_reg(8),
      O => \cnt[0]_i_6__0_n_0\
    );
\cnt[0]_i_7__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(5),
      I5 => cnt_reg(4),
      O => \cnt[0]_i_7__0_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__0_n_7\,
      Q => cnt_reg(0),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[0]_i_2__0\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \cnt_reg[0]_i_2__0_n_0\,
      CO(2) => \cnt_reg[0]_i_2__0_n_1\,
      CO(1) => \cnt_reg[0]_i_2__0_n_2\,
      CO(0) => \cnt_reg[0]_i_2__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \cnt_reg[0]_i_2__0_n_4\,
      O(2) => \cnt_reg[0]_i_2__0_n_5\,
      O(1) => \cnt_reg[0]_i_2__0_n_6\,
      O(0) => \cnt_reg[0]_i_2__0_n_7\,
      S(3 downto 1) => cnt_reg(3 downto 1),
      S(0) => \cnt[0]_i_5__0_n_0\
    );
\cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__0_n_5\,
      Q => cnt_reg(10),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__0_n_4\,
      Q => cnt_reg(11),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__0_n_7\,
      Q => cnt_reg(12),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[12]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[8]_i_1__0_n_0\,
      CO(3) => \cnt_reg[12]_i_1__0_n_0\,
      CO(2) => \cnt_reg[12]_i_1__0_n_1\,
      CO(1) => \cnt_reg[12]_i_1__0_n_2\,
      CO(0) => \cnt_reg[12]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[12]_i_1__0_n_4\,
      O(2) => \cnt_reg[12]_i_1__0_n_5\,
      O(1) => \cnt_reg[12]_i_1__0_n_6\,
      O(0) => \cnt_reg[12]_i_1__0_n_7\,
      S(3 downto 0) => cnt_reg(15 downto 12)
    );
\cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__0_n_6\,
      Q => cnt_reg(13),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__0_n_5\,
      Q => cnt_reg(14),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__0_n_4\,
      Q => cnt_reg(15),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__0_n_7\,
      Q => cnt_reg(16),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[16]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[12]_i_1__0_n_0\,
      CO(3) => \NLW_cnt_reg[16]_i_1__0_CO_UNCONNECTED\(3),
      CO(2) => \cnt_reg[16]_i_1__0_n_1\,
      CO(1) => \cnt_reg[16]_i_1__0_n_2\,
      CO(0) => \cnt_reg[16]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[16]_i_1__0_n_4\,
      O(2) => \cnt_reg[16]_i_1__0_n_5\,
      O(1) => \cnt_reg[16]_i_1__0_n_6\,
      O(0) => \cnt_reg[16]_i_1__0_n_7\,
      S(3 downto 0) => cnt_reg(19 downto 16)
    );
\cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__0_n_6\,
      Q => cnt_reg(17),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__0_n_5\,
      Q => cnt_reg(18),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__0_n_4\,
      Q => cnt_reg(19),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__0_n_6\,
      Q => cnt_reg(1),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__0_n_5\,
      Q => cnt_reg(2),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__0_n_4\,
      Q => cnt_reg(3),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__0_n_7\,
      Q => cnt_reg(4),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[4]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[0]_i_2__0_n_0\,
      CO(3) => \cnt_reg[4]_i_1__0_n_0\,
      CO(2) => \cnt_reg[4]_i_1__0_n_1\,
      CO(1) => \cnt_reg[4]_i_1__0_n_2\,
      CO(0) => \cnt_reg[4]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[4]_i_1__0_n_4\,
      O(2) => \cnt_reg[4]_i_1__0_n_5\,
      O(1) => \cnt_reg[4]_i_1__0_n_6\,
      O(0) => \cnt_reg[4]_i_1__0_n_7\,
      S(3 downto 0) => cnt_reg(7 downto 4)
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__0_n_6\,
      Q => cnt_reg(5),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__0_n_5\,
      Q => cnt_reg(6),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__0_n_4\,
      Q => cnt_reg(7),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__0_n_7\,
      Q => cnt_reg(8),
      R => \cnt[0]_i_1__1_n_0\
    );
\cnt_reg[8]_i_1__0\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[4]_i_1__0_n_0\,
      CO(3) => \cnt_reg[8]_i_1__0_n_0\,
      CO(2) => \cnt_reg[8]_i_1__0_n_1\,
      CO(1) => \cnt_reg[8]_i_1__0_n_2\,
      CO(0) => \cnt_reg[8]_i_1__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[8]_i_1__0_n_4\,
      O(2) => \cnt_reg[8]_i_1__0_n_5\,
      O(1) => \cnt_reg[8]_i_1__0_n_6\,
      O(0) => \cnt_reg[8]_i_1__0_n_7\,
      S(3 downto 0) => cnt_reg(11 downto 8)
    );
\cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__0_n_6\,
      Q => cnt_reg(9),
      R => \cnt[0]_i_1__1_n_0\
    );
mem_reg_0_15_24_29_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4044"
    )
        port map (
      I0 => \^stable_d\,
      I1 => \^stable_reg_0\,
      I2 => stable_d_0,
      I3 => btn_level(0),
      O => DIC(0)
    );
stable_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \^stable_reg_0\,
      Q => \^stable_d\,
      R => rst
    );
\stable_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF1FE000"
    )
        port map (
      I0 => \cnt[0]_i_4__0_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_3__1_n_0\,
      I3 => sync_1_reg_n_0,
      I4 => \^stable_reg_0\,
      O => \stable_i_1__0_n_0\
    );
stable_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \stable_i_1__0_n_0\,
      Q => \^stable_reg_0\,
      R => rst
    );
sync_0_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => btn(0),
      Q => sync_0_reg_n_0,
      R => rst
    );
sync_1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sync_0_reg_n_0,
      Q => sync_1_reg_n_0,
      R => rst
    );
\wr_ptr[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4F44"
    )
        port map (
      I0 => \^stable_d\,
      I1 => \^stable_reg_0\,
      I2 => stable_d_0,
      I3 => btn_level(0),
      O => stable_d_reg_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_btn_debounce_1 is
  port (
    stable_d : out STD_LOGIC;
    stable_reg_0 : out STD_LOGIC;
    p_0_in : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    push : out STD_LOGIC;
    stable_reg_1 : out STD_LOGIC;
    rst : in STD_LOGIC;
    btn : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    fifo_clr : in STD_LOGIC;
    \wr_ptr_reg[3]\ : in STD_LOGIC;
    \wr_ptr_reg[3]_0\ : in STD_LOGIC;
    enable : in STD_LOGIC;
    \wr_ptr_reg[3]_1\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_btn_debounce_1 : entity is "btn_debounce";
end design_1_shotzombie_0_0_btn_debounce_1;

architecture STRUCTURE of design_1_shotzombie_0_0_btn_debounce_1 is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \cnt[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_3__2_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_4__1_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_5__1_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_6__1_n_0\ : STD_LOGIC;
  signal \cnt[0]_i_7__1_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 19 downto 0 );
  signal \cnt_reg[0]_i_2__1_n_0\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_1\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_2\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_3\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_4\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_5\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_6\ : STD_LOGIC;
  signal \cnt_reg[0]_i_2__1_n_7\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_0\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_1\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_2\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_3\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_4\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_5\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_6\ : STD_LOGIC;
  signal \cnt_reg[12]_i_1__1_n_7\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_1\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_2\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_3\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_4\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_5\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_6\ : STD_LOGIC;
  signal \cnt_reg[16]_i_1__1_n_7\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_0\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_1\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_2\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_3\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_4\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_5\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_6\ : STD_LOGIC;
  signal \cnt_reg[4]_i_1__1_n_7\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_0\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_1\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_2\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_3\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_4\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_5\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_6\ : STD_LOGIC;
  signal \cnt_reg[8]_i_1__1_n_7\ : STD_LOGIC;
  signal \^stable_d\ : STD_LOGIC;
  signal \stable_i_1__1_n_0\ : STD_LOGIC;
  signal \^stable_reg_0\ : STD_LOGIC;
  signal sync_0_reg_n_0 : STD_LOGIC;
  signal sync_1_reg_n_0 : STD_LOGIC;
  signal \NLW_cnt_reg[16]_i_1__1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[4]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of s_overflow_i_2 : label is "soft_lutpair0";
begin
  E(0) <= \^e\(0);
  stable_d <= \^stable_d\;
  stable_reg_0 <= \^stable_reg_0\;
\cnt[0]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA8A8FFFFFFFFFF"
    )
        port map (
      I0 => \cnt[0]_i_3__2_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_4__1_n_0\,
      I3 => \^stable_reg_0\,
      I4 => sync_1_reg_n_0,
      I5 => s00_axi_aresetn,
      O => \cnt[0]_i_1__2_n_0\
    );
\cnt[0]_i_3__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => cnt_reg(17),
      I1 => cnt_reg(16),
      I2 => cnt_reg(19),
      I3 => cnt_reg(18),
      O => \cnt[0]_i_3__2_n_0\
    );
\cnt[0]_i_4__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => cnt_reg(14),
      I1 => cnt_reg(10),
      I2 => cnt_reg(13),
      I3 => cnt_reg(12),
      I4 => cnt_reg(11),
      I5 => \cnt[0]_i_6__1_n_0\,
      O => \cnt[0]_i_4__1_n_0\
    );
\cnt[0]_i_5__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => \cnt[0]_i_5__1_n_0\
    );
\cnt[0]_i_6__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => cnt_reg(9),
      I1 => \cnt[0]_i_7__1_n_0\,
      I2 => cnt_reg(7),
      I3 => cnt_reg(6),
      I4 => cnt_reg(8),
      O => \cnt[0]_i_6__1_n_0\
    );
\cnt[0]_i_7__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(3),
      I2 => cnt_reg(0),
      I3 => cnt_reg(1),
      I4 => cnt_reg(5),
      I5 => cnt_reg(4),
      O => \cnt[0]_i_7__1_n_0\
    );
\cnt[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F200"
    )
        port map (
      I0 => \^stable_reg_0\,
      I1 => \^stable_d\,
      I2 => \wr_ptr_reg[3]_0\,
      I3 => enable,
      O => stable_reg_1
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__1_n_7\,
      Q => cnt_reg(0),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[0]_i_2__1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \cnt_reg[0]_i_2__1_n_0\,
      CO(2) => \cnt_reg[0]_i_2__1_n_1\,
      CO(1) => \cnt_reg[0]_i_2__1_n_2\,
      CO(0) => \cnt_reg[0]_i_2__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \cnt_reg[0]_i_2__1_n_4\,
      O(2) => \cnt_reg[0]_i_2__1_n_5\,
      O(1) => \cnt_reg[0]_i_2__1_n_6\,
      O(0) => \cnt_reg[0]_i_2__1_n_7\,
      S(3 downto 1) => cnt_reg(3 downto 1),
      S(0) => \cnt[0]_i_5__1_n_0\
    );
\cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__1_n_5\,
      Q => cnt_reg(10),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__1_n_4\,
      Q => cnt_reg(11),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__1_n_7\,
      Q => cnt_reg(12),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[12]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[8]_i_1__1_n_0\,
      CO(3) => \cnt_reg[12]_i_1__1_n_0\,
      CO(2) => \cnt_reg[12]_i_1__1_n_1\,
      CO(1) => \cnt_reg[12]_i_1__1_n_2\,
      CO(0) => \cnt_reg[12]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[12]_i_1__1_n_4\,
      O(2) => \cnt_reg[12]_i_1__1_n_5\,
      O(1) => \cnt_reg[12]_i_1__1_n_6\,
      O(0) => \cnt_reg[12]_i_1__1_n_7\,
      S(3 downto 0) => cnt_reg(15 downto 12)
    );
\cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__1_n_6\,
      Q => cnt_reg(13),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__1_n_5\,
      Q => cnt_reg(14),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[12]_i_1__1_n_4\,
      Q => cnt_reg(15),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__1_n_7\,
      Q => cnt_reg(16),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[16]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[12]_i_1__1_n_0\,
      CO(3) => \NLW_cnt_reg[16]_i_1__1_CO_UNCONNECTED\(3),
      CO(2) => \cnt_reg[16]_i_1__1_n_1\,
      CO(1) => \cnt_reg[16]_i_1__1_n_2\,
      CO(0) => \cnt_reg[16]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[16]_i_1__1_n_4\,
      O(2) => \cnt_reg[16]_i_1__1_n_5\,
      O(1) => \cnt_reg[16]_i_1__1_n_6\,
      O(0) => \cnt_reg[16]_i_1__1_n_7\,
      S(3 downto 0) => cnt_reg(19 downto 16)
    );
\cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__1_n_6\,
      Q => cnt_reg(17),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__1_n_5\,
      Q => cnt_reg(18),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[16]_i_1__1_n_4\,
      Q => cnt_reg(19),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__1_n_6\,
      Q => cnt_reg(1),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__1_n_5\,
      Q => cnt_reg(2),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_i_2__1_n_4\,
      Q => cnt_reg(3),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__1_n_7\,
      Q => cnt_reg(4),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[4]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[0]_i_2__1_n_0\,
      CO(3) => \cnt_reg[4]_i_1__1_n_0\,
      CO(2) => \cnt_reg[4]_i_1__1_n_1\,
      CO(1) => \cnt_reg[4]_i_1__1_n_2\,
      CO(0) => \cnt_reg[4]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[4]_i_1__1_n_4\,
      O(2) => \cnt_reg[4]_i_1__1_n_5\,
      O(1) => \cnt_reg[4]_i_1__1_n_6\,
      O(0) => \cnt_reg[4]_i_1__1_n_7\,
      S(3 downto 0) => cnt_reg(7 downto 4)
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__1_n_6\,
      Q => cnt_reg(5),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__1_n_5\,
      Q => cnt_reg(6),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[4]_i_1__1_n_4\,
      Q => cnt_reg(7),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__1_n_7\,
      Q => cnt_reg(8),
      R => \cnt[0]_i_1__2_n_0\
    );
\cnt_reg[8]_i_1__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cnt_reg[4]_i_1__1_n_0\,
      CO(3) => \cnt_reg[8]_i_1__1_n_0\,
      CO(2) => \cnt_reg[8]_i_1__1_n_1\,
      CO(1) => \cnt_reg[8]_i_1__1_n_2\,
      CO(0) => \cnt_reg[8]_i_1__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \cnt_reg[8]_i_1__1_n_4\,
      O(2) => \cnt_reg[8]_i_1__1_n_5\,
      O(1) => \cnt_reg[8]_i_1__1_n_6\,
      O(0) => \cnt_reg[8]_i_1__1_n_7\,
      S(3 downto 0) => cnt_reg(11 downto 8)
    );
\cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[8]_i_1__1_n_6\,
      Q => cnt_reg(9),
      R => \cnt[0]_i_1__2_n_0\
    );
mem_reg_0_15_0_5_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^e\(0),
      I1 => s00_axi_aresetn,
      I2 => fifo_clr,
      O => p_0_in
    );
s_overflow_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00008A88"
    )
        port map (
      I0 => enable,
      I1 => \wr_ptr_reg[3]_0\,
      I2 => \^stable_d\,
      I3 => \^stable_reg_0\,
      I4 => \wr_ptr_reg[3]\,
      O => push
    );
stable_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \^stable_reg_0\,
      Q => \^stable_d\,
      R => rst
    );
\stable_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF1FE000"
    )
        port map (
      I0 => \cnt[0]_i_4__1_n_0\,
      I1 => cnt_reg(15),
      I2 => \cnt[0]_i_3__2_n_0\,
      I3 => sync_1_reg_n_0,
      I4 => \^stable_reg_0\,
      O => \stable_i_1__1_n_0\
    );
stable_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \stable_i_1__1_n_0\,
      Q => \^stable_reg_0\,
      R => rst
    );
sync_0_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => btn(0),
      Q => sync_0_reg_n_0,
      R => rst
    );
sync_1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sync_0_reg_n_0,
      Q => sync_1_reg_n_0,
      R => rst
    );
\wr_ptr[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055040000"
    )
        port map (
      I0 => \wr_ptr_reg[3]\,
      I1 => \^stable_reg_0\,
      I2 => \^stable_d\,
      I3 => \wr_ptr_reg[3]_0\,
      I4 => enable,
      I5 => \wr_ptr_reg[3]_1\,
      O => \^e\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_event_fifo is
  port (
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    \cnt_reg[0]_0\ : out STD_LOGIC;
    \cnt_reg[4]_0\ : out STD_LOGIC;
    \cnt_reg[3]_0\ : out STD_LOGIC;
    \cnt_reg[2]_0\ : out STD_LOGIC;
    \cnt_reg[1]_0\ : out STD_LOGIC;
    \cnt_reg[0]_1\ : out STD_LOGIC;
    stable_reg : out STD_LOGIC;
    ev_empty : out STD_LOGIC;
    s_overflow_reg : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    p_0_in : in STD_LOGIC;
    ms_cnt_reg : in STD_LOGIC_VECTOR ( 27 downto 0 );
    DIC : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \cnt_reg[0]_2\ : in STD_LOGIC;
    fifo_rst : in STD_LOGIC;
    do_rd : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    \cnt_reg[4]_1\ : in STD_LOGIC;
    \cnt_reg[4]_2\ : in STD_LOGIC;
    \cnt_reg[4]_3\ : in STD_LOGIC;
    btn_level : in STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    dma_en : in STD_LOGIC;
    push : in STD_LOGIC;
    s_overflow : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_event_fifo : entity is "event_fifo";
end design_1_shotzombie_0_0_event_fifo;

architecture STRUCTURE of design_1_shotzombie_0_0_event_fifo is
  signal \^d\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \^cnt_reg[0]_0\ : STD_LOGIC;
  signal \^cnt_reg[0]_1\ : STD_LOGIC;
  signal \^cnt_reg[1]_0\ : STD_LOGIC;
  signal \^cnt_reg[2]_0\ : STD_LOGIC;
  signal \^cnt_reg[3]_0\ : STD_LOGIC;
  signal \^cnt_reg[4]_0\ : STD_LOGIC;
  signal \^ev_empty\ : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal plusOp_0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rd_ptr : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal wr_ptr_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal NLW_mem_reg_0_15_0_5_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_12_17_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_18_23_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_24_29_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_30_31_DOB_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_30_31_DOC_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_30_31_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_mem_reg_0_15_6_11_DOD_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[2]_i_1\ : label is "soft_lutpair2";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_0_5 : label is "";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of mem_reg_0_15_0_5 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of mem_reg_0_15_0_5 : label is 15;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of mem_reg_0_15_0_5 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of mem_reg_0_15_0_5 : label is 5;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_12_17 : label is "";
  attribute ram_addr_begin of mem_reg_0_15_12_17 : label is 0;
  attribute ram_addr_end of mem_reg_0_15_12_17 : label is 15;
  attribute ram_slice_begin of mem_reg_0_15_12_17 : label is 12;
  attribute ram_slice_end of mem_reg_0_15_12_17 : label is 17;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_18_23 : label is "";
  attribute ram_addr_begin of mem_reg_0_15_18_23 : label is 0;
  attribute ram_addr_end of mem_reg_0_15_18_23 : label is 15;
  attribute ram_slice_begin of mem_reg_0_15_18_23 : label is 18;
  attribute ram_slice_end of mem_reg_0_15_18_23 : label is 23;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_24_29 : label is "";
  attribute ram_addr_begin of mem_reg_0_15_24_29 : label is 0;
  attribute ram_addr_end of mem_reg_0_15_24_29 : label is 15;
  attribute ram_slice_begin of mem_reg_0_15_24_29 : label is 24;
  attribute ram_slice_end of mem_reg_0_15_24_29 : label is 29;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_30_31 : label is "";
  attribute ram_addr_begin of mem_reg_0_15_30_31 : label is 0;
  attribute ram_addr_end of mem_reg_0_15_30_31 : label is 15;
  attribute ram_slice_begin of mem_reg_0_15_30_31 : label is 30;
  attribute ram_slice_end of mem_reg_0_15_30_31 : label is 31;
  attribute METHODOLOGY_DRC_VIOS of mem_reg_0_15_6_11 : label is "";
  attribute ram_addr_begin of mem_reg_0_15_6_11 : label is 0;
  attribute ram_addr_end of mem_reg_0_15_6_11 : label is 15;
  attribute ram_slice_begin of mem_reg_0_15_6_11 : label is 6;
  attribute ram_slice_end of mem_reg_0_15_6_11 : label is 11;
  attribute SOFT_HLUTNM of \rd_ptr[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rd_ptr[1]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rd_ptr[2]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rd_ptr[2]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \rd_ptr[3]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \wr_ptr[0]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \wr_ptr[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \wr_ptr[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \wr_ptr[3]_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \wr_ptr[3]_i_5\ : label is "soft_lutpair1";
begin
  D(31 downto 0) <= \^d\(31 downto 0);
  \cnt_reg[0]_0\ <= \^cnt_reg[0]_0\;
  \cnt_reg[0]_1\ <= \^cnt_reg[0]_1\;
  \cnt_reg[1]_0\ <= \^cnt_reg[1]_0\;
  \cnt_reg[2]_0\ <= \^cnt_reg[2]_0\;
  \cnt_reg[3]_0\ <= \^cnt_reg[3]_0\;
  \cnt_reg[4]_0\ <= \^cnt_reg[4]_0\;
  ev_empty <= \^ev_empty\;
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00AF00A000AF0CA0"
    )
        port map (
      I0 => btn_level(0),
      I1 => \^d\(2),
      I2 => Q(0),
      I3 => Q(1),
      I4 => dma_en,
      I5 => \^ev_empty\,
      O => stable_reg
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B4D2"
    )
        port map (
      I0 => do_rd,
      I1 => E(0),
      I2 => \^cnt_reg[1]_0\,
      I3 => \^cnt_reg[0]_0\,
      O => \cnt[1]_i_1_n_0\
    );
\cnt[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B4F0F0D2"
    )
        port map (
      I0 => do_rd,
      I1 => E(0),
      I2 => \^cnt_reg[2]_0\,
      I3 => \^cnt_reg[1]_0\,
      I4 => \^cnt_reg[0]_0\,
      O => \cnt[2]_i_1_n_0\
    );
\cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFEF08000010"
    )
        port map (
      I0 => \^cnt_reg[2]_0\,
      I1 => \^cnt_reg[0]_0\,
      I2 => do_rd,
      I3 => E(0),
      I4 => \^cnt_reg[1]_0\,
      I5 => \^cnt_reg[3]_0\,
      O => \cnt[3]_i_1_n_0\
    );
\cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFEFFFF80010000"
    )
        port map (
      I0 => \^cnt_reg[3]_0\,
      I1 => \^cnt_reg[2]_0\,
      I2 => \cnt[4]_i_2_n_0\,
      I3 => \^cnt_reg[1]_0\,
      I4 => \cnt_reg[4]_1\,
      I5 => \^cnt_reg[4]_0\,
      O => \cnt[4]_i_1_n_0\
    );
\cnt[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000200AAAAABAA"
    )
        port map (
      I0 => \^cnt_reg[0]_0\,
      I1 => do_rd,
      I2 => \cnt_reg[4]_2\,
      I3 => \cnt_reg[4]_3\,
      I4 => \^cnt_reg[0]_1\,
      I5 => \^cnt_reg[1]_0\,
      O => \cnt[4]_i_2_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt_reg[0]_2\,
      Q => \^cnt_reg[0]_0\,
      R => '0'
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt[1]_i_1_n_0\,
      Q => \^cnt_reg[1]_0\,
      R => fifo_rst
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt[2]_i_1_n_0\,
      Q => \^cnt_reg[2]_0\,
      R => fifo_rst
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt[3]_i_1_n_0\,
      Q => \^cnt_reg[3]_0\,
      R => fifo_rst
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \cnt[4]_i_1_n_0\,
      Q => \^cnt_reg[4]_0\,
      R => fifo_rst
    );
mem_reg_0_15_0_5: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => ms_cnt_reg(1 downto 0),
      DIB(1 downto 0) => ms_cnt_reg(3 downto 2),
      DIC(1 downto 0) => ms_cnt_reg(5 downto 4),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(1 downto 0),
      DOB(1 downto 0) => \^d\(3 downto 2),
      DOC(1 downto 0) => \^d\(5 downto 4),
      DOD(1 downto 0) => NLW_mem_reg_0_15_0_5_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
mem_reg_0_15_12_17: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => ms_cnt_reg(13 downto 12),
      DIB(1 downto 0) => ms_cnt_reg(15 downto 14),
      DIC(1 downto 0) => ms_cnt_reg(17 downto 16),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(13 downto 12),
      DOB(1 downto 0) => \^d\(15 downto 14),
      DOC(1 downto 0) => \^d\(17 downto 16),
      DOD(1 downto 0) => NLW_mem_reg_0_15_12_17_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
mem_reg_0_15_18_23: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => ms_cnt_reg(19 downto 18),
      DIB(1 downto 0) => ms_cnt_reg(21 downto 20),
      DIC(1 downto 0) => ms_cnt_reg(23 downto 22),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(19 downto 18),
      DOB(1 downto 0) => \^d\(21 downto 20),
      DOC(1 downto 0) => \^d\(23 downto 22),
      DOD(1 downto 0) => NLW_mem_reg_0_15_18_23_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
mem_reg_0_15_24_29: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => ms_cnt_reg(25 downto 24),
      DIB(1 downto 0) => ms_cnt_reg(27 downto 26),
      DIC(1 downto 0) => DIC(1 downto 0),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(25 downto 24),
      DOB(1 downto 0) => \^d\(27 downto 26),
      DOC(1 downto 0) => \^d\(29 downto 28),
      DOD(1 downto 0) => NLW_mem_reg_0_15_24_29_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
mem_reg_0_15_30_31: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => B"10",
      DIB(1 downto 0) => B"00",
      DIC(1 downto 0) => B"00",
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(31 downto 30),
      DOB(1 downto 0) => NLW_mem_reg_0_15_30_31_DOB_UNCONNECTED(1 downto 0),
      DOC(1 downto 0) => NLW_mem_reg_0_15_30_31_DOC_UNCONNECTED(1 downto 0),
      DOD(1 downto 0) => NLW_mem_reg_0_15_30_31_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
mem_reg_0_15_6_11: unisim.vcomponents.RAM32M
    generic map(
      INIT_A => X"0000000000000000",
      INIT_B => X"0000000000000000",
      INIT_C => X"0000000000000000",
      INIT_D => X"0000000000000000"
    )
        port map (
      ADDRA(4) => '0',
      ADDRA(3 downto 0) => rd_ptr(3 downto 0),
      ADDRB(4) => '0',
      ADDRB(3 downto 0) => rd_ptr(3 downto 0),
      ADDRC(4) => '0',
      ADDRC(3 downto 0) => rd_ptr(3 downto 0),
      ADDRD(4) => '0',
      ADDRD(3 downto 0) => wr_ptr_reg(3 downto 0),
      DIA(1 downto 0) => ms_cnt_reg(7 downto 6),
      DIB(1 downto 0) => ms_cnt_reg(9 downto 8),
      DIC(1 downto 0) => ms_cnt_reg(11 downto 10),
      DID(1 downto 0) => B"00",
      DOA(1 downto 0) => \^d\(7 downto 6),
      DOB(1 downto 0) => \^d\(9 downto 8),
      DOC(1 downto 0) => \^d\(11 downto 10),
      DOD(1 downto 0) => NLW_mem_reg_0_15_6_11_DOD_UNCONNECTED(1 downto 0),
      WCLK => s00_axi_aclk,
      WE => p_0_in
    );
\rd_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rd_ptr(0),
      O => plusOp_0(0)
    );
\rd_ptr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => rd_ptr(0),
      I1 => rd_ptr(1),
      O => plusOp_0(1)
    );
\rd_ptr[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => rd_ptr(0),
      I1 => rd_ptr(1),
      I2 => rd_ptr(2),
      O => plusOp_0(2)
    );
\rd_ptr[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \^cnt_reg[0]_0\,
      I1 => \^cnt_reg[1]_0\,
      I2 => \^cnt_reg[2]_0\,
      I3 => \^cnt_reg[4]_0\,
      I4 => \^cnt_reg[3]_0\,
      O => \^ev_empty\
    );
\rd_ptr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => rd_ptr(1),
      I1 => rd_ptr(0),
      I2 => rd_ptr(2),
      I3 => rd_ptr(3),
      O => plusOp_0(3)
    );
\rd_ptr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => do_rd,
      D => plusOp_0(0),
      Q => rd_ptr(0),
      R => fifo_rst
    );
\rd_ptr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => do_rd,
      D => plusOp_0(1),
      Q => rd_ptr(1),
      R => fifo_rst
    );
\rd_ptr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => do_rd,
      D => plusOp_0(2),
      Q => rd_ptr(2),
      R => fifo_rst
    );
\rd_ptr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => do_rd,
      D => plusOp_0(3),
      Q => rd_ptr(3),
      R => fifo_rst
    );
s_overflow_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \^cnt_reg[0]_1\,
      I1 => push,
      I2 => s_overflow,
      O => s_overflow_reg
    );
\wr_ptr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_ptr_reg(0),
      O => plusOp(0)
    );
\wr_ptr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => wr_ptr_reg(0),
      I1 => wr_ptr_reg(1),
      O => plusOp(1)
    );
\wr_ptr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => wr_ptr_reg(0),
      I1 => wr_ptr_reg(1),
      I2 => wr_ptr_reg(2),
      O => plusOp(2)
    );
\wr_ptr[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => wr_ptr_reg(1),
      I1 => wr_ptr_reg(0),
      I2 => wr_ptr_reg(2),
      I3 => wr_ptr_reg(3),
      O => plusOp(3)
    );
\wr_ptr[3]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \^cnt_reg[0]_0\,
      I1 => \^cnt_reg[1]_0\,
      I2 => \^cnt_reg[2]_0\,
      I3 => \^cnt_reg[3]_0\,
      I4 => \^cnt_reg[4]_0\,
      O => \^cnt_reg[0]_1\
    );
\wr_ptr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => plusOp(0),
      Q => wr_ptr_reg(0),
      R => fifo_rst
    );
\wr_ptr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => plusOp(1),
      Q => wr_ptr_reg(1),
      R => fifo_rst
    );
\wr_ptr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => plusOp(2),
      Q => wr_ptr_reg(2),
      R => fifo_rst
    );
\wr_ptr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => plusOp(3),
      Q => wr_ptr_reg(3),
      R => fifo_rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_lockout_timer is
  port (
    remaining_reg : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aresetn_0 : out STD_LOGIC;
    \reg_ctrl_reg[0]\ : out STD_LOGIC;
    \remaining_reg[13]_0\ : out STD_LOGIC;
    rst : in STD_LOGIC;
    O : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \remaining_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \remaining_reg[11]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \remaining_reg[15]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    fifo_clr : in STD_LOGIC;
    ev_count : in STD_LOGIC_VECTOR ( 0 to 0 );
    do_rd : in STD_LOGIC;
    s_overflow2 : in STD_LOGIC;
    enable : in STD_LOGIC;
    ev_full : in STD_LOGIC;
    \remaining_reg[0]_0\ : in STD_LOGIC;
    lock_trig : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_lockout_timer : entity is "lockout_timer";
end design_1_shotzombie_0_0_lockout_timer;

architecture STRUCTURE of design_1_shotzombie_0_0_lockout_timer is
  signal \led[7]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \led[7]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \led[7]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \led[7]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \^reg_ctrl_reg[0]\ : STD_LOGIC;
  signal \remaining[0]_i_1_n_0\ : STD_LOGIC;
  signal \^remaining_reg\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^remaining_reg[13]_0\ : STD_LOGIC;
begin
  \reg_ctrl_reg[0]\ <= \^reg_ctrl_reg[0]\;
  remaining_reg(15 downto 0) <= \^remaining_reg\(15 downto 0);
  \remaining_reg[13]_0\ <= \^remaining_reg[13]_0\;
\cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0408"
    )
        port map (
      I0 => \^reg_ctrl_reg[0]\,
      I1 => s00_axi_aresetn,
      I2 => fifo_clr,
      I3 => ev_count(0),
      O => s00_axi_aresetn_0
    );
\cnt[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA9AAA"
    )
        port map (
      I0 => do_rd,
      I1 => \^remaining_reg[13]_0\,
      I2 => s_overflow2,
      I3 => enable,
      I4 => ev_full,
      O => \^reg_ctrl_reg[0]\
    );
\led[7]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \led[7]_INST_0_i_2_n_0\,
      I1 => \led[7]_INST_0_i_3_n_0\,
      I2 => \led[7]_INST_0_i_4_n_0\,
      I3 => \led[7]_INST_0_i_5_n_0\,
      O => \^remaining_reg[13]_0\
    );
\led[7]_INST_0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^remaining_reg\(13),
      I1 => \^remaining_reg\(12),
      I2 => \^remaining_reg\(14),
      I3 => \^remaining_reg\(15),
      O => \led[7]_INST_0_i_2_n_0\
    );
\led[7]_INST_0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^remaining_reg\(11),
      I1 => \^remaining_reg\(10),
      I2 => \^remaining_reg\(9),
      I3 => \^remaining_reg\(8),
      O => \led[7]_INST_0_i_3_n_0\
    );
\led[7]_INST_0_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^remaining_reg\(5),
      I1 => \^remaining_reg\(4),
      I2 => \^remaining_reg\(7),
      I3 => \^remaining_reg\(6),
      O => \led[7]_INST_0_i_4_n_0\
    );
\led[7]_INST_0_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^remaining_reg\(3),
      I1 => \^remaining_reg\(2),
      I2 => \^remaining_reg\(1),
      I3 => \^remaining_reg\(0),
      O => \led[7]_INST_0_i_5_n_0\
    );
\remaining[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \^remaining_reg[13]_0\,
      I1 => \remaining_reg[0]_0\,
      I2 => lock_trig,
      O => \remaining[0]_i_1_n_0\
    );
\remaining_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => O(0),
      Q => \^remaining_reg\(0),
      R => rst
    );
\remaining_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[11]_0\(2),
      Q => \^remaining_reg\(10),
      R => rst
    );
\remaining_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[11]_0\(3),
      Q => \^remaining_reg\(11),
      R => rst
    );
\remaining_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[15]_0\(0),
      Q => \^remaining_reg\(12),
      R => rst
    );
\remaining_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[15]_0\(1),
      Q => \^remaining_reg\(13),
      R => rst
    );
\remaining_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[15]_0\(2),
      Q => \^remaining_reg\(14),
      R => rst
    );
\remaining_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[15]_0\(3),
      Q => \^remaining_reg\(15),
      R => rst
    );
\remaining_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => O(1),
      Q => \^remaining_reg\(1),
      R => rst
    );
\remaining_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => O(2),
      Q => \^remaining_reg\(2),
      R => rst
    );
\remaining_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => O(3),
      Q => \^remaining_reg\(3),
      R => rst
    );
\remaining_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[7]_0\(0),
      Q => \^remaining_reg\(4),
      R => rst
    );
\remaining_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[7]_0\(1),
      Q => \^remaining_reg\(5),
      R => rst
    );
\remaining_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[7]_0\(2),
      Q => \^remaining_reg\(6),
      R => rst
    );
\remaining_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[7]_0\(3),
      Q => \^remaining_reg\(7),
      R => rst
    );
\remaining_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[11]_0\(0),
      Q => \^remaining_reg\(8),
      R => rst
    );
\remaining_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \remaining[0]_i_1_n_0\,
      D => \remaining_reg[11]_0\(1),
      Q => \^remaining_reg\(9),
      R => rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_shotzombie_v1_0_M00_AXI is
  port (
    m_done : out STD_LOGIC;
    m00_axi_wvalid : out STD_LOGIC;
    m00_axi_awvalid : out STD_LOGIC;
    m00_axi_bready : out STD_LOGIC;
    \FSM_onehot_state_reg[0]_0\ : out STD_LOGIC;
    wr_idx : out STD_LOGIC;
    inflight_reg : out STD_LOGIC;
    dma_err_q_reg : out STD_LOGIC;
    m00_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_awaddr : out STD_LOGIC_VECTOR ( 29 downto 0 );
    m00_axi_aclk : in STD_LOGIC;
    m00_axi_bvalid : in STD_LOGIC;
    m00_axi_aresetn : in STD_LOGIC;
    dma_en : in STD_LOGIC;
    inflight : in STD_LOGIC;
    ev_empty : in STD_LOGIC;
    m00_axi_bresp : in STD_LOGIC_VECTOR ( 0 to 0 );
    m00_axi_awready : in STD_LOGIC;
    m00_axi_wready : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    dma_rst : in STD_LOGIC;
    dma_err_q : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \awaddr_reg[31]_0\ : in STD_LOGIC_VECTOR ( 29 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_shotzombie_v1_0_M00_AXI : entity is "shotzombie_v1_0_M00_AXI";
end design_1_shotzombie_0_0_shotzombie_v1_0_M00_AXI;

architecture STRUCTURE of design_1_shotzombie_0_0_shotzombie_v1_0_M00_AXI is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \^fsm_onehot_state_reg[0]_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \awaddr[31]_i_1_n_0\ : STD_LOGIC;
  signal awvalid_i_1_n_0 : STD_LOGIC;
  signal awvalid_i_2_n_0 : STD_LOGIC;
  signal bready : STD_LOGIC;
  signal bready_i_1_n_0 : STD_LOGIC;
  signal dma_pop : STD_LOGIC;
  signal \^m00_axi_awvalid\ : STD_LOGIC;
  signal \^m00_axi_bready\ : STD_LOGIC;
  signal \^m00_axi_wvalid\ : STD_LOGIC;
  signal \^m_done\ : STD_LOGIC;
  signal m_err : STD_LOGIC;
  signal s_done : STD_LOGIC;
  signal s_err : STD_LOGIC;
  signal wvalid_i_1_n_0 : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "s_idle:001,s_addr_data:010,s_resp:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "s_idle:001,s_addr_data:010,s_resp:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "s_idle:001,s_addr_data:010,s_resp:100,";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of bready_i_1 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of inflight_i_1 : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of s_err_i_1 : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \wr_idx[0]_i_2\ : label is "soft_lutpair15";
begin
  \FSM_onehot_state_reg[0]_0\ <= \^fsm_onehot_state_reg[0]_0\;
  m00_axi_awvalid <= \^m00_axi_awvalid\;
  m00_axi_bready <= \^m00_axi_bready\;
  m00_axi_wvalid <= \^m00_axi_wvalid\;
  m_done <= \^m_done\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0F0F2A2"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[0]_0\,
      I1 => dma_pop,
      I2 => \FSM_onehot_state_reg_n_0_[2]\,
      I3 => m00_axi_bvalid,
      I4 => bready,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAFFFAAAAA888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[0]_0\,
      I1 => dma_pop,
      I2 => \FSM_onehot_state_reg_n_0_[2]\,
      I3 => m00_axi_bvalid,
      I4 => bready,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF8F800000070"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[0]_0\,
      I1 => dma_pop,
      I2 => \FSM_onehot_state_reg_n_0_[2]\,
      I3 => m00_axi_bvalid,
      I4 => bready,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => \^fsm_onehot_state_reg[0]_0\,
      S => awvalid_i_1_n_0
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[1]\,
      R => awvalid_i_1_n_0
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[2]\,
      R => awvalid_i_1_n_0
    );
\awaddr[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => m00_axi_aresetn,
      I1 => dma_pop,
      I2 => \^fsm_onehot_state_reg[0]_0\,
      O => \awaddr[31]_i_1_n_0\
    );
\awaddr[31]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[0]_0\,
      I1 => dma_en,
      I2 => inflight,
      I3 => ev_empty,
      O => dma_pop
    );
\awaddr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(8),
      Q => m00_axi_awaddr(8),
      R => '0'
    );
\awaddr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(9),
      Q => m00_axi_awaddr(9),
      R => '0'
    );
\awaddr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(10),
      Q => m00_axi_awaddr(10),
      R => '0'
    );
\awaddr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(11),
      Q => m00_axi_awaddr(11),
      R => '0'
    );
\awaddr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(12),
      Q => m00_axi_awaddr(12),
      R => '0'
    );
\awaddr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(13),
      Q => m00_axi_awaddr(13),
      R => '0'
    );
\awaddr_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(14),
      Q => m00_axi_awaddr(14),
      R => '0'
    );
\awaddr_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(15),
      Q => m00_axi_awaddr(15),
      R => '0'
    );
\awaddr_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(16),
      Q => m00_axi_awaddr(16),
      R => '0'
    );
\awaddr_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(17),
      Q => m00_axi_awaddr(17),
      R => '0'
    );
\awaddr_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(18),
      Q => m00_axi_awaddr(18),
      R => '0'
    );
\awaddr_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(19),
      Q => m00_axi_awaddr(19),
      R => '0'
    );
\awaddr_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(20),
      Q => m00_axi_awaddr(20),
      R => '0'
    );
\awaddr_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(21),
      Q => m00_axi_awaddr(21),
      R => '0'
    );
\awaddr_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(22),
      Q => m00_axi_awaddr(22),
      R => '0'
    );
\awaddr_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(23),
      Q => m00_axi_awaddr(23),
      R => '0'
    );
\awaddr_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(24),
      Q => m00_axi_awaddr(24),
      R => '0'
    );
\awaddr_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(25),
      Q => m00_axi_awaddr(25),
      R => '0'
    );
\awaddr_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(26),
      Q => m00_axi_awaddr(26),
      R => '0'
    );
\awaddr_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(27),
      Q => m00_axi_awaddr(27),
      R => '0'
    );
\awaddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(0),
      Q => m00_axi_awaddr(0),
      R => '0'
    );
\awaddr_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(28),
      Q => m00_axi_awaddr(28),
      R => '0'
    );
\awaddr_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(29),
      Q => m00_axi_awaddr(29),
      R => '0'
    );
\awaddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(1),
      Q => m00_axi_awaddr(1),
      R => '0'
    );
\awaddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(2),
      Q => m00_axi_awaddr(2),
      R => '0'
    );
\awaddr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(3),
      Q => m00_axi_awaddr(3),
      R => '0'
    );
\awaddr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(4),
      Q => m00_axi_awaddr(4),
      R => '0'
    );
\awaddr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(5),
      Q => m00_axi_awaddr(5),
      R => '0'
    );
\awaddr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(6),
      Q => m00_axi_awaddr(6),
      R => '0'
    );
\awaddr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => \awaddr_reg[31]_0\(7),
      Q => m00_axi_awaddr(7),
      R => '0'
    );
awvalid_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => m00_axi_aresetn,
      O => awvalid_i_1_n_0
    );
awvalid_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF4C4C4C"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \^m00_axi_awvalid\,
      I2 => m00_axi_awready,
      I3 => dma_pop,
      I4 => \^fsm_onehot_state_reg[0]_0\,
      O => awvalid_i_2_n_0
    );
awvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => awvalid_i_2_n_0,
      Q => \^m00_axi_awvalid\,
      R => awvalid_i_1_n_0
    );
bready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFAA"
    )
        port map (
      I0 => bready,
      I1 => m00_axi_bvalid,
      I2 => \FSM_onehot_state_reg_n_0_[2]\,
      I3 => \^m00_axi_bready\,
      O => bready_i_1_n_0
    );
bready_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A200A2A2"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \^m00_axi_awvalid\,
      I2 => m00_axi_awready,
      I3 => m00_axi_wready,
      I4 => \^m00_axi_wvalid\,
      O => bready
    );
bready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => bready_i_1_n_0,
      Q => \^m00_axi_bready\,
      R => awvalid_i_1_n_0
    );
dma_err_q_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAEA0000"
    )
        port map (
      I0 => dma_err_q,
      I1 => \^m_done\,
      I2 => m_err,
      I3 => dma_pop,
      I4 => s00_axi_aresetn,
      I5 => dma_rst,
      O => dma_err_q_reg
    );
inflight_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000F200"
    )
        port map (
      I0 => inflight,
      I1 => \^m_done\,
      I2 => dma_pop,
      I3 => s00_axi_aresetn,
      I4 => dma_rst,
      O => inflight_reg
    );
s_done_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => m00_axi_bvalid,
      O => s_done
    );
s_done_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => s_done,
      Q => \^m_done\,
      R => awvalid_i_1_n_0
    );
s_err_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => m00_axi_bresp(0),
      I1 => m00_axi_bvalid,
      I2 => \FSM_onehot_state_reg_n_0_[2]\,
      O => s_err
    );
s_err_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => s_err,
      Q => m_err,
      R => awvalid_i_1_n_0
    );
\wdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(0),
      Q => m00_axi_wdata(0),
      R => '0'
    );
\wdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(10),
      Q => m00_axi_wdata(10),
      R => '0'
    );
\wdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(11),
      Q => m00_axi_wdata(11),
      R => '0'
    );
\wdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(12),
      Q => m00_axi_wdata(12),
      R => '0'
    );
\wdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(13),
      Q => m00_axi_wdata(13),
      R => '0'
    );
\wdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(14),
      Q => m00_axi_wdata(14),
      R => '0'
    );
\wdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(15),
      Q => m00_axi_wdata(15),
      R => '0'
    );
\wdata_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(16),
      Q => m00_axi_wdata(16),
      R => '0'
    );
\wdata_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(17),
      Q => m00_axi_wdata(17),
      R => '0'
    );
\wdata_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(18),
      Q => m00_axi_wdata(18),
      R => '0'
    );
\wdata_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(19),
      Q => m00_axi_wdata(19),
      R => '0'
    );
\wdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(1),
      Q => m00_axi_wdata(1),
      R => '0'
    );
\wdata_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(20),
      Q => m00_axi_wdata(20),
      R => '0'
    );
\wdata_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(21),
      Q => m00_axi_wdata(21),
      R => '0'
    );
\wdata_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(22),
      Q => m00_axi_wdata(22),
      R => '0'
    );
\wdata_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(23),
      Q => m00_axi_wdata(23),
      R => '0'
    );
\wdata_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(24),
      Q => m00_axi_wdata(24),
      R => '0'
    );
\wdata_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(25),
      Q => m00_axi_wdata(25),
      R => '0'
    );
\wdata_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(26),
      Q => m00_axi_wdata(26),
      R => '0'
    );
\wdata_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(27),
      Q => m00_axi_wdata(27),
      R => '0'
    );
\wdata_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(28),
      Q => m00_axi_wdata(28),
      R => '0'
    );
\wdata_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(29),
      Q => m00_axi_wdata(29),
      R => '0'
    );
\wdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(2),
      Q => m00_axi_wdata(2),
      R => '0'
    );
\wdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(30),
      Q => m00_axi_wdata(30),
      R => '0'
    );
\wdata_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(31),
      Q => m00_axi_wdata(31),
      R => '0'
    );
\wdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(3),
      Q => m00_axi_wdata(3),
      R => '0'
    );
\wdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(4),
      Q => m00_axi_wdata(4),
      R => '0'
    );
\wdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(5),
      Q => m00_axi_wdata(5),
      R => '0'
    );
\wdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(6),
      Q => m00_axi_wdata(6),
      R => '0'
    );
\wdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(7),
      Q => m00_axi_wdata(7),
      R => '0'
    );
\wdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(8),
      Q => m00_axi_wdata(8),
      R => '0'
    );
\wdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => \awaddr[31]_i_1_n_0\,
      D => D(9),
      Q => m00_axi_wdata(9),
      R => '0'
    );
\wr_idx[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^m_done\,
      I1 => dma_pop,
      O => wr_idx
    );
wvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF4C4C4C"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \^m00_axi_wvalid\,
      I2 => m00_axi_wready,
      I3 => dma_pop,
      I4 => \^fsm_onehot_state_reg[0]_0\,
      O => wvalid_i_1_n_0
    );
wvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m00_axi_aclk,
      CE => '1',
      D => wvalid_i_1_n_0,
      Q => \^m00_axi_wvalid\,
      R => awvalid_i_1_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_shotzombie_v1_0_S00_AXI is
  port (
    axi_awready_reg_0 : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    axi_arready_reg_0 : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    fifo_clr : out STD_LOGIC;
    lock_trig : out STD_LOGIC;
    dma_rst : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 1 downto 0 );
    dma_en : out STD_LOGIC;
    \reg_dma_adr_reg[17]_0\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    do_rd : out STD_LOGIC;
    led : out STD_LOGIC_VECTOR ( 7 downto 0 );
    irq : out STD_LOGIC;
    fifo_rst : out STD_LOGIC;
    inflight0 : out STD_LOGIC;
    \reg_dma_msk_reg[15]_0\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    enable : out STD_LOGIC;
    O : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \reg_lock_ms_reg[7]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \reg_lock_ms_reg[11]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \reg_lock_ms_reg[14]_0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    \reg_dma_adr_reg[31]_0\ : out STD_LOGIC_VECTOR ( 29 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    remaining_reg : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    ev_full : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 30 downto 0 );
    ev_empty : in STD_LOGIC;
    btn_level : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[2]_0\ : in STD_LOGIC;
    locked : in STD_LOGIC;
    s_overflow : in STD_LOGIC;
    inflight : in STD_LOGIC;
    dma_err_q : in STD_LOGIC;
    \wr_idx_reg__0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    ms_cnt_reg : in STD_LOGIC_VECTOR ( 27 downto 0 );
    \rd_ptr_reg[3]\ : in STD_LOGIC;
    wr_idx_reg : in STD_LOGIC_VECTOR ( 15 downto 0 );
    ev_count : in STD_LOGIC_VECTOR ( 4 downto 0 );
    S : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \awaddr_reg[8]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \awaddr_reg[12]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \awaddr_reg[16]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \awaddr_reg[20]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    m_done : in STD_LOGIC;
    ev_push : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_shotzombie_v1_0_S00_AXI : entity is "shotzombie_v1_0_S00_AXI";
end design_1_shotzombie_0_0_shotzombie_v1_0_S00_AXI;

architecture STRUCTURE of design_1_shotzombie_0_0_shotzombie_v1_0_S00_AXI is
  signal \^q\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \awaddr_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \awaddr_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \awaddr_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \awaddr_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \awaddr_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \awaddr_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \awaddr_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \^axi_arready_reg_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal \^axi_awready_reg_0\ : STD_LOGIC;
  signal axi_bvalid07_out : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[0]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_5_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_5_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_5_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_1_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_3_n_0\ : STD_LOGIC;
  signal axi_rvalid06_out : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal \^dma_en\ : STD_LOGIC;
  signal \^dma_rst\ : STD_LOGIC;
  signal \^enable\ : STD_LOGIC;
  signal \^fifo_clr\ : STD_LOGIC;
  signal irq_pending_i_1_n_0 : STD_LOGIC;
  signal irq_pending_i_2_n_0 : STD_LOGIC;
  signal irq_pending_i_3_n_0 : STD_LOGIC;
  signal \^lock_trig\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal p_5_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_dma_rst_i_1_n_0 : STD_LOGIC;
  signal p_fifo_clr_i_1_n_0 : STD_LOGIC;
  signal p_fifo_clr_i_2_n_0 : STD_LOGIC;
  signal p_lock_i_1_n_0 : STD_LOGIC;
  signal p_pop_i_1_n_0 : STD_LOGIC;
  signal r0 : STD_LOGIC;
  signal reg_ctrl : STD_LOGIC;
  signal \reg_ctrl[0]_i_1_n_0\ : STD_LOGIC;
  signal \reg_ctrl[1]_i_1_n_0\ : STD_LOGIC;
  signal \reg_ctrl[2]_i_1_n_0\ : STD_LOGIC;
  signal \reg_ctrl_reg_n_0_[1]\ : STD_LOGIC;
  signal reg_dma_adr : STD_LOGIC_VECTOR ( 31 downto 18 );
  signal \reg_dma_adr[15]_i_1_n_0\ : STD_LOGIC;
  signal \reg_dma_adr[23]_i_1_n_0\ : STD_LOGIC;
  signal \reg_dma_adr[31]_i_1_n_0\ : STD_LOGIC;
  signal \reg_dma_adr[7]_i_1_n_0\ : STD_LOGIC;
  signal \^reg_dma_adr_reg[17]_0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \reg_dma_msk[15]_i_1_n_0\ : STD_LOGIC;
  signal \reg_dma_msk[7]_i_1_n_0\ : STD_LOGIC;
  signal \^reg_dma_msk_reg[15]_0\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \reg_led[7]_i_1_n_0\ : STD_LOGIC;
  signal \reg_led[8]_i_1_n_0\ : STD_LOGIC;
  signal \reg_led[8]_i_2_n_0\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[0]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[1]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[2]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[3]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[4]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[5]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[6]\ : STD_LOGIC;
  signal \reg_led_reg_n_0_[7]\ : STD_LOGIC;
  signal reg_lock_ms : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \reg_lock_ms[15]_i_1_n_0\ : STD_LOGIC;
  signal \reg_lock_ms[7]_i_1_n_0\ : STD_LOGIC;
  signal reg_scratch : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \reg_scratch[15]_i_1_n_0\ : STD_LOGIC;
  signal \reg_scratch[23]_i_1_n_0\ : STD_LOGIC;
  signal \reg_scratch[31]_i_1_n_0\ : STD_LOGIC;
  signal \reg_scratch[7]_i_1_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_10_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_3_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_4_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_5_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_6_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_7_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_8_n_0\ : STD_LOGIC;
  signal \remaining[0]_i_9_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_2_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_3_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_4_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_5_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_6_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_7_n_0\ : STD_LOGIC;
  signal \remaining[12]_i_8_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_2_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_3_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_4_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_5_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_6_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_7_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_8_n_0\ : STD_LOGIC;
  signal \remaining[4]_i_9_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_2_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_3_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_4_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_5_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_6_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_7_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_8_n_0\ : STD_LOGIC;
  signal \remaining[8]_i_9_n_0\ : STD_LOGIC;
  signal \remaining_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \remaining_reg[0]_i_2_n_1\ : STD_LOGIC;
  signal \remaining_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \remaining_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \remaining_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \remaining_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \remaining_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \remaining_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \remaining_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \remaining_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \remaining_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \remaining_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \remaining_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \remaining_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \remaining_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_pop : STD_LOGIC;
  signal \NLW_awaddr_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_awaddr_reg[31]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_awaddr_reg[4]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_remaining_reg[12]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of axi_bvalid_i_1 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \axi_rdata[16]_i_3\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \axi_rdata[17]_i_3\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \axi_rdata[17]_i_4\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \axi_rdata[18]_i_4\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \axi_rdata[19]_i_3\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \axi_rdata[19]_i_5\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \axi_rdata[1]_i_5\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \axi_rdata[20]_i_4\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[26]_i_3\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \axi_rdata[26]_i_4\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[30]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \axi_rdata[30]_i_4\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \axi_rdata[31]_i_4\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \axi_rdata[8]_i_2\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of irq_pending_i_3 : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \led[0]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \led[1]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \led[2]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \led[3]_INST_0\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \led[4]_INST_0\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \led[5]_INST_0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \led[6]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \led[7]_INST_0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of p_fifo_clr_i_2 : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \reg_ctrl[1]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \reg_ctrl[2]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \reg_dma_msk[15]_i_2\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \reg_led[8]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \wr_idx[0]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \wr_ptr[3]_i_1\ : label is "soft_lutpair32";
begin
  Q(1 downto 0) <= \^q\(1 downto 0);
  SR(0) <= \^sr\(0);
  axi_arready_reg_0 <= \^axi_arready_reg_0\;
  axi_awready_reg_0 <= \^axi_awready_reg_0\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  dma_en <= \^dma_en\;
  dma_rst <= \^dma_rst\;
  enable <= \^enable\;
  fifo_clr <= \^fifo_clr\;
  lock_trig <= \^lock_trig\;
  \reg_dma_adr_reg[17]_0\(15 downto 0) <= \^reg_dma_adr_reg[17]_0\(15 downto 0);
  \reg_dma_msk_reg[15]_0\(15 downto 0) <= \^reg_dma_msk_reg[15]_0\(15 downto 0);
  s00_axi_bvalid <= \^s00_axi_bvalid\;
\araddr_q_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(0),
      Q => \^q\(0),
      R => \^sr\(0)
    );
\araddr_q_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(1),
      Q => \^q\(1),
      R => \^sr\(0)
    );
\araddr_q_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(2),
      Q => p_0_in(2),
      R => \^sr\(0)
    );
\araddr_q_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_arready0,
      D => s00_axi_araddr(3),
      Q => p_0_in(3),
      R => \^sr\(0)
    );
\awaddr_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[8]_i_1_n_0\,
      CO(3) => \awaddr_reg[12]_i_1_n_0\,
      CO(2) => \awaddr_reg[12]_i_1_n_1\,
      CO(1) => \awaddr_reg[12]_i_1_n_2\,
      CO(0) => \awaddr_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^reg_dma_adr_reg[17]_0\(10 downto 7),
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(10 downto 7),
      S(3 downto 0) => \awaddr_reg[12]\(3 downto 0)
    );
\awaddr_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[12]_i_1_n_0\,
      CO(3) => \awaddr_reg[16]_i_1_n_0\,
      CO(2) => \awaddr_reg[16]_i_1_n_1\,
      CO(1) => \awaddr_reg[16]_i_1_n_2\,
      CO(0) => \awaddr_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^reg_dma_adr_reg[17]_0\(14 downto 11),
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(14 downto 11),
      S(3 downto 0) => \awaddr_reg[16]\(3 downto 0)
    );
\awaddr_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[16]_i_1_n_0\,
      CO(3) => \awaddr_reg[20]_i_1_n_0\,
      CO(2) => \awaddr_reg[20]_i_1_n_1\,
      CO(1) => \awaddr_reg[20]_i_1_n_2\,
      CO(0) => \awaddr_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => B"000",
      DI(0) => \^reg_dma_adr_reg[17]_0\(15),
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(18 downto 15),
      S(3 downto 1) => reg_dma_adr(20 downto 18),
      S(0) => \awaddr_reg[20]\(0)
    );
\awaddr_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[20]_i_1_n_0\,
      CO(3) => \awaddr_reg[24]_i_1_n_0\,
      CO(2) => \awaddr_reg[24]_i_1_n_1\,
      CO(1) => \awaddr_reg[24]_i_1_n_2\,
      CO(0) => \awaddr_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(22 downto 19),
      S(3 downto 0) => reg_dma_adr(24 downto 21)
    );
\awaddr_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[24]_i_1_n_0\,
      CO(3) => \awaddr_reg[28]_i_1_n_0\,
      CO(2) => \awaddr_reg[28]_i_1_n_1\,
      CO(1) => \awaddr_reg[28]_i_1_n_2\,
      CO(0) => \awaddr_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(26 downto 23),
      S(3 downto 0) => reg_dma_adr(28 downto 25)
    );
\awaddr_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[28]_i_1_n_0\,
      CO(3 downto 2) => \NLW_awaddr_reg[31]_i_2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \awaddr_reg[31]_i_2_n_2\,
      CO(0) => \awaddr_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_awaddr_reg[31]_i_2_O_UNCONNECTED\(3),
      O(2 downto 0) => \reg_dma_adr_reg[31]_0\(29 downto 27),
      S(3) => '0',
      S(2 downto 0) => reg_dma_adr(31 downto 29)
    );
\awaddr_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \awaddr_reg[4]_i_1_n_0\,
      CO(2) => \awaddr_reg[4]_i_1_n_1\,
      CO(1) => \awaddr_reg[4]_i_1_n_2\,
      CO(0) => \awaddr_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 1) => \^reg_dma_adr_reg[17]_0\(2 downto 0),
      DI(0) => '0',
      O(3 downto 1) => \reg_dma_adr_reg[31]_0\(2 downto 0),
      O(0) => \NLW_awaddr_reg[4]_i_1_O_UNCONNECTED\(0),
      S(3 downto 1) => S(2 downto 0),
      S(0) => '0'
    );
\awaddr_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \awaddr_reg[4]_i_1_n_0\,
      CO(3) => \awaddr_reg[8]_i_1_n_0\,
      CO(2) => \awaddr_reg[8]_i_1_n_1\,
      CO(1) => \awaddr_reg[8]_i_1_n_2\,
      CO(0) => \awaddr_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => \^reg_dma_adr_reg[17]_0\(6 downto 3),
      O(3 downto 0) => \reg_dma_adr_reg[31]_0\(6 downto 3),
      S(3 downto 0) => \awaddr_reg[8]\(3 downto 0)
    );
axi_arready_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_arready_reg_0\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^axi_arready_reg_0\,
      R => \^sr\(0)
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^sr\(0)
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \^axi_awready_reg_0\,
      I1 => s00_axi_wvalid,
      I2 => \^s00_axi_bvalid\,
      I3 => s00_axi_awvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^axi_awready_reg_0\,
      R => \^sr\(0)
    );
axi_bvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F2222222"
    )
        port map (
      I0 => \^s00_axi_bvalid\,
      I1 => s00_axi_bready,
      I2 => \^axi_awready_reg_0\,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_awvalid,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => \^sr\(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000F0F0FF00EEEE"
    )
        port map (
      I0 => \axi_rdata[0]_i_2_n_0\,
      I1 => \axi_rdata[0]_i_3_n_0\,
      I2 => \axi_rdata[0]_i_4_n_0\,
      I3 => \axi_rdata[0]_i_5_n_0\,
      I4 => p_0_in(2),
      I5 => p_0_in(3),
      O => \axi_rdata[0]_i_1_n_0\
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0A0C"
    )
        port map (
      I0 => btn_level(0),
      I1 => \^enable\,
      I2 => \^q\(1),
      I3 => \^q\(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A000A000A000AC00"
    )
        port map (
      I0 => p_5_in(0),
      I1 => D(0),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^dma_en\,
      I5 => ev_empty,
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[0]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[0]\,
      I1 => ms_cnt_reg(0),
      I2 => reg_scratch(0),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[0]_i_4_n_0\
    );
\axi_rdata[0]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F000CCAA"
    )
        port map (
      I0 => reg_lock_ms(0),
      I1 => \^reg_dma_msk_reg[15]_0\(0),
      I2 => wr_idx_reg(0),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[0]_i_5_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[10]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(9),
      I4 => p_0_in(2),
      I5 => \axi_rdata[10]_i_3_n_0\,
      O => \axi_rdata[10]_i_1_n_0\
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(10),
      I1 => ms_cnt_reg(10),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[10]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(8),
      I1 => wr_idx_reg(10),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(10),
      I5 => \^reg_dma_msk_reg[15]_0\(10),
      O => \axi_rdata[10]_i_3_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[11]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(10),
      I4 => p_0_in(2),
      I5 => \axi_rdata[11]_i_3_n_0\,
      O => \axi_rdata[11]_i_1_n_0\
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(11),
      I1 => ms_cnt_reg(11),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[11]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(9),
      I1 => wr_idx_reg(11),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(11),
      I5 => \^reg_dma_msk_reg[15]_0\(11),
      O => \axi_rdata[11]_i_3_n_0\
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[12]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(11),
      I4 => p_0_in(2),
      I5 => \axi_rdata[12]_i_3_n_0\,
      O => \axi_rdata[12]_i_1_n_0\
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(12),
      I1 => ms_cnt_reg(12),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[12]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(10),
      I1 => wr_idx_reg(12),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(12),
      I5 => \^reg_dma_msk_reg[15]_0\(12),
      O => \axi_rdata[12]_i_3_n_0\
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[13]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(12),
      I4 => p_0_in(2),
      I5 => \axi_rdata[13]_i_3_n_0\,
      O => \axi_rdata[13]_i_1_n_0\
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(13),
      I1 => ms_cnt_reg(13),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[13]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(11),
      I1 => wr_idx_reg(13),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(13),
      I5 => \^reg_dma_msk_reg[15]_0\(13),
      O => \axi_rdata[13]_i_3_n_0\
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[14]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(13),
      I4 => p_0_in(2),
      I5 => \axi_rdata[14]_i_3_n_0\,
      O => \axi_rdata[14]_i_1_n_0\
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(14),
      I1 => ms_cnt_reg(14),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[14]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(12),
      I1 => wr_idx_reg(14),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(14),
      I5 => \^reg_dma_msk_reg[15]_0\(14),
      O => \axi_rdata[14]_i_3_n_0\
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[15]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(14),
      I4 => p_0_in(2),
      I5 => \axi_rdata[15]_i_3_n_0\,
      O => \axi_rdata[15]_i_1_n_0\
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(15),
      I1 => ms_cnt_reg(15),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(13),
      I1 => wr_idx_reg(15),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(15),
      I5 => \^reg_dma_msk_reg[15]_0\(15),
      O => \axi_rdata[15]_i_3_n_0\
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBBBBBBBBBAAA"
    )
        port map (
      I0 => \axi_rdata[16]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(15),
      I4 => \axi_rdata[16]_i_3_n_0\,
      I5 => \axi_rdata[16]_i_4_n_0\,
      O => \axi_rdata[16]_i_1_n_0\
    );
\axi_rdata[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440404004400040"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => ms_cnt_reg(16),
      I5 => reg_scratch(16),
      O => \axi_rdata[16]_i_2_n_0\
    );
\axi_rdata[16]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \wr_idx_reg__0\(0),
      O => \axi_rdata[16]_i_3_n_0\
    );
\axi_rdata[16]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A000C00"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(14),
      I1 => ev_count(0),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[16]_i_4_n_0\
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBBBBBBBBBAAA"
    )
        port map (
      I0 => \axi_rdata[17]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(16),
      I4 => \axi_rdata[17]_i_3_n_0\,
      I5 => \axi_rdata[17]_i_4_n_0\,
      O => \axi_rdata[17]_i_1_n_0\
    );
\axi_rdata[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440404004400040"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => ms_cnt_reg(17),
      I5 => reg_scratch(17),
      O => \axi_rdata[17]_i_2_n_0\
    );
\axi_rdata[17]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \wr_idx_reg__0\(1),
      O => \axi_rdata[17]_i_3_n_0\
    );
\axi_rdata[17]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A000C00"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(15),
      I1 => ev_count(1),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[17]_i_4_n_0\
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF0EFF0EFF0E"
    )
        port map (
      I0 => \axi_rdata[18]_i_2_n_0\,
      I1 => \axi_rdata[18]_i_3_n_0\,
      I2 => p_0_in(3),
      I3 => \axi_rdata[18]_i_4_n_0\,
      I4 => reg_scratch(18),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[18]_i_1_n_0\
    );
\axi_rdata[18]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A000C00"
    )
        port map (
      I0 => reg_dma_adr(18),
      I1 => ev_count(2),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[18]_i_2_n_0\
    );
\axi_rdata[18]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF800080008000"
    )
        port map (
      I0 => \wr_idx_reg__0\(2),
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => p_0_in(2),
      I4 => D(17),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[18]_i_3_n_0\
    );
\axi_rdata[18]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00200000"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => ms_cnt_reg(18),
      O => \axi_rdata[18]_i_4_n_0\
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBBBBBBBBBAAA"
    )
        port map (
      I0 => \axi_rdata[19]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(18),
      I4 => \axi_rdata[19]_i_4_n_0\,
      I5 => \axi_rdata[19]_i_5_n_0\,
      O => \axi_rdata[19]_i_1_n_0\
    );
\axi_rdata[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440404004400040"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => ms_cnt_reg(19),
      I5 => reg_scratch(19),
      O => \axi_rdata[19]_i_2_n_0\
    );
\axi_rdata[19]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => ev_empty,
      I1 => \^dma_en\,
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[19]_i_3_n_0\
    );
\axi_rdata[19]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => \wr_idx_reg__0\(3),
      O => \axi_rdata[19]_i_4_n_0\
    );
\axi_rdata[19]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A000C00"
    )
        port map (
      I0 => reg_dma_adr(19),
      I1 => ev_count(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[19]_i_5_n_0\
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00CCF0AA"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => \axi_rdata[1]_i_3_n_0\,
      I2 => \axi_rdata[1]_i_4_n_0\,
      I3 => p_0_in(2),
      I4 => p_0_in(3),
      O => \axi_rdata[1]_i_1_n_0\
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF321032103210"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      I2 => \reg_ctrl_reg_n_0_[1]\,
      I3 => btn_level(1),
      I4 => D(1),
      I5 => \axi_rdata[1]_i_5_n_0\,
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[1]\,
      I1 => ms_cnt_reg(1),
      I2 => reg_scratch(1),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[1]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F000CCAA"
    )
        port map (
      I0 => reg_lock_ms(1),
      I1 => \^reg_dma_msk_reg[15]_0\(1),
      I2 => wr_idx_reg(1),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[1]_i_4_n_0\
    );
\axi_rdata[1]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      I2 => \^dma_en\,
      I3 => ev_empty,
      O => \axi_rdata[1]_i_5_n_0\
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF0EFF0EFF0E"
    )
        port map (
      I0 => \axi_rdata[20]_i_2_n_0\,
      I1 => \axi_rdata[20]_i_3_n_0\,
      I2 => p_0_in(3),
      I3 => \axi_rdata[20]_i_4_n_0\,
      I4 => reg_scratch(20),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[20]_i_1_n_0\
    );
\axi_rdata[20]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A000C00"
    )
        port map (
      I0 => reg_dma_adr(20),
      I1 => ev_count(4),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => p_0_in(2),
      O => \axi_rdata[20]_i_2_n_0\
    );
\axi_rdata[20]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF800080008000"
    )
        port map (
      I0 => \wr_idx_reg__0\(4),
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => p_0_in(2),
      I4 => D(19),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[20]_i_3_n_0\
    );
\axi_rdata[20]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00200000"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => ms_cnt_reg(20),
      O => \axi_rdata[20]_i_4_n_0\
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF222F222F222"
    )
        port map (
      I0 => \axi_rdata[21]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[26]_i_3_n_0\,
      I3 => ms_cnt_reg(21),
      I4 => reg_scratch(21),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[21]_i_1_n_0\
    );
\axi_rdata[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(20),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(21),
      I4 => \wr_idx_reg__0\(5),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[21]_i_2_n_0\
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF222F222F222"
    )
        port map (
      I0 => \axi_rdata[22]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[26]_i_3_n_0\,
      I3 => ms_cnt_reg(22),
      I4 => reg_scratch(22),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[22]_i_1_n_0\
    );
\axi_rdata[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(21),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(22),
      I4 => \wr_idx_reg__0\(6),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[22]_i_2_n_0\
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF222F222F222"
    )
        port map (
      I0 => \axi_rdata[23]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[26]_i_3_n_0\,
      I3 => ms_cnt_reg(23),
      I4 => reg_scratch(23),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[23]_i_1_n_0\
    );
\axi_rdata[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(22),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(23),
      I4 => \wr_idx_reg__0\(7),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[23]_i_2_n_0\
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF222F222F222"
    )
        port map (
      I0 => \axi_rdata[24]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[26]_i_3_n_0\,
      I3 => ms_cnt_reg(24),
      I4 => reg_scratch(24),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[24]_i_1_n_0\
    );
\axi_rdata[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(23),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(24),
      I4 => \wr_idx_reg__0\(8),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[24]_i_2_n_0\
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBABABABABABABA"
    )
        port map (
      I0 => \axi_rdata[25]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[25]_i_3_n_0\,
      I3 => \wr_idx_reg__0\(9),
      I4 => \axi_rdata[31]_i_4_n_0\,
      I5 => p_0_in(2),
      O => \axi_rdata[25]_i_1_n_0\
    );
\axi_rdata[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440404004400040"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => ms_cnt_reg(25),
      I5 => reg_scratch(25),
      O => \axi_rdata[25]_i_2_n_0\
    );
\axi_rdata[25]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF200020002000"
    )
        port map (
      I0 => reg_dma_adr(25),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(24),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[25]_i_3_n_0\
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF222F222F222"
    )
        port map (
      I0 => \axi_rdata[26]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[26]_i_3_n_0\,
      I3 => ms_cnt_reg(26),
      I4 => reg_scratch(26),
      I5 => \axi_rdata[26]_i_4_n_0\,
      O => \axi_rdata[26]_i_1_n_0\
    );
\axi_rdata[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(25),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(26),
      I4 => \wr_idx_reg__0\(10),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[26]_i_2_n_0\
    );
\axi_rdata[26]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      O => \axi_rdata[26]_i_3_n_0\
    );
\axi_rdata[26]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      O => \axi_rdata[26]_i_4_n_0\
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBABABABABABABA"
    )
        port map (
      I0 => \axi_rdata[27]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[27]_i_3_n_0\,
      I3 => \wr_idx_reg__0\(11),
      I4 => \axi_rdata[31]_i_4_n_0\,
      I5 => p_0_in(2),
      O => \axi_rdata[27]_i_1_n_0\
    );
\axi_rdata[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4440404004400040"
    )
        port map (
      I0 => p_0_in(2),
      I1 => p_0_in(3),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => ms_cnt_reg(27),
      I5 => reg_scratch(27),
      O => \axi_rdata[27]_i_2_n_0\
    );
\axi_rdata[27]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF200020002000"
    )
        port map (
      I0 => reg_dma_adr(27),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(26),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[27]_i_3_n_0\
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0A3A0A0A0A0A"
    )
        port map (
      I0 => \axi_rdata[28]_i_2_n_0\,
      I1 => \^q\(0),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => reg_scratch(28),
      I5 => \^q\(1),
      O => \axi_rdata[28]_i_1_n_0\
    );
\axi_rdata[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(27),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(28),
      I4 => \wr_idx_reg__0\(12),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[28]_i_2_n_0\
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33303030B8B83030"
    )
        port map (
      I0 => reg_scratch(29),
      I1 => p_0_in(3),
      I2 => \axi_rdata[29]_i_2_n_0\,
      I3 => \wr_idx_reg__0\(13),
      I4 => \axi_rdata[31]_i_4_n_0\,
      I5 => p_0_in(2),
      O => \axi_rdata[29]_i_1_n_0\
    );
\axi_rdata[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF200020002000"
    )
        port map (
      I0 => reg_dma_adr(29),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(28),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[29]_i_2_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00CCF0AA"
    )
        port map (
      I0 => \axi_rdata_reg[2]_0\,
      I1 => \axi_rdata[2]_i_3_n_0\,
      I2 => \axi_rdata[2]_i_4_n_0\,
      I3 => p_0_in(2),
      I4 => p_0_in(3),
      O => \axi_rdata[2]_i_1_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[2]\,
      I1 => ms_cnt_reg(2),
      I2 => reg_scratch(2),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(0),
      I1 => wr_idx_reg(2),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(2),
      I5 => \^reg_dma_msk_reg[15]_0\(2),
      O => \axi_rdata[2]_i_4_n_0\
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0A3A0A0A0A0A"
    )
        port map (
      I0 => \axi_rdata[30]_i_2_n_0\,
      I1 => \^q\(0),
      I2 => p_0_in(3),
      I3 => p_0_in(2),
      I4 => reg_scratch(30),
      I5 => \^q\(1),
      O => \axi_rdata[30]_i_1_n_0\
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \axi_rdata[19]_i_3_n_0\,
      I1 => D(29),
      I2 => \axi_rdata[30]_i_3_n_0\,
      I3 => reg_dma_adr(30),
      I4 => \wr_idx_reg__0\(14),
      I5 => \axi_rdata[30]_i_4_n_0\,
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata[30]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      I2 => p_0_in(2),
      O => \axi_rdata[30]_i_3_n_0\
    );
\axi_rdata[30]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^q\(0),
      I1 => \^q\(1),
      I2 => p_0_in(2),
      O => \axi_rdata[30]_i_4_n_0\
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \^axi_rvalid_reg_0\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_arready_reg_0\,
      O => axi_rvalid06_out
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33303030B8B83030"
    )
        port map (
      I0 => reg_scratch(31),
      I1 => p_0_in(3),
      I2 => \axi_rdata[31]_i_3_n_0\,
      I3 => \wr_idx_reg__0\(15),
      I4 => \axi_rdata[31]_i_4_n_0\,
      I5 => p_0_in(2),
      O => \axi_rdata[31]_i_2_n_0\
    );
\axi_rdata[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF200020002000"
    )
        port map (
      I0 => reg_dma_adr(31),
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(30),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[31]_i_3_n_0\
    );
\axi_rdata[31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      O => \axi_rdata[31]_i_4_n_0\
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[3]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[3]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[3]_i_4_n_0\,
      O => \axi_rdata[3]_i_1_n_0\
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[3]\,
      I1 => ms_cnt_reg(3),
      I2 => reg_scratch(3),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF002000200020"
    )
        port map (
      I0 => locked,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(2),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[3]_i_3_n_0\
    );
\axi_rdata[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(1),
      I1 => wr_idx_reg(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(3),
      I5 => \^reg_dma_msk_reg[15]_0\(3),
      O => \axi_rdata[3]_i_4_n_0\
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[4]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[4]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[4]_i_4_n_0\,
      O => \axi_rdata[4]_i_1_n_0\
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[4]\,
      I1 => ms_cnt_reg(4),
      I2 => reg_scratch(4),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000CC0200"
    )
        port map (
      I0 => D(3),
      I1 => ev_empty,
      I2 => \^dma_en\,
      I3 => \^q\(1),
      I4 => \^q\(0),
      I5 => p_0_in(2),
      O => \axi_rdata[4]_i_3_n_0\
    );
\axi_rdata[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(2),
      I1 => wr_idx_reg(4),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(4),
      I5 => \^reg_dma_msk_reg[15]_0\(4),
      O => \axi_rdata[4]_i_4_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[5]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[5]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[5]_i_4_n_0\,
      O => \axi_rdata[5]_i_1_n_0\
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[5]\,
      I1 => ms_cnt_reg(5),
      I2 => reg_scratch(5),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF002000200020"
    )
        port map (
      I0 => ev_full,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(4),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[5]_i_3_n_0\
    );
\axi_rdata[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(3),
      I1 => wr_idx_reg(5),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(5),
      I5 => \^reg_dma_msk_reg[15]_0\(5),
      O => \axi_rdata[5]_i_4_n_0\
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[6]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[6]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[6]_i_4_n_0\,
      O => \axi_rdata[6]_i_1_n_0\
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[6]\,
      I1 => ms_cnt_reg(6),
      I2 => reg_scratch(6),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF002000200020"
    )
        port map (
      I0 => s_overflow,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(5),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[6]_i_3_n_0\
    );
\axi_rdata[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(4),
      I1 => wr_idx_reg(6),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(6),
      I5 => \^reg_dma_msk_reg[15]_0\(6),
      O => \axi_rdata[6]_i_4_n_0\
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[7]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[7]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[7]_i_4_n_0\,
      O => \axi_rdata[7]_i_1_n_0\
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0CC00AA"
    )
        port map (
      I0 => \reg_led_reg_n_0_[7]\,
      I1 => ms_cnt_reg(7),
      I2 => reg_scratch(7),
      I3 => \^q\(1),
      I4 => \^q\(0),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF002000200020"
    )
        port map (
      I0 => inflight,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(6),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[7]_i_3_n_0\
    );
\axi_rdata[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(5),
      I1 => wr_idx_reg(7),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(7),
      I5 => \^reg_dma_msk_reg[15]_0\(7),
      O => \axi_rdata[7]_i_4_n_0\
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"33B830B8"
    )
        port map (
      I0 => \axi_rdata[8]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[8]_i_3_n_0\,
      I3 => p_0_in(2),
      I4 => \axi_rdata[8]_i_4_n_0\,
      O => \axi_rdata[8]_i_1_n_0\
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CAFFCAF0"
    )
        port map (
      I0 => ms_cnt_reg(8),
      I1 => reg_scratch(8),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => r0,
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF002000200020"
    )
        port map (
      I0 => dma_err_q,
      I1 => \^q\(1),
      I2 => \^q\(0),
      I3 => p_0_in(2),
      I4 => D(7),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => \axi_rdata[8]_i_3_n_0\
    );
\axi_rdata[8]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(6),
      I1 => wr_idx_reg(8),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(8),
      I5 => \^reg_dma_msk_reg[15]_0\(8),
      O => \axi_rdata[8]_i_4_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBAAABAAABAAA"
    )
        port map (
      I0 => \axi_rdata[9]_i_2_n_0\,
      I1 => p_0_in(3),
      I2 => \axi_rdata[19]_i_3_n_0\,
      I3 => D(8),
      I4 => p_0_in(2),
      I5 => \axi_rdata[9]_i_3_n_0\,
      O => \axi_rdata[9]_i_1_n_0\
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0A000C0000000000"
    )
        port map (
      I0 => reg_scratch(9),
      I1 => ms_cnt_reg(9),
      I2 => p_0_in(2),
      I3 => p_0_in(3),
      I4 => \^q\(1),
      I5 => \^q\(0),
      O => \axi_rdata[9]_i_2_n_0\
    );
\axi_rdata[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFAFCFA0C0AFC0A0"
    )
        port map (
      I0 => \^reg_dma_adr_reg[17]_0\(7),
      I1 => wr_idx_reg(9),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => reg_lock_ms(9),
      I5 => \^reg_dma_msk_reg[15]_0\(9),
      O => \axi_rdata[9]_i_3_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[0]_i_1_n_0\,
      Q => s00_axi_rdata(0),
      R => \^sr\(0)
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[10]_i_1_n_0\,
      Q => s00_axi_rdata(10),
      R => \^sr\(0)
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[11]_i_1_n_0\,
      Q => s00_axi_rdata(11),
      R => \^sr\(0)
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[12]_i_1_n_0\,
      Q => s00_axi_rdata(12),
      R => \^sr\(0)
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[13]_i_1_n_0\,
      Q => s00_axi_rdata(13),
      R => \^sr\(0)
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[14]_i_1_n_0\,
      Q => s00_axi_rdata(14),
      R => \^sr\(0)
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[15]_i_1_n_0\,
      Q => s00_axi_rdata(15),
      R => \^sr\(0)
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[16]_i_1_n_0\,
      Q => s00_axi_rdata(16),
      R => \^sr\(0)
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[17]_i_1_n_0\,
      Q => s00_axi_rdata(17),
      R => \^sr\(0)
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[18]_i_1_n_0\,
      Q => s00_axi_rdata(18),
      R => \^sr\(0)
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[19]_i_1_n_0\,
      Q => s00_axi_rdata(19),
      R => \^sr\(0)
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[1]_i_1_n_0\,
      Q => s00_axi_rdata(1),
      R => \^sr\(0)
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[20]_i_1_n_0\,
      Q => s00_axi_rdata(20),
      R => \^sr\(0)
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[21]_i_1_n_0\,
      Q => s00_axi_rdata(21),
      R => \^sr\(0)
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[22]_i_1_n_0\,
      Q => s00_axi_rdata(22),
      R => \^sr\(0)
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[23]_i_1_n_0\,
      Q => s00_axi_rdata(23),
      R => \^sr\(0)
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[24]_i_1_n_0\,
      Q => s00_axi_rdata(24),
      R => \^sr\(0)
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[25]_i_1_n_0\,
      Q => s00_axi_rdata(25),
      R => \^sr\(0)
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[26]_i_1_n_0\,
      Q => s00_axi_rdata(26),
      R => \^sr\(0)
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[27]_i_1_n_0\,
      Q => s00_axi_rdata(27),
      R => \^sr\(0)
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[28]_i_1_n_0\,
      Q => s00_axi_rdata(28),
      R => \^sr\(0)
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[29]_i_1_n_0\,
      Q => s00_axi_rdata(29),
      R => \^sr\(0)
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[2]_i_1_n_0\,
      Q => s00_axi_rdata(2),
      R => \^sr\(0)
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[30]_i_1_n_0\,
      Q => s00_axi_rdata(30),
      R => \^sr\(0)
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[31]_i_2_n_0\,
      Q => s00_axi_rdata(31),
      R => \^sr\(0)
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[3]_i_1_n_0\,
      Q => s00_axi_rdata(3),
      R => \^sr\(0)
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[4]_i_1_n_0\,
      Q => s00_axi_rdata(4),
      R => \^sr\(0)
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[5]_i_1_n_0\,
      Q => s00_axi_rdata(5),
      R => \^sr\(0)
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[6]_i_1_n_0\,
      Q => s00_axi_rdata(6),
      R => \^sr\(0)
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[7]_i_1_n_0\,
      Q => s00_axi_rdata(7),
      R => \^sr\(0)
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[8]_i_1_n_0\,
      Q => s00_axi_rdata(8),
      R => \^sr\(0)
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rvalid06_out,
      D => \axi_rdata[9]_i_1_n_0\,
      Q => s00_axi_rdata(9),
      R => \^sr\(0)
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"55C0"
    )
        port map (
      I0 => s00_axi_rready,
      I1 => \^axi_arready_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^axi_rvalid_reg_0\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => \^sr\(0)
    );
irq_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_5_in(0),
      I1 => \reg_ctrl_reg_n_0_[1]\,
      O => irq
    );
irq_pending_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDFDCCFC"
    )
        port map (
      I0 => irq_pending_i_2_n_0,
      I1 => m_done,
      I2 => ev_push,
      I3 => \^dma_en\,
      I4 => p_5_in(0),
      O => irq_pending_i_1_n_0
    );
irq_pending_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080000000000000"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => s00_axi_awaddr(0),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_awaddr(2),
      I4 => s00_axi_wstrb(0),
      I5 => irq_pending_i_3_n_0,
      O => irq_pending_i_2_n_0
    );
irq_pending_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => \^axi_awready_reg_0\,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => s00_axi_awaddr(3),
      O => irq_pending_i_3_n_0
    );
irq_pending_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => irq_pending_i_1_n_0,
      Q => p_5_in(0),
      R => \^sr\(0)
    );
\led[0]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \reg_led_reg_n_0_[0]\,
      I1 => r0,
      I2 => btn_level(0),
      O => led(0)
    );
\led[1]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \reg_led_reg_n_0_[1]\,
      I1 => r0,
      I2 => btn_level(1),
      O => led(1)
    );
\led[2]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \reg_led_reg_n_0_[2]\,
      I1 => r0,
      I2 => btn_level(2),
      O => led(2)
    );
\led[3]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => r0,
      I1 => \reg_led_reg_n_0_[3]\,
      O => led(3)
    );
\led[4]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => r0,
      I1 => \reg_led_reg_n_0_[4]\,
      O => led(4)
    );
\led[5]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => r0,
      I1 => \reg_led_reg_n_0_[5]\,
      O => led(5)
    );
\led[6]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \reg_led_reg_n_0_[6]\,
      I1 => r0,
      I2 => \^enable\,
      O => led(6)
    );
\led[7]_INST_0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \reg_led_reg_n_0_[7]\,
      I1 => r0,
      I2 => locked,
      O => led(7)
    );
p_dma_rst_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => p_fifo_clr_i_2_n_0,
      I1 => s00_axi_wdata(10),
      I2 => s00_axi_wstrb(1),
      I3 => s00_axi_aresetn,
      I4 => axi_bvalid07_out,
      O => p_dma_rst_i_1_n_0
    );
p_dma_rst_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_dma_rst_i_1_n_0,
      Q => \^dma_rst\,
      R => '0'
    );
p_fifo_clr_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => p_fifo_clr_i_2_n_0,
      I1 => s00_axi_wdata(8),
      I2 => s00_axi_wstrb(1),
      I3 => s00_axi_aresetn,
      I4 => axi_bvalid07_out,
      O => p_fifo_clr_i_1_n_0
    );
p_fifo_clr_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awaddr(0),
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(2),
      O => p_fifo_clr_i_2_n_0
    );
p_fifo_clr_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_fifo_clr_i_1_n_0,
      Q => \^fifo_clr\,
      R => '0'
    );
p_lock_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => p_fifo_clr_i_2_n_0,
      I1 => s00_axi_wdata(9),
      I2 => s00_axi_wstrb(1),
      I3 => s00_axi_aresetn,
      I4 => axi_bvalid07_out,
      O => p_lock_i_1_n_0
    );
p_lock_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_lock_i_1_n_0,
      Q => \^lock_trig\,
      R => '0'
    );
p_pop_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000200000000000"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^axi_arready_reg_0\,
      I4 => p_0_in(3),
      I5 => \axi_rdata[19]_i_3_n_0\,
      O => p_pop_i_1_n_0
    );
p_pop_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => p_pop_i_1_n_0,
      Q => slv_pop,
      R => '0'
    );
\rd_ptr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22223222"
    )
        port map (
      I0 => slv_pop,
      I1 => ev_empty,
      I2 => \rd_ptr_reg[3]\,
      I3 => \^dma_en\,
      I4 => inflight,
      O => do_rd
    );
\reg_ctrl[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => reg_ctrl,
      I2 => \^enable\,
      O => \reg_ctrl[0]_i_1_n_0\
    );
\reg_ctrl[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => reg_ctrl,
      I2 => \reg_ctrl_reg_n_0_[1]\,
      O => \reg_ctrl[1]_i_1_n_0\
    );
\reg_ctrl[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => s00_axi_wdata(2),
      I1 => reg_ctrl,
      I2 => \^dma_en\,
      O => \reg_ctrl[2]_i_1_n_0\
    );
\reg_ctrl[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000008"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      I4 => s00_axi_awaddr(0),
      I5 => s00_axi_awaddr(1),
      O => reg_ctrl
    );
\reg_ctrl_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \reg_ctrl[0]_i_1_n_0\,
      Q => \^enable\,
      R => \^sr\(0)
    );
\reg_ctrl_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \reg_ctrl[1]_i_1_n_0\,
      Q => \reg_ctrl_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\reg_ctrl_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \reg_ctrl[2]_i_1_n_0\,
      Q => \^dma_en\,
      R => \^sr\(0)
    );
\reg_dma_adr[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => s00_axi_wstrb(1),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(1),
      I4 => s00_axi_awaddr(2),
      I5 => s00_axi_awaddr(0),
      O => \reg_dma_adr[15]_i_1_n_0\
    );
\reg_dma_adr[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => s00_axi_wstrb(2),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(1),
      I4 => s00_axi_awaddr(2),
      I5 => s00_axi_awaddr(0),
      O => \reg_dma_adr[23]_i_1_n_0\
    );
\reg_dma_adr[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => s00_axi_wstrb(3),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(1),
      I4 => s00_axi_awaddr(2),
      I5 => s00_axi_awaddr(0),
      O => \reg_dma_adr[31]_i_1_n_0\
    );
\reg_dma_adr[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(1),
      I4 => s00_axi_awaddr(2),
      I5 => s00_axi_awaddr(0),
      O => \reg_dma_adr[7]_i_1_n_0\
    );
\reg_dma_adr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \^reg_dma_adr_reg[17]_0\(8),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \^reg_dma_adr_reg[17]_0\(9),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \^reg_dma_adr_reg[17]_0\(10),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \^reg_dma_adr_reg[17]_0\(11),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => \^reg_dma_adr_reg[17]_0\(12),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => \^reg_dma_adr_reg[17]_0\(13),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => \^reg_dma_adr_reg[17]_0\(14),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => \^reg_dma_adr_reg[17]_0\(15),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => reg_dma_adr(18),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => reg_dma_adr(19),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => reg_dma_adr(20),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => reg_dma_adr(21),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => reg_dma_adr(22),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => reg_dma_adr(23),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => reg_dma_adr(24),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => reg_dma_adr(25),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => reg_dma_adr(26),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => reg_dma_adr(27),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => reg_dma_adr(28),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => reg_dma_adr(29),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \^reg_dma_adr_reg[17]_0\(0),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => reg_dma_adr(30),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => reg_dma_adr(31),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \^reg_dma_adr_reg[17]_0\(1),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \^reg_dma_adr_reg[17]_0\(2),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \^reg_dma_adr_reg[17]_0\(3),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \^reg_dma_adr_reg[17]_0\(4),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \^reg_dma_adr_reg[17]_0\(5),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \^reg_dma_adr_reg[17]_0\(6),
      R => \^sr\(0)
    );
\reg_dma_adr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_adr[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \^reg_dma_adr_reg[17]_0\(7),
      R => \^sr\(0)
    );
\reg_dma_msk[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000200000000000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_awaddr(0),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_wstrb(1),
      I4 => s00_axi_awaddr(3),
      I5 => axi_bvalid07_out,
      O => \reg_dma_msk[15]_i_1_n_0\
    );
\reg_dma_msk[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => s00_axi_wvalid,
      I2 => \^axi_awready_reg_0\,
      O => axi_bvalid07_out
    );
\reg_dma_msk[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000008000000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(0),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_awaddr(3),
      O => \reg_dma_msk[7]_i_1_n_0\
    );
\reg_dma_msk_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \^reg_dma_msk_reg[15]_0\(0),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \^reg_dma_msk_reg[15]_0\(10),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \^reg_dma_msk_reg[15]_0\(11),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \^reg_dma_msk_reg[15]_0\(12),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \^reg_dma_msk_reg[15]_0\(13),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => \^reg_dma_msk_reg[15]_0\(14),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => \^reg_dma_msk_reg[15]_0\(15),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \^reg_dma_msk_reg[15]_0\(1),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \^reg_dma_msk_reg[15]_0\(2),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[3]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \^reg_dma_msk_reg[15]_0\(3),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[4]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \^reg_dma_msk_reg[15]_0\(4),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[5]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \^reg_dma_msk_reg[15]_0\(5),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[6]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \^reg_dma_msk_reg[15]_0\(6),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[7]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \^reg_dma_msk_reg[15]_0\(7),
      S => \^sr\(0)
    );
\reg_dma_msk_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \^reg_dma_msk_reg[15]_0\(8),
      R => \^sr\(0)
    );
\reg_dma_msk_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_dma_msk[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \^reg_dma_msk_reg[15]_0\(9),
      R => \^sr\(0)
    );
\reg_led[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => axi_bvalid07_out,
      I2 => s00_axi_awaddr(3),
      I3 => s00_axi_awaddr(2),
      I4 => s00_axi_awaddr(0),
      I5 => s00_axi_awaddr(1),
      O => \reg_led[7]_i_1_n_0\
    );
\reg_led[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF8000"
    )
        port map (
      I0 => s00_axi_wdata(8),
      I1 => s00_axi_wstrb(1),
      I2 => axi_bvalid07_out,
      I3 => \reg_led[8]_i_2_n_0\,
      I4 => r0,
      O => \reg_led[8]_i_1_n_0\
    );
\reg_led[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0100"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awaddr(0),
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      O => \reg_led[8]_i_2_n_0\
    );
\reg_led_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \reg_led_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\reg_led_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \reg_led_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\reg_led_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \reg_led_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\reg_led_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \reg_led_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\reg_led_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \reg_led_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\reg_led_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \reg_led_reg_n_0_[5]\,
      R => \^sr\(0)
    );
\reg_led_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \reg_led_reg_n_0_[6]\,
      R => \^sr\(0)
    );
\reg_led_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_led[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \reg_led_reg_n_0_[7]\,
      R => \^sr\(0)
    );
\reg_led_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \reg_led[8]_i_1_n_0\,
      Q => r0,
      R => \^sr\(0)
    );
\reg_lock_ms[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000002000000000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_awaddr(0),
      I2 => s00_axi_wstrb(1),
      I3 => s00_axi_awaddr(1),
      I4 => s00_axi_awaddr(3),
      I5 => axi_bvalid07_out,
      O => \reg_lock_ms[15]_i_1_n_0\
    );
\reg_lock_ms[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000004000000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(0),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_awaddr(3),
      O => \reg_lock_ms[7]_i_1_n_0\
    );
\reg_lock_ms_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => reg_lock_ms(0),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => reg_lock_ms(10),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => reg_lock_ms(11),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => reg_lock_ms(12),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => reg_lock_ms(13),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => reg_lock_ms(14),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => reg_lock_ms(15),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => reg_lock_ms(1),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[2]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => reg_lock_ms(2),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => reg_lock_ms(3),
      R => \^sr\(0)
    );
\reg_lock_ms_reg[4]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => reg_lock_ms(4),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[5]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => reg_lock_ms(5),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[6]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => reg_lock_ms(6),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[7]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => reg_lock_ms(7),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[8]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => reg_lock_ms(8),
      S => \^sr\(0)
    );
\reg_lock_ms_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_lock_ms[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => reg_lock_ms(9),
      R => \^sr\(0)
    );
\reg_scratch[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awaddr(1),
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_wstrb(1),
      O => \reg_scratch[15]_i_1_n_0\
    );
\reg_scratch[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awaddr(1),
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_wstrb(2),
      O => \reg_scratch[23]_i_1_n_0\
    );
\reg_scratch[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awaddr(1),
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_wstrb(3),
      O => \reg_scratch[31]_i_1_n_0\
    );
\reg_scratch[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0800000000000000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awaddr(1),
      I2 => s00_axi_awaddr(2),
      I3 => s00_axi_awaddr(3),
      I4 => axi_bvalid07_out,
      I5 => s00_axi_wstrb(0),
      O => \reg_scratch[7]_i_1_n_0\
    );
\reg_scratch_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => reg_scratch(0),
      R => \^sr\(0)
    );
\reg_scratch_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => reg_scratch(10),
      R => \^sr\(0)
    );
\reg_scratch_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => reg_scratch(11),
      R => \^sr\(0)
    );
\reg_scratch_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => reg_scratch(12),
      R => \^sr\(0)
    );
\reg_scratch_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => reg_scratch(13),
      R => \^sr\(0)
    );
\reg_scratch_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => reg_scratch(14),
      R => \^sr\(0)
    );
\reg_scratch_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => reg_scratch(15),
      R => \^sr\(0)
    );
\reg_scratch_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => reg_scratch(16),
      R => \^sr\(0)
    );
\reg_scratch_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => reg_scratch(17),
      R => \^sr\(0)
    );
\reg_scratch_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => reg_scratch(18),
      R => \^sr\(0)
    );
\reg_scratch_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => reg_scratch(19),
      R => \^sr\(0)
    );
\reg_scratch_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => reg_scratch(1),
      R => \^sr\(0)
    );
\reg_scratch_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => reg_scratch(20),
      R => \^sr\(0)
    );
\reg_scratch_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => reg_scratch(21),
      R => \^sr\(0)
    );
\reg_scratch_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => reg_scratch(22),
      R => \^sr\(0)
    );
\reg_scratch_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => reg_scratch(23),
      R => \^sr\(0)
    );
\reg_scratch_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => reg_scratch(24),
      R => \^sr\(0)
    );
\reg_scratch_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => reg_scratch(25),
      R => \^sr\(0)
    );
\reg_scratch_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => reg_scratch(26),
      R => \^sr\(0)
    );
\reg_scratch_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => reg_scratch(27),
      R => \^sr\(0)
    );
\reg_scratch_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => reg_scratch(28),
      R => \^sr\(0)
    );
\reg_scratch_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => reg_scratch(29),
      R => \^sr\(0)
    );
\reg_scratch_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => reg_scratch(2),
      R => \^sr\(0)
    );
\reg_scratch_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => reg_scratch(30),
      R => \^sr\(0)
    );
\reg_scratch_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => reg_scratch(31),
      R => \^sr\(0)
    );
\reg_scratch_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => reg_scratch(3),
      R => \^sr\(0)
    );
\reg_scratch_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => reg_scratch(4),
      R => \^sr\(0)
    );
\reg_scratch_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => reg_scratch(5),
      R => \^sr\(0)
    );
\reg_scratch_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => reg_scratch(6),
      R => \^sr\(0)
    );
\reg_scratch_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => reg_scratch(7),
      R => \^sr\(0)
    );
\reg_scratch_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => reg_scratch(8),
      R => \^sr\(0)
    );
\reg_scratch_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \reg_scratch[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => reg_scratch(9),
      R => \^sr\(0)
    );
\remaining[0]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(0),
      I1 => reg_lock_ms(0),
      I2 => \^lock_trig\,
      O => \remaining[0]_i_10_n_0\
    );
\remaining[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(3),
      I1 => \^lock_trig\,
      I2 => remaining_reg(3),
      O => \remaining[0]_i_3_n_0\
    );
\remaining[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(2),
      I1 => \^lock_trig\,
      I2 => remaining_reg(2),
      O => \remaining[0]_i_4_n_0\
    );
\remaining[0]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(1),
      I1 => \^lock_trig\,
      I2 => remaining_reg(1),
      O => \remaining[0]_i_5_n_0\
    );
\remaining[0]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(0),
      I1 => \^lock_trig\,
      I2 => remaining_reg(0),
      O => \remaining[0]_i_6_n_0\
    );
\remaining[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(3),
      I1 => reg_lock_ms(3),
      I2 => \^lock_trig\,
      O => \remaining[0]_i_7_n_0\
    );
\remaining[0]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(2),
      I1 => reg_lock_ms(2),
      I2 => \^lock_trig\,
      O => \remaining[0]_i_8_n_0\
    );
\remaining[0]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(1),
      I1 => reg_lock_ms(1),
      I2 => \^lock_trig\,
      O => \remaining[0]_i_9_n_0\
    );
\remaining[12]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(14),
      I1 => \^lock_trig\,
      I2 => remaining_reg(14),
      O => \remaining[12]_i_2_n_0\
    );
\remaining[12]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(13),
      I1 => \^lock_trig\,
      I2 => remaining_reg(13),
      O => \remaining[12]_i_3_n_0\
    );
\remaining[12]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(12),
      I1 => \^lock_trig\,
      I2 => remaining_reg(12),
      O => \remaining[12]_i_4_n_0\
    );
\remaining[12]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(15),
      I1 => reg_lock_ms(15),
      I2 => \^lock_trig\,
      O => \remaining[12]_i_5_n_0\
    );
\remaining[12]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(14),
      I1 => reg_lock_ms(14),
      I2 => \^lock_trig\,
      O => \remaining[12]_i_6_n_0\
    );
\remaining[12]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(13),
      I1 => reg_lock_ms(13),
      I2 => \^lock_trig\,
      O => \remaining[12]_i_7_n_0\
    );
\remaining[12]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(12),
      I1 => reg_lock_ms(12),
      I2 => \^lock_trig\,
      O => \remaining[12]_i_8_n_0\
    );
\remaining[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(7),
      I1 => \^lock_trig\,
      I2 => remaining_reg(7),
      O => \remaining[4]_i_2_n_0\
    );
\remaining[4]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(6),
      I1 => \^lock_trig\,
      I2 => remaining_reg(6),
      O => \remaining[4]_i_3_n_0\
    );
\remaining[4]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(5),
      I1 => \^lock_trig\,
      I2 => remaining_reg(5),
      O => \remaining[4]_i_4_n_0\
    );
\remaining[4]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(4),
      I1 => \^lock_trig\,
      I2 => remaining_reg(4),
      O => \remaining[4]_i_5_n_0\
    );
\remaining[4]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(7),
      I1 => reg_lock_ms(7),
      I2 => \^lock_trig\,
      O => \remaining[4]_i_6_n_0\
    );
\remaining[4]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(6),
      I1 => reg_lock_ms(6),
      I2 => \^lock_trig\,
      O => \remaining[4]_i_7_n_0\
    );
\remaining[4]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(5),
      I1 => reg_lock_ms(5),
      I2 => \^lock_trig\,
      O => \remaining[4]_i_8_n_0\
    );
\remaining[4]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(4),
      I1 => reg_lock_ms(4),
      I2 => \^lock_trig\,
      O => \remaining[4]_i_9_n_0\
    );
\remaining[8]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(11),
      I1 => \^lock_trig\,
      I2 => remaining_reg(11),
      O => \remaining[8]_i_2_n_0\
    );
\remaining[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(10),
      I1 => \^lock_trig\,
      I2 => remaining_reg(10),
      O => \remaining[8]_i_3_n_0\
    );
\remaining[8]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(9),
      I1 => \^lock_trig\,
      I2 => remaining_reg(9),
      O => \remaining[8]_i_4_n_0\
    );
\remaining[8]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => reg_lock_ms(8),
      I1 => \^lock_trig\,
      I2 => remaining_reg(8),
      O => \remaining[8]_i_5_n_0\
    );
\remaining[8]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(11),
      I1 => reg_lock_ms(11),
      I2 => \^lock_trig\,
      O => \remaining[8]_i_6_n_0\
    );
\remaining[8]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(10),
      I1 => reg_lock_ms(10),
      I2 => \^lock_trig\,
      O => \remaining[8]_i_7_n_0\
    );
\remaining[8]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(9),
      I1 => reg_lock_ms(9),
      I2 => \^lock_trig\,
      O => \remaining[8]_i_8_n_0\
    );
\remaining[8]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"C5"
    )
        port map (
      I0 => remaining_reg(8),
      I1 => reg_lock_ms(8),
      I2 => \^lock_trig\,
      O => \remaining[8]_i_9_n_0\
    );
\remaining_reg[0]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \remaining_reg[0]_i_2_n_0\,
      CO(2) => \remaining_reg[0]_i_2_n_1\,
      CO(1) => \remaining_reg[0]_i_2_n_2\,
      CO(0) => \remaining_reg[0]_i_2_n_3\,
      CYINIT => '0',
      DI(3) => \remaining[0]_i_3_n_0\,
      DI(2) => \remaining[0]_i_4_n_0\,
      DI(1) => \remaining[0]_i_5_n_0\,
      DI(0) => \remaining[0]_i_6_n_0\,
      O(3 downto 0) => O(3 downto 0),
      S(3) => \remaining[0]_i_7_n_0\,
      S(2) => \remaining[0]_i_8_n_0\,
      S(1) => \remaining[0]_i_9_n_0\,
      S(0) => \remaining[0]_i_10_n_0\
    );
\remaining_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \remaining_reg[8]_i_1_n_0\,
      CO(3) => \NLW_remaining_reg[12]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \remaining_reg[12]_i_1_n_1\,
      CO(1) => \remaining_reg[12]_i_1_n_2\,
      CO(0) => \remaining_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2) => \remaining[12]_i_2_n_0\,
      DI(1) => \remaining[12]_i_3_n_0\,
      DI(0) => \remaining[12]_i_4_n_0\,
      O(3 downto 0) => \reg_lock_ms_reg[14]_0\(3 downto 0),
      S(3) => \remaining[12]_i_5_n_0\,
      S(2) => \remaining[12]_i_6_n_0\,
      S(1) => \remaining[12]_i_7_n_0\,
      S(0) => \remaining[12]_i_8_n_0\
    );
\remaining_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \remaining_reg[0]_i_2_n_0\,
      CO(3) => \remaining_reg[4]_i_1_n_0\,
      CO(2) => \remaining_reg[4]_i_1_n_1\,
      CO(1) => \remaining_reg[4]_i_1_n_2\,
      CO(0) => \remaining_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \remaining[4]_i_2_n_0\,
      DI(2) => \remaining[4]_i_3_n_0\,
      DI(1) => \remaining[4]_i_4_n_0\,
      DI(0) => \remaining[4]_i_5_n_0\,
      O(3 downto 0) => \reg_lock_ms_reg[7]_0\(3 downto 0),
      S(3) => \remaining[4]_i_6_n_0\,
      S(2) => \remaining[4]_i_7_n_0\,
      S(1) => \remaining[4]_i_8_n_0\,
      S(0) => \remaining[4]_i_9_n_0\
    );
\remaining_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \remaining_reg[4]_i_1_n_0\,
      CO(3) => \remaining_reg[8]_i_1_n_0\,
      CO(2) => \remaining_reg[8]_i_1_n_1\,
      CO(1) => \remaining_reg[8]_i_1_n_2\,
      CO(0) => \remaining_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3) => \remaining[8]_i_2_n_0\,
      DI(2) => \remaining[8]_i_3_n_0\,
      DI(1) => \remaining[8]_i_4_n_0\,
      DI(0) => \remaining[8]_i_5_n_0\,
      O(3 downto 0) => \reg_lock_ms_reg[11]_0\(3 downto 0),
      S(3) => \remaining[8]_i_6_n_0\,
      S(2) => \remaining[8]_i_7_n_0\,
      S(1) => \remaining[8]_i_8_n_0\,
      S(0) => \remaining[8]_i_9_n_0\
    );
\wr_idx[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^dma_rst\,
      I1 => s00_axi_aresetn,
      O => inflight0
    );
\wr_ptr[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \^fifo_clr\,
      I1 => s00_axi_aresetn,
      O => fifo_rst
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_game_core is
  port (
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    ms_cnt_reg : out STD_LOGIC_VECTOR ( 27 downto 0 );
    btn_level : out STD_LOGIC_VECTOR ( 2 downto 0 );
    remaining_reg : out STD_LOGIC_VECTOR ( 15 downto 0 );
    ev_count : out STD_LOGIC_VECTOR ( 4 downto 0 );
    s_overflow : out STD_LOGIC;
    ev_push : out STD_LOGIC;
    locked : out STD_LOGIC;
    ev_full : out STD_LOGIC;
    stable_reg : out STD_LOGIC;
    ev_empty : out STD_LOGIC;
    rst : in STD_LOGIC;
    btn : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    O : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \remaining_reg[7]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \remaining_reg[11]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \remaining_reg[15]\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    fifo_rst : in STD_LOGIC;
    do_rd : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    fifo_clr : in STD_LOGIC;
    enable : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    dma_en : in STD_LOGIC;
    lock_trig : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_game_core : entity is "game_core";
end design_1_shotzombie_0_0_game_core;

architecture STRUCTURE of design_1_shotzombie_0_0_game_core is
  signal \^btn_level\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal data0 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal din : STD_LOGIC_VECTOR ( 29 downto 28 );
  signal \^ev_count\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^ev_full\ : STD_LOGIC;
  signal \^ev_push\ : STD_LOGIC;
  signal \gen_btn[1].u_db_n_3\ : STD_LOGIC;
  signal \gen_btn[2].u_db_n_5\ : STD_LOGIC;
  signal \^locked\ : STD_LOGIC;
  signal \ms_cnt[0]_i_2_n_0\ : STD_LOGIC;
  signal \^ms_cnt_reg\ : STD_LOGIC_VECTOR ( 27 downto 0 );
  signal \ms_cnt_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \ms_cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal push : STD_LOGIC;
  signal \^s_overflow\ : STD_LOGIC;
  signal s_overflow2 : STD_LOGIC;
  signal stable_d : STD_LOGIC;
  signal stable_d_0 : STD_LOGIC;
  signal stable_d_1 : STD_LOGIC;
  signal tick_cnt : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \tick_cnt0_carry__0_n_0\ : STD_LOGIC;
  signal \tick_cnt0_carry__0_n_1\ : STD_LOGIC;
  signal \tick_cnt0_carry__0_n_2\ : STD_LOGIC;
  signal \tick_cnt0_carry__0_n_3\ : STD_LOGIC;
  signal \tick_cnt0_carry__1_n_0\ : STD_LOGIC;
  signal \tick_cnt0_carry__1_n_1\ : STD_LOGIC;
  signal \tick_cnt0_carry__1_n_2\ : STD_LOGIC;
  signal \tick_cnt0_carry__1_n_3\ : STD_LOGIC;
  signal \tick_cnt0_carry__2_n_2\ : STD_LOGIC;
  signal \tick_cnt0_carry__2_n_3\ : STD_LOGIC;
  signal tick_cnt0_carry_n_0 : STD_LOGIC;
  signal tick_cnt0_carry_n_1 : STD_LOGIC;
  signal tick_cnt0_carry_n_2 : STD_LOGIC;
  signal tick_cnt0_carry_n_3 : STD_LOGIC;
  signal \tick_cnt[15]_i_2_n_0\ : STD_LOGIC;
  signal \tick_cnt[15]_i_3_n_0\ : STD_LOGIC;
  signal \tick_cnt[15]_i_4_n_0\ : STD_LOGIC;
  signal \tick_cnt[15]_i_5_n_0\ : STD_LOGIC;
  signal tick_cnt_0 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal tick_ms : STD_LOGIC;
  signal tick_ms_i_2_n_0 : STD_LOGIC;
  signal tick_ms_i_3_n_0 : STD_LOGIC;
  signal tick_ms_i_4_n_0 : STD_LOGIC;
  signal tick_ms_reg_n_0 : STD_LOGIC;
  signal u_fifo_n_40 : STD_LOGIC;
  signal u_lock_n_16 : STD_LOGIC;
  signal u_lock_n_17 : STD_LOGIC;
  signal \NLW_ms_cnt_reg[24]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_tick_cnt0_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_tick_cnt0_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \tick_cnt[0]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tick_cnt[10]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tick_cnt[11]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tick_cnt[12]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tick_cnt[13]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tick_cnt[14]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tick_cnt[15]_i_5\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \tick_cnt[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tick_cnt[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tick_cnt[3]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tick_cnt[4]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tick_cnt[5]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tick_cnt[6]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \tick_cnt[7]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tick_cnt[8]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tick_cnt[9]_i_1\ : label is "soft_lutpair12";
begin
  btn_level(2 downto 0) <= \^btn_level\(2 downto 0);
  ev_count(4 downto 0) <= \^ev_count\(4 downto 0);
  ev_full <= \^ev_full\;
  ev_push <= \^ev_push\;
  locked <= \^locked\;
  ms_cnt_reg(27 downto 0) <= \^ms_cnt_reg\(27 downto 0);
  s_overflow <= \^s_overflow\;
\gen_btn[0].u_db\: entity work.design_1_shotzombie_0_0_btn_debounce
     port map (
      DIC(0) => din(29),
      btn(0) => btn(0),
      \cnt[0]_i_2\ => \^btn_level\(2),
      rst => rst,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s_overflow2 => s_overflow2,
      stable_d => stable_d,
      stable_d_0 => stable_d_0,
      stable_d_1 => stable_d_1,
      stable_reg_0 => \^btn_level\(0),
      \wdata_reg[25]\ => \^btn_level\(1)
    );
\gen_btn[1].u_db\: entity work.design_1_shotzombie_0_0_btn_debounce_0
     port map (
      DIC(0) => din(28),
      btn(0) => btn(1),
      btn_level(0) => \^btn_level\(0),
      rst => rst,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      stable_d => stable_d_0,
      stable_d_0 => stable_d,
      stable_d_reg_0 => \gen_btn[1].u_db_n_3\,
      stable_reg_0 => \^btn_level\(1)
    );
\gen_btn[2].u_db\: entity work.design_1_shotzombie_0_0_btn_debounce_1
     port map (
      E(0) => \^ev_push\,
      btn(0) => btn(2),
      enable => enable,
      fifo_clr => fifo_clr,
      p_0_in => p_0_in,
      push => push,
      rst => rst,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      stable_d => stable_d_1,
      stable_reg_0 => \^btn_level\(2),
      stable_reg_1 => \gen_btn[2].u_db_n_5\,
      \wr_ptr_reg[3]\ => \^locked\,
      \wr_ptr_reg[3]_0\ => \gen_btn[1].u_db_n_3\,
      \wr_ptr_reg[3]_1\ => \^ev_full\
    );
\ms_cnt[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^ms_cnt_reg\(0),
      O => \ms_cnt[0]_i_2_n_0\
    );
\ms_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[0]_i_1_n_7\,
      Q => \^ms_cnt_reg\(0),
      R => rst
    );
\ms_cnt_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \ms_cnt_reg[0]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[0]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[0]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \ms_cnt_reg[0]_i_1_n_4\,
      O(2) => \ms_cnt_reg[0]_i_1_n_5\,
      O(1) => \ms_cnt_reg[0]_i_1_n_6\,
      O(0) => \ms_cnt_reg[0]_i_1_n_7\,
      S(3 downto 1) => \^ms_cnt_reg\(3 downto 1),
      S(0) => \ms_cnt[0]_i_2_n_0\
    );
\ms_cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[8]_i_1_n_5\,
      Q => \^ms_cnt_reg\(10),
      R => rst
    );
\ms_cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[8]_i_1_n_4\,
      Q => \^ms_cnt_reg\(11),
      R => rst
    );
\ms_cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[12]_i_1_n_7\,
      Q => \^ms_cnt_reg\(12),
      R => rst
    );
\ms_cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[8]_i_1_n_0\,
      CO(3) => \ms_cnt_reg[12]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[12]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[12]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[12]_i_1_n_4\,
      O(2) => \ms_cnt_reg[12]_i_1_n_5\,
      O(1) => \ms_cnt_reg[12]_i_1_n_6\,
      O(0) => \ms_cnt_reg[12]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(15 downto 12)
    );
\ms_cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[12]_i_1_n_6\,
      Q => \^ms_cnt_reg\(13),
      R => rst
    );
\ms_cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[12]_i_1_n_5\,
      Q => \^ms_cnt_reg\(14),
      R => rst
    );
\ms_cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[12]_i_1_n_4\,
      Q => \^ms_cnt_reg\(15),
      R => rst
    );
\ms_cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[16]_i_1_n_7\,
      Q => \^ms_cnt_reg\(16),
      R => rst
    );
\ms_cnt_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[12]_i_1_n_0\,
      CO(3) => \ms_cnt_reg[16]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[16]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[16]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[16]_i_1_n_4\,
      O(2) => \ms_cnt_reg[16]_i_1_n_5\,
      O(1) => \ms_cnt_reg[16]_i_1_n_6\,
      O(0) => \ms_cnt_reg[16]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(19 downto 16)
    );
\ms_cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[16]_i_1_n_6\,
      Q => \^ms_cnt_reg\(17),
      R => rst
    );
\ms_cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[16]_i_1_n_5\,
      Q => \^ms_cnt_reg\(18),
      R => rst
    );
\ms_cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[16]_i_1_n_4\,
      Q => \^ms_cnt_reg\(19),
      R => rst
    );
\ms_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[0]_i_1_n_6\,
      Q => \^ms_cnt_reg\(1),
      R => rst
    );
\ms_cnt_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[20]_i_1_n_7\,
      Q => \^ms_cnt_reg\(20),
      R => rst
    );
\ms_cnt_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[16]_i_1_n_0\,
      CO(3) => \ms_cnt_reg[20]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[20]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[20]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[20]_i_1_n_4\,
      O(2) => \ms_cnt_reg[20]_i_1_n_5\,
      O(1) => \ms_cnt_reg[20]_i_1_n_6\,
      O(0) => \ms_cnt_reg[20]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(23 downto 20)
    );
\ms_cnt_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[20]_i_1_n_6\,
      Q => \^ms_cnt_reg\(21),
      R => rst
    );
\ms_cnt_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[20]_i_1_n_5\,
      Q => \^ms_cnt_reg\(22),
      R => rst
    );
\ms_cnt_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[20]_i_1_n_4\,
      Q => \^ms_cnt_reg\(23),
      R => rst
    );
\ms_cnt_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[24]_i_1_n_7\,
      Q => \^ms_cnt_reg\(24),
      R => rst
    );
\ms_cnt_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[20]_i_1_n_0\,
      CO(3) => \NLW_ms_cnt_reg[24]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \ms_cnt_reg[24]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[24]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[24]_i_1_n_4\,
      O(2) => \ms_cnt_reg[24]_i_1_n_5\,
      O(1) => \ms_cnt_reg[24]_i_1_n_6\,
      O(0) => \ms_cnt_reg[24]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(27 downto 24)
    );
\ms_cnt_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[24]_i_1_n_6\,
      Q => \^ms_cnt_reg\(25),
      R => rst
    );
\ms_cnt_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[24]_i_1_n_5\,
      Q => \^ms_cnt_reg\(26),
      R => rst
    );
\ms_cnt_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[24]_i_1_n_4\,
      Q => \^ms_cnt_reg\(27),
      R => rst
    );
\ms_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[0]_i_1_n_5\,
      Q => \^ms_cnt_reg\(2),
      R => rst
    );
\ms_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[0]_i_1_n_4\,
      Q => \^ms_cnt_reg\(3),
      R => rst
    );
\ms_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[4]_i_1_n_7\,
      Q => \^ms_cnt_reg\(4),
      R => rst
    );
\ms_cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[0]_i_1_n_0\,
      CO(3) => \ms_cnt_reg[4]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[4]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[4]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[4]_i_1_n_4\,
      O(2) => \ms_cnt_reg[4]_i_1_n_5\,
      O(1) => \ms_cnt_reg[4]_i_1_n_6\,
      O(0) => \ms_cnt_reg[4]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(7 downto 4)
    );
\ms_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[4]_i_1_n_6\,
      Q => \^ms_cnt_reg\(5),
      R => rst
    );
\ms_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[4]_i_1_n_5\,
      Q => \^ms_cnt_reg\(6),
      R => rst
    );
\ms_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[4]_i_1_n_4\,
      Q => \^ms_cnt_reg\(7),
      R => rst
    );
\ms_cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[8]_i_1_n_7\,
      Q => \^ms_cnt_reg\(8),
      R => rst
    );
\ms_cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \ms_cnt_reg[4]_i_1_n_0\,
      CO(3) => \ms_cnt_reg[8]_i_1_n_0\,
      CO(2) => \ms_cnt_reg[8]_i_1_n_1\,
      CO(1) => \ms_cnt_reg[8]_i_1_n_2\,
      CO(0) => \ms_cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \ms_cnt_reg[8]_i_1_n_4\,
      O(2) => \ms_cnt_reg[8]_i_1_n_5\,
      O(1) => \ms_cnt_reg[8]_i_1_n_6\,
      O(0) => \ms_cnt_reg[8]_i_1_n_7\,
      S(3 downto 0) => \^ms_cnt_reg\(11 downto 8)
    );
\ms_cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => tick_ms,
      D => \ms_cnt_reg[8]_i_1_n_6\,
      Q => \^ms_cnt_reg\(9),
      R => rst
    );
s_overflow_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => u_fifo_n_40,
      Q => \^s_overflow\,
      R => fifo_rst
    );
tick_cnt0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => tick_cnt0_carry_n_0,
      CO(2) => tick_cnt0_carry_n_1,
      CO(1) => tick_cnt0_carry_n_2,
      CO(0) => tick_cnt0_carry_n_3,
      CYINIT => tick_cnt(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(4 downto 1),
      S(3 downto 0) => tick_cnt(4 downto 1)
    );
\tick_cnt0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => tick_cnt0_carry_n_0,
      CO(3) => \tick_cnt0_carry__0_n_0\,
      CO(2) => \tick_cnt0_carry__0_n_1\,
      CO(1) => \tick_cnt0_carry__0_n_2\,
      CO(0) => \tick_cnt0_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(8 downto 5),
      S(3 downto 0) => tick_cnt(8 downto 5)
    );
\tick_cnt0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt0_carry__0_n_0\,
      CO(3) => \tick_cnt0_carry__1_n_0\,
      CO(2) => \tick_cnt0_carry__1_n_1\,
      CO(1) => \tick_cnt0_carry__1_n_2\,
      CO(0) => \tick_cnt0_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => data0(12 downto 9),
      S(3 downto 0) => tick_cnt(12 downto 9)
    );
\tick_cnt0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \tick_cnt0_carry__1_n_0\,
      CO(3 downto 2) => \NLW_tick_cnt0_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \tick_cnt0_carry__2_n_2\,
      CO(0) => \tick_cnt0_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_tick_cnt0_carry__2_O_UNCONNECTED\(3),
      O(2 downto 0) => data0(15 downto 13),
      S(3) => '0',
      S(2 downto 0) => tick_cnt(15 downto 13)
    );
\tick_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \tick_cnt[15]_i_2_n_0\,
      I1 => tick_cnt(0),
      O => tick_cnt_0(0)
    );
\tick_cnt[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(10),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(10)
    );
\tick_cnt[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(11),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(11)
    );
\tick_cnt[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(12),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(12)
    );
\tick_cnt[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(13),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(13)
    );
\tick_cnt[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(14),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(14)
    );
\tick_cnt[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(15),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(15)
    );
\tick_cnt[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \tick_cnt[15]_i_3_n_0\,
      I1 => tick_cnt(11),
      I2 => tick_cnt(12),
      I3 => tick_cnt(7),
      I4 => tick_cnt(10),
      I5 => \tick_cnt[15]_i_4_n_0\,
      O => \tick_cnt[15]_i_2_n_0\
    );
\tick_cnt[15]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => tick_cnt(3),
      I1 => tick_cnt(13),
      I2 => tick_cnt(5),
      I3 => tick_cnt(4),
      O => \tick_cnt[15]_i_3_n_0\
    );
\tick_cnt[15]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => tick_cnt(8),
      I1 => tick_cnt(9),
      I2 => tick_cnt(1),
      I3 => tick_cnt(2),
      I4 => \tick_cnt[15]_i_5_n_0\,
      O => \tick_cnt[15]_i_4_n_0\
    );
\tick_cnt[15]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => tick_cnt(0),
      I1 => tick_cnt(6),
      I2 => tick_cnt(15),
      I3 => tick_cnt(14),
      O => \tick_cnt[15]_i_5_n_0\
    );
\tick_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(1),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(1)
    );
\tick_cnt[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(2),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(2)
    );
\tick_cnt[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(3),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(3)
    );
\tick_cnt[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(4),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(4)
    );
\tick_cnt[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(5),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(5)
    );
\tick_cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(6),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(6)
    );
\tick_cnt[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(7),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(7)
    );
\tick_cnt[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(8),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(8)
    );
\tick_cnt[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => data0(9),
      I1 => \tick_cnt[15]_i_2_n_0\,
      O => tick_cnt_0(9)
    );
\tick_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(0),
      Q => tick_cnt(0),
      R => rst
    );
\tick_cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(10),
      Q => tick_cnt(10),
      R => rst
    );
\tick_cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(11),
      Q => tick_cnt(11),
      R => rst
    );
\tick_cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(12),
      Q => tick_cnt(12),
      R => rst
    );
\tick_cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(13),
      Q => tick_cnt(13),
      R => rst
    );
\tick_cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(14),
      Q => tick_cnt(14),
      R => rst
    );
\tick_cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(15),
      Q => tick_cnt(15),
      R => rst
    );
\tick_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(1),
      Q => tick_cnt(1),
      R => rst
    );
\tick_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(2),
      Q => tick_cnt(2),
      R => rst
    );
\tick_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(3),
      Q => tick_cnt(3),
      R => rst
    );
\tick_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(4),
      Q => tick_cnt(4),
      R => rst
    );
\tick_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(5),
      Q => tick_cnt(5),
      R => rst
    );
\tick_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(6),
      Q => tick_cnt(6),
      R => rst
    );
\tick_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(7),
      Q => tick_cnt(7),
      R => rst
    );
\tick_cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(8),
      Q => tick_cnt(8),
      R => rst
    );
\tick_cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_cnt_0(9),
      Q => tick_cnt(9),
      R => rst
    );
tick_ms_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => tick_ms_i_2_n_0,
      I1 => tick_cnt(1),
      I2 => tick_cnt(0),
      I3 => tick_cnt(3),
      I4 => tick_cnt(2),
      I5 => tick_ms_i_3_n_0,
      O => tick_ms
    );
tick_ms_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0004"
    )
        port map (
      I0 => tick_cnt(7),
      I1 => tick_cnt(6),
      I2 => tick_cnt(5),
      I3 => tick_cnt(4),
      O => tick_ms_i_2_n_0
    );
tick_ms_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => tick_cnt(12),
      I1 => tick_cnt(13),
      I2 => tick_cnt(14),
      I3 => tick_cnt(15),
      I4 => tick_ms_i_4_n_0,
      O => tick_ms_i_3_n_0
    );
tick_ms_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => tick_cnt(11),
      I1 => tick_cnt(10),
      I2 => tick_cnt(9),
      I3 => tick_cnt(8),
      O => tick_ms_i_4_n_0
    );
tick_ms_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => tick_ms,
      Q => tick_ms_reg_n_0,
      R => rst
    );
u_fifo: entity work.design_1_shotzombie_0_0_event_fifo
     port map (
      D(31 downto 0) => D(31 downto 0),
      DIC(1 downto 0) => din(29 downto 28),
      E(0) => \^ev_push\,
      Q(1 downto 0) => Q(1 downto 0),
      btn_level(0) => \^btn_level\(2),
      \cnt_reg[0]_0\ => \^ev_count\(0),
      \cnt_reg[0]_1\ => \^ev_full\,
      \cnt_reg[0]_2\ => u_lock_n_16,
      \cnt_reg[1]_0\ => \^ev_count\(1),
      \cnt_reg[2]_0\ => \^ev_count\(2),
      \cnt_reg[3]_0\ => \^ev_count\(3),
      \cnt_reg[4]_0\ => \^ev_count\(4),
      \cnt_reg[4]_1\ => u_lock_n_17,
      \cnt_reg[4]_2\ => \^locked\,
      \cnt_reg[4]_3\ => \gen_btn[2].u_db_n_5\,
      dma_en => dma_en,
      do_rd => do_rd,
      ev_empty => ev_empty,
      fifo_rst => fifo_rst,
      ms_cnt_reg(27 downto 0) => \^ms_cnt_reg\(27 downto 0),
      p_0_in => p_0_in,
      push => push,
      s00_axi_aclk => s00_axi_aclk,
      s_overflow => \^s_overflow\,
      s_overflow_reg => u_fifo_n_40,
      stable_reg => stable_reg
    );
u_lock: entity work.design_1_shotzombie_0_0_lockout_timer
     port map (
      O(3 downto 0) => O(3 downto 0),
      do_rd => do_rd,
      enable => enable,
      ev_count(0) => \^ev_count\(0),
      ev_full => \^ev_full\,
      fifo_clr => fifo_clr,
      lock_trig => lock_trig,
      \reg_ctrl_reg[0]\ => u_lock_n_17,
      remaining_reg(15 downto 0) => remaining_reg(15 downto 0),
      \remaining_reg[0]_0\ => tick_ms_reg_n_0,
      \remaining_reg[11]_0\(3 downto 0) => \remaining_reg[11]\(3 downto 0),
      \remaining_reg[13]_0\ => \^locked\,
      \remaining_reg[15]_0\(3 downto 0) => \remaining_reg[15]\(3 downto 0),
      \remaining_reg[7]_0\(3 downto 0) => \remaining_reg[7]\(3 downto 0),
      rst => rst,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_aresetn_0 => u_lock_n_16,
      s_overflow2 => s_overflow2
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0_shotzombie_v1_0 is
  port (
    s00_axi_wready : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    m00_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_awaddr : out STD_LOGIC_VECTOR ( 29 downto 0 );
    axi_rvalid_reg : out STD_LOGIC;
    led : out STD_LOGIC_VECTOR ( 7 downto 0 );
    irq : out STD_LOGIC;
    m00_axi_awvalid : out STD_LOGIC;
    m00_axi_wvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    m00_axi_bready : out STD_LOGIC;
    m00_axi_bvalid : in STD_LOGIC;
    m00_axi_aclk : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    btn : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    m00_axi_aresetn : in STD_LOGIC;
    m00_axi_bresp : in STD_LOGIC_VECTOR ( 0 to 0 );
    m00_axi_awready : in STD_LOGIC;
    m00_axi_wready : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_shotzombie_0_0_shotzombie_v1_0 : entity is "shotzombie_v1_0";
end design_1_shotzombie_0_0_shotzombie_v1_0;

architecture STRUCTURE of design_1_shotzombie_0_0_shotzombie_v1_0 is
  signal \awaddr[12]_i_2_n_0\ : STD_LOGIC;
  signal \awaddr[12]_i_3_n_0\ : STD_LOGIC;
  signal \awaddr[12]_i_4_n_0\ : STD_LOGIC;
  signal \awaddr[12]_i_5_n_0\ : STD_LOGIC;
  signal \awaddr[16]_i_2_n_0\ : STD_LOGIC;
  signal \awaddr[16]_i_3_n_0\ : STD_LOGIC;
  signal \awaddr[16]_i_4_n_0\ : STD_LOGIC;
  signal \awaddr[16]_i_5_n_0\ : STD_LOGIC;
  signal \awaddr[20]_i_2_n_0\ : STD_LOGIC;
  signal \awaddr[4]_i_2_n_0\ : STD_LOGIC;
  signal \awaddr[4]_i_3_n_0\ : STD_LOGIC;
  signal \awaddr[4]_i_4_n_0\ : STD_LOGIC;
  signal \awaddr[8]_i_2_n_0\ : STD_LOGIC;
  signal \awaddr[8]_i_3_n_0\ : STD_LOGIC;
  signal \awaddr[8]_i_4_n_0\ : STD_LOGIC;
  signal \awaddr[8]_i_5_n_0\ : STD_LOGIC;
  signal btn_level : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal dma_en : STD_LOGIC;
  signal dma_err_q : STD_LOGIC;
  signal dma_mask : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal dma_rst : STD_LOGIC;
  signal dout : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal enable : STD_LOGIC;
  signal ev_count : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal ev_empty : STD_LOGIC;
  signal ev_full : STD_LOGIC;
  signal ev_push : STD_LOGIC;
  signal fifo_clr : STD_LOGIC;
  signal fifo_rst : STD_LOGIC;
  signal inflight : STD_LOGIC;
  signal inflight0 : STD_LOGIC;
  signal lock_trig : STD_LOGIC;
  signal locked : STD_LOGIC;
  signal m_addr : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal m_done : STD_LOGIC;
  signal ms_cnt_reg : STD_LOGIC_VECTOR ( 27 downto 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal reg_dma_adr : STD_LOGIC_VECTOR ( 17 downto 2 );
  signal rst : STD_LOGIC;
  signal s_overflow : STD_LOGIC;
  signal u_core_n_88 : STD_LOGIC;
  signal \u_fifo/do_rd\ : STD_LOGIC;
  signal \u_lock/remaining_reg\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal u_master_n_4 : STD_LOGIC;
  signal u_master_n_6 : STD_LOGIC;
  signal u_master_n_7 : STD_LOGIC;
  signal u_slave_n_56 : STD_LOGIC;
  signal u_slave_n_57 : STD_LOGIC;
  signal u_slave_n_58 : STD_LOGIC;
  signal u_slave_n_59 : STD_LOGIC;
  signal u_slave_n_60 : STD_LOGIC;
  signal u_slave_n_61 : STD_LOGIC;
  signal u_slave_n_62 : STD_LOGIC;
  signal u_slave_n_63 : STD_LOGIC;
  signal u_slave_n_64 : STD_LOGIC;
  signal u_slave_n_65 : STD_LOGIC;
  signal u_slave_n_66 : STD_LOGIC;
  signal u_slave_n_67 : STD_LOGIC;
  signal u_slave_n_68 : STD_LOGIC;
  signal u_slave_n_69 : STD_LOGIC;
  signal u_slave_n_70 : STD_LOGIC;
  signal u_slave_n_71 : STD_LOGIC;
  signal wr_idx : STD_LOGIC;
  signal \wr_idx[0]_i_4_n_0\ : STD_LOGIC;
  signal wr_idx_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \wr_idx_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[0]_i_3_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \wr_idx_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \wr_idx_reg__0\ : STD_LOGIC_VECTOR ( 31 downto 16 );
  signal \NLW_wr_idx_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
begin
\awaddr[12]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(12),
      I1 => dma_mask(10),
      I2 => wr_idx_reg(10),
      O => \awaddr[12]_i_2_n_0\
    );
\awaddr[12]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(11),
      I1 => dma_mask(9),
      I2 => wr_idx_reg(9),
      O => \awaddr[12]_i_3_n_0\
    );
\awaddr[12]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(10),
      I1 => dma_mask(8),
      I2 => wr_idx_reg(8),
      O => \awaddr[12]_i_4_n_0\
    );
\awaddr[12]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(9),
      I1 => dma_mask(7),
      I2 => wr_idx_reg(7),
      O => \awaddr[12]_i_5_n_0\
    );
\awaddr[16]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(16),
      I1 => dma_mask(14),
      I2 => wr_idx_reg(14),
      O => \awaddr[16]_i_2_n_0\
    );
\awaddr[16]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(15),
      I1 => dma_mask(13),
      I2 => wr_idx_reg(13),
      O => \awaddr[16]_i_3_n_0\
    );
\awaddr[16]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(14),
      I1 => dma_mask(12),
      I2 => wr_idx_reg(12),
      O => \awaddr[16]_i_4_n_0\
    );
\awaddr[16]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(13),
      I1 => dma_mask(11),
      I2 => wr_idx_reg(11),
      O => \awaddr[16]_i_5_n_0\
    );
\awaddr[20]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(17),
      I1 => dma_mask(15),
      I2 => wr_idx_reg(15),
      O => \awaddr[20]_i_2_n_0\
    );
\awaddr[4]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(4),
      I1 => dma_mask(2),
      I2 => wr_idx_reg(2),
      O => \awaddr[4]_i_2_n_0\
    );
\awaddr[4]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(3),
      I1 => dma_mask(1),
      I2 => wr_idx_reg(1),
      O => \awaddr[4]_i_3_n_0\
    );
\awaddr[4]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(2),
      I1 => dma_mask(0),
      I2 => wr_idx_reg(0),
      O => \awaddr[4]_i_4_n_0\
    );
\awaddr[8]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(8),
      I1 => dma_mask(6),
      I2 => wr_idx_reg(6),
      O => \awaddr[8]_i_2_n_0\
    );
\awaddr[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(7),
      I1 => dma_mask(5),
      I2 => wr_idx_reg(5),
      O => \awaddr[8]_i_3_n_0\
    );
\awaddr[8]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(6),
      I1 => dma_mask(4),
      I2 => wr_idx_reg(4),
      O => \awaddr[8]_i_4_n_0\
    );
\awaddr[8]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => reg_dma_adr(5),
      I1 => dma_mask(3),
      I2 => wr_idx_reg(3),
      O => \awaddr[8]_i_5_n_0\
    );
dma_err_q_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => u_master_n_7,
      Q => dma_err_q,
      R => '0'
    );
inflight_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => u_master_n_6,
      Q => inflight,
      R => '0'
    );
u_core: entity work.design_1_shotzombie_0_0_game_core
     port map (
      D(31 downto 0) => dout(31 downto 0),
      O(3) => u_slave_n_56,
      O(2) => u_slave_n_57,
      O(1) => u_slave_n_58,
      O(0) => u_slave_n_59,
      Q(1 downto 0) => p_0_in(1 downto 0),
      btn(2 downto 0) => btn(2 downto 0),
      btn_level(2 downto 0) => btn_level(2 downto 0),
      dma_en => dma_en,
      do_rd => \u_fifo/do_rd\,
      enable => enable,
      ev_count(4 downto 0) => ev_count(4 downto 0),
      ev_empty => ev_empty,
      ev_full => ev_full,
      ev_push => ev_push,
      fifo_clr => fifo_clr,
      fifo_rst => fifo_rst,
      lock_trig => lock_trig,
      locked => locked,
      ms_cnt_reg(27 downto 0) => ms_cnt_reg(27 downto 0),
      remaining_reg(15 downto 0) => \u_lock/remaining_reg\(15 downto 0),
      \remaining_reg[11]\(3) => u_slave_n_64,
      \remaining_reg[11]\(2) => u_slave_n_65,
      \remaining_reg[11]\(1) => u_slave_n_66,
      \remaining_reg[11]\(0) => u_slave_n_67,
      \remaining_reg[15]\(3) => u_slave_n_68,
      \remaining_reg[15]\(2) => u_slave_n_69,
      \remaining_reg[15]\(1) => u_slave_n_70,
      \remaining_reg[15]\(0) => u_slave_n_71,
      \remaining_reg[7]\(3) => u_slave_n_60,
      \remaining_reg[7]\(2) => u_slave_n_61,
      \remaining_reg[7]\(1) => u_slave_n_62,
      \remaining_reg[7]\(0) => u_slave_n_63,
      rst => rst,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      s_overflow => s_overflow,
      stable_reg => u_core_n_88
    );
u_master: entity work.design_1_shotzombie_0_0_shotzombie_v1_0_M00_AXI
     port map (
      D(31 downto 0) => dout(31 downto 0),
      \FSM_onehot_state_reg[0]_0\ => u_master_n_4,
      \awaddr_reg[31]_0\(29 downto 0) => m_addr(31 downto 2),
      dma_en => dma_en,
      dma_err_q => dma_err_q,
      dma_err_q_reg => u_master_n_7,
      dma_rst => dma_rst,
      ev_empty => ev_empty,
      inflight => inflight,
      inflight_reg => u_master_n_6,
      m00_axi_aclk => m00_axi_aclk,
      m00_axi_aresetn => m00_axi_aresetn,
      m00_axi_awaddr(29 downto 0) => m00_axi_awaddr(29 downto 0),
      m00_axi_awready => m00_axi_awready,
      m00_axi_awvalid => m00_axi_awvalid,
      m00_axi_bready => m00_axi_bready,
      m00_axi_bresp(0) => m00_axi_bresp(0),
      m00_axi_bvalid => m00_axi_bvalid,
      m00_axi_wdata(31 downto 0) => m00_axi_wdata(31 downto 0),
      m00_axi_wready => m00_axi_wready,
      m00_axi_wvalid => m00_axi_wvalid,
      m_done => m_done,
      s00_axi_aresetn => s00_axi_aresetn,
      wr_idx => wr_idx
    );
u_slave: entity work.design_1_shotzombie_0_0_shotzombie_v1_0_S00_AXI
     port map (
      D(30 downto 2) => dout(31 downto 3),
      D(1 downto 0) => dout(1 downto 0),
      O(3) => u_slave_n_56,
      O(2) => u_slave_n_57,
      O(1) => u_slave_n_58,
      O(0) => u_slave_n_59,
      Q(1 downto 0) => p_0_in(1 downto 0),
      S(2) => \awaddr[4]_i_2_n_0\,
      S(1) => \awaddr[4]_i_3_n_0\,
      S(0) => \awaddr[4]_i_4_n_0\,
      SR(0) => rst,
      \awaddr_reg[12]\(3) => \awaddr[12]_i_2_n_0\,
      \awaddr_reg[12]\(2) => \awaddr[12]_i_3_n_0\,
      \awaddr_reg[12]\(1) => \awaddr[12]_i_4_n_0\,
      \awaddr_reg[12]\(0) => \awaddr[12]_i_5_n_0\,
      \awaddr_reg[16]\(3) => \awaddr[16]_i_2_n_0\,
      \awaddr_reg[16]\(2) => \awaddr[16]_i_3_n_0\,
      \awaddr_reg[16]\(1) => \awaddr[16]_i_4_n_0\,
      \awaddr_reg[16]\(0) => \awaddr[16]_i_5_n_0\,
      \awaddr_reg[20]\(0) => \awaddr[20]_i_2_n_0\,
      \awaddr_reg[8]\(3) => \awaddr[8]_i_2_n_0\,
      \awaddr_reg[8]\(2) => \awaddr[8]_i_3_n_0\,
      \awaddr_reg[8]\(1) => \awaddr[8]_i_4_n_0\,
      \awaddr_reg[8]\(0) => \awaddr[8]_i_5_n_0\,
      axi_arready_reg_0 => s00_axi_arready,
      axi_awready_reg_0 => s00_axi_wready,
      \axi_rdata_reg[2]_0\ => u_core_n_88,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      btn_level(2 downto 0) => btn_level(2 downto 0),
      dma_en => dma_en,
      dma_err_q => dma_err_q,
      dma_rst => dma_rst,
      do_rd => \u_fifo/do_rd\,
      enable => enable,
      ev_count(4 downto 0) => ev_count(4 downto 0),
      ev_empty => ev_empty,
      ev_full => ev_full,
      ev_push => ev_push,
      fifo_clr => fifo_clr,
      fifo_rst => fifo_rst,
      inflight => inflight,
      inflight0 => inflight0,
      irq => irq,
      led(7 downto 0) => led(7 downto 0),
      lock_trig => lock_trig,
      locked => locked,
      m_done => m_done,
      ms_cnt_reg(27 downto 0) => ms_cnt_reg(27 downto 0),
      \rd_ptr_reg[3]\ => u_master_n_4,
      \reg_dma_adr_reg[17]_0\(15 downto 0) => reg_dma_adr(17 downto 2),
      \reg_dma_adr_reg[31]_0\(29 downto 0) => m_addr(31 downto 2),
      \reg_dma_msk_reg[15]_0\(15 downto 0) => dma_mask(15 downto 0),
      \reg_lock_ms_reg[11]_0\(3) => u_slave_n_64,
      \reg_lock_ms_reg[11]_0\(2) => u_slave_n_65,
      \reg_lock_ms_reg[11]_0\(1) => u_slave_n_66,
      \reg_lock_ms_reg[11]_0\(0) => u_slave_n_67,
      \reg_lock_ms_reg[14]_0\(3) => u_slave_n_68,
      \reg_lock_ms_reg[14]_0\(2) => u_slave_n_69,
      \reg_lock_ms_reg[14]_0\(1) => u_slave_n_70,
      \reg_lock_ms_reg[14]_0\(0) => u_slave_n_71,
      \reg_lock_ms_reg[7]_0\(3) => u_slave_n_60,
      \reg_lock_ms_reg[7]_0\(2) => u_slave_n_61,
      \reg_lock_ms_reg[7]_0\(1) => u_slave_n_62,
      \reg_lock_ms_reg[7]_0\(0) => u_slave_n_63,
      remaining_reg(15 downto 0) => \u_lock/remaining_reg\(15 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(3 downto 0) => s00_axi_araddr(3 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(3 downto 0) => s00_axi_awaddr(3 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      s_overflow => s_overflow,
      wr_idx_reg(15 downto 0) => wr_idx_reg(15 downto 0),
      \wr_idx_reg__0\(15 downto 0) => \wr_idx_reg__0\(31 downto 16)
    );
\wr_idx[0]_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_idx_reg(0),
      O => \wr_idx[0]_i_4_n_0\
    );
\wr_idx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[0]_i_3_n_7\,
      Q => wr_idx_reg(0),
      R => inflight0
    );
\wr_idx_reg[0]_i_3\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \wr_idx_reg[0]_i_3_n_0\,
      CO(2) => \wr_idx_reg[0]_i_3_n_1\,
      CO(1) => \wr_idx_reg[0]_i_3_n_2\,
      CO(0) => \wr_idx_reg[0]_i_3_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \wr_idx_reg[0]_i_3_n_4\,
      O(2) => \wr_idx_reg[0]_i_3_n_5\,
      O(1) => \wr_idx_reg[0]_i_3_n_6\,
      O(0) => \wr_idx_reg[0]_i_3_n_7\,
      S(3 downto 1) => wr_idx_reg(3 downto 1),
      S(0) => \wr_idx[0]_i_4_n_0\
    );
\wr_idx_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[8]_i_1_n_5\,
      Q => wr_idx_reg(10),
      R => inflight0
    );
\wr_idx_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[8]_i_1_n_4\,
      Q => wr_idx_reg(11),
      R => inflight0
    );
\wr_idx_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[12]_i_1_n_7\,
      Q => wr_idx_reg(12),
      R => inflight0
    );
\wr_idx_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[8]_i_1_n_0\,
      CO(3) => \wr_idx_reg[12]_i_1_n_0\,
      CO(2) => \wr_idx_reg[12]_i_1_n_1\,
      CO(1) => \wr_idx_reg[12]_i_1_n_2\,
      CO(0) => \wr_idx_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[12]_i_1_n_4\,
      O(2) => \wr_idx_reg[12]_i_1_n_5\,
      O(1) => \wr_idx_reg[12]_i_1_n_6\,
      O(0) => \wr_idx_reg[12]_i_1_n_7\,
      S(3 downto 0) => wr_idx_reg(15 downto 12)
    );
\wr_idx_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[12]_i_1_n_6\,
      Q => wr_idx_reg(13),
      R => inflight0
    );
\wr_idx_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[12]_i_1_n_5\,
      Q => wr_idx_reg(14),
      R => inflight0
    );
\wr_idx_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[12]_i_1_n_4\,
      Q => wr_idx_reg(15),
      R => inflight0
    );
\wr_idx_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[16]_i_1_n_7\,
      Q => \wr_idx_reg__0\(16),
      R => inflight0
    );
\wr_idx_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[12]_i_1_n_0\,
      CO(3) => \wr_idx_reg[16]_i_1_n_0\,
      CO(2) => \wr_idx_reg[16]_i_1_n_1\,
      CO(1) => \wr_idx_reg[16]_i_1_n_2\,
      CO(0) => \wr_idx_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[16]_i_1_n_4\,
      O(2) => \wr_idx_reg[16]_i_1_n_5\,
      O(1) => \wr_idx_reg[16]_i_1_n_6\,
      O(0) => \wr_idx_reg[16]_i_1_n_7\,
      S(3 downto 0) => \wr_idx_reg__0\(19 downto 16)
    );
\wr_idx_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[16]_i_1_n_6\,
      Q => \wr_idx_reg__0\(17),
      R => inflight0
    );
\wr_idx_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[16]_i_1_n_5\,
      Q => \wr_idx_reg__0\(18),
      R => inflight0
    );
\wr_idx_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[16]_i_1_n_4\,
      Q => \wr_idx_reg__0\(19),
      R => inflight0
    );
\wr_idx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[0]_i_3_n_6\,
      Q => wr_idx_reg(1),
      R => inflight0
    );
\wr_idx_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[20]_i_1_n_7\,
      Q => \wr_idx_reg__0\(20),
      R => inflight0
    );
\wr_idx_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[16]_i_1_n_0\,
      CO(3) => \wr_idx_reg[20]_i_1_n_0\,
      CO(2) => \wr_idx_reg[20]_i_1_n_1\,
      CO(1) => \wr_idx_reg[20]_i_1_n_2\,
      CO(0) => \wr_idx_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[20]_i_1_n_4\,
      O(2) => \wr_idx_reg[20]_i_1_n_5\,
      O(1) => \wr_idx_reg[20]_i_1_n_6\,
      O(0) => \wr_idx_reg[20]_i_1_n_7\,
      S(3 downto 0) => \wr_idx_reg__0\(23 downto 20)
    );
\wr_idx_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[20]_i_1_n_6\,
      Q => \wr_idx_reg__0\(21),
      R => inflight0
    );
\wr_idx_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[20]_i_1_n_5\,
      Q => \wr_idx_reg__0\(22),
      R => inflight0
    );
\wr_idx_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[20]_i_1_n_4\,
      Q => \wr_idx_reg__0\(23),
      R => inflight0
    );
\wr_idx_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[24]_i_1_n_7\,
      Q => \wr_idx_reg__0\(24),
      R => inflight0
    );
\wr_idx_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[20]_i_1_n_0\,
      CO(3) => \wr_idx_reg[24]_i_1_n_0\,
      CO(2) => \wr_idx_reg[24]_i_1_n_1\,
      CO(1) => \wr_idx_reg[24]_i_1_n_2\,
      CO(0) => \wr_idx_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[24]_i_1_n_4\,
      O(2) => \wr_idx_reg[24]_i_1_n_5\,
      O(1) => \wr_idx_reg[24]_i_1_n_6\,
      O(0) => \wr_idx_reg[24]_i_1_n_7\,
      S(3 downto 0) => \wr_idx_reg__0\(27 downto 24)
    );
\wr_idx_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[24]_i_1_n_6\,
      Q => \wr_idx_reg__0\(25),
      R => inflight0
    );
\wr_idx_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[24]_i_1_n_5\,
      Q => \wr_idx_reg__0\(26),
      R => inflight0
    );
\wr_idx_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[24]_i_1_n_4\,
      Q => \wr_idx_reg__0\(27),
      R => inflight0
    );
\wr_idx_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[28]_i_1_n_7\,
      Q => \wr_idx_reg__0\(28),
      R => inflight0
    );
\wr_idx_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[24]_i_1_n_0\,
      CO(3) => \NLW_wr_idx_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \wr_idx_reg[28]_i_1_n_1\,
      CO(1) => \wr_idx_reg[28]_i_1_n_2\,
      CO(0) => \wr_idx_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[28]_i_1_n_4\,
      O(2) => \wr_idx_reg[28]_i_1_n_5\,
      O(1) => \wr_idx_reg[28]_i_1_n_6\,
      O(0) => \wr_idx_reg[28]_i_1_n_7\,
      S(3 downto 0) => \wr_idx_reg__0\(31 downto 28)
    );
\wr_idx_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[28]_i_1_n_6\,
      Q => \wr_idx_reg__0\(29),
      R => inflight0
    );
\wr_idx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[0]_i_3_n_5\,
      Q => wr_idx_reg(2),
      R => inflight0
    );
\wr_idx_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[28]_i_1_n_5\,
      Q => \wr_idx_reg__0\(30),
      R => inflight0
    );
\wr_idx_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[28]_i_1_n_4\,
      Q => \wr_idx_reg__0\(31),
      R => inflight0
    );
\wr_idx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[0]_i_3_n_4\,
      Q => wr_idx_reg(3),
      R => inflight0
    );
\wr_idx_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[4]_i_1_n_7\,
      Q => wr_idx_reg(4),
      R => inflight0
    );
\wr_idx_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[0]_i_3_n_0\,
      CO(3) => \wr_idx_reg[4]_i_1_n_0\,
      CO(2) => \wr_idx_reg[4]_i_1_n_1\,
      CO(1) => \wr_idx_reg[4]_i_1_n_2\,
      CO(0) => \wr_idx_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[4]_i_1_n_4\,
      O(2) => \wr_idx_reg[4]_i_1_n_5\,
      O(1) => \wr_idx_reg[4]_i_1_n_6\,
      O(0) => \wr_idx_reg[4]_i_1_n_7\,
      S(3 downto 0) => wr_idx_reg(7 downto 4)
    );
\wr_idx_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[4]_i_1_n_6\,
      Q => wr_idx_reg(5),
      R => inflight0
    );
\wr_idx_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[4]_i_1_n_5\,
      Q => wr_idx_reg(6),
      R => inflight0
    );
\wr_idx_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[4]_i_1_n_4\,
      Q => wr_idx_reg(7),
      R => inflight0
    );
\wr_idx_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[8]_i_1_n_7\,
      Q => wr_idx_reg(8),
      R => inflight0
    );
\wr_idx_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \wr_idx_reg[4]_i_1_n_0\,
      CO(3) => \wr_idx_reg[8]_i_1_n_0\,
      CO(2) => \wr_idx_reg[8]_i_1_n_1\,
      CO(1) => \wr_idx_reg[8]_i_1_n_2\,
      CO(0) => \wr_idx_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \wr_idx_reg[8]_i_1_n_4\,
      O(2) => \wr_idx_reg[8]_i_1_n_5\,
      O(1) => \wr_idx_reg[8]_i_1_n_6\,
      O(0) => \wr_idx_reg[8]_i_1_n_7\,
      S(3 downto 0) => wr_idx_reg(11 downto 8)
    );
\wr_idx_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => wr_idx,
      D => \wr_idx_reg[8]_i_1_n_6\,
      Q => wr_idx_reg(9),
      R => inflight0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_shotzombie_0_0 is
  port (
    btn : in STD_LOGIC_VECTOR ( 2 downto 0 );
    led : out STD_LOGIC_VECTOR ( 7 downto 0 );
    irq : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 5 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    m00_axi_aclk : in STD_LOGIC;
    m00_axi_aresetn : in STD_LOGIC;
    m00_axi_awaddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_awlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m00_axi_awsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m00_axi_awburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m00_axi_awlock : out STD_LOGIC;
    m00_axi_awcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axi_awprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m00_axi_awqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axi_awvalid : out STD_LOGIC;
    m00_axi_awready : in STD_LOGIC;
    m00_axi_wdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_wstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axi_wlast : out STD_LOGIC;
    m00_axi_wvalid : out STD_LOGIC;
    m00_axi_wready : in STD_LOGIC;
    m00_axi_bresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m00_axi_bvalid : in STD_LOGIC;
    m00_axi_bready : out STD_LOGIC;
    m00_axi_araddr : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_arlen : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m00_axi_arsize : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m00_axi_arburst : out STD_LOGIC_VECTOR ( 1 downto 0 );
    m00_axi_arlock : out STD_LOGIC;
    m00_axi_arcache : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axi_arprot : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m00_axi_arqos : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m00_axi_arvalid : out STD_LOGIC;
    m00_axi_arready : in STD_LOGIC;
    m00_axi_rdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    m00_axi_rresp : in STD_LOGIC_VECTOR ( 1 downto 0 );
    m00_axi_rlast : in STD_LOGIC;
    m00_axi_rvalid : in STD_LOGIC;
    m00_axi_rready : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_shotzombie_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_shotzombie_0_0 : entity is "design_1_shotzombie_0_0,shotzombie_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_shotzombie_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_shotzombie_0_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of design_1_shotzombie_0_0 : entity is "shotzombie_v1_0,Vivado 2018.3";
end design_1_shotzombie_0_0;

architecture STRUCTURE of design_1_shotzombie_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^m00_axi_awaddr\ : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal \^s00_axi_awready\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of irq : signal is "xilinx.com:signal:interrupt:1.0 irq INTERRUPT";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of irq : signal is "XIL_INTERFACENAME irq, SENSITIVITY LEVEL_HIGH, PortWidth 1";
  attribute x_interface_info of m00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 m00_axi_aclk CLK";
  attribute x_interface_parameter of m00_axi_aclk : signal is "XIL_INTERFACENAME m00_axi_aclk, ASSOCIATED_BUSIF M00_AXI, ASSOCIATED_RESET m00_axi_aresetn, FREQ_HZ 50000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of m00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 m00_axi_aresetn RST";
  attribute x_interface_parameter of m00_axi_aresetn : signal is "XIL_INTERFACENAME m00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of m00_axi_arlock : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARLOCK";
  attribute x_interface_info of m00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARREADY";
  attribute x_interface_info of m00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARVALID";
  attribute x_interface_info of m00_axi_awlock : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWLOCK";
  attribute x_interface_info of m00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWREADY";
  attribute x_interface_info of m00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWVALID";
  attribute x_interface_info of m00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BREADY";
  attribute x_interface_info of m00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BVALID";
  attribute x_interface_info of m00_axi_rlast : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RLAST";
  attribute x_interface_info of m00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RREADY";
  attribute x_interface_info of m00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RVALID";
  attribute x_interface_info of m00_axi_wlast : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WLAST";
  attribute x_interface_info of m00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WREADY";
  attribute x_interface_info of m00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WVALID";
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s00_axi_aclk CLK";
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME s00_axi_aclk, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s00_axi_aresetn RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME s00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of m00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARADDR";
  attribute x_interface_info of m00_axi_arburst : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARBURST";
  attribute x_interface_info of m00_axi_arcache : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARCACHE";
  attribute x_interface_info of m00_axi_arlen : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARLEN";
  attribute x_interface_info of m00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARPROT";
  attribute x_interface_info of m00_axi_arqos : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARQOS";
  attribute x_interface_info of m00_axi_arsize : signal is "xilinx.com:interface:aximm:1.0 M00_AXI ARSIZE";
  attribute x_interface_info of m00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWADDR";
  attribute x_interface_parameter of m00_axi_awaddr : signal is "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of m00_axi_awburst : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWBURST";
  attribute x_interface_info of m00_axi_awcache : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWCACHE";
  attribute x_interface_info of m00_axi_awlen : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWLEN";
  attribute x_interface_info of m00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWPROT";
  attribute x_interface_info of m00_axi_awqos : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWQOS";
  attribute x_interface_info of m00_axi_awsize : signal is "xilinx.com:interface:aximm:1.0 M00_AXI AWSIZE";
  attribute x_interface_info of m00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 M00_AXI BRESP";
  attribute x_interface_info of m00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RDATA";
  attribute x_interface_info of m00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 M00_AXI RRESP";
  attribute x_interface_info of m00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WDATA";
  attribute x_interface_info of m00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 M00_AXI WSTRB";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  m00_axi_araddr(31) <= \<const0>\;
  m00_axi_araddr(30) <= \<const0>\;
  m00_axi_araddr(29) <= \<const0>\;
  m00_axi_araddr(28) <= \<const0>\;
  m00_axi_araddr(27) <= \<const0>\;
  m00_axi_araddr(26) <= \<const0>\;
  m00_axi_araddr(25) <= \<const0>\;
  m00_axi_araddr(24) <= \<const0>\;
  m00_axi_araddr(23) <= \<const0>\;
  m00_axi_araddr(22) <= \<const0>\;
  m00_axi_araddr(21) <= \<const0>\;
  m00_axi_araddr(20) <= \<const0>\;
  m00_axi_araddr(19) <= \<const0>\;
  m00_axi_araddr(18) <= \<const0>\;
  m00_axi_araddr(17) <= \<const0>\;
  m00_axi_araddr(16) <= \<const0>\;
  m00_axi_araddr(15) <= \<const0>\;
  m00_axi_araddr(14) <= \<const0>\;
  m00_axi_araddr(13) <= \<const0>\;
  m00_axi_araddr(12) <= \<const0>\;
  m00_axi_araddr(11) <= \<const0>\;
  m00_axi_araddr(10) <= \<const0>\;
  m00_axi_araddr(9) <= \<const0>\;
  m00_axi_araddr(8) <= \<const0>\;
  m00_axi_araddr(7) <= \<const0>\;
  m00_axi_araddr(6) <= \<const0>\;
  m00_axi_araddr(5) <= \<const0>\;
  m00_axi_araddr(4) <= \<const0>\;
  m00_axi_araddr(3) <= \<const0>\;
  m00_axi_araddr(2) <= \<const0>\;
  m00_axi_araddr(1) <= \<const0>\;
  m00_axi_araddr(0) <= \<const0>\;
  m00_axi_arburst(1) <= \<const0>\;
  m00_axi_arburst(0) <= \<const1>\;
  m00_axi_arcache(3) <= \<const0>\;
  m00_axi_arcache(2) <= \<const0>\;
  m00_axi_arcache(1) <= \<const1>\;
  m00_axi_arcache(0) <= \<const1>\;
  m00_axi_arlen(7) <= \<const0>\;
  m00_axi_arlen(6) <= \<const0>\;
  m00_axi_arlen(5) <= \<const0>\;
  m00_axi_arlen(4) <= \<const0>\;
  m00_axi_arlen(3) <= \<const0>\;
  m00_axi_arlen(2) <= \<const0>\;
  m00_axi_arlen(1) <= \<const0>\;
  m00_axi_arlen(0) <= \<const0>\;
  m00_axi_arlock <= \<const0>\;
  m00_axi_arprot(2) <= \<const0>\;
  m00_axi_arprot(1) <= \<const0>\;
  m00_axi_arprot(0) <= \<const0>\;
  m00_axi_arqos(3) <= \<const0>\;
  m00_axi_arqos(2) <= \<const0>\;
  m00_axi_arqos(1) <= \<const0>\;
  m00_axi_arqos(0) <= \<const0>\;
  m00_axi_arsize(2) <= \<const0>\;
  m00_axi_arsize(1) <= \<const1>\;
  m00_axi_arsize(0) <= \<const0>\;
  m00_axi_arvalid <= \<const0>\;
  m00_axi_awaddr(31 downto 2) <= \^m00_axi_awaddr\(31 downto 2);
  m00_axi_awaddr(1) <= \<const0>\;
  m00_axi_awaddr(0) <= \<const0>\;
  m00_axi_awburst(1) <= \<const0>\;
  m00_axi_awburst(0) <= \<const1>\;
  m00_axi_awcache(3) <= \<const0>\;
  m00_axi_awcache(2) <= \<const0>\;
  m00_axi_awcache(1) <= \<const1>\;
  m00_axi_awcache(0) <= \<const1>\;
  m00_axi_awlen(7) <= \<const0>\;
  m00_axi_awlen(6) <= \<const0>\;
  m00_axi_awlen(5) <= \<const0>\;
  m00_axi_awlen(4) <= \<const0>\;
  m00_axi_awlen(3) <= \<const0>\;
  m00_axi_awlen(2) <= \<const0>\;
  m00_axi_awlen(1) <= \<const0>\;
  m00_axi_awlen(0) <= \<const0>\;
  m00_axi_awlock <= \<const0>\;
  m00_axi_awprot(2) <= \<const0>\;
  m00_axi_awprot(1) <= \<const0>\;
  m00_axi_awprot(0) <= \<const0>\;
  m00_axi_awqos(3) <= \<const0>\;
  m00_axi_awqos(2) <= \<const0>\;
  m00_axi_awqos(1) <= \<const0>\;
  m00_axi_awqos(0) <= \<const0>\;
  m00_axi_awsize(2) <= \<const0>\;
  m00_axi_awsize(1) <= \<const1>\;
  m00_axi_awsize(0) <= \<const0>\;
  m00_axi_rready <= \<const1>\;
  m00_axi_wlast <= \<const1>\;
  m00_axi_wstrb(3) <= \<const1>\;
  m00_axi_wstrb(2) <= \<const1>\;
  m00_axi_wstrb(1) <= \<const1>\;
  m00_axi_wstrb(0) <= \<const1>\;
  s00_axi_awready <= \^s00_axi_awready\;
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
  s00_axi_wready <= \^s00_axi_awready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_shotzombie_0_0_shotzombie_v1_0
     port map (
      axi_rvalid_reg => s00_axi_rvalid,
      btn(2 downto 0) => btn(2 downto 0),
      irq => irq,
      led(7 downto 0) => led(7 downto 0),
      m00_axi_aclk => m00_axi_aclk,
      m00_axi_aresetn => m00_axi_aresetn,
      m00_axi_awaddr(29 downto 0) => \^m00_axi_awaddr\(31 downto 2),
      m00_axi_awready => m00_axi_awready,
      m00_axi_awvalid => m00_axi_awvalid,
      m00_axi_bready => m00_axi_bready,
      m00_axi_bresp(0) => m00_axi_bresp(1),
      m00_axi_bvalid => m00_axi_bvalid,
      m00_axi_wdata(31 downto 0) => m00_axi_wdata(31 downto 0),
      m00_axi_wready => m00_axi_wready,
      m00_axi_wvalid => m00_axi_wvalid,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(3 downto 0) => s00_axi_araddr(5 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(3 downto 0) => s00_axi_awaddr(5 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => \^s00_axi_awready\,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
