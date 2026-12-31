// Copyright 1986-2018 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2018.3 (win64) Build 2405991 Thu Dec  6 23:38:27 MST 2018
// Date        : Thu Dec 17 14:43:54 2026
// Host        : F223-PC10 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_shotzombie_0_0_sim_netlist.v
// Design      : design_1_shotzombie_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce
   (stable_d,
    stable_reg_0,
    s_overflow2,
    DIC,
    rst,
    btn,
    s00_axi_aclk,
    \wdata_reg[25] ,
    stable_d_0,
    stable_d_1,
    \cnt[0]_i_2 ,
    s00_axi_aresetn);
  output stable_d;
  output stable_reg_0;
  output s_overflow2;
  output [0:0]DIC;
  input rst;
  input [0:0]btn;
  input s00_axi_aclk;
  input \wdata_reg[25] ;
  input stable_d_0;
  input stable_d_1;
  input \cnt[0]_i_2 ;
  input s00_axi_aresetn;

  wire [0:0]DIC;
  wire [0:0]btn;
  wire \cnt[0]_i_1__0_n_0 ;
  wire \cnt[0]_i_2 ;
  wire \cnt[0]_i_3__0_n_0 ;
  wire \cnt[0]_i_4_n_0 ;
  wire \cnt[0]_i_5_n_0 ;
  wire \cnt[0]_i_6_n_0 ;
  wire \cnt[0]_i_7_n_0 ;
  wire [19:0]cnt_reg;
  wire \cnt_reg[0]_i_2_n_0 ;
  wire \cnt_reg[0]_i_2_n_1 ;
  wire \cnt_reg[0]_i_2_n_2 ;
  wire \cnt_reg[0]_i_2_n_3 ;
  wire \cnt_reg[0]_i_2_n_4 ;
  wire \cnt_reg[0]_i_2_n_5 ;
  wire \cnt_reg[0]_i_2_n_6 ;
  wire \cnt_reg[0]_i_2_n_7 ;
  wire \cnt_reg[12]_i_1_n_0 ;
  wire \cnt_reg[12]_i_1_n_1 ;
  wire \cnt_reg[12]_i_1_n_2 ;
  wire \cnt_reg[12]_i_1_n_3 ;
  wire \cnt_reg[12]_i_1_n_4 ;
  wire \cnt_reg[12]_i_1_n_5 ;
  wire \cnt_reg[12]_i_1_n_6 ;
  wire \cnt_reg[12]_i_1_n_7 ;
  wire \cnt_reg[16]_i_1_n_1 ;
  wire \cnt_reg[16]_i_1_n_2 ;
  wire \cnt_reg[16]_i_1_n_3 ;
  wire \cnt_reg[16]_i_1_n_4 ;
  wire \cnt_reg[16]_i_1_n_5 ;
  wire \cnt_reg[16]_i_1_n_6 ;
  wire \cnt_reg[16]_i_1_n_7 ;
  wire \cnt_reg[4]_i_1_n_0 ;
  wire \cnt_reg[4]_i_1_n_1 ;
  wire \cnt_reg[4]_i_1_n_2 ;
  wire \cnt_reg[4]_i_1_n_3 ;
  wire \cnt_reg[4]_i_1_n_4 ;
  wire \cnt_reg[4]_i_1_n_5 ;
  wire \cnt_reg[4]_i_1_n_6 ;
  wire \cnt_reg[4]_i_1_n_7 ;
  wire \cnt_reg[8]_i_1_n_0 ;
  wire \cnt_reg[8]_i_1_n_1 ;
  wire \cnt_reg[8]_i_1_n_2 ;
  wire \cnt_reg[8]_i_1_n_3 ;
  wire \cnt_reg[8]_i_1_n_4 ;
  wire \cnt_reg[8]_i_1_n_5 ;
  wire \cnt_reg[8]_i_1_n_6 ;
  wire \cnt_reg[8]_i_1_n_7 ;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s_overflow2;
  wire stable_d;
  wire stable_d_0;
  wire stable_d_1;
  wire stable_i_1_n_0;
  wire stable_reg_0;
  wire sync_0;
  wire sync_1;
  wire \wdata_reg[25] ;
  wire [3:3]\NLW_cnt_reg[16]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFA8A8FFFFFFFFFF)) 
    \cnt[0]_i_1__0 
       (.I0(\cnt[0]_i_3__0_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_4_n_0 ),
        .I3(stable_reg_0),
        .I4(sync_1),
        .I5(s00_axi_aresetn),
        .O(\cnt[0]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h22F2FFFF22F222F2)) 
    \cnt[0]_i_3 
       (.I0(stable_reg_0),
        .I1(stable_d),
        .I2(\wdata_reg[25] ),
        .I3(stable_d_0),
        .I4(stable_d_1),
        .I5(\cnt[0]_i_2 ),
        .O(s_overflow2));
  LUT4 #(
    .INIT(16'h8000)) 
    \cnt[0]_i_3__0 
       (.I0(cnt_reg[17]),
        .I1(cnt_reg[16]),
        .I2(cnt_reg[19]),
        .I3(cnt_reg[18]),
        .O(\cnt[0]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \cnt[0]_i_4 
       (.I0(cnt_reg[14]),
        .I1(cnt_reg[10]),
        .I2(cnt_reg[13]),
        .I3(cnt_reg[12]),
        .I4(cnt_reg[11]),
        .I5(\cnt[0]_i_6_n_0 ),
        .O(\cnt[0]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_5 
       (.I0(cnt_reg[0]),
        .O(\cnt[0]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \cnt[0]_i_6 
       (.I0(cnt_reg[9]),
        .I1(\cnt[0]_i_7_n_0 ),
        .I2(cnt_reg[7]),
        .I3(cnt_reg[6]),
        .I4(cnt_reg[8]),
        .O(\cnt[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \cnt[0]_i_7 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[5]),
        .I5(cnt_reg[4]),
        .O(\cnt[0]_i_7_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2_n_7 ),
        .Q(cnt_reg[0]),
        .R(\cnt[0]_i_1__0_n_0 ));
  CARRY4 \cnt_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\cnt_reg[0]_i_2_n_0 ,\cnt_reg[0]_i_2_n_1 ,\cnt_reg[0]_i_2_n_2 ,\cnt_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\cnt_reg[0]_i_2_n_4 ,\cnt_reg[0]_i_2_n_5 ,\cnt_reg[0]_i_2_n_6 ,\cnt_reg[0]_i_2_n_7 }),
        .S({cnt_reg[3:1],\cnt[0]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1_n_5 ),
        .Q(cnt_reg[10]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1_n_4 ),
        .Q(cnt_reg[11]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1_n_7 ),
        .Q(cnt_reg[12]),
        .R(\cnt[0]_i_1__0_n_0 ));
  CARRY4 \cnt_reg[12]_i_1 
       (.CI(\cnt_reg[8]_i_1_n_0 ),
        .CO({\cnt_reg[12]_i_1_n_0 ,\cnt_reg[12]_i_1_n_1 ,\cnt_reg[12]_i_1_n_2 ,\cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[12]_i_1_n_4 ,\cnt_reg[12]_i_1_n_5 ,\cnt_reg[12]_i_1_n_6 ,\cnt_reg[12]_i_1_n_7 }),
        .S(cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1_n_6 ),
        .Q(cnt_reg[13]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1_n_5 ),
        .Q(cnt_reg[14]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1_n_4 ),
        .Q(cnt_reg[15]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[16] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1_n_7 ),
        .Q(cnt_reg[16]),
        .R(\cnt[0]_i_1__0_n_0 ));
  CARRY4 \cnt_reg[16]_i_1 
       (.CI(\cnt_reg[12]_i_1_n_0 ),
        .CO({\NLW_cnt_reg[16]_i_1_CO_UNCONNECTED [3],\cnt_reg[16]_i_1_n_1 ,\cnt_reg[16]_i_1_n_2 ,\cnt_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[16]_i_1_n_4 ,\cnt_reg[16]_i_1_n_5 ,\cnt_reg[16]_i_1_n_6 ,\cnt_reg[16]_i_1_n_7 }),
        .S(cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[17] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1_n_6 ),
        .Q(cnt_reg[17]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[18] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1_n_5 ),
        .Q(cnt_reg[18]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[19] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1_n_4 ),
        .Q(cnt_reg[19]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2_n_6 ),
        .Q(cnt_reg[1]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2_n_5 ),
        .Q(cnt_reg[2]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2_n_4 ),
        .Q(cnt_reg[3]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1_n_7 ),
        .Q(cnt_reg[4]),
        .R(\cnt[0]_i_1__0_n_0 ));
  CARRY4 \cnt_reg[4]_i_1 
       (.CI(\cnt_reg[0]_i_2_n_0 ),
        .CO({\cnt_reg[4]_i_1_n_0 ,\cnt_reg[4]_i_1_n_1 ,\cnt_reg[4]_i_1_n_2 ,\cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[4]_i_1_n_4 ,\cnt_reg[4]_i_1_n_5 ,\cnt_reg[4]_i_1_n_6 ,\cnt_reg[4]_i_1_n_7 }),
        .S(cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1_n_6 ),
        .Q(cnt_reg[5]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1_n_5 ),
        .Q(cnt_reg[6]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1_n_4 ),
        .Q(cnt_reg[7]),
        .R(\cnt[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1_n_7 ),
        .Q(cnt_reg[8]),
        .R(\cnt[0]_i_1__0_n_0 ));
  CARRY4 \cnt_reg[8]_i_1 
       (.CI(\cnt_reg[4]_i_1_n_0 ),
        .CO({\cnt_reg[8]_i_1_n_0 ,\cnt_reg[8]_i_1_n_1 ,\cnt_reg[8]_i_1_n_2 ,\cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[8]_i_1_n_4 ,\cnt_reg[8]_i_1_n_5 ,\cnt_reg[8]_i_1_n_6 ,\cnt_reg[8]_i_1_n_7 }),
        .S(cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1_n_6 ),
        .Q(cnt_reg[9]),
        .R(\cnt[0]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hDD0D)) 
    mem_reg_0_15_24_29_i_1
       (.I0(stable_reg_0),
        .I1(stable_d),
        .I2(\wdata_reg[25] ),
        .I3(stable_d_0),
        .O(DIC));
  FDRE #(
    .INIT(1'b0)) 
    stable_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_reg_0),
        .Q(stable_d),
        .R(rst));
  LUT5 #(
    .INIT(32'hFF1FE000)) 
    stable_i_1
       (.I0(\cnt[0]_i_4_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_3__0_n_0 ),
        .I3(sync_1),
        .I4(stable_reg_0),
        .O(stable_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_i_1_n_0),
        .Q(stable_reg_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_0_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(btn),
        .Q(sync_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_1_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sync_0),
        .Q(sync_1),
        .R(rst));
endmodule

(* ORIG_REF_NAME = "btn_debounce" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce_0
   (stable_d,
    stable_reg_0,
    DIC,
    stable_d_reg_0,
    rst,
    btn,
    s00_axi_aclk,
    stable_d_0,
    btn_level,
    s00_axi_aresetn);
  output stable_d;
  output stable_reg_0;
  output [0:0]DIC;
  output stable_d_reg_0;
  input rst;
  input [0:0]btn;
  input s00_axi_aclk;
  input stable_d_0;
  input [0:0]btn_level;
  input s00_axi_aresetn;

  wire [0:0]DIC;
  wire [0:0]btn;
  wire [0:0]btn_level;
  wire \cnt[0]_i_1__1_n_0 ;
  wire \cnt[0]_i_3__1_n_0 ;
  wire \cnt[0]_i_4__0_n_0 ;
  wire \cnt[0]_i_5__0_n_0 ;
  wire \cnt[0]_i_6__0_n_0 ;
  wire \cnt[0]_i_7__0_n_0 ;
  wire [19:0]cnt_reg;
  wire \cnt_reg[0]_i_2__0_n_0 ;
  wire \cnt_reg[0]_i_2__0_n_1 ;
  wire \cnt_reg[0]_i_2__0_n_2 ;
  wire \cnt_reg[0]_i_2__0_n_3 ;
  wire \cnt_reg[0]_i_2__0_n_4 ;
  wire \cnt_reg[0]_i_2__0_n_5 ;
  wire \cnt_reg[0]_i_2__0_n_6 ;
  wire \cnt_reg[0]_i_2__0_n_7 ;
  wire \cnt_reg[12]_i_1__0_n_0 ;
  wire \cnt_reg[12]_i_1__0_n_1 ;
  wire \cnt_reg[12]_i_1__0_n_2 ;
  wire \cnt_reg[12]_i_1__0_n_3 ;
  wire \cnt_reg[12]_i_1__0_n_4 ;
  wire \cnt_reg[12]_i_1__0_n_5 ;
  wire \cnt_reg[12]_i_1__0_n_6 ;
  wire \cnt_reg[12]_i_1__0_n_7 ;
  wire \cnt_reg[16]_i_1__0_n_1 ;
  wire \cnt_reg[16]_i_1__0_n_2 ;
  wire \cnt_reg[16]_i_1__0_n_3 ;
  wire \cnt_reg[16]_i_1__0_n_4 ;
  wire \cnt_reg[16]_i_1__0_n_5 ;
  wire \cnt_reg[16]_i_1__0_n_6 ;
  wire \cnt_reg[16]_i_1__0_n_7 ;
  wire \cnt_reg[4]_i_1__0_n_0 ;
  wire \cnt_reg[4]_i_1__0_n_1 ;
  wire \cnt_reg[4]_i_1__0_n_2 ;
  wire \cnt_reg[4]_i_1__0_n_3 ;
  wire \cnt_reg[4]_i_1__0_n_4 ;
  wire \cnt_reg[4]_i_1__0_n_5 ;
  wire \cnt_reg[4]_i_1__0_n_6 ;
  wire \cnt_reg[4]_i_1__0_n_7 ;
  wire \cnt_reg[8]_i_1__0_n_0 ;
  wire \cnt_reg[8]_i_1__0_n_1 ;
  wire \cnt_reg[8]_i_1__0_n_2 ;
  wire \cnt_reg[8]_i_1__0_n_3 ;
  wire \cnt_reg[8]_i_1__0_n_4 ;
  wire \cnt_reg[8]_i_1__0_n_5 ;
  wire \cnt_reg[8]_i_1__0_n_6 ;
  wire \cnt_reg[8]_i_1__0_n_7 ;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire stable_d;
  wire stable_d_0;
  wire stable_d_reg_0;
  wire stable_i_1__0_n_0;
  wire stable_reg_0;
  wire sync_0_reg_n_0;
  wire sync_1_reg_n_0;
  wire [3:3]\NLW_cnt_reg[16]_i_1__0_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFA8A8FFFFFFFFFF)) 
    \cnt[0]_i_1__1 
       (.I0(\cnt[0]_i_3__1_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_4__0_n_0 ),
        .I3(stable_reg_0),
        .I4(sync_1_reg_n_0),
        .I5(s00_axi_aresetn),
        .O(\cnt[0]_i_1__1_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \cnt[0]_i_3__1 
       (.I0(cnt_reg[17]),
        .I1(cnt_reg[16]),
        .I2(cnt_reg[19]),
        .I3(cnt_reg[18]),
        .O(\cnt[0]_i_3__1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \cnt[0]_i_4__0 
       (.I0(cnt_reg[14]),
        .I1(cnt_reg[10]),
        .I2(cnt_reg[13]),
        .I3(cnt_reg[12]),
        .I4(cnt_reg[11]),
        .I5(\cnt[0]_i_6__0_n_0 ),
        .O(\cnt[0]_i_4__0_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_5__0 
       (.I0(cnt_reg[0]),
        .O(\cnt[0]_i_5__0_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \cnt[0]_i_6__0 
       (.I0(cnt_reg[9]),
        .I1(\cnt[0]_i_7__0_n_0 ),
        .I2(cnt_reg[7]),
        .I3(cnt_reg[6]),
        .I4(cnt_reg[8]),
        .O(\cnt[0]_i_6__0_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \cnt[0]_i_7__0 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[5]),
        .I5(cnt_reg[4]),
        .O(\cnt[0]_i_7__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__0_n_7 ),
        .Q(cnt_reg[0]),
        .R(\cnt[0]_i_1__1_n_0 ));
  CARRY4 \cnt_reg[0]_i_2__0 
       (.CI(1'b0),
        .CO({\cnt_reg[0]_i_2__0_n_0 ,\cnt_reg[0]_i_2__0_n_1 ,\cnt_reg[0]_i_2__0_n_2 ,\cnt_reg[0]_i_2__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\cnt_reg[0]_i_2__0_n_4 ,\cnt_reg[0]_i_2__0_n_5 ,\cnt_reg[0]_i_2__0_n_6 ,\cnt_reg[0]_i_2__0_n_7 }),
        .S({cnt_reg[3:1],\cnt[0]_i_5__0_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__0_n_5 ),
        .Q(cnt_reg[10]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__0_n_4 ),
        .Q(cnt_reg[11]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__0_n_7 ),
        .Q(cnt_reg[12]),
        .R(\cnt[0]_i_1__1_n_0 ));
  CARRY4 \cnt_reg[12]_i_1__0 
       (.CI(\cnt_reg[8]_i_1__0_n_0 ),
        .CO({\cnt_reg[12]_i_1__0_n_0 ,\cnt_reg[12]_i_1__0_n_1 ,\cnt_reg[12]_i_1__0_n_2 ,\cnt_reg[12]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[12]_i_1__0_n_4 ,\cnt_reg[12]_i_1__0_n_5 ,\cnt_reg[12]_i_1__0_n_6 ,\cnt_reg[12]_i_1__0_n_7 }),
        .S(cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__0_n_6 ),
        .Q(cnt_reg[13]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__0_n_5 ),
        .Q(cnt_reg[14]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__0_n_4 ),
        .Q(cnt_reg[15]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[16] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__0_n_7 ),
        .Q(cnt_reg[16]),
        .R(\cnt[0]_i_1__1_n_0 ));
  CARRY4 \cnt_reg[16]_i_1__0 
       (.CI(\cnt_reg[12]_i_1__0_n_0 ),
        .CO({\NLW_cnt_reg[16]_i_1__0_CO_UNCONNECTED [3],\cnt_reg[16]_i_1__0_n_1 ,\cnt_reg[16]_i_1__0_n_2 ,\cnt_reg[16]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[16]_i_1__0_n_4 ,\cnt_reg[16]_i_1__0_n_5 ,\cnt_reg[16]_i_1__0_n_6 ,\cnt_reg[16]_i_1__0_n_7 }),
        .S(cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[17] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__0_n_6 ),
        .Q(cnt_reg[17]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[18] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__0_n_5 ),
        .Q(cnt_reg[18]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[19] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__0_n_4 ),
        .Q(cnt_reg[19]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__0_n_6 ),
        .Q(cnt_reg[1]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__0_n_5 ),
        .Q(cnt_reg[2]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__0_n_4 ),
        .Q(cnt_reg[3]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__0_n_7 ),
        .Q(cnt_reg[4]),
        .R(\cnt[0]_i_1__1_n_0 ));
  CARRY4 \cnt_reg[4]_i_1__0 
       (.CI(\cnt_reg[0]_i_2__0_n_0 ),
        .CO({\cnt_reg[4]_i_1__0_n_0 ,\cnt_reg[4]_i_1__0_n_1 ,\cnt_reg[4]_i_1__0_n_2 ,\cnt_reg[4]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[4]_i_1__0_n_4 ,\cnt_reg[4]_i_1__0_n_5 ,\cnt_reg[4]_i_1__0_n_6 ,\cnt_reg[4]_i_1__0_n_7 }),
        .S(cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__0_n_6 ),
        .Q(cnt_reg[5]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__0_n_5 ),
        .Q(cnt_reg[6]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__0_n_4 ),
        .Q(cnt_reg[7]),
        .R(\cnt[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__0_n_7 ),
        .Q(cnt_reg[8]),
        .R(\cnt[0]_i_1__1_n_0 ));
  CARRY4 \cnt_reg[8]_i_1__0 
       (.CI(\cnt_reg[4]_i_1__0_n_0 ),
        .CO({\cnt_reg[8]_i_1__0_n_0 ,\cnt_reg[8]_i_1__0_n_1 ,\cnt_reg[8]_i_1__0_n_2 ,\cnt_reg[8]_i_1__0_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[8]_i_1__0_n_4 ,\cnt_reg[8]_i_1__0_n_5 ,\cnt_reg[8]_i_1__0_n_6 ,\cnt_reg[8]_i_1__0_n_7 }),
        .S(cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__0_n_6 ),
        .Q(cnt_reg[9]),
        .R(\cnt[0]_i_1__1_n_0 ));
  LUT4 #(
    .INIT(16'h4044)) 
    mem_reg_0_15_24_29_i_2
       (.I0(stable_d),
        .I1(stable_reg_0),
        .I2(stable_d_0),
        .I3(btn_level),
        .O(DIC));
  FDRE #(
    .INIT(1'b0)) 
    stable_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_reg_0),
        .Q(stable_d),
        .R(rst));
  LUT5 #(
    .INIT(32'hFF1FE000)) 
    stable_i_1__0
       (.I0(\cnt[0]_i_4__0_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_3__1_n_0 ),
        .I3(sync_1_reg_n_0),
        .I4(stable_reg_0),
        .O(stable_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_i_1__0_n_0),
        .Q(stable_reg_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_0_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(btn),
        .Q(sync_0_reg_n_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_1_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sync_0_reg_n_0),
        .Q(sync_1_reg_n_0),
        .R(rst));
  LUT4 #(
    .INIT(16'h4F44)) 
    \wr_ptr[3]_i_4 
       (.I0(stable_d),
        .I1(stable_reg_0),
        .I2(stable_d_0),
        .I3(btn_level),
        .O(stable_d_reg_0));
endmodule

(* ORIG_REF_NAME = "btn_debounce" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce_1
   (stable_d,
    stable_reg_0,
    p_0_in,
    E,
    push,
    stable_reg_1,
    rst,
    btn,
    s00_axi_aclk,
    s00_axi_aresetn,
    fifo_clr,
    \wr_ptr_reg[3] ,
    \wr_ptr_reg[3]_0 ,
    enable,
    \wr_ptr_reg[3]_1 );
  output stable_d;
  output stable_reg_0;
  output p_0_in;
  output [0:0]E;
  output push;
  output stable_reg_1;
  input rst;
  input [0:0]btn;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input fifo_clr;
  input \wr_ptr_reg[3] ;
  input \wr_ptr_reg[3]_0 ;
  input enable;
  input \wr_ptr_reg[3]_1 ;

  wire [0:0]E;
  wire [0:0]btn;
  wire \cnt[0]_i_1__2_n_0 ;
  wire \cnt[0]_i_3__2_n_0 ;
  wire \cnt[0]_i_4__1_n_0 ;
  wire \cnt[0]_i_5__1_n_0 ;
  wire \cnt[0]_i_6__1_n_0 ;
  wire \cnt[0]_i_7__1_n_0 ;
  wire [19:0]cnt_reg;
  wire \cnt_reg[0]_i_2__1_n_0 ;
  wire \cnt_reg[0]_i_2__1_n_1 ;
  wire \cnt_reg[0]_i_2__1_n_2 ;
  wire \cnt_reg[0]_i_2__1_n_3 ;
  wire \cnt_reg[0]_i_2__1_n_4 ;
  wire \cnt_reg[0]_i_2__1_n_5 ;
  wire \cnt_reg[0]_i_2__1_n_6 ;
  wire \cnt_reg[0]_i_2__1_n_7 ;
  wire \cnt_reg[12]_i_1__1_n_0 ;
  wire \cnt_reg[12]_i_1__1_n_1 ;
  wire \cnt_reg[12]_i_1__1_n_2 ;
  wire \cnt_reg[12]_i_1__1_n_3 ;
  wire \cnt_reg[12]_i_1__1_n_4 ;
  wire \cnt_reg[12]_i_1__1_n_5 ;
  wire \cnt_reg[12]_i_1__1_n_6 ;
  wire \cnt_reg[12]_i_1__1_n_7 ;
  wire \cnt_reg[16]_i_1__1_n_1 ;
  wire \cnt_reg[16]_i_1__1_n_2 ;
  wire \cnt_reg[16]_i_1__1_n_3 ;
  wire \cnt_reg[16]_i_1__1_n_4 ;
  wire \cnt_reg[16]_i_1__1_n_5 ;
  wire \cnt_reg[16]_i_1__1_n_6 ;
  wire \cnt_reg[16]_i_1__1_n_7 ;
  wire \cnt_reg[4]_i_1__1_n_0 ;
  wire \cnt_reg[4]_i_1__1_n_1 ;
  wire \cnt_reg[4]_i_1__1_n_2 ;
  wire \cnt_reg[4]_i_1__1_n_3 ;
  wire \cnt_reg[4]_i_1__1_n_4 ;
  wire \cnt_reg[4]_i_1__1_n_5 ;
  wire \cnt_reg[4]_i_1__1_n_6 ;
  wire \cnt_reg[4]_i_1__1_n_7 ;
  wire \cnt_reg[8]_i_1__1_n_0 ;
  wire \cnt_reg[8]_i_1__1_n_1 ;
  wire \cnt_reg[8]_i_1__1_n_2 ;
  wire \cnt_reg[8]_i_1__1_n_3 ;
  wire \cnt_reg[8]_i_1__1_n_4 ;
  wire \cnt_reg[8]_i_1__1_n_5 ;
  wire \cnt_reg[8]_i_1__1_n_6 ;
  wire \cnt_reg[8]_i_1__1_n_7 ;
  wire enable;
  wire fifo_clr;
  wire p_0_in;
  wire push;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire stable_d;
  wire stable_i_1__1_n_0;
  wire stable_reg_0;
  wire stable_reg_1;
  wire sync_0_reg_n_0;
  wire sync_1_reg_n_0;
  wire \wr_ptr_reg[3] ;
  wire \wr_ptr_reg[3]_0 ;
  wire \wr_ptr_reg[3]_1 ;
  wire [3:3]\NLW_cnt_reg[16]_i_1__1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFA8A8FFFFFFFFFF)) 
    \cnt[0]_i_1__2 
       (.I0(\cnt[0]_i_3__2_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_4__1_n_0 ),
        .I3(stable_reg_0),
        .I4(sync_1_reg_n_0),
        .I5(s00_axi_aresetn),
        .O(\cnt[0]_i_1__2_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \cnt[0]_i_3__2 
       (.I0(cnt_reg[17]),
        .I1(cnt_reg[16]),
        .I2(cnt_reg[19]),
        .I3(cnt_reg[18]),
        .O(\cnt[0]_i_3__2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \cnt[0]_i_4__1 
       (.I0(cnt_reg[14]),
        .I1(cnt_reg[10]),
        .I2(cnt_reg[13]),
        .I3(cnt_reg[12]),
        .I4(cnt_reg[11]),
        .I5(\cnt[0]_i_6__1_n_0 ),
        .O(\cnt[0]_i_4__1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_5__1 
       (.I0(cnt_reg[0]),
        .O(\cnt[0]_i_5__1_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \cnt[0]_i_6__1 
       (.I0(cnt_reg[9]),
        .I1(\cnt[0]_i_7__1_n_0 ),
        .I2(cnt_reg[7]),
        .I3(cnt_reg[6]),
        .I4(cnt_reg[8]),
        .O(\cnt[0]_i_6__1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \cnt[0]_i_7__1 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[1]),
        .I4(cnt_reg[5]),
        .I5(cnt_reg[4]),
        .O(\cnt[0]_i_7__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hF200)) 
    \cnt[4]_i_3 
       (.I0(stable_reg_0),
        .I1(stable_d),
        .I2(\wr_ptr_reg[3]_0 ),
        .I3(enable),
        .O(stable_reg_1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__1_n_7 ),
        .Q(cnt_reg[0]),
        .R(\cnt[0]_i_1__2_n_0 ));
  CARRY4 \cnt_reg[0]_i_2__1 
       (.CI(1'b0),
        .CO({\cnt_reg[0]_i_2__1_n_0 ,\cnt_reg[0]_i_2__1_n_1 ,\cnt_reg[0]_i_2__1_n_2 ,\cnt_reg[0]_i_2__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\cnt_reg[0]_i_2__1_n_4 ,\cnt_reg[0]_i_2__1_n_5 ,\cnt_reg[0]_i_2__1_n_6 ,\cnt_reg[0]_i_2__1_n_7 }),
        .S({cnt_reg[3:1],\cnt[0]_i_5__1_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__1_n_5 ),
        .Q(cnt_reg[10]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__1_n_4 ),
        .Q(cnt_reg[11]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__1_n_7 ),
        .Q(cnt_reg[12]),
        .R(\cnt[0]_i_1__2_n_0 ));
  CARRY4 \cnt_reg[12]_i_1__1 
       (.CI(\cnt_reg[8]_i_1__1_n_0 ),
        .CO({\cnt_reg[12]_i_1__1_n_0 ,\cnt_reg[12]_i_1__1_n_1 ,\cnt_reg[12]_i_1__1_n_2 ,\cnt_reg[12]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[12]_i_1__1_n_4 ,\cnt_reg[12]_i_1__1_n_5 ,\cnt_reg[12]_i_1__1_n_6 ,\cnt_reg[12]_i_1__1_n_7 }),
        .S(cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__1_n_6 ),
        .Q(cnt_reg[13]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__1_n_5 ),
        .Q(cnt_reg[14]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[12]_i_1__1_n_4 ),
        .Q(cnt_reg[15]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[16] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__1_n_7 ),
        .Q(cnt_reg[16]),
        .R(\cnt[0]_i_1__2_n_0 ));
  CARRY4 \cnt_reg[16]_i_1__1 
       (.CI(\cnt_reg[12]_i_1__1_n_0 ),
        .CO({\NLW_cnt_reg[16]_i_1__1_CO_UNCONNECTED [3],\cnt_reg[16]_i_1__1_n_1 ,\cnt_reg[16]_i_1__1_n_2 ,\cnt_reg[16]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[16]_i_1__1_n_4 ,\cnt_reg[16]_i_1__1_n_5 ,\cnt_reg[16]_i_1__1_n_6 ,\cnt_reg[16]_i_1__1_n_7 }),
        .S(cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[17] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__1_n_6 ),
        .Q(cnt_reg[17]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[18] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__1_n_5 ),
        .Q(cnt_reg[18]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[19] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[16]_i_1__1_n_4 ),
        .Q(cnt_reg[19]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__1_n_6 ),
        .Q(cnt_reg[1]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__1_n_5 ),
        .Q(cnt_reg[2]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_i_2__1_n_4 ),
        .Q(cnt_reg[3]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__1_n_7 ),
        .Q(cnt_reg[4]),
        .R(\cnt[0]_i_1__2_n_0 ));
  CARRY4 \cnt_reg[4]_i_1__1 
       (.CI(\cnt_reg[0]_i_2__1_n_0 ),
        .CO({\cnt_reg[4]_i_1__1_n_0 ,\cnt_reg[4]_i_1__1_n_1 ,\cnt_reg[4]_i_1__1_n_2 ,\cnt_reg[4]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[4]_i_1__1_n_4 ,\cnt_reg[4]_i_1__1_n_5 ,\cnt_reg[4]_i_1__1_n_6 ,\cnt_reg[4]_i_1__1_n_7 }),
        .S(cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__1_n_6 ),
        .Q(cnt_reg[5]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__1_n_5 ),
        .Q(cnt_reg[6]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[4]_i_1__1_n_4 ),
        .Q(cnt_reg[7]),
        .R(\cnt[0]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__1_n_7 ),
        .Q(cnt_reg[8]),
        .R(\cnt[0]_i_1__2_n_0 ));
  CARRY4 \cnt_reg[8]_i_1__1 
       (.CI(\cnt_reg[4]_i_1__1_n_0 ),
        .CO({\cnt_reg[8]_i_1__1_n_0 ,\cnt_reg[8]_i_1__1_n_1 ,\cnt_reg[8]_i_1__1_n_2 ,\cnt_reg[8]_i_1__1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\cnt_reg[8]_i_1__1_n_4 ,\cnt_reg[8]_i_1__1_n_5 ,\cnt_reg[8]_i_1__1_n_6 ,\cnt_reg[8]_i_1__1_n_7 }),
        .S(cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[8]_i_1__1_n_6 ),
        .Q(cnt_reg[9]),
        .R(\cnt[0]_i_1__2_n_0 ));
  LUT3 #(
    .INIT(8'h08)) 
    mem_reg_0_15_0_5_i_1
       (.I0(E),
        .I1(s00_axi_aresetn),
        .I2(fifo_clr),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00008A88)) 
    s_overflow_i_2
       (.I0(enable),
        .I1(\wr_ptr_reg[3]_0 ),
        .I2(stable_d),
        .I3(stable_reg_0),
        .I4(\wr_ptr_reg[3] ),
        .O(push));
  FDRE #(
    .INIT(1'b0)) 
    stable_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_reg_0),
        .Q(stable_d),
        .R(rst));
  LUT5 #(
    .INIT(32'hFF1FE000)) 
    stable_i_1__1
       (.I0(\cnt[0]_i_4__1_n_0 ),
        .I1(cnt_reg[15]),
        .I2(\cnt[0]_i_3__2_n_0 ),
        .I3(sync_1_reg_n_0),
        .I4(stable_reg_0),
        .O(stable_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(stable_i_1__1_n_0),
        .Q(stable_reg_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_0_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(btn),
        .Q(sync_0_reg_n_0),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    sync_1_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sync_0_reg_n_0),
        .Q(sync_1_reg_n_0),
        .R(rst));
  LUT6 #(
    .INIT(64'h0000000055040000)) 
    \wr_ptr[3]_i_2 
       (.I0(\wr_ptr_reg[3] ),
        .I1(stable_reg_0),
        .I2(stable_d),
        .I3(\wr_ptr_reg[3]_0 ),
        .I4(enable),
        .I5(\wr_ptr_reg[3]_1 ),
        .O(E));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_shotzombie_0_0,shotzombie_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "shotzombie_v1_0,Vivado 2018.3" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (btn,
    led,
    irq,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready,
    m00_axi_aclk,
    m00_axi_aresetn,
    m00_axi_awaddr,
    m00_axi_awlen,
    m00_axi_awsize,
    m00_axi_awburst,
    m00_axi_awlock,
    m00_axi_awcache,
    m00_axi_awprot,
    m00_axi_awqos,
    m00_axi_awvalid,
    m00_axi_awready,
    m00_axi_wdata,
    m00_axi_wstrb,
    m00_axi_wlast,
    m00_axi_wvalid,
    m00_axi_wready,
    m00_axi_bresp,
    m00_axi_bvalid,
    m00_axi_bready,
    m00_axi_araddr,
    m00_axi_arlen,
    m00_axi_arsize,
    m00_axi_arburst,
    m00_axi_arlock,
    m00_axi_arcache,
    m00_axi_arprot,
    m00_axi_arqos,
    m00_axi_arvalid,
    m00_axi_arready,
    m00_axi_rdata,
    m00_axi_rresp,
    m00_axi_rlast,
    m00_axi_rvalid,
    m00_axi_rready);
  input [2:0]btn;
  output [7:0]led;
  (* x_interface_info = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *) (* x_interface_parameter = "XIL_INTERFACENAME irq, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output irq;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 s00_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME s00_axi_aclk, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 s00_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME s00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [5:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 m00_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME m00_axi_aclk, ASSOCIATED_BUSIF M00_AXI, ASSOCIATED_RESET m00_axi_aresetn, FREQ_HZ 50000000, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input m00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 m00_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME m00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input m00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 256, PHASE 0.000, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) output [31:0]m00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWLEN" *) output [7:0]m00_axi_awlen;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWSIZE" *) output [2:0]m00_axi_awsize;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWBURST" *) output [1:0]m00_axi_awburst;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWLOCK" *) output m00_axi_awlock;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWCACHE" *) output [3:0]m00_axi_awcache;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWPROT" *) output [2:0]m00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWQOS" *) output [3:0]m00_axi_awqos;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWVALID" *) output m00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI AWREADY" *) input m00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI WDATA" *) output [31:0]m00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI WSTRB" *) output [3:0]m00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI WLAST" *) output m00_axi_wlast;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI WVALID" *) output m00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI WREADY" *) input m00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI BRESP" *) input [1:0]m00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI BVALID" *) input m00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI BREADY" *) output m00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARADDR" *) output [31:0]m00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARLEN" *) output [7:0]m00_axi_arlen;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARSIZE" *) output [2:0]m00_axi_arsize;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARBURST" *) output [1:0]m00_axi_arburst;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARLOCK" *) output m00_axi_arlock;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARCACHE" *) output [3:0]m00_axi_arcache;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARPROT" *) output [2:0]m00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARQOS" *) output [3:0]m00_axi_arqos;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARVALID" *) output m00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI ARREADY" *) input m00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI RDATA" *) input [31:0]m00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI RRESP" *) input [1:0]m00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI RLAST" *) input m00_axi_rlast;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI RVALID" *) input m00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 M00_AXI RREADY" *) output m00_axi_rready;

  wire \<const0> ;
  wire \<const1> ;
  wire [2:0]btn;
  wire irq;
  wire [7:0]led;
  wire m00_axi_aclk;
  wire m00_axi_aresetn;
  wire [31:2]\^m00_axi_awaddr ;
  wire m00_axi_awready;
  wire m00_axi_awvalid;
  wire m00_axi_bready;
  wire [1:0]m00_axi_bresp;
  wire m00_axi_bvalid;
  wire [31:0]m00_axi_wdata;
  wire m00_axi_wready;
  wire m00_axi_wvalid;
  wire s00_axi_aclk;
  wire [5:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [5:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;

  assign m00_axi_araddr[31] = \<const0> ;
  assign m00_axi_araddr[30] = \<const0> ;
  assign m00_axi_araddr[29] = \<const0> ;
  assign m00_axi_araddr[28] = \<const0> ;
  assign m00_axi_araddr[27] = \<const0> ;
  assign m00_axi_araddr[26] = \<const0> ;
  assign m00_axi_araddr[25] = \<const0> ;
  assign m00_axi_araddr[24] = \<const0> ;
  assign m00_axi_araddr[23] = \<const0> ;
  assign m00_axi_araddr[22] = \<const0> ;
  assign m00_axi_araddr[21] = \<const0> ;
  assign m00_axi_araddr[20] = \<const0> ;
  assign m00_axi_araddr[19] = \<const0> ;
  assign m00_axi_araddr[18] = \<const0> ;
  assign m00_axi_araddr[17] = \<const0> ;
  assign m00_axi_araddr[16] = \<const0> ;
  assign m00_axi_araddr[15] = \<const0> ;
  assign m00_axi_araddr[14] = \<const0> ;
  assign m00_axi_araddr[13] = \<const0> ;
  assign m00_axi_araddr[12] = \<const0> ;
  assign m00_axi_araddr[11] = \<const0> ;
  assign m00_axi_araddr[10] = \<const0> ;
  assign m00_axi_araddr[9] = \<const0> ;
  assign m00_axi_araddr[8] = \<const0> ;
  assign m00_axi_araddr[7] = \<const0> ;
  assign m00_axi_araddr[6] = \<const0> ;
  assign m00_axi_araddr[5] = \<const0> ;
  assign m00_axi_araddr[4] = \<const0> ;
  assign m00_axi_araddr[3] = \<const0> ;
  assign m00_axi_araddr[2] = \<const0> ;
  assign m00_axi_araddr[1] = \<const0> ;
  assign m00_axi_araddr[0] = \<const0> ;
  assign m00_axi_arburst[1] = \<const0> ;
  assign m00_axi_arburst[0] = \<const1> ;
  assign m00_axi_arcache[3] = \<const0> ;
  assign m00_axi_arcache[2] = \<const0> ;
  assign m00_axi_arcache[1] = \<const1> ;
  assign m00_axi_arcache[0] = \<const1> ;
  assign m00_axi_arlen[7] = \<const0> ;
  assign m00_axi_arlen[6] = \<const0> ;
  assign m00_axi_arlen[5] = \<const0> ;
  assign m00_axi_arlen[4] = \<const0> ;
  assign m00_axi_arlen[3] = \<const0> ;
  assign m00_axi_arlen[2] = \<const0> ;
  assign m00_axi_arlen[1] = \<const0> ;
  assign m00_axi_arlen[0] = \<const0> ;
  assign m00_axi_arlock = \<const0> ;
  assign m00_axi_arprot[2] = \<const0> ;
  assign m00_axi_arprot[1] = \<const0> ;
  assign m00_axi_arprot[0] = \<const0> ;
  assign m00_axi_arqos[3] = \<const0> ;
  assign m00_axi_arqos[2] = \<const0> ;
  assign m00_axi_arqos[1] = \<const0> ;
  assign m00_axi_arqos[0] = \<const0> ;
  assign m00_axi_arsize[2] = \<const0> ;
  assign m00_axi_arsize[1] = \<const1> ;
  assign m00_axi_arsize[0] = \<const0> ;
  assign m00_axi_arvalid = \<const0> ;
  assign m00_axi_awaddr[31:2] = \^m00_axi_awaddr [31:2];
  assign m00_axi_awaddr[1] = \<const0> ;
  assign m00_axi_awaddr[0] = \<const0> ;
  assign m00_axi_awburst[1] = \<const0> ;
  assign m00_axi_awburst[0] = \<const1> ;
  assign m00_axi_awcache[3] = \<const0> ;
  assign m00_axi_awcache[2] = \<const0> ;
  assign m00_axi_awcache[1] = \<const1> ;
  assign m00_axi_awcache[0] = \<const1> ;
  assign m00_axi_awlen[7] = \<const0> ;
  assign m00_axi_awlen[6] = \<const0> ;
  assign m00_axi_awlen[5] = \<const0> ;
  assign m00_axi_awlen[4] = \<const0> ;
  assign m00_axi_awlen[3] = \<const0> ;
  assign m00_axi_awlen[2] = \<const0> ;
  assign m00_axi_awlen[1] = \<const0> ;
  assign m00_axi_awlen[0] = \<const0> ;
  assign m00_axi_awlock = \<const0> ;
  assign m00_axi_awprot[2] = \<const0> ;
  assign m00_axi_awprot[1] = \<const0> ;
  assign m00_axi_awprot[0] = \<const0> ;
  assign m00_axi_awqos[3] = \<const0> ;
  assign m00_axi_awqos[2] = \<const0> ;
  assign m00_axi_awqos[1] = \<const0> ;
  assign m00_axi_awqos[0] = \<const0> ;
  assign m00_axi_awsize[2] = \<const0> ;
  assign m00_axi_awsize[1] = \<const1> ;
  assign m00_axi_awsize[0] = \<const0> ;
  assign m00_axi_rready = \<const1> ;
  assign m00_axi_wlast = \<const1> ;
  assign m00_axi_wstrb[3] = \<const1> ;
  assign m00_axi_wstrb[2] = \<const1> ;
  assign m00_axi_wstrb[1] = \<const1> ;
  assign m00_axi_wstrb[0] = \<const1> ;
  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  assign s00_axi_wready = s00_axi_awready;
  GND GND
       (.G(\<const0> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0 U0
       (.axi_rvalid_reg(s00_axi_rvalid),
        .btn(btn),
        .irq(irq),
        .led(led),
        .m00_axi_aclk(m00_axi_aclk),
        .m00_axi_aresetn(m00_axi_aresetn),
        .m00_axi_awaddr(\^m00_axi_awaddr ),
        .m00_axi_awready(m00_axi_awready),
        .m00_axi_awvalid(m00_axi_awvalid),
        .m00_axi_bready(m00_axi_bready),
        .m00_axi_bresp(m00_axi_bresp[1]),
        .m00_axi_bvalid(m00_axi_bvalid),
        .m00_axi_wdata(m00_axi_wdata),
        .m00_axi_wready(m00_axi_wready),
        .m00_axi_wvalid(m00_axi_wvalid),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[5:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[5:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_awready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid));
  VCC VCC
       (.P(\<const1> ));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_event_fifo
   (D,
    \cnt_reg[0]_0 ,
    \cnt_reg[4]_0 ,
    \cnt_reg[3]_0 ,
    \cnt_reg[2]_0 ,
    \cnt_reg[1]_0 ,
    \cnt_reg[0]_1 ,
    stable_reg,
    ev_empty,
    s_overflow_reg,
    s00_axi_aclk,
    p_0_in,
    ms_cnt_reg,
    DIC,
    \cnt_reg[0]_2 ,
    fifo_rst,
    do_rd,
    E,
    \cnt_reg[4]_1 ,
    \cnt_reg[4]_2 ,
    \cnt_reg[4]_3 ,
    btn_level,
    Q,
    dma_en,
    push,
    s_overflow);
  output [31:0]D;
  output \cnt_reg[0]_0 ;
  output \cnt_reg[4]_0 ;
  output \cnt_reg[3]_0 ;
  output \cnt_reg[2]_0 ;
  output \cnt_reg[1]_0 ;
  output \cnt_reg[0]_1 ;
  output stable_reg;
  output ev_empty;
  output s_overflow_reg;
  input s00_axi_aclk;
  input p_0_in;
  input [27:0]ms_cnt_reg;
  input [1:0]DIC;
  input \cnt_reg[0]_2 ;
  input fifo_rst;
  input do_rd;
  input [0:0]E;
  input \cnt_reg[4]_1 ;
  input \cnt_reg[4]_2 ;
  input \cnt_reg[4]_3 ;
  input [0:0]btn_level;
  input [1:0]Q;
  input dma_en;
  input push;
  input s_overflow;

  wire [31:0]D;
  wire [1:0]DIC;
  wire [0:0]E;
  wire [1:0]Q;
  wire [0:0]btn_level;
  wire \cnt[1]_i_1_n_0 ;
  wire \cnt[2]_i_1_n_0 ;
  wire \cnt[3]_i_1_n_0 ;
  wire \cnt[4]_i_1_n_0 ;
  wire \cnt[4]_i_2_n_0 ;
  wire \cnt_reg[0]_0 ;
  wire \cnt_reg[0]_1 ;
  wire \cnt_reg[0]_2 ;
  wire \cnt_reg[1]_0 ;
  wire \cnt_reg[2]_0 ;
  wire \cnt_reg[3]_0 ;
  wire \cnt_reg[4]_0 ;
  wire \cnt_reg[4]_1 ;
  wire \cnt_reg[4]_2 ;
  wire \cnt_reg[4]_3 ;
  wire dma_en;
  wire do_rd;
  wire ev_empty;
  wire fifo_rst;
  wire [27:0]ms_cnt_reg;
  wire p_0_in;
  wire [3:0]plusOp;
  wire [3:0]plusOp_0;
  wire push;
  wire [3:0]rd_ptr;
  wire s00_axi_aclk;
  wire s_overflow;
  wire s_overflow_reg;
  wire stable_reg;
  wire [3:0]wr_ptr_reg;
  wire [1:0]NLW_mem_reg_0_15_0_5_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_12_17_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_18_23_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_24_29_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_30_31_DOB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_30_31_DOC_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_30_31_DOD_UNCONNECTED;
  wire [1:0]NLW_mem_reg_0_15_6_11_DOD_UNCONNECTED;

  LUT6 #(
    .INIT(64'h00AF00A000AF0CA0)) 
    \axi_rdata[2]_i_2 
       (.I0(btn_level),
        .I1(D[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(dma_en),
        .I5(ev_empty),
        .O(stable_reg));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hB4D2)) 
    \cnt[1]_i_1 
       (.I0(do_rd),
        .I1(E),
        .I2(\cnt_reg[1]_0 ),
        .I3(\cnt_reg[0]_0 ),
        .O(\cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hB4F0F0D2)) 
    \cnt[2]_i_1 
       (.I0(do_rd),
        .I1(E),
        .I2(\cnt_reg[2]_0 ),
        .I3(\cnt_reg[1]_0 ),
        .I4(\cnt_reg[0]_0 ),
        .O(\cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFEF08000010)) 
    \cnt[3]_i_1 
       (.I0(\cnt_reg[2]_0 ),
        .I1(\cnt_reg[0]_0 ),
        .I2(do_rd),
        .I3(E),
        .I4(\cnt_reg[1]_0 ),
        .I5(\cnt_reg[3]_0 ),
        .O(\cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFEFFFF80010000)) 
    \cnt[4]_i_1 
       (.I0(\cnt_reg[3]_0 ),
        .I1(\cnt_reg[2]_0 ),
        .I2(\cnt[4]_i_2_n_0 ),
        .I3(\cnt_reg[1]_0 ),
        .I4(\cnt_reg[4]_1 ),
        .I5(\cnt_reg[4]_0 ),
        .O(\cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000200AAAAABAA)) 
    \cnt[4]_i_2 
       (.I0(\cnt_reg[0]_0 ),
        .I1(do_rd),
        .I2(\cnt_reg[4]_2 ),
        .I3(\cnt_reg[4]_3 ),
        .I4(\cnt_reg[0]_1 ),
        .I5(\cnt_reg[1]_0 ),
        .O(\cnt[4]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt_reg[0]_2 ),
        .Q(\cnt_reg[0]_0 ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt[1]_i_1_n_0 ),
        .Q(\cnt_reg[1]_0 ),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt[2]_i_1_n_0 ),
        .Q(\cnt_reg[2]_0 ),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt[3]_i_1_n_0 ),
        .Q(\cnt_reg[3]_0 ),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\cnt[4]_i_1_n_0 ),
        .Q(\cnt_reg[4]_0 ),
        .R(fifo_rst));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "5" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_0_5
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA(ms_cnt_reg[1:0]),
        .DIB(ms_cnt_reg[3:2]),
        .DIC(ms_cnt_reg[5:4]),
        .DID({1'b0,1'b0}),
        .DOA(D[1:0]),
        .DOB(D[3:2]),
        .DOC(D[5:4]),
        .DOD(NLW_mem_reg_0_15_0_5_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "17" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_12_17
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA(ms_cnt_reg[13:12]),
        .DIB(ms_cnt_reg[15:14]),
        .DIC(ms_cnt_reg[17:16]),
        .DID({1'b0,1'b0}),
        .DOA(D[13:12]),
        .DOB(D[15:14]),
        .DOC(D[17:16]),
        .DOD(NLW_mem_reg_0_15_12_17_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "23" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_18_23
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA(ms_cnt_reg[19:18]),
        .DIB(ms_cnt_reg[21:20]),
        .DIC(ms_cnt_reg[23:22]),
        .DID({1'b0,1'b0}),
        .DOA(D[19:18]),
        .DOB(D[21:20]),
        .DOC(D[23:22]),
        .DOD(NLW_mem_reg_0_15_18_23_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "29" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_24_29
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA(ms_cnt_reg[25:24]),
        .DIB(ms_cnt_reg[27:26]),
        .DIC(DIC),
        .DID({1'b0,1'b0}),
        .DOA(D[25:24]),
        .DOB(D[27:26]),
        .DOC(D[29:28]),
        .DOD(NLW_mem_reg_0_15_24_29_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "31" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_30_31
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA({1'b1,1'b0}),
        .DIB({1'b0,1'b0}),
        .DIC({1'b0,1'b0}),
        .DID({1'b0,1'b0}),
        .DOA(D[31:30]),
        .DOB(NLW_mem_reg_0_15_30_31_DOB_UNCONNECTED[1:0]),
        .DOC(NLW_mem_reg_0_15_30_31_DOC_UNCONNECTED[1:0]),
        .DOD(NLW_mem_reg_0_15_30_31_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "11" *) 
  RAM32M #(
    .INIT_A(64'h0000000000000000),
    .INIT_B(64'h0000000000000000),
    .INIT_C(64'h0000000000000000),
    .INIT_D(64'h0000000000000000)) 
    mem_reg_0_15_6_11
       (.ADDRA({1'b0,rd_ptr}),
        .ADDRB({1'b0,rd_ptr}),
        .ADDRC({1'b0,rd_ptr}),
        .ADDRD({1'b0,wr_ptr_reg}),
        .DIA(ms_cnt_reg[7:6]),
        .DIB(ms_cnt_reg[9:8]),
        .DIC(ms_cnt_reg[11:10]),
        .DID({1'b0,1'b0}),
        .DOA(D[7:6]),
        .DOB(D[9:8]),
        .DOC(D[11:10]),
        .DOD(NLW_mem_reg_0_15_6_11_DOD_UNCONNECTED[1:0]),
        .WCLK(s00_axi_aclk),
        .WE(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_ptr[0]_i_1 
       (.I0(rd_ptr[0]),
        .O(plusOp_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rd_ptr[1]_i_1 
       (.I0(rd_ptr[0]),
        .I1(rd_ptr[1]),
        .O(plusOp_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rd_ptr[2]_i_2 
       (.I0(rd_ptr[0]),
        .I1(rd_ptr[1]),
        .I2(rd_ptr[2]),
        .O(plusOp_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \rd_ptr[2]_i_3 
       (.I0(\cnt_reg[0]_0 ),
        .I1(\cnt_reg[1]_0 ),
        .I2(\cnt_reg[2]_0 ),
        .I3(\cnt_reg[4]_0 ),
        .I4(\cnt_reg[3]_0 ),
        .O(ev_empty));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rd_ptr[3]_i_1 
       (.I0(rd_ptr[1]),
        .I1(rd_ptr[0]),
        .I2(rd_ptr[2]),
        .I3(rd_ptr[3]),
        .O(plusOp_0[3]));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(do_rd),
        .D(plusOp_0[0]),
        .Q(rd_ptr[0]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(do_rd),
        .D(plusOp_0[1]),
        .Q(rd_ptr[1]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(do_rd),
        .D(plusOp_0[2]),
        .Q(rd_ptr[2]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \rd_ptr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(do_rd),
        .D(plusOp_0[3]),
        .Q(rd_ptr[3]),
        .R(fifo_rst));
  LUT3 #(
    .INIT(8'hF8)) 
    s_overflow_i_1
       (.I0(\cnt_reg[0]_1 ),
        .I1(push),
        .I2(s_overflow),
        .O(s_overflow_reg));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \wr_ptr[0]_i_1 
       (.I0(wr_ptr_reg[0]),
        .O(plusOp[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \wr_ptr[1]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .O(plusOp[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_ptr[2]_i_1 
       (.I0(wr_ptr_reg[0]),
        .I1(wr_ptr_reg[1]),
        .I2(wr_ptr_reg[2]),
        .O(plusOp[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \wr_ptr[3]_i_3 
       (.I0(wr_ptr_reg[1]),
        .I1(wr_ptr_reg[0]),
        .I2(wr_ptr_reg[2]),
        .I3(wr_ptr_reg[3]),
        .O(plusOp[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00010000)) 
    \wr_ptr[3]_i_5 
       (.I0(\cnt_reg[0]_0 ),
        .I1(\cnt_reg[1]_0 ),
        .I2(\cnt_reg[2]_0 ),
        .I3(\cnt_reg[3]_0 ),
        .I4(\cnt_reg[4]_0 ),
        .O(\cnt_reg[0]_1 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(plusOp[0]),
        .Q(wr_ptr_reg[0]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(plusOp[1]),
        .Q(wr_ptr_reg[1]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(plusOp[2]),
        .Q(wr_ptr_reg[2]),
        .R(fifo_rst));
  FDRE #(
    .INIT(1'b0)) 
    \wr_ptr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(plusOp[3]),
        .Q(wr_ptr_reg[3]),
        .R(fifo_rst));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_game_core
   (D,
    ms_cnt_reg,
    btn_level,
    remaining_reg,
    ev_count,
    s_overflow,
    ev_push,
    locked,
    ev_full,
    stable_reg,
    ev_empty,
    rst,
    btn,
    s00_axi_aclk,
    O,
    \remaining_reg[7] ,
    \remaining_reg[11] ,
    \remaining_reg[15] ,
    fifo_rst,
    do_rd,
    s00_axi_aresetn,
    fifo_clr,
    enable,
    Q,
    dma_en,
    lock_trig);
  output [31:0]D;
  output [27:0]ms_cnt_reg;
  output [2:0]btn_level;
  output [15:0]remaining_reg;
  output [4:0]ev_count;
  output s_overflow;
  output ev_push;
  output locked;
  output ev_full;
  output stable_reg;
  output ev_empty;
  input rst;
  input [2:0]btn;
  input s00_axi_aclk;
  input [3:0]O;
  input [3:0]\remaining_reg[7] ;
  input [3:0]\remaining_reg[11] ;
  input [3:0]\remaining_reg[15] ;
  input fifo_rst;
  input do_rd;
  input s00_axi_aresetn;
  input fifo_clr;
  input enable;
  input [1:0]Q;
  input dma_en;
  input lock_trig;

  wire [31:0]D;
  wire [3:0]O;
  wire [1:0]Q;
  wire [2:0]btn;
  wire [2:0]btn_level;
  wire [15:1]data0;
  wire [29:28]din;
  wire dma_en;
  wire do_rd;
  wire enable;
  wire [4:0]ev_count;
  wire ev_empty;
  wire ev_full;
  wire ev_push;
  wire fifo_clr;
  wire fifo_rst;
  wire \gen_btn[1].u_db_n_3 ;
  wire \gen_btn[2].u_db_n_5 ;
  wire lock_trig;
  wire locked;
  wire \ms_cnt[0]_i_2_n_0 ;
  wire [27:0]ms_cnt_reg;
  wire \ms_cnt_reg[0]_i_1_n_0 ;
  wire \ms_cnt_reg[0]_i_1_n_1 ;
  wire \ms_cnt_reg[0]_i_1_n_2 ;
  wire \ms_cnt_reg[0]_i_1_n_3 ;
  wire \ms_cnt_reg[0]_i_1_n_4 ;
  wire \ms_cnt_reg[0]_i_1_n_5 ;
  wire \ms_cnt_reg[0]_i_1_n_6 ;
  wire \ms_cnt_reg[0]_i_1_n_7 ;
  wire \ms_cnt_reg[12]_i_1_n_0 ;
  wire \ms_cnt_reg[12]_i_1_n_1 ;
  wire \ms_cnt_reg[12]_i_1_n_2 ;
  wire \ms_cnt_reg[12]_i_1_n_3 ;
  wire \ms_cnt_reg[12]_i_1_n_4 ;
  wire \ms_cnt_reg[12]_i_1_n_5 ;
  wire \ms_cnt_reg[12]_i_1_n_6 ;
  wire \ms_cnt_reg[12]_i_1_n_7 ;
  wire \ms_cnt_reg[16]_i_1_n_0 ;
  wire \ms_cnt_reg[16]_i_1_n_1 ;
  wire \ms_cnt_reg[16]_i_1_n_2 ;
  wire \ms_cnt_reg[16]_i_1_n_3 ;
  wire \ms_cnt_reg[16]_i_1_n_4 ;
  wire \ms_cnt_reg[16]_i_1_n_5 ;
  wire \ms_cnt_reg[16]_i_1_n_6 ;
  wire \ms_cnt_reg[16]_i_1_n_7 ;
  wire \ms_cnt_reg[20]_i_1_n_0 ;
  wire \ms_cnt_reg[20]_i_1_n_1 ;
  wire \ms_cnt_reg[20]_i_1_n_2 ;
  wire \ms_cnt_reg[20]_i_1_n_3 ;
  wire \ms_cnt_reg[20]_i_1_n_4 ;
  wire \ms_cnt_reg[20]_i_1_n_5 ;
  wire \ms_cnt_reg[20]_i_1_n_6 ;
  wire \ms_cnt_reg[20]_i_1_n_7 ;
  wire \ms_cnt_reg[24]_i_1_n_1 ;
  wire \ms_cnt_reg[24]_i_1_n_2 ;
  wire \ms_cnt_reg[24]_i_1_n_3 ;
  wire \ms_cnt_reg[24]_i_1_n_4 ;
  wire \ms_cnt_reg[24]_i_1_n_5 ;
  wire \ms_cnt_reg[24]_i_1_n_6 ;
  wire \ms_cnt_reg[24]_i_1_n_7 ;
  wire \ms_cnt_reg[4]_i_1_n_0 ;
  wire \ms_cnt_reg[4]_i_1_n_1 ;
  wire \ms_cnt_reg[4]_i_1_n_2 ;
  wire \ms_cnt_reg[4]_i_1_n_3 ;
  wire \ms_cnt_reg[4]_i_1_n_4 ;
  wire \ms_cnt_reg[4]_i_1_n_5 ;
  wire \ms_cnt_reg[4]_i_1_n_6 ;
  wire \ms_cnt_reg[4]_i_1_n_7 ;
  wire \ms_cnt_reg[8]_i_1_n_0 ;
  wire \ms_cnt_reg[8]_i_1_n_1 ;
  wire \ms_cnt_reg[8]_i_1_n_2 ;
  wire \ms_cnt_reg[8]_i_1_n_3 ;
  wire \ms_cnt_reg[8]_i_1_n_4 ;
  wire \ms_cnt_reg[8]_i_1_n_5 ;
  wire \ms_cnt_reg[8]_i_1_n_6 ;
  wire \ms_cnt_reg[8]_i_1_n_7 ;
  wire p_0_in;
  wire push;
  wire [15:0]remaining_reg;
  wire [3:0]\remaining_reg[11] ;
  wire [3:0]\remaining_reg[15] ;
  wire [3:0]\remaining_reg[7] ;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s_overflow;
  wire s_overflow2;
  wire stable_d;
  wire stable_d_0;
  wire stable_d_1;
  wire stable_reg;
  wire [15:0]tick_cnt;
  wire tick_cnt0_carry__0_n_0;
  wire tick_cnt0_carry__0_n_1;
  wire tick_cnt0_carry__0_n_2;
  wire tick_cnt0_carry__0_n_3;
  wire tick_cnt0_carry__1_n_0;
  wire tick_cnt0_carry__1_n_1;
  wire tick_cnt0_carry__1_n_2;
  wire tick_cnt0_carry__1_n_3;
  wire tick_cnt0_carry__2_n_2;
  wire tick_cnt0_carry__2_n_3;
  wire tick_cnt0_carry_n_0;
  wire tick_cnt0_carry_n_1;
  wire tick_cnt0_carry_n_2;
  wire tick_cnt0_carry_n_3;
  wire \tick_cnt[15]_i_2_n_0 ;
  wire \tick_cnt[15]_i_3_n_0 ;
  wire \tick_cnt[15]_i_4_n_0 ;
  wire \tick_cnt[15]_i_5_n_0 ;
  wire [15:0]tick_cnt_0;
  wire tick_ms;
  wire tick_ms_i_2_n_0;
  wire tick_ms_i_3_n_0;
  wire tick_ms_i_4_n_0;
  wire tick_ms_reg_n_0;
  wire u_fifo_n_40;
  wire u_lock_n_16;
  wire u_lock_n_17;
  wire [3:3]\NLW_ms_cnt_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:2]NLW_tick_cnt0_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_tick_cnt0_carry__2_O_UNCONNECTED;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce \gen_btn[0].u_db 
       (.DIC(din[29]),
        .btn(btn[0]),
        .\cnt[0]_i_2 (btn_level[2]),
        .rst(rst),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s_overflow2(s_overflow2),
        .stable_d(stable_d),
        .stable_d_0(stable_d_0),
        .stable_d_1(stable_d_1),
        .stable_reg_0(btn_level[0]),
        .\wdata_reg[25] (btn_level[1]));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce_0 \gen_btn[1].u_db 
       (.DIC(din[28]),
        .btn(btn[1]),
        .btn_level(btn_level[0]),
        .rst(rst),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .stable_d(stable_d_0),
        .stable_d_0(stable_d),
        .stable_d_reg_0(\gen_btn[1].u_db_n_3 ),
        .stable_reg_0(btn_level[1]));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_btn_debounce_1 \gen_btn[2].u_db 
       (.E(ev_push),
        .btn(btn[2]),
        .enable(enable),
        .fifo_clr(fifo_clr),
        .p_0_in(p_0_in),
        .push(push),
        .rst(rst),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .stable_d(stable_d_1),
        .stable_reg_0(btn_level[2]),
        .stable_reg_1(\gen_btn[2].u_db_n_5 ),
        .\wr_ptr_reg[3] (locked),
        .\wr_ptr_reg[3]_0 (\gen_btn[1].u_db_n_3 ),
        .\wr_ptr_reg[3]_1 (ev_full));
  LUT1 #(
    .INIT(2'h1)) 
    \ms_cnt[0]_i_2 
       (.I0(ms_cnt_reg[0]),
        .O(\ms_cnt[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[0]_i_1_n_7 ),
        .Q(ms_cnt_reg[0]),
        .R(rst));
  CARRY4 \ms_cnt_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\ms_cnt_reg[0]_i_1_n_0 ,\ms_cnt_reg[0]_i_1_n_1 ,\ms_cnt_reg[0]_i_1_n_2 ,\ms_cnt_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\ms_cnt_reg[0]_i_1_n_4 ,\ms_cnt_reg[0]_i_1_n_5 ,\ms_cnt_reg[0]_i_1_n_6 ,\ms_cnt_reg[0]_i_1_n_7 }),
        .S({ms_cnt_reg[3:1],\ms_cnt[0]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[8]_i_1_n_5 ),
        .Q(ms_cnt_reg[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[8]_i_1_n_4 ),
        .Q(ms_cnt_reg[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[12]_i_1_n_7 ),
        .Q(ms_cnt_reg[12]),
        .R(rst));
  CARRY4 \ms_cnt_reg[12]_i_1 
       (.CI(\ms_cnt_reg[8]_i_1_n_0 ),
        .CO({\ms_cnt_reg[12]_i_1_n_0 ,\ms_cnt_reg[12]_i_1_n_1 ,\ms_cnt_reg[12]_i_1_n_2 ,\ms_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[12]_i_1_n_4 ,\ms_cnt_reg[12]_i_1_n_5 ,\ms_cnt_reg[12]_i_1_n_6 ,\ms_cnt_reg[12]_i_1_n_7 }),
        .S(ms_cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[12]_i_1_n_6 ),
        .Q(ms_cnt_reg[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[12]_i_1_n_5 ),
        .Q(ms_cnt_reg[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[12]_i_1_n_4 ),
        .Q(ms_cnt_reg[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[16] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[16]_i_1_n_7 ),
        .Q(ms_cnt_reg[16]),
        .R(rst));
  CARRY4 \ms_cnt_reg[16]_i_1 
       (.CI(\ms_cnt_reg[12]_i_1_n_0 ),
        .CO({\ms_cnt_reg[16]_i_1_n_0 ,\ms_cnt_reg[16]_i_1_n_1 ,\ms_cnt_reg[16]_i_1_n_2 ,\ms_cnt_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[16]_i_1_n_4 ,\ms_cnt_reg[16]_i_1_n_5 ,\ms_cnt_reg[16]_i_1_n_6 ,\ms_cnt_reg[16]_i_1_n_7 }),
        .S(ms_cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[17] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[16]_i_1_n_6 ),
        .Q(ms_cnt_reg[17]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[18] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[16]_i_1_n_5 ),
        .Q(ms_cnt_reg[18]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[19] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[16]_i_1_n_4 ),
        .Q(ms_cnt_reg[19]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[0]_i_1_n_6 ),
        .Q(ms_cnt_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[20] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[20]_i_1_n_7 ),
        .Q(ms_cnt_reg[20]),
        .R(rst));
  CARRY4 \ms_cnt_reg[20]_i_1 
       (.CI(\ms_cnt_reg[16]_i_1_n_0 ),
        .CO({\ms_cnt_reg[20]_i_1_n_0 ,\ms_cnt_reg[20]_i_1_n_1 ,\ms_cnt_reg[20]_i_1_n_2 ,\ms_cnt_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[20]_i_1_n_4 ,\ms_cnt_reg[20]_i_1_n_5 ,\ms_cnt_reg[20]_i_1_n_6 ,\ms_cnt_reg[20]_i_1_n_7 }),
        .S(ms_cnt_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[21] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[20]_i_1_n_6 ),
        .Q(ms_cnt_reg[21]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[22] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[20]_i_1_n_5 ),
        .Q(ms_cnt_reg[22]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[23] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[20]_i_1_n_4 ),
        .Q(ms_cnt_reg[23]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[24] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[24]_i_1_n_7 ),
        .Q(ms_cnt_reg[24]),
        .R(rst));
  CARRY4 \ms_cnt_reg[24]_i_1 
       (.CI(\ms_cnt_reg[20]_i_1_n_0 ),
        .CO({\NLW_ms_cnt_reg[24]_i_1_CO_UNCONNECTED [3],\ms_cnt_reg[24]_i_1_n_1 ,\ms_cnt_reg[24]_i_1_n_2 ,\ms_cnt_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[24]_i_1_n_4 ,\ms_cnt_reg[24]_i_1_n_5 ,\ms_cnt_reg[24]_i_1_n_6 ,\ms_cnt_reg[24]_i_1_n_7 }),
        .S(ms_cnt_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[25] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[24]_i_1_n_6 ),
        .Q(ms_cnt_reg[25]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[26] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[24]_i_1_n_5 ),
        .Q(ms_cnt_reg[26]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[27] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[24]_i_1_n_4 ),
        .Q(ms_cnt_reg[27]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[0]_i_1_n_5 ),
        .Q(ms_cnt_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[0]_i_1_n_4 ),
        .Q(ms_cnt_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[4]_i_1_n_7 ),
        .Q(ms_cnt_reg[4]),
        .R(rst));
  CARRY4 \ms_cnt_reg[4]_i_1 
       (.CI(\ms_cnt_reg[0]_i_1_n_0 ),
        .CO({\ms_cnt_reg[4]_i_1_n_0 ,\ms_cnt_reg[4]_i_1_n_1 ,\ms_cnt_reg[4]_i_1_n_2 ,\ms_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[4]_i_1_n_4 ,\ms_cnt_reg[4]_i_1_n_5 ,\ms_cnt_reg[4]_i_1_n_6 ,\ms_cnt_reg[4]_i_1_n_7 }),
        .S(ms_cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[4]_i_1_n_6 ),
        .Q(ms_cnt_reg[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[4]_i_1_n_5 ),
        .Q(ms_cnt_reg[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[4]_i_1_n_4 ),
        .Q(ms_cnt_reg[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[8]_i_1_n_7 ),
        .Q(ms_cnt_reg[8]),
        .R(rst));
  CARRY4 \ms_cnt_reg[8]_i_1 
       (.CI(\ms_cnt_reg[4]_i_1_n_0 ),
        .CO({\ms_cnt_reg[8]_i_1_n_0 ,\ms_cnt_reg[8]_i_1_n_1 ,\ms_cnt_reg[8]_i_1_n_2 ,\ms_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\ms_cnt_reg[8]_i_1_n_4 ,\ms_cnt_reg[8]_i_1_n_5 ,\ms_cnt_reg[8]_i_1_n_6 ,\ms_cnt_reg[8]_i_1_n_7 }),
        .S(ms_cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \ms_cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(tick_ms),
        .D(\ms_cnt_reg[8]_i_1_n_6 ),
        .Q(ms_cnt_reg[9]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    s_overflow_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(u_fifo_n_40),
        .Q(s_overflow),
        .R(fifo_rst));
  CARRY4 tick_cnt0_carry
       (.CI(1'b0),
        .CO({tick_cnt0_carry_n_0,tick_cnt0_carry_n_1,tick_cnt0_carry_n_2,tick_cnt0_carry_n_3}),
        .CYINIT(tick_cnt[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S(tick_cnt[4:1]));
  CARRY4 tick_cnt0_carry__0
       (.CI(tick_cnt0_carry_n_0),
        .CO({tick_cnt0_carry__0_n_0,tick_cnt0_carry__0_n_1,tick_cnt0_carry__0_n_2,tick_cnt0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S(tick_cnt[8:5]));
  CARRY4 tick_cnt0_carry__1
       (.CI(tick_cnt0_carry__0_n_0),
        .CO({tick_cnt0_carry__1_n_0,tick_cnt0_carry__1_n_1,tick_cnt0_carry__1_n_2,tick_cnt0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S(tick_cnt[12:9]));
  CARRY4 tick_cnt0_carry__2
       (.CI(tick_cnt0_carry__1_n_0),
        .CO({NLW_tick_cnt0_carry__2_CO_UNCONNECTED[3:2],tick_cnt0_carry__2_n_2,tick_cnt0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_tick_cnt0_carry__2_O_UNCONNECTED[3],data0[15:13]}),
        .S({1'b0,tick_cnt[15:13]}));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tick_cnt[0]_i_1 
       (.I0(\tick_cnt[15]_i_2_n_0 ),
        .I1(tick_cnt[0]),
        .O(tick_cnt_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[10]_i_1 
       (.I0(data0[10]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[10]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[11]_i_1 
       (.I0(data0[11]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[11]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[12]_i_1 
       (.I0(data0[12]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[12]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[13]_i_1 
       (.I0(data0[13]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[13]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[14]_i_1 
       (.I0(data0[14]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[15]_i_1 
       (.I0(data0[15]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[15]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \tick_cnt[15]_i_2 
       (.I0(\tick_cnt[15]_i_3_n_0 ),
        .I1(tick_cnt[11]),
        .I2(tick_cnt[12]),
        .I3(tick_cnt[7]),
        .I4(tick_cnt[10]),
        .I5(\tick_cnt[15]_i_4_n_0 ),
        .O(\tick_cnt[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFFD)) 
    \tick_cnt[15]_i_3 
       (.I0(tick_cnt[3]),
        .I1(tick_cnt[13]),
        .I2(tick_cnt[5]),
        .I3(tick_cnt[4]),
        .O(\tick_cnt[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \tick_cnt[15]_i_4 
       (.I0(tick_cnt[8]),
        .I1(tick_cnt[9]),
        .I2(tick_cnt[1]),
        .I3(tick_cnt[2]),
        .I4(\tick_cnt[15]_i_5_n_0 ),
        .O(\tick_cnt[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \tick_cnt[15]_i_5 
       (.I0(tick_cnt[0]),
        .I1(tick_cnt[6]),
        .I2(tick_cnt[15]),
        .I3(tick_cnt[14]),
        .O(\tick_cnt[15]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[1]_i_1 
       (.I0(data0[1]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[2]_i_1 
       (.I0(data0[2]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[3]_i_1 
       (.I0(data0[3]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[4]_i_1 
       (.I0(data0[4]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[5]_i_1 
       (.I0(data0[5]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[6]_i_1 
       (.I0(data0[6]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[7]_i_1 
       (.I0(data0[7]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[8]_i_1 
       (.I0(data0[8]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[8]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \tick_cnt[9]_i_1 
       (.I0(data0[9]),
        .I1(\tick_cnt[15]_i_2_n_0 ),
        .O(tick_cnt_0[9]));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[0]),
        .Q(tick_cnt[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[10]),
        .Q(tick_cnt[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[11]),
        .Q(tick_cnt[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[12]),
        .Q(tick_cnt[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[13]),
        .Q(tick_cnt[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[14]),
        .Q(tick_cnt[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[15]),
        .Q(tick_cnt[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[1]),
        .Q(tick_cnt[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[2]),
        .Q(tick_cnt[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[3]),
        .Q(tick_cnt[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[4]),
        .Q(tick_cnt[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[5]),
        .Q(tick_cnt[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[6]),
        .Q(tick_cnt[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[7]),
        .Q(tick_cnt[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[8]),
        .Q(tick_cnt[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \tick_cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_cnt_0[9]),
        .Q(tick_cnt[9]),
        .R(rst));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    tick_ms_i_1
       (.I0(tick_ms_i_2_n_0),
        .I1(tick_cnt[1]),
        .I2(tick_cnt[0]),
        .I3(tick_cnt[3]),
        .I4(tick_cnt[2]),
        .I5(tick_ms_i_3_n_0),
        .O(tick_ms));
  LUT4 #(
    .INIT(16'h0004)) 
    tick_ms_i_2
       (.I0(tick_cnt[7]),
        .I1(tick_cnt[6]),
        .I2(tick_cnt[5]),
        .I3(tick_cnt[4]),
        .O(tick_ms_i_2_n_0));
  LUT5 #(
    .INIT(32'h10000000)) 
    tick_ms_i_3
       (.I0(tick_cnt[12]),
        .I1(tick_cnt[13]),
        .I2(tick_cnt[14]),
        .I3(tick_cnt[15]),
        .I4(tick_ms_i_4_n_0),
        .O(tick_ms_i_3_n_0));
  LUT4 #(
    .INIT(16'h1000)) 
    tick_ms_i_4
       (.I0(tick_cnt[11]),
        .I1(tick_cnt[10]),
        .I2(tick_cnt[9]),
        .I3(tick_cnt[8]),
        .O(tick_ms_i_4_n_0));
  FDRE #(
    .INIT(1'b0)) 
    tick_ms_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(tick_ms),
        .Q(tick_ms_reg_n_0),
        .R(rst));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_event_fifo u_fifo
       (.D(D),
        .DIC(din),
        .E(ev_push),
        .Q(Q),
        .btn_level(btn_level[2]),
        .\cnt_reg[0]_0 (ev_count[0]),
        .\cnt_reg[0]_1 (ev_full),
        .\cnt_reg[0]_2 (u_lock_n_16),
        .\cnt_reg[1]_0 (ev_count[1]),
        .\cnt_reg[2]_0 (ev_count[2]),
        .\cnt_reg[3]_0 (ev_count[3]),
        .\cnt_reg[4]_0 (ev_count[4]),
        .\cnt_reg[4]_1 (u_lock_n_17),
        .\cnt_reg[4]_2 (locked),
        .\cnt_reg[4]_3 (\gen_btn[2].u_db_n_5 ),
        .dma_en(dma_en),
        .do_rd(do_rd),
        .ev_empty(ev_empty),
        .fifo_rst(fifo_rst),
        .ms_cnt_reg(ms_cnt_reg),
        .p_0_in(p_0_in),
        .push(push),
        .s00_axi_aclk(s00_axi_aclk),
        .s_overflow(s_overflow),
        .s_overflow_reg(u_fifo_n_40),
        .stable_reg(stable_reg));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_lockout_timer u_lock
       (.O(O),
        .do_rd(do_rd),
        .enable(enable),
        .ev_count(ev_count[0]),
        .ev_full(ev_full),
        .fifo_clr(fifo_clr),
        .lock_trig(lock_trig),
        .\reg_ctrl_reg[0] (u_lock_n_17),
        .remaining_reg(remaining_reg),
        .\remaining_reg[0]_0 (tick_ms_reg_n_0),
        .\remaining_reg[11]_0 (\remaining_reg[11] ),
        .\remaining_reg[13]_0 (locked),
        .\remaining_reg[15]_0 (\remaining_reg[15] ),
        .\remaining_reg[7]_0 (\remaining_reg[7] ),
        .rst(rst),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_aresetn_0(u_lock_n_16),
        .s_overflow2(s_overflow2));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_lockout_timer
   (remaining_reg,
    s00_axi_aresetn_0,
    \reg_ctrl_reg[0] ,
    \remaining_reg[13]_0 ,
    rst,
    O,
    s00_axi_aclk,
    \remaining_reg[7]_0 ,
    \remaining_reg[11]_0 ,
    \remaining_reg[15]_0 ,
    s00_axi_aresetn,
    fifo_clr,
    ev_count,
    do_rd,
    s_overflow2,
    enable,
    ev_full,
    \remaining_reg[0]_0 ,
    lock_trig);
  output [15:0]remaining_reg;
  output s00_axi_aresetn_0;
  output \reg_ctrl_reg[0] ;
  output \remaining_reg[13]_0 ;
  input rst;
  input [3:0]O;
  input s00_axi_aclk;
  input [3:0]\remaining_reg[7]_0 ;
  input [3:0]\remaining_reg[11]_0 ;
  input [3:0]\remaining_reg[15]_0 ;
  input s00_axi_aresetn;
  input fifo_clr;
  input [0:0]ev_count;
  input do_rd;
  input s_overflow2;
  input enable;
  input ev_full;
  input \remaining_reg[0]_0 ;
  input lock_trig;

  wire [3:0]O;
  wire do_rd;
  wire enable;
  wire [0:0]ev_count;
  wire ev_full;
  wire fifo_clr;
  wire \led[7]_INST_0_i_2_n_0 ;
  wire \led[7]_INST_0_i_3_n_0 ;
  wire \led[7]_INST_0_i_4_n_0 ;
  wire \led[7]_INST_0_i_5_n_0 ;
  wire lock_trig;
  wire \reg_ctrl_reg[0] ;
  wire \remaining[0]_i_1_n_0 ;
  wire [15:0]remaining_reg;
  wire \remaining_reg[0]_0 ;
  wire [3:0]\remaining_reg[11]_0 ;
  wire \remaining_reg[13]_0 ;
  wire [3:0]\remaining_reg[15]_0 ;
  wire [3:0]\remaining_reg[7]_0 ;
  wire rst;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire s00_axi_aresetn_0;
  wire s_overflow2;

  LUT4 #(
    .INIT(16'h0408)) 
    \cnt[0]_i_1 
       (.I0(\reg_ctrl_reg[0] ),
        .I1(s00_axi_aresetn),
        .I2(fifo_clr),
        .I3(ev_count),
        .O(s00_axi_aresetn_0));
  LUT5 #(
    .INIT(32'hAAAA9AAA)) 
    \cnt[0]_i_2 
       (.I0(do_rd),
        .I1(\remaining_reg[13]_0 ),
        .I2(s_overflow2),
        .I3(enable),
        .I4(ev_full),
        .O(\reg_ctrl_reg[0] ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \led[7]_INST_0_i_1 
       (.I0(\led[7]_INST_0_i_2_n_0 ),
        .I1(\led[7]_INST_0_i_3_n_0 ),
        .I2(\led[7]_INST_0_i_4_n_0 ),
        .I3(\led[7]_INST_0_i_5_n_0 ),
        .O(\remaining_reg[13]_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \led[7]_INST_0_i_2 
       (.I0(remaining_reg[13]),
        .I1(remaining_reg[12]),
        .I2(remaining_reg[14]),
        .I3(remaining_reg[15]),
        .O(\led[7]_INST_0_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \led[7]_INST_0_i_3 
       (.I0(remaining_reg[11]),
        .I1(remaining_reg[10]),
        .I2(remaining_reg[9]),
        .I3(remaining_reg[8]),
        .O(\led[7]_INST_0_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \led[7]_INST_0_i_4 
       (.I0(remaining_reg[5]),
        .I1(remaining_reg[4]),
        .I2(remaining_reg[7]),
        .I3(remaining_reg[6]),
        .O(\led[7]_INST_0_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \led[7]_INST_0_i_5 
       (.I0(remaining_reg[3]),
        .I1(remaining_reg[2]),
        .I2(remaining_reg[1]),
        .I3(remaining_reg[0]),
        .O(\led[7]_INST_0_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hF8)) 
    \remaining[0]_i_1 
       (.I0(\remaining_reg[13]_0 ),
        .I1(\remaining_reg[0]_0 ),
        .I2(lock_trig),
        .O(\remaining[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(O[0]),
        .Q(remaining_reg[0]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[11]_0 [2]),
        .Q(remaining_reg[10]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[11]_0 [3]),
        .Q(remaining_reg[11]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[15]_0 [0]),
        .Q(remaining_reg[12]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[15]_0 [1]),
        .Q(remaining_reg[13]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[15]_0 [2]),
        .Q(remaining_reg[14]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[15]_0 [3]),
        .Q(remaining_reg[15]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(O[1]),
        .Q(remaining_reg[1]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(O[2]),
        .Q(remaining_reg[2]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(O[3]),
        .Q(remaining_reg[3]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[7]_0 [0]),
        .Q(remaining_reg[4]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[7]_0 [1]),
        .Q(remaining_reg[5]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[7]_0 [2]),
        .Q(remaining_reg[6]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[7]_0 [3]),
        .Q(remaining_reg[7]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[11]_0 [0]),
        .Q(remaining_reg[8]),
        .R(rst));
  FDRE #(
    .INIT(1'b0)) 
    \remaining_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\remaining[0]_i_1_n_0 ),
        .D(\remaining_reg[11]_0 [1]),
        .Q(remaining_reg[9]),
        .R(rst));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0
   (s00_axi_wready,
    s00_axi_arready,
    m00_axi_wdata,
    s00_axi_rdata,
    m00_axi_awaddr,
    axi_rvalid_reg,
    led,
    irq,
    m00_axi_awvalid,
    m00_axi_wvalid,
    s00_axi_bvalid,
    m00_axi_bready,
    m00_axi_bvalid,
    m00_axi_aclk,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_araddr,
    btn,
    s00_axi_wstrb,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_aresetn,
    s00_axi_arvalid,
    m00_axi_aresetn,
    m00_axi_bresp,
    m00_axi_awready,
    m00_axi_wready,
    s00_axi_bready,
    s00_axi_rready);
  output s00_axi_wready;
  output s00_axi_arready;
  output [31:0]m00_axi_wdata;
  output [31:0]s00_axi_rdata;
  output [29:0]m00_axi_awaddr;
  output axi_rvalid_reg;
  output [7:0]led;
  output irq;
  output m00_axi_awvalid;
  output m00_axi_wvalid;
  output s00_axi_bvalid;
  output m00_axi_bready;
  input m00_axi_bvalid;
  input m00_axi_aclk;
  input s00_axi_aclk;
  input [31:0]s00_axi_wdata;
  input [3:0]s00_axi_araddr;
  input [2:0]btn;
  input [3:0]s00_axi_wstrb;
  input [3:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_aresetn;
  input s00_axi_arvalid;
  input m00_axi_aresetn;
  input [0:0]m00_axi_bresp;
  input m00_axi_awready;
  input m00_axi_wready;
  input s00_axi_bready;
  input s00_axi_rready;

  wire \awaddr[12]_i_2_n_0 ;
  wire \awaddr[12]_i_3_n_0 ;
  wire \awaddr[12]_i_4_n_0 ;
  wire \awaddr[12]_i_5_n_0 ;
  wire \awaddr[16]_i_2_n_0 ;
  wire \awaddr[16]_i_3_n_0 ;
  wire \awaddr[16]_i_4_n_0 ;
  wire \awaddr[16]_i_5_n_0 ;
  wire \awaddr[20]_i_2_n_0 ;
  wire \awaddr[4]_i_2_n_0 ;
  wire \awaddr[4]_i_3_n_0 ;
  wire \awaddr[4]_i_4_n_0 ;
  wire \awaddr[8]_i_2_n_0 ;
  wire \awaddr[8]_i_3_n_0 ;
  wire \awaddr[8]_i_4_n_0 ;
  wire \awaddr[8]_i_5_n_0 ;
  wire axi_rvalid_reg;
  wire [2:0]btn;
  wire [2:0]btn_level;
  wire dma_en;
  wire dma_err_q;
  wire [15:0]dma_mask;
  wire dma_rst;
  wire [31:0]dout;
  wire enable;
  wire [4:0]ev_count;
  wire ev_empty;
  wire ev_full;
  wire ev_push;
  wire fifo_clr;
  wire fifo_rst;
  wire inflight;
  wire inflight0;
  wire irq;
  wire [7:0]led;
  wire lock_trig;
  wire locked;
  wire m00_axi_aclk;
  wire m00_axi_aresetn;
  wire [29:0]m00_axi_awaddr;
  wire m00_axi_awready;
  wire m00_axi_awvalid;
  wire m00_axi_bready;
  wire [0:0]m00_axi_bresp;
  wire m00_axi_bvalid;
  wire [31:0]m00_axi_wdata;
  wire m00_axi_wready;
  wire m00_axi_wvalid;
  wire [31:2]m_addr;
  wire m_done;
  wire [27:0]ms_cnt_reg;
  wire [1:0]p_0_in;
  wire [17:2]reg_dma_adr;
  wire rst;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire s_overflow;
  wire u_core_n_88;
  wire \u_fifo/do_rd ;
  wire [15:0]\u_lock/remaining_reg ;
  wire u_master_n_4;
  wire u_master_n_6;
  wire u_master_n_7;
  wire u_slave_n_56;
  wire u_slave_n_57;
  wire u_slave_n_58;
  wire u_slave_n_59;
  wire u_slave_n_60;
  wire u_slave_n_61;
  wire u_slave_n_62;
  wire u_slave_n_63;
  wire u_slave_n_64;
  wire u_slave_n_65;
  wire u_slave_n_66;
  wire u_slave_n_67;
  wire u_slave_n_68;
  wire u_slave_n_69;
  wire u_slave_n_70;
  wire u_slave_n_71;
  wire wr_idx;
  wire \wr_idx[0]_i_4_n_0 ;
  wire [15:0]wr_idx_reg;
  wire \wr_idx_reg[0]_i_3_n_0 ;
  wire \wr_idx_reg[0]_i_3_n_1 ;
  wire \wr_idx_reg[0]_i_3_n_2 ;
  wire \wr_idx_reg[0]_i_3_n_3 ;
  wire \wr_idx_reg[0]_i_3_n_4 ;
  wire \wr_idx_reg[0]_i_3_n_5 ;
  wire \wr_idx_reg[0]_i_3_n_6 ;
  wire \wr_idx_reg[0]_i_3_n_7 ;
  wire \wr_idx_reg[12]_i_1_n_0 ;
  wire \wr_idx_reg[12]_i_1_n_1 ;
  wire \wr_idx_reg[12]_i_1_n_2 ;
  wire \wr_idx_reg[12]_i_1_n_3 ;
  wire \wr_idx_reg[12]_i_1_n_4 ;
  wire \wr_idx_reg[12]_i_1_n_5 ;
  wire \wr_idx_reg[12]_i_1_n_6 ;
  wire \wr_idx_reg[12]_i_1_n_7 ;
  wire \wr_idx_reg[16]_i_1_n_0 ;
  wire \wr_idx_reg[16]_i_1_n_1 ;
  wire \wr_idx_reg[16]_i_1_n_2 ;
  wire \wr_idx_reg[16]_i_1_n_3 ;
  wire \wr_idx_reg[16]_i_1_n_4 ;
  wire \wr_idx_reg[16]_i_1_n_5 ;
  wire \wr_idx_reg[16]_i_1_n_6 ;
  wire \wr_idx_reg[16]_i_1_n_7 ;
  wire \wr_idx_reg[20]_i_1_n_0 ;
  wire \wr_idx_reg[20]_i_1_n_1 ;
  wire \wr_idx_reg[20]_i_1_n_2 ;
  wire \wr_idx_reg[20]_i_1_n_3 ;
  wire \wr_idx_reg[20]_i_1_n_4 ;
  wire \wr_idx_reg[20]_i_1_n_5 ;
  wire \wr_idx_reg[20]_i_1_n_6 ;
  wire \wr_idx_reg[20]_i_1_n_7 ;
  wire \wr_idx_reg[24]_i_1_n_0 ;
  wire \wr_idx_reg[24]_i_1_n_1 ;
  wire \wr_idx_reg[24]_i_1_n_2 ;
  wire \wr_idx_reg[24]_i_1_n_3 ;
  wire \wr_idx_reg[24]_i_1_n_4 ;
  wire \wr_idx_reg[24]_i_1_n_5 ;
  wire \wr_idx_reg[24]_i_1_n_6 ;
  wire \wr_idx_reg[24]_i_1_n_7 ;
  wire \wr_idx_reg[28]_i_1_n_1 ;
  wire \wr_idx_reg[28]_i_1_n_2 ;
  wire \wr_idx_reg[28]_i_1_n_3 ;
  wire \wr_idx_reg[28]_i_1_n_4 ;
  wire \wr_idx_reg[28]_i_1_n_5 ;
  wire \wr_idx_reg[28]_i_1_n_6 ;
  wire \wr_idx_reg[28]_i_1_n_7 ;
  wire \wr_idx_reg[4]_i_1_n_0 ;
  wire \wr_idx_reg[4]_i_1_n_1 ;
  wire \wr_idx_reg[4]_i_1_n_2 ;
  wire \wr_idx_reg[4]_i_1_n_3 ;
  wire \wr_idx_reg[4]_i_1_n_4 ;
  wire \wr_idx_reg[4]_i_1_n_5 ;
  wire \wr_idx_reg[4]_i_1_n_6 ;
  wire \wr_idx_reg[4]_i_1_n_7 ;
  wire \wr_idx_reg[8]_i_1_n_0 ;
  wire \wr_idx_reg[8]_i_1_n_1 ;
  wire \wr_idx_reg[8]_i_1_n_2 ;
  wire \wr_idx_reg[8]_i_1_n_3 ;
  wire \wr_idx_reg[8]_i_1_n_4 ;
  wire \wr_idx_reg[8]_i_1_n_5 ;
  wire \wr_idx_reg[8]_i_1_n_6 ;
  wire \wr_idx_reg[8]_i_1_n_7 ;
  wire [31:16]wr_idx_reg__0;
  wire [3:3]\NLW_wr_idx_reg[28]_i_1_CO_UNCONNECTED ;

  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[12]_i_2 
       (.I0(reg_dma_adr[12]),
        .I1(dma_mask[10]),
        .I2(wr_idx_reg[10]),
        .O(\awaddr[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[12]_i_3 
       (.I0(reg_dma_adr[11]),
        .I1(dma_mask[9]),
        .I2(wr_idx_reg[9]),
        .O(\awaddr[12]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[12]_i_4 
       (.I0(reg_dma_adr[10]),
        .I1(dma_mask[8]),
        .I2(wr_idx_reg[8]),
        .O(\awaddr[12]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[12]_i_5 
       (.I0(reg_dma_adr[9]),
        .I1(dma_mask[7]),
        .I2(wr_idx_reg[7]),
        .O(\awaddr[12]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[16]_i_2 
       (.I0(reg_dma_adr[16]),
        .I1(dma_mask[14]),
        .I2(wr_idx_reg[14]),
        .O(\awaddr[16]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[16]_i_3 
       (.I0(reg_dma_adr[15]),
        .I1(dma_mask[13]),
        .I2(wr_idx_reg[13]),
        .O(\awaddr[16]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[16]_i_4 
       (.I0(reg_dma_adr[14]),
        .I1(dma_mask[12]),
        .I2(wr_idx_reg[12]),
        .O(\awaddr[16]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[16]_i_5 
       (.I0(reg_dma_adr[13]),
        .I1(dma_mask[11]),
        .I2(wr_idx_reg[11]),
        .O(\awaddr[16]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[20]_i_2 
       (.I0(reg_dma_adr[17]),
        .I1(dma_mask[15]),
        .I2(wr_idx_reg[15]),
        .O(\awaddr[20]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[4]_i_2 
       (.I0(reg_dma_adr[4]),
        .I1(dma_mask[2]),
        .I2(wr_idx_reg[2]),
        .O(\awaddr[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[4]_i_3 
       (.I0(reg_dma_adr[3]),
        .I1(dma_mask[1]),
        .I2(wr_idx_reg[1]),
        .O(\awaddr[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[4]_i_4 
       (.I0(reg_dma_adr[2]),
        .I1(dma_mask[0]),
        .I2(wr_idx_reg[0]),
        .O(\awaddr[4]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[8]_i_2 
       (.I0(reg_dma_adr[8]),
        .I1(dma_mask[6]),
        .I2(wr_idx_reg[6]),
        .O(\awaddr[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[8]_i_3 
       (.I0(reg_dma_adr[7]),
        .I1(dma_mask[5]),
        .I2(wr_idx_reg[5]),
        .O(\awaddr[8]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[8]_i_4 
       (.I0(reg_dma_adr[6]),
        .I1(dma_mask[4]),
        .I2(wr_idx_reg[4]),
        .O(\awaddr[8]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h6A)) 
    \awaddr[8]_i_5 
       (.I0(reg_dma_adr[5]),
        .I1(dma_mask[3]),
        .I2(wr_idx_reg[3]),
        .O(\awaddr[8]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    dma_err_q_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(u_master_n_7),
        .Q(dma_err_q),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    inflight_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(u_master_n_6),
        .Q(inflight),
        .R(1'b0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_game_core u_core
       (.D(dout),
        .O({u_slave_n_56,u_slave_n_57,u_slave_n_58,u_slave_n_59}),
        .Q(p_0_in),
        .btn(btn),
        .btn_level(btn_level),
        .dma_en(dma_en),
        .do_rd(\u_fifo/do_rd ),
        .enable(enable),
        .ev_count(ev_count),
        .ev_empty(ev_empty),
        .ev_full(ev_full),
        .ev_push(ev_push),
        .fifo_clr(fifo_clr),
        .fifo_rst(fifo_rst),
        .lock_trig(lock_trig),
        .locked(locked),
        .ms_cnt_reg(ms_cnt_reg),
        .remaining_reg(\u_lock/remaining_reg ),
        .\remaining_reg[11] ({u_slave_n_64,u_slave_n_65,u_slave_n_66,u_slave_n_67}),
        .\remaining_reg[15] ({u_slave_n_68,u_slave_n_69,u_slave_n_70,u_slave_n_71}),
        .\remaining_reg[7] ({u_slave_n_60,u_slave_n_61,u_slave_n_62,u_slave_n_63}),
        .rst(rst),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s_overflow(s_overflow),
        .stable_reg(u_core_n_88));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0_M00_AXI u_master
       (.D(dout),
        .\FSM_onehot_state_reg[0]_0 (u_master_n_4),
        .\awaddr_reg[31]_0 (m_addr),
        .dma_en(dma_en),
        .dma_err_q(dma_err_q),
        .dma_err_q_reg(u_master_n_7),
        .dma_rst(dma_rst),
        .ev_empty(ev_empty),
        .inflight(inflight),
        .inflight_reg(u_master_n_6),
        .m00_axi_aclk(m00_axi_aclk),
        .m00_axi_aresetn(m00_axi_aresetn),
        .m00_axi_awaddr(m00_axi_awaddr),
        .m00_axi_awready(m00_axi_awready),
        .m00_axi_awvalid(m00_axi_awvalid),
        .m00_axi_bready(m00_axi_bready),
        .m00_axi_bresp(m00_axi_bresp),
        .m00_axi_bvalid(m00_axi_bvalid),
        .m00_axi_wdata(m00_axi_wdata),
        .m00_axi_wready(m00_axi_wready),
        .m00_axi_wvalid(m00_axi_wvalid),
        .m_done(m_done),
        .s00_axi_aresetn(s00_axi_aresetn),
        .wr_idx(wr_idx));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0_S00_AXI u_slave
       (.D({dout[31:3],dout[1:0]}),
        .O({u_slave_n_56,u_slave_n_57,u_slave_n_58,u_slave_n_59}),
        .Q(p_0_in),
        .S({\awaddr[4]_i_2_n_0 ,\awaddr[4]_i_3_n_0 ,\awaddr[4]_i_4_n_0 }),
        .SR(rst),
        .\awaddr_reg[12] ({\awaddr[12]_i_2_n_0 ,\awaddr[12]_i_3_n_0 ,\awaddr[12]_i_4_n_0 ,\awaddr[12]_i_5_n_0 }),
        .\awaddr_reg[16] ({\awaddr[16]_i_2_n_0 ,\awaddr[16]_i_3_n_0 ,\awaddr[16]_i_4_n_0 ,\awaddr[16]_i_5_n_0 }),
        .\awaddr_reg[20] (\awaddr[20]_i_2_n_0 ),
        .\awaddr_reg[8] ({\awaddr[8]_i_2_n_0 ,\awaddr[8]_i_3_n_0 ,\awaddr[8]_i_4_n_0 ,\awaddr[8]_i_5_n_0 }),
        .axi_arready_reg_0(s00_axi_arready),
        .axi_awready_reg_0(s00_axi_wready),
        .\axi_rdata_reg[2]_0 (u_core_n_88),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .btn_level(btn_level),
        .dma_en(dma_en),
        .dma_err_q(dma_err_q),
        .dma_rst(dma_rst),
        .do_rd(\u_fifo/do_rd ),
        .enable(enable),
        .ev_count(ev_count),
        .ev_empty(ev_empty),
        .ev_full(ev_full),
        .ev_push(ev_push),
        .fifo_clr(fifo_clr),
        .fifo_rst(fifo_rst),
        .inflight(inflight),
        .inflight0(inflight0),
        .irq(irq),
        .led(led),
        .lock_trig(lock_trig),
        .locked(locked),
        .m_done(m_done),
        .ms_cnt_reg(ms_cnt_reg),
        .\rd_ptr_reg[3] (u_master_n_4),
        .\reg_dma_adr_reg[17]_0 (reg_dma_adr),
        .\reg_dma_adr_reg[31]_0 (m_addr),
        .\reg_dma_msk_reg[15]_0 (dma_mask),
        .\reg_lock_ms_reg[11]_0 ({u_slave_n_64,u_slave_n_65,u_slave_n_66,u_slave_n_67}),
        .\reg_lock_ms_reg[14]_0 ({u_slave_n_68,u_slave_n_69,u_slave_n_70,u_slave_n_71}),
        .\reg_lock_ms_reg[7]_0 ({u_slave_n_60,u_slave_n_61,u_slave_n_62,u_slave_n_63}),
        .remaining_reg(\u_lock/remaining_reg ),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .s_overflow(s_overflow),
        .wr_idx_reg(wr_idx_reg),
        .wr_idx_reg__0(wr_idx_reg__0));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_idx[0]_i_4 
       (.I0(wr_idx_reg[0]),
        .O(\wr_idx[0]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[0] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[0]_i_3_n_7 ),
        .Q(wr_idx_reg[0]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\wr_idx_reg[0]_i_3_n_0 ,\wr_idx_reg[0]_i_3_n_1 ,\wr_idx_reg[0]_i_3_n_2 ,\wr_idx_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\wr_idx_reg[0]_i_3_n_4 ,\wr_idx_reg[0]_i_3_n_5 ,\wr_idx_reg[0]_i_3_n_6 ,\wr_idx_reg[0]_i_3_n_7 }),
        .S({wr_idx_reg[3:1],\wr_idx[0]_i_4_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[10] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[8]_i_1_n_5 ),
        .Q(wr_idx_reg[10]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[11] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[8]_i_1_n_4 ),
        .Q(wr_idx_reg[11]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[12] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[12]_i_1_n_7 ),
        .Q(wr_idx_reg[12]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[12]_i_1 
       (.CI(\wr_idx_reg[8]_i_1_n_0 ),
        .CO({\wr_idx_reg[12]_i_1_n_0 ,\wr_idx_reg[12]_i_1_n_1 ,\wr_idx_reg[12]_i_1_n_2 ,\wr_idx_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[12]_i_1_n_4 ,\wr_idx_reg[12]_i_1_n_5 ,\wr_idx_reg[12]_i_1_n_6 ,\wr_idx_reg[12]_i_1_n_7 }),
        .S(wr_idx_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[13] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[12]_i_1_n_6 ),
        .Q(wr_idx_reg[13]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[14] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[12]_i_1_n_5 ),
        .Q(wr_idx_reg[14]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[15] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[12]_i_1_n_4 ),
        .Q(wr_idx_reg[15]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[16] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[16]_i_1_n_7 ),
        .Q(wr_idx_reg__0[16]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[16]_i_1 
       (.CI(\wr_idx_reg[12]_i_1_n_0 ),
        .CO({\wr_idx_reg[16]_i_1_n_0 ,\wr_idx_reg[16]_i_1_n_1 ,\wr_idx_reg[16]_i_1_n_2 ,\wr_idx_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[16]_i_1_n_4 ,\wr_idx_reg[16]_i_1_n_5 ,\wr_idx_reg[16]_i_1_n_6 ,\wr_idx_reg[16]_i_1_n_7 }),
        .S(wr_idx_reg__0[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[17] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[16]_i_1_n_6 ),
        .Q(wr_idx_reg__0[17]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[18] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[16]_i_1_n_5 ),
        .Q(wr_idx_reg__0[18]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[19] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[16]_i_1_n_4 ),
        .Q(wr_idx_reg__0[19]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[1] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[0]_i_3_n_6 ),
        .Q(wr_idx_reg[1]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[20] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[20]_i_1_n_7 ),
        .Q(wr_idx_reg__0[20]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[20]_i_1 
       (.CI(\wr_idx_reg[16]_i_1_n_0 ),
        .CO({\wr_idx_reg[20]_i_1_n_0 ,\wr_idx_reg[20]_i_1_n_1 ,\wr_idx_reg[20]_i_1_n_2 ,\wr_idx_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[20]_i_1_n_4 ,\wr_idx_reg[20]_i_1_n_5 ,\wr_idx_reg[20]_i_1_n_6 ,\wr_idx_reg[20]_i_1_n_7 }),
        .S(wr_idx_reg__0[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[21] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[20]_i_1_n_6 ),
        .Q(wr_idx_reg__0[21]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[22] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[20]_i_1_n_5 ),
        .Q(wr_idx_reg__0[22]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[23] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[20]_i_1_n_4 ),
        .Q(wr_idx_reg__0[23]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[24] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[24]_i_1_n_7 ),
        .Q(wr_idx_reg__0[24]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[24]_i_1 
       (.CI(\wr_idx_reg[20]_i_1_n_0 ),
        .CO({\wr_idx_reg[24]_i_1_n_0 ,\wr_idx_reg[24]_i_1_n_1 ,\wr_idx_reg[24]_i_1_n_2 ,\wr_idx_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[24]_i_1_n_4 ,\wr_idx_reg[24]_i_1_n_5 ,\wr_idx_reg[24]_i_1_n_6 ,\wr_idx_reg[24]_i_1_n_7 }),
        .S(wr_idx_reg__0[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[25] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[24]_i_1_n_6 ),
        .Q(wr_idx_reg__0[25]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[26] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[24]_i_1_n_5 ),
        .Q(wr_idx_reg__0[26]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[27] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[24]_i_1_n_4 ),
        .Q(wr_idx_reg__0[27]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[28] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[28]_i_1_n_7 ),
        .Q(wr_idx_reg__0[28]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[28]_i_1 
       (.CI(\wr_idx_reg[24]_i_1_n_0 ),
        .CO({\NLW_wr_idx_reg[28]_i_1_CO_UNCONNECTED [3],\wr_idx_reg[28]_i_1_n_1 ,\wr_idx_reg[28]_i_1_n_2 ,\wr_idx_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[28]_i_1_n_4 ,\wr_idx_reg[28]_i_1_n_5 ,\wr_idx_reg[28]_i_1_n_6 ,\wr_idx_reg[28]_i_1_n_7 }),
        .S(wr_idx_reg__0[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[29] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[28]_i_1_n_6 ),
        .Q(wr_idx_reg__0[29]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[2] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[0]_i_3_n_5 ),
        .Q(wr_idx_reg[2]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[30] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[28]_i_1_n_5 ),
        .Q(wr_idx_reg__0[30]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[31] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[28]_i_1_n_4 ),
        .Q(wr_idx_reg__0[31]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[3] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[0]_i_3_n_4 ),
        .Q(wr_idx_reg[3]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[4] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[4]_i_1_n_7 ),
        .Q(wr_idx_reg[4]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[4]_i_1 
       (.CI(\wr_idx_reg[0]_i_3_n_0 ),
        .CO({\wr_idx_reg[4]_i_1_n_0 ,\wr_idx_reg[4]_i_1_n_1 ,\wr_idx_reg[4]_i_1_n_2 ,\wr_idx_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[4]_i_1_n_4 ,\wr_idx_reg[4]_i_1_n_5 ,\wr_idx_reg[4]_i_1_n_6 ,\wr_idx_reg[4]_i_1_n_7 }),
        .S(wr_idx_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[5] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[4]_i_1_n_6 ),
        .Q(wr_idx_reg[5]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[6] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[4]_i_1_n_5 ),
        .Q(wr_idx_reg[6]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[7] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[4]_i_1_n_4 ),
        .Q(wr_idx_reg[7]),
        .R(inflight0));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[8] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[8]_i_1_n_7 ),
        .Q(wr_idx_reg[8]),
        .R(inflight0));
  CARRY4 \wr_idx_reg[8]_i_1 
       (.CI(\wr_idx_reg[4]_i_1_n_0 ),
        .CO({\wr_idx_reg[8]_i_1_n_0 ,\wr_idx_reg[8]_i_1_n_1 ,\wr_idx_reg[8]_i_1_n_2 ,\wr_idx_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\wr_idx_reg[8]_i_1_n_4 ,\wr_idx_reg[8]_i_1_n_5 ,\wr_idx_reg[8]_i_1_n_6 ,\wr_idx_reg[8]_i_1_n_7 }),
        .S(wr_idx_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \wr_idx_reg[9] 
       (.C(s00_axi_aclk),
        .CE(wr_idx),
        .D(\wr_idx_reg[8]_i_1_n_6 ),
        .Q(wr_idx_reg[9]),
        .R(inflight0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0_M00_AXI
   (m_done,
    m00_axi_wvalid,
    m00_axi_awvalid,
    m00_axi_bready,
    \FSM_onehot_state_reg[0]_0 ,
    wr_idx,
    inflight_reg,
    dma_err_q_reg,
    m00_axi_wdata,
    m00_axi_awaddr,
    m00_axi_aclk,
    m00_axi_bvalid,
    m00_axi_aresetn,
    dma_en,
    inflight,
    ev_empty,
    m00_axi_bresp,
    m00_axi_awready,
    m00_axi_wready,
    s00_axi_aresetn,
    dma_rst,
    dma_err_q,
    D,
    \awaddr_reg[31]_0 );
  output m_done;
  output m00_axi_wvalid;
  output m00_axi_awvalid;
  output m00_axi_bready;
  output \FSM_onehot_state_reg[0]_0 ;
  output wr_idx;
  output inflight_reg;
  output dma_err_q_reg;
  output [31:0]m00_axi_wdata;
  output [29:0]m00_axi_awaddr;
  input m00_axi_aclk;
  input m00_axi_bvalid;
  input m00_axi_aresetn;
  input dma_en;
  input inflight;
  input ev_empty;
  input [0:0]m00_axi_bresp;
  input m00_axi_awready;
  input m00_axi_wready;
  input s00_axi_aresetn;
  input dma_rst;
  input dma_err_q;
  input [31:0]D;
  input [29:0]\awaddr_reg[31]_0 ;

  wire [31:0]D;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state_reg[0]_0 ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire \awaddr[31]_i_1_n_0 ;
  wire [29:0]\awaddr_reg[31]_0 ;
  wire awvalid_i_1_n_0;
  wire awvalid_i_2_n_0;
  wire bready;
  wire bready_i_1_n_0;
  wire dma_en;
  wire dma_err_q;
  wire dma_err_q_reg;
  wire dma_pop;
  wire dma_rst;
  wire ev_empty;
  wire inflight;
  wire inflight_reg;
  wire m00_axi_aclk;
  wire m00_axi_aresetn;
  wire [29:0]m00_axi_awaddr;
  wire m00_axi_awready;
  wire m00_axi_awvalid;
  wire m00_axi_bready;
  wire [0:0]m00_axi_bresp;
  wire m00_axi_bvalid;
  wire [31:0]m00_axi_wdata;
  wire m00_axi_wready;
  wire m00_axi_wvalid;
  wire m_done;
  wire m_err;
  wire s00_axi_aresetn;
  wire s_done;
  wire s_err;
  wire wr_idx;
  wire wvalid_i_1_n_0;

  LUT5 #(
    .INIT(32'hF0F0F2A2)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg[0]_0 ),
        .I1(dma_pop),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(m00_axi_bvalid),
        .I4(bready),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAFFFAAAAA888)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg[0]_0 ),
        .I1(dma_pop),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(m00_axi_bvalid),
        .I4(bready),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF8F800000070)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg[0]_0 ),
        .I1(dma_pop),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(m00_axi_bvalid),
        .I4(bready),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "s_idle:001,s_addr_data:010,s_resp:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg[0]_0 ),
        .S(awvalid_i_1_n_0));
  (* FSM_ENCODED_STATES = "s_idle:001,s_addr_data:010,s_resp:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(awvalid_i_1_n_0));
  (* FSM_ENCODED_STATES = "s_idle:001,s_addr_data:010,s_resp:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(awvalid_i_1_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    \awaddr[31]_i_1 
       (.I0(m00_axi_aresetn),
        .I1(dma_pop),
        .I2(\FSM_onehot_state_reg[0]_0 ),
        .O(\awaddr[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0008)) 
    \awaddr[31]_i_3 
       (.I0(\FSM_onehot_state_reg[0]_0 ),
        .I1(dma_en),
        .I2(inflight),
        .I3(ev_empty),
        .O(dma_pop));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[10] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [8]),
        .Q(m00_axi_awaddr[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[11] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [9]),
        .Q(m00_axi_awaddr[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[12] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [10]),
        .Q(m00_axi_awaddr[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[13] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [11]),
        .Q(m00_axi_awaddr[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[14] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [12]),
        .Q(m00_axi_awaddr[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[15] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [13]),
        .Q(m00_axi_awaddr[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[16] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [14]),
        .Q(m00_axi_awaddr[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[17] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [15]),
        .Q(m00_axi_awaddr[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[18] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [16]),
        .Q(m00_axi_awaddr[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[19] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [17]),
        .Q(m00_axi_awaddr[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[20] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [18]),
        .Q(m00_axi_awaddr[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[21] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [19]),
        .Q(m00_axi_awaddr[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[22] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [20]),
        .Q(m00_axi_awaddr[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[23] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [21]),
        .Q(m00_axi_awaddr[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[24] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [22]),
        .Q(m00_axi_awaddr[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[25] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [23]),
        .Q(m00_axi_awaddr[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[26] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [24]),
        .Q(m00_axi_awaddr[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[27] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [25]),
        .Q(m00_axi_awaddr[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[28] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [26]),
        .Q(m00_axi_awaddr[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[29] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [27]),
        .Q(m00_axi_awaddr[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[2] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [0]),
        .Q(m00_axi_awaddr[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[30] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [28]),
        .Q(m00_axi_awaddr[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[31] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [29]),
        .Q(m00_axi_awaddr[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[3] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [1]),
        .Q(m00_axi_awaddr[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[4] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [2]),
        .Q(m00_axi_awaddr[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[5] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [3]),
        .Q(m00_axi_awaddr[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[6] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [4]),
        .Q(m00_axi_awaddr[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[7] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [5]),
        .Q(m00_axi_awaddr[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[8] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [6]),
        .Q(m00_axi_awaddr[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \awaddr_reg[9] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(\awaddr_reg[31]_0 [7]),
        .Q(m00_axi_awaddr[7]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    awvalid_i_1
       (.I0(m00_axi_aresetn),
        .O(awvalid_i_1_n_0));
  LUT5 #(
    .INIT(32'hFF4C4C4C)) 
    awvalid_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(m00_axi_awvalid),
        .I2(m00_axi_awready),
        .I3(dma_pop),
        .I4(\FSM_onehot_state_reg[0]_0 ),
        .O(awvalid_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    awvalid_reg
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(awvalid_i_2_n_0),
        .Q(m00_axi_awvalid),
        .R(awvalid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hBFAA)) 
    bready_i_1
       (.I0(bready),
        .I1(m00_axi_bvalid),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(m00_axi_bready),
        .O(bready_i_1_n_0));
  LUT5 #(
    .INIT(32'hA200A2A2)) 
    bready_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(m00_axi_awvalid),
        .I2(m00_axi_awready),
        .I3(m00_axi_wready),
        .I4(m00_axi_wvalid),
        .O(bready));
  FDRE #(
    .INIT(1'b0)) 
    bready_reg
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(bready_i_1_n_0),
        .Q(m00_axi_bready),
        .R(awvalid_i_1_n_0));
  LUT6 #(
    .INIT(64'h00000000AAEA0000)) 
    dma_err_q_i_1
       (.I0(dma_err_q),
        .I1(m_done),
        .I2(m_err),
        .I3(dma_pop),
        .I4(s00_axi_aresetn),
        .I5(dma_rst),
        .O(dma_err_q_reg));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h0000F200)) 
    inflight_i_1
       (.I0(inflight),
        .I1(m_done),
        .I2(dma_pop),
        .I3(s00_axi_aresetn),
        .I4(dma_rst),
        .O(inflight_reg));
  LUT2 #(
    .INIT(4'h8)) 
    s_done_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(m00_axi_bvalid),
        .O(s_done));
  FDRE #(
    .INIT(1'b0)) 
    s_done_reg
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(s_done),
        .Q(m_done),
        .R(awvalid_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h80)) 
    s_err_i_1
       (.I0(m00_axi_bresp),
        .I1(m00_axi_bvalid),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .O(s_err));
  FDRE #(
    .INIT(1'b0)) 
    s_err_reg
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(s_err),
        .Q(m_err),
        .R(awvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[0] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[0]),
        .Q(m00_axi_wdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[10] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[10]),
        .Q(m00_axi_wdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[11] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[11]),
        .Q(m00_axi_wdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[12] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[12]),
        .Q(m00_axi_wdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[13] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[13]),
        .Q(m00_axi_wdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[14] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[14]),
        .Q(m00_axi_wdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[15] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[15]),
        .Q(m00_axi_wdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[16] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[16]),
        .Q(m00_axi_wdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[17] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[17]),
        .Q(m00_axi_wdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[18] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[18]),
        .Q(m00_axi_wdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[19] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[19]),
        .Q(m00_axi_wdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[1] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[1]),
        .Q(m00_axi_wdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[20] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[20]),
        .Q(m00_axi_wdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[21] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[21]),
        .Q(m00_axi_wdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[22] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[22]),
        .Q(m00_axi_wdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[23] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[23]),
        .Q(m00_axi_wdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[24] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[24]),
        .Q(m00_axi_wdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[25] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[25]),
        .Q(m00_axi_wdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[26] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[26]),
        .Q(m00_axi_wdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[27] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[27]),
        .Q(m00_axi_wdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[28] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[28]),
        .Q(m00_axi_wdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[29] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[29]),
        .Q(m00_axi_wdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[2] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[2]),
        .Q(m00_axi_wdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[30] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[30]),
        .Q(m00_axi_wdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[31] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[31]),
        .Q(m00_axi_wdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[3] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[3]),
        .Q(m00_axi_wdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[4] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[4]),
        .Q(m00_axi_wdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[5] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[5]),
        .Q(m00_axi_wdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[6] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[6]),
        .Q(m00_axi_wdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[7] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[7]),
        .Q(m00_axi_wdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[8] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[8]),
        .Q(m00_axi_wdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \wdata_reg[9] 
       (.C(m00_axi_aclk),
        .CE(\awaddr[31]_i_1_n_0 ),
        .D(D[9]),
        .Q(m00_axi_wdata[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_idx[0]_i_2 
       (.I0(m_done),
        .I1(dma_pop),
        .O(wr_idx));
  LUT5 #(
    .INIT(32'hFF4C4C4C)) 
    wvalid_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(m00_axi_wvalid),
        .I2(m00_axi_wready),
        .I3(dma_pop),
        .I4(\FSM_onehot_state_reg[0]_0 ),
        .O(wvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    wvalid_reg
       (.C(m00_axi_aclk),
        .CE(1'b1),
        .D(wvalid_i_1_n_0),
        .Q(m00_axi_wvalid),
        .R(awvalid_i_1_n_0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_shotzombie_v1_0_S00_AXI
   (axi_awready_reg_0,
    SR,
    axi_arready_reg_0,
    s00_axi_bvalid,
    fifo_clr,
    lock_trig,
    dma_rst,
    axi_rvalid_reg_0,
    Q,
    dma_en,
    \reg_dma_adr_reg[17]_0 ,
    do_rd,
    led,
    irq,
    fifo_rst,
    inflight0,
    \reg_dma_msk_reg[15]_0 ,
    enable,
    O,
    \reg_lock_ms_reg[7]_0 ,
    \reg_lock_ms_reg[11]_0 ,
    \reg_lock_ms_reg[14]_0 ,
    \reg_dma_adr_reg[31]_0 ,
    s00_axi_rdata,
    s00_axi_aclk,
    remaining_reg,
    s00_axi_wstrb,
    s00_axi_awaddr,
    s00_axi_wdata,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_aresetn,
    s00_axi_arvalid,
    ev_full,
    D,
    ev_empty,
    btn_level,
    \axi_rdata_reg[2]_0 ,
    locked,
    s_overflow,
    inflight,
    dma_err_q,
    wr_idx_reg__0,
    ms_cnt_reg,
    \rd_ptr_reg[3] ,
    wr_idx_reg,
    ev_count,
    S,
    \awaddr_reg[8] ,
    \awaddr_reg[12] ,
    \awaddr_reg[16] ,
    \awaddr_reg[20] ,
    s00_axi_bready,
    s00_axi_rready,
    m_done,
    ev_push,
    s00_axi_araddr);
  output axi_awready_reg_0;
  output [0:0]SR;
  output axi_arready_reg_0;
  output s00_axi_bvalid;
  output fifo_clr;
  output lock_trig;
  output dma_rst;
  output axi_rvalid_reg_0;
  output [1:0]Q;
  output dma_en;
  output [15:0]\reg_dma_adr_reg[17]_0 ;
  output do_rd;
  output [7:0]led;
  output irq;
  output fifo_rst;
  output inflight0;
  output [15:0]\reg_dma_msk_reg[15]_0 ;
  output enable;
  output [3:0]O;
  output [3:0]\reg_lock_ms_reg[7]_0 ;
  output [3:0]\reg_lock_ms_reg[11]_0 ;
  output [3:0]\reg_lock_ms_reg[14]_0 ;
  output [29:0]\reg_dma_adr_reg[31]_0 ;
  output [31:0]s00_axi_rdata;
  input s00_axi_aclk;
  input [15:0]remaining_reg;
  input [3:0]s00_axi_wstrb;
  input [3:0]s00_axi_awaddr;
  input [31:0]s00_axi_wdata;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_aresetn;
  input s00_axi_arvalid;
  input ev_full;
  input [30:0]D;
  input ev_empty;
  input [2:0]btn_level;
  input \axi_rdata_reg[2]_0 ;
  input locked;
  input s_overflow;
  input inflight;
  input dma_err_q;
  input [15:0]wr_idx_reg__0;
  input [27:0]ms_cnt_reg;
  input \rd_ptr_reg[3] ;
  input [15:0]wr_idx_reg;
  input [4:0]ev_count;
  input [2:0]S;
  input [3:0]\awaddr_reg[8] ;
  input [3:0]\awaddr_reg[12] ;
  input [3:0]\awaddr_reg[16] ;
  input [0:0]\awaddr_reg[20] ;
  input s00_axi_bready;
  input s00_axi_rready;
  input m_done;
  input ev_push;
  input [3:0]s00_axi_araddr;

  wire [30:0]D;
  wire [3:0]O;
  wire [1:0]Q;
  wire [2:0]S;
  wire [0:0]SR;
  wire [3:0]\awaddr_reg[12] ;
  wire \awaddr_reg[12]_i_1_n_0 ;
  wire \awaddr_reg[12]_i_1_n_1 ;
  wire \awaddr_reg[12]_i_1_n_2 ;
  wire \awaddr_reg[12]_i_1_n_3 ;
  wire [3:0]\awaddr_reg[16] ;
  wire \awaddr_reg[16]_i_1_n_0 ;
  wire \awaddr_reg[16]_i_1_n_1 ;
  wire \awaddr_reg[16]_i_1_n_2 ;
  wire \awaddr_reg[16]_i_1_n_3 ;
  wire [0:0]\awaddr_reg[20] ;
  wire \awaddr_reg[20]_i_1_n_0 ;
  wire \awaddr_reg[20]_i_1_n_1 ;
  wire \awaddr_reg[20]_i_1_n_2 ;
  wire \awaddr_reg[20]_i_1_n_3 ;
  wire \awaddr_reg[24]_i_1_n_0 ;
  wire \awaddr_reg[24]_i_1_n_1 ;
  wire \awaddr_reg[24]_i_1_n_2 ;
  wire \awaddr_reg[24]_i_1_n_3 ;
  wire \awaddr_reg[28]_i_1_n_0 ;
  wire \awaddr_reg[28]_i_1_n_1 ;
  wire \awaddr_reg[28]_i_1_n_2 ;
  wire \awaddr_reg[28]_i_1_n_3 ;
  wire \awaddr_reg[31]_i_2_n_2 ;
  wire \awaddr_reg[31]_i_2_n_3 ;
  wire \awaddr_reg[4]_i_1_n_0 ;
  wire \awaddr_reg[4]_i_1_n_1 ;
  wire \awaddr_reg[4]_i_1_n_2 ;
  wire \awaddr_reg[4]_i_1_n_3 ;
  wire [3:0]\awaddr_reg[8] ;
  wire \awaddr_reg[8]_i_1_n_0 ;
  wire \awaddr_reg[8]_i_1_n_1 ;
  wire \awaddr_reg[8]_i_1_n_2 ;
  wire \awaddr_reg[8]_i_1_n_3 ;
  wire axi_arready0;
  wire axi_arready_reg_0;
  wire axi_awready0;
  wire axi_awready_reg_0;
  wire axi_bvalid07_out;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[0]_i_1_n_0 ;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[0]_i_4_n_0 ;
  wire \axi_rdata[0]_i_5_n_0 ;
  wire \axi_rdata[10]_i_1_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[10]_i_3_n_0 ;
  wire \axi_rdata[11]_i_1_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[11]_i_3_n_0 ;
  wire \axi_rdata[12]_i_1_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[12]_i_3_n_0 ;
  wire \axi_rdata[13]_i_1_n_0 ;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[13]_i_3_n_0 ;
  wire \axi_rdata[14]_i_1_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[14]_i_3_n_0 ;
  wire \axi_rdata[15]_i_1_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[15]_i_3_n_0 ;
  wire \axi_rdata[16]_i_1_n_0 ;
  wire \axi_rdata[16]_i_2_n_0 ;
  wire \axi_rdata[16]_i_3_n_0 ;
  wire \axi_rdata[16]_i_4_n_0 ;
  wire \axi_rdata[17]_i_1_n_0 ;
  wire \axi_rdata[17]_i_2_n_0 ;
  wire \axi_rdata[17]_i_3_n_0 ;
  wire \axi_rdata[17]_i_4_n_0 ;
  wire \axi_rdata[18]_i_1_n_0 ;
  wire \axi_rdata[18]_i_2_n_0 ;
  wire \axi_rdata[18]_i_3_n_0 ;
  wire \axi_rdata[18]_i_4_n_0 ;
  wire \axi_rdata[19]_i_1_n_0 ;
  wire \axi_rdata[19]_i_2_n_0 ;
  wire \axi_rdata[19]_i_3_n_0 ;
  wire \axi_rdata[19]_i_4_n_0 ;
  wire \axi_rdata[19]_i_5_n_0 ;
  wire \axi_rdata[1]_i_1_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[1]_i_4_n_0 ;
  wire \axi_rdata[1]_i_5_n_0 ;
  wire \axi_rdata[20]_i_1_n_0 ;
  wire \axi_rdata[20]_i_2_n_0 ;
  wire \axi_rdata[20]_i_3_n_0 ;
  wire \axi_rdata[20]_i_4_n_0 ;
  wire \axi_rdata[21]_i_1_n_0 ;
  wire \axi_rdata[21]_i_2_n_0 ;
  wire \axi_rdata[22]_i_1_n_0 ;
  wire \axi_rdata[22]_i_2_n_0 ;
  wire \axi_rdata[23]_i_1_n_0 ;
  wire \axi_rdata[23]_i_2_n_0 ;
  wire \axi_rdata[24]_i_1_n_0 ;
  wire \axi_rdata[24]_i_2_n_0 ;
  wire \axi_rdata[25]_i_1_n_0 ;
  wire \axi_rdata[25]_i_2_n_0 ;
  wire \axi_rdata[25]_i_3_n_0 ;
  wire \axi_rdata[26]_i_1_n_0 ;
  wire \axi_rdata[26]_i_2_n_0 ;
  wire \axi_rdata[26]_i_3_n_0 ;
  wire \axi_rdata[26]_i_4_n_0 ;
  wire \axi_rdata[27]_i_1_n_0 ;
  wire \axi_rdata[27]_i_2_n_0 ;
  wire \axi_rdata[27]_i_3_n_0 ;
  wire \axi_rdata[28]_i_1_n_0 ;
  wire \axi_rdata[28]_i_2_n_0 ;
  wire \axi_rdata[29]_i_1_n_0 ;
  wire \axi_rdata[29]_i_2_n_0 ;
  wire \axi_rdata[2]_i_1_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[2]_i_4_n_0 ;
  wire \axi_rdata[30]_i_1_n_0 ;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire \axi_rdata[30]_i_3_n_0 ;
  wire \axi_rdata[30]_i_4_n_0 ;
  wire \axi_rdata[31]_i_2_n_0 ;
  wire \axi_rdata[31]_i_3_n_0 ;
  wire \axi_rdata[31]_i_4_n_0 ;
  wire \axi_rdata[3]_i_1_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[3]_i_3_n_0 ;
  wire \axi_rdata[3]_i_4_n_0 ;
  wire \axi_rdata[4]_i_1_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[4]_i_3_n_0 ;
  wire \axi_rdata[4]_i_4_n_0 ;
  wire \axi_rdata[5]_i_1_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[5]_i_3_n_0 ;
  wire \axi_rdata[5]_i_4_n_0 ;
  wire \axi_rdata[6]_i_1_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[6]_i_3_n_0 ;
  wire \axi_rdata[6]_i_4_n_0 ;
  wire \axi_rdata[7]_i_1_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire \axi_rdata[7]_i_3_n_0 ;
  wire \axi_rdata[7]_i_4_n_0 ;
  wire \axi_rdata[8]_i_1_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[8]_i_3_n_0 ;
  wire \axi_rdata[8]_i_4_n_0 ;
  wire \axi_rdata[9]_i_1_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata[9]_i_3_n_0 ;
  wire \axi_rdata_reg[2]_0 ;
  wire axi_rvalid06_out;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire [2:0]btn_level;
  wire dma_en;
  wire dma_err_q;
  wire dma_rst;
  wire do_rd;
  wire enable;
  wire [4:0]ev_count;
  wire ev_empty;
  wire ev_full;
  wire ev_push;
  wire fifo_clr;
  wire fifo_rst;
  wire inflight;
  wire inflight0;
  wire irq;
  wire irq_pending_i_1_n_0;
  wire irq_pending_i_2_n_0;
  wire irq_pending_i_3_n_0;
  wire [7:0]led;
  wire lock_trig;
  wire locked;
  wire m_done;
  wire [27:0]ms_cnt_reg;
  wire [3:2]p_0_in;
  wire [0:0]p_5_in;
  wire p_dma_rst_i_1_n_0;
  wire p_fifo_clr_i_1_n_0;
  wire p_fifo_clr_i_2_n_0;
  wire p_lock_i_1_n_0;
  wire p_pop_i_1_n_0;
  wire r0;
  wire \rd_ptr_reg[3] ;
  wire reg_ctrl;
  wire \reg_ctrl[0]_i_1_n_0 ;
  wire \reg_ctrl[1]_i_1_n_0 ;
  wire \reg_ctrl[2]_i_1_n_0 ;
  wire \reg_ctrl_reg_n_0_[1] ;
  wire [31:18]reg_dma_adr;
  wire \reg_dma_adr[15]_i_1_n_0 ;
  wire \reg_dma_adr[23]_i_1_n_0 ;
  wire \reg_dma_adr[31]_i_1_n_0 ;
  wire \reg_dma_adr[7]_i_1_n_0 ;
  wire [15:0]\reg_dma_adr_reg[17]_0 ;
  wire [29:0]\reg_dma_adr_reg[31]_0 ;
  wire \reg_dma_msk[15]_i_1_n_0 ;
  wire \reg_dma_msk[7]_i_1_n_0 ;
  wire [15:0]\reg_dma_msk_reg[15]_0 ;
  wire \reg_led[7]_i_1_n_0 ;
  wire \reg_led[8]_i_1_n_0 ;
  wire \reg_led[8]_i_2_n_0 ;
  wire \reg_led_reg_n_0_[0] ;
  wire \reg_led_reg_n_0_[1] ;
  wire \reg_led_reg_n_0_[2] ;
  wire \reg_led_reg_n_0_[3] ;
  wire \reg_led_reg_n_0_[4] ;
  wire \reg_led_reg_n_0_[5] ;
  wire \reg_led_reg_n_0_[6] ;
  wire \reg_led_reg_n_0_[7] ;
  wire [15:0]reg_lock_ms;
  wire \reg_lock_ms[15]_i_1_n_0 ;
  wire \reg_lock_ms[7]_i_1_n_0 ;
  wire [3:0]\reg_lock_ms_reg[11]_0 ;
  wire [3:0]\reg_lock_ms_reg[14]_0 ;
  wire [3:0]\reg_lock_ms_reg[7]_0 ;
  wire [31:0]reg_scratch;
  wire \reg_scratch[15]_i_1_n_0 ;
  wire \reg_scratch[23]_i_1_n_0 ;
  wire \reg_scratch[31]_i_1_n_0 ;
  wire \reg_scratch[7]_i_1_n_0 ;
  wire \remaining[0]_i_10_n_0 ;
  wire \remaining[0]_i_3_n_0 ;
  wire \remaining[0]_i_4_n_0 ;
  wire \remaining[0]_i_5_n_0 ;
  wire \remaining[0]_i_6_n_0 ;
  wire \remaining[0]_i_7_n_0 ;
  wire \remaining[0]_i_8_n_0 ;
  wire \remaining[0]_i_9_n_0 ;
  wire \remaining[12]_i_2_n_0 ;
  wire \remaining[12]_i_3_n_0 ;
  wire \remaining[12]_i_4_n_0 ;
  wire \remaining[12]_i_5_n_0 ;
  wire \remaining[12]_i_6_n_0 ;
  wire \remaining[12]_i_7_n_0 ;
  wire \remaining[12]_i_8_n_0 ;
  wire \remaining[4]_i_2_n_0 ;
  wire \remaining[4]_i_3_n_0 ;
  wire \remaining[4]_i_4_n_0 ;
  wire \remaining[4]_i_5_n_0 ;
  wire \remaining[4]_i_6_n_0 ;
  wire \remaining[4]_i_7_n_0 ;
  wire \remaining[4]_i_8_n_0 ;
  wire \remaining[4]_i_9_n_0 ;
  wire \remaining[8]_i_2_n_0 ;
  wire \remaining[8]_i_3_n_0 ;
  wire \remaining[8]_i_4_n_0 ;
  wire \remaining[8]_i_5_n_0 ;
  wire \remaining[8]_i_6_n_0 ;
  wire \remaining[8]_i_7_n_0 ;
  wire \remaining[8]_i_8_n_0 ;
  wire \remaining[8]_i_9_n_0 ;
  wire [15:0]remaining_reg;
  wire \remaining_reg[0]_i_2_n_0 ;
  wire \remaining_reg[0]_i_2_n_1 ;
  wire \remaining_reg[0]_i_2_n_2 ;
  wire \remaining_reg[0]_i_2_n_3 ;
  wire \remaining_reg[12]_i_1_n_1 ;
  wire \remaining_reg[12]_i_1_n_2 ;
  wire \remaining_reg[12]_i_1_n_3 ;
  wire \remaining_reg[4]_i_1_n_0 ;
  wire \remaining_reg[4]_i_1_n_1 ;
  wire \remaining_reg[4]_i_1_n_2 ;
  wire \remaining_reg[4]_i_1_n_3 ;
  wire \remaining_reg[8]_i_1_n_0 ;
  wire \remaining_reg[8]_i_1_n_1 ;
  wire \remaining_reg[8]_i_1_n_2 ;
  wire \remaining_reg[8]_i_1_n_3 ;
  wire s00_axi_aclk;
  wire [3:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [3:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [31:0]s00_axi_wdata;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire s_overflow;
  wire slv_pop;
  wire [15:0]wr_idx_reg;
  wire [15:0]wr_idx_reg__0;
  wire [3:2]\NLW_awaddr_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:3]\NLW_awaddr_reg[31]_i_2_O_UNCONNECTED ;
  wire [0:0]\NLW_awaddr_reg[4]_i_1_O_UNCONNECTED ;
  wire [3:3]\NLW_remaining_reg[12]_i_1_CO_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    \araddr_q_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_q_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_q_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[2]),
        .Q(p_0_in[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \araddr_q_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_arready0),
        .D(s00_axi_araddr[3]),
        .Q(p_0_in[3]),
        .R(SR));
  CARRY4 \awaddr_reg[12]_i_1 
       (.CI(\awaddr_reg[8]_i_1_n_0 ),
        .CO({\awaddr_reg[12]_i_1_n_0 ,\awaddr_reg[12]_i_1_n_1 ,\awaddr_reg[12]_i_1_n_2 ,\awaddr_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\reg_dma_adr_reg[17]_0 [10:7]),
        .O(\reg_dma_adr_reg[31]_0 [10:7]),
        .S(\awaddr_reg[12] ));
  CARRY4 \awaddr_reg[16]_i_1 
       (.CI(\awaddr_reg[12]_i_1_n_0 ),
        .CO({\awaddr_reg[16]_i_1_n_0 ,\awaddr_reg[16]_i_1_n_1 ,\awaddr_reg[16]_i_1_n_2 ,\awaddr_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\reg_dma_adr_reg[17]_0 [14:11]),
        .O(\reg_dma_adr_reg[31]_0 [14:11]),
        .S(\awaddr_reg[16] ));
  CARRY4 \awaddr_reg[20]_i_1 
       (.CI(\awaddr_reg[16]_i_1_n_0 ),
        .CO({\awaddr_reg[20]_i_1_n_0 ,\awaddr_reg[20]_i_1_n_1 ,\awaddr_reg[20]_i_1_n_2 ,\awaddr_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,\reg_dma_adr_reg[17]_0 [15]}),
        .O(\reg_dma_adr_reg[31]_0 [18:15]),
        .S({reg_dma_adr[20:18],\awaddr_reg[20] }));
  CARRY4 \awaddr_reg[24]_i_1 
       (.CI(\awaddr_reg[20]_i_1_n_0 ),
        .CO({\awaddr_reg[24]_i_1_n_0 ,\awaddr_reg[24]_i_1_n_1 ,\awaddr_reg[24]_i_1_n_2 ,\awaddr_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\reg_dma_adr_reg[31]_0 [22:19]),
        .S(reg_dma_adr[24:21]));
  CARRY4 \awaddr_reg[28]_i_1 
       (.CI(\awaddr_reg[24]_i_1_n_0 ),
        .CO({\awaddr_reg[28]_i_1_n_0 ,\awaddr_reg[28]_i_1_n_1 ,\awaddr_reg[28]_i_1_n_2 ,\awaddr_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(\reg_dma_adr_reg[31]_0 [26:23]),
        .S(reg_dma_adr[28:25]));
  CARRY4 \awaddr_reg[31]_i_2 
       (.CI(\awaddr_reg[28]_i_1_n_0 ),
        .CO({\NLW_awaddr_reg[31]_i_2_CO_UNCONNECTED [3:2],\awaddr_reg[31]_i_2_n_2 ,\awaddr_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_awaddr_reg[31]_i_2_O_UNCONNECTED [3],\reg_dma_adr_reg[31]_0 [29:27]}),
        .S({1'b0,reg_dma_adr[31:29]}));
  CARRY4 \awaddr_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\awaddr_reg[4]_i_1_n_0 ,\awaddr_reg[4]_i_1_n_1 ,\awaddr_reg[4]_i_1_n_2 ,\awaddr_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\reg_dma_adr_reg[17]_0 [2:0],1'b0}),
        .O({\reg_dma_adr_reg[31]_0 [2:0],\NLW_awaddr_reg[4]_i_1_O_UNCONNECTED [0]}),
        .S({S,1'b0}));
  CARRY4 \awaddr_reg[8]_i_1 
       (.CI(\awaddr_reg[4]_i_1_n_0 ),
        .CO({\awaddr_reg[8]_i_1_n_0 ,\awaddr_reg[8]_i_1_n_1 ,\awaddr_reg[8]_i_1_n_2 ,\awaddr_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(\reg_dma_adr_reg[17]_0 [6:3]),
        .O(\reg_dma_adr_reg[31]_0 [6:3]),
        .S(\awaddr_reg[8] ));
  LUT3 #(
    .INIT(8'h04)) 
    axi_arready_i_1
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .O(axi_arready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(axi_arready_reg_0),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    axi_awready_i_2
       (.I0(axi_awready_reg_0),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_bvalid),
        .I3(s00_axi_awvalid),
        .O(axi_awready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(axi_awready_reg_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'hF2222222)) 
    axi_bvalid_i_1
       (.I0(s00_axi_bvalid),
        .I1(s00_axi_bready),
        .I2(axi_awready_reg_0),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_awvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000F0F0FF00EEEE)) 
    \axi_rdata[0]_i_1 
       (.I0(\axi_rdata[0]_i_2_n_0 ),
        .I1(\axi_rdata[0]_i_3_n_0 ),
        .I2(\axi_rdata[0]_i_4_n_0 ),
        .I3(\axi_rdata[0]_i_5_n_0 ),
        .I4(p_0_in[2]),
        .I5(p_0_in[3]),
        .O(\axi_rdata[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \axi_rdata[0]_i_2 
       (.I0(btn_level[0]),
        .I1(enable),
        .I2(Q[1]),
        .I3(Q[0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hA000A000A000AC00)) 
    \axi_rdata[0]_i_3 
       (.I0(p_5_in),
        .I1(D[0]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(dma_en),
        .I5(ev_empty),
        .O(\axi_rdata[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[0]_i_4 
       (.I0(\reg_led_reg_n_0_[0] ),
        .I1(ms_cnt_reg[0]),
        .I2(reg_scratch[0]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[0]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hF000CCAA)) 
    \axi_rdata[0]_i_5 
       (.I0(reg_lock_ms[0]),
        .I1(\reg_dma_msk_reg[15]_0 [0]),
        .I2(wr_idx_reg[0]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[10]_i_1 
       (.I0(\axi_rdata[10]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[9]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[10]_i_3_n_0 ),
        .O(\axi_rdata[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[10]_i_2 
       (.I0(reg_scratch[10]),
        .I1(ms_cnt_reg[10]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[10]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [8]),
        .I1(wr_idx_reg[10]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[10]),
        .I5(\reg_dma_msk_reg[15]_0 [10]),
        .O(\axi_rdata[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[11]_i_1 
       (.I0(\axi_rdata[11]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[10]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[11]_i_3_n_0 ),
        .O(\axi_rdata[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[11]_i_2 
       (.I0(reg_scratch[11]),
        .I1(ms_cnt_reg[11]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[11]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [9]),
        .I1(wr_idx_reg[11]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[11]),
        .I5(\reg_dma_msk_reg[15]_0 [11]),
        .O(\axi_rdata[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[12]_i_1 
       (.I0(\axi_rdata[12]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[11]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[12]_i_3_n_0 ),
        .O(\axi_rdata[12]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[12]_i_2 
       (.I0(reg_scratch[12]),
        .I1(ms_cnt_reg[12]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[12]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [10]),
        .I1(wr_idx_reg[12]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[12]),
        .I5(\reg_dma_msk_reg[15]_0 [12]),
        .O(\axi_rdata[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[13]_i_1 
       (.I0(\axi_rdata[13]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[12]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[13]_i_3_n_0 ),
        .O(\axi_rdata[13]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[13]_i_2 
       (.I0(reg_scratch[13]),
        .I1(ms_cnt_reg[13]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[13]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [11]),
        .I1(wr_idx_reg[13]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[13]),
        .I5(\reg_dma_msk_reg[15]_0 [13]),
        .O(\axi_rdata[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[14]_i_1 
       (.I0(\axi_rdata[14]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[13]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[14]_i_3_n_0 ),
        .O(\axi_rdata[14]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[14]_i_2 
       (.I0(reg_scratch[14]),
        .I1(ms_cnt_reg[14]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[14]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [12]),
        .I1(wr_idx_reg[14]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[14]),
        .I5(\reg_dma_msk_reg[15]_0 [14]),
        .O(\axi_rdata[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[15]_i_1 
       (.I0(\axi_rdata[15]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[14]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[15]_i_3_n_0 ),
        .O(\axi_rdata[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[15]_i_2 
       (.I0(reg_scratch[15]),
        .I1(ms_cnt_reg[15]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[15]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [13]),
        .I1(wr_idx_reg[15]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[15]),
        .I5(\reg_dma_msk_reg[15]_0 [15]),
        .O(\axi_rdata[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBAAA)) 
    \axi_rdata[16]_i_1 
       (.I0(\axi_rdata[16]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[15]),
        .I4(\axi_rdata[16]_i_3_n_0 ),
        .I5(\axi_rdata[16]_i_4_n_0 ),
        .O(\axi_rdata[16]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440404004400040)) 
    \axi_rdata[16]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ms_cnt_reg[16]),
        .I5(reg_scratch[16]),
        .O(\axi_rdata[16]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \axi_rdata[16]_i_3 
       (.I0(p_0_in[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(wr_idx_reg__0[0]),
        .O(\axi_rdata[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0A000C00)) 
    \axi_rdata[16]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [14]),
        .I1(ev_count[0]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[16]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBAAA)) 
    \axi_rdata[17]_i_1 
       (.I0(\axi_rdata[17]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[16]),
        .I4(\axi_rdata[17]_i_3_n_0 ),
        .I5(\axi_rdata[17]_i_4_n_0 ),
        .O(\axi_rdata[17]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440404004400040)) 
    \axi_rdata[17]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ms_cnt_reg[17]),
        .I5(reg_scratch[17]),
        .O(\axi_rdata[17]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \axi_rdata[17]_i_3 
       (.I0(p_0_in[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(wr_idx_reg__0[1]),
        .O(\axi_rdata[17]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h0A000C00)) 
    \axi_rdata[17]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [15]),
        .I1(ev_count[1]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[17]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF0EFF0EFF0E)) 
    \axi_rdata[18]_i_1 
       (.I0(\axi_rdata[18]_i_2_n_0 ),
        .I1(\axi_rdata[18]_i_3_n_0 ),
        .I2(p_0_in[3]),
        .I3(\axi_rdata[18]_i_4_n_0 ),
        .I4(reg_scratch[18]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0A000C00)) 
    \axi_rdata[18]_i_2 
       (.I0(reg_dma_adr[18]),
        .I1(ev_count[2]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \axi_rdata[18]_i_3 
       (.I0(wr_idx_reg__0[2]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(p_0_in[2]),
        .I4(D[17]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[18]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \axi_rdata[18]_i_4 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(ms_cnt_reg[18]),
        .O(\axi_rdata[18]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBAAA)) 
    \axi_rdata[19]_i_1 
       (.I0(\axi_rdata[19]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[18]),
        .I4(\axi_rdata[19]_i_4_n_0 ),
        .I5(\axi_rdata[19]_i_5_n_0 ),
        .O(\axi_rdata[19]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440404004400040)) 
    \axi_rdata[19]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ms_cnt_reg[19]),
        .I5(reg_scratch[19]),
        .O(\axi_rdata[19]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h00000010)) 
    \axi_rdata[19]_i_3 
       (.I0(ev_empty),
        .I1(dma_en),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[19]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \axi_rdata[19]_i_4 
       (.I0(p_0_in[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(wr_idx_reg__0[3]),
        .O(\axi_rdata[19]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h0A000C00)) 
    \axi_rdata[19]_i_5 
       (.I0(reg_dma_adr[19]),
        .I1(ev_count[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[19]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(\axi_rdata[1]_i_3_n_0 ),
        .I2(\axi_rdata[1]_i_4_n_0 ),
        .I3(p_0_in[2]),
        .I4(p_0_in[3]),
        .O(\axi_rdata[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF321032103210)) 
    \axi_rdata[1]_i_2 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(\reg_ctrl_reg_n_0_[1] ),
        .I3(btn_level[1]),
        .I4(D[1]),
        .I5(\axi_rdata[1]_i_5_n_0 ),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[1]_i_3 
       (.I0(\reg_led_reg_n_0_[1] ),
        .I1(ms_cnt_reg[1]),
        .I2(reg_scratch[1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hF000CCAA)) 
    \axi_rdata[1]_i_4 
       (.I0(reg_lock_ms[1]),
        .I1(\reg_dma_msk_reg[15]_0 [1]),
        .I2(wr_idx_reg[1]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \axi_rdata[1]_i_5 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(dma_en),
        .I3(ev_empty),
        .O(\axi_rdata[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF0EFF0EFF0E)) 
    \axi_rdata[20]_i_1 
       (.I0(\axi_rdata[20]_i_2_n_0 ),
        .I1(\axi_rdata[20]_i_3_n_0 ),
        .I2(p_0_in[3]),
        .I3(\axi_rdata[20]_i_4_n_0 ),
        .I4(reg_scratch[20]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0A000C00)) 
    \axi_rdata[20]_i_2 
       (.I0(reg_dma_adr[20]),
        .I1(ev_count[4]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(p_0_in[2]),
        .O(\axi_rdata[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF800080008000)) 
    \axi_rdata[20]_i_3 
       (.I0(wr_idx_reg__0[4]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(p_0_in[2]),
        .I4(D[19]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[20]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h00200000)) 
    \axi_rdata[20]_i_4 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(ms_cnt_reg[20]),
        .O(\axi_rdata[20]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF222F222F222)) 
    \axi_rdata[21]_i_1 
       (.I0(\axi_rdata[21]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[26]_i_3_n_0 ),
        .I3(ms_cnt_reg[21]),
        .I4(reg_scratch[21]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[21]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[21]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[20]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[21]),
        .I4(wr_idx_reg__0[5]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF222F222F222)) 
    \axi_rdata[22]_i_1 
       (.I0(\axi_rdata[22]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[26]_i_3_n_0 ),
        .I3(ms_cnt_reg[22]),
        .I4(reg_scratch[22]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[22]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[22]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[21]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[22]),
        .I4(wr_idx_reg__0[6]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF222F222F222)) 
    \axi_rdata[23]_i_1 
       (.I0(\axi_rdata[23]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[26]_i_3_n_0 ),
        .I3(ms_cnt_reg[23]),
        .I4(reg_scratch[23]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[23]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[22]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[23]),
        .I4(wr_idx_reg__0[7]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF222F222F222)) 
    \axi_rdata[24]_i_1 
       (.I0(\axi_rdata[24]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[26]_i_3_n_0 ),
        .I3(ms_cnt_reg[24]),
        .I4(reg_scratch[24]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[24]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[24]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[23]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[24]),
        .I4(wr_idx_reg__0[8]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hBBBABABABABABABA)) 
    \axi_rdata[25]_i_1 
       (.I0(\axi_rdata[25]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[25]_i_3_n_0 ),
        .I3(wr_idx_reg__0[9]),
        .I4(\axi_rdata[31]_i_4_n_0 ),
        .I5(p_0_in[2]),
        .O(\axi_rdata[25]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440404004400040)) 
    \axi_rdata[25]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ms_cnt_reg[25]),
        .I5(reg_scratch[25]),
        .O(\axi_rdata[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF200020002000)) 
    \axi_rdata[25]_i_3 
       (.I0(reg_dma_adr[25]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[24]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF222F222F222)) 
    \axi_rdata[26]_i_1 
       (.I0(\axi_rdata[26]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[26]_i_3_n_0 ),
        .I3(ms_cnt_reg[26]),
        .I4(reg_scratch[26]),
        .I5(\axi_rdata[26]_i_4_n_0 ),
        .O(\axi_rdata[26]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[26]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[25]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[26]),
        .I4(wr_idx_reg__0[10]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[26]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \axi_rdata[26]_i_3 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .O(\axi_rdata[26]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \axi_rdata[26]_i_4 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .O(\axi_rdata[26]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBABABABABABABA)) 
    \axi_rdata[27]_i_1 
       (.I0(\axi_rdata[27]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[27]_i_3_n_0 ),
        .I3(wr_idx_reg__0[11]),
        .I4(\axi_rdata[31]_i_4_n_0 ),
        .I5(p_0_in[2]),
        .O(\axi_rdata[27]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h4440404004400040)) 
    \axi_rdata[27]_i_2 
       (.I0(p_0_in[2]),
        .I1(p_0_in[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(ms_cnt_reg[27]),
        .I5(reg_scratch[27]),
        .O(\axi_rdata[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF200020002000)) 
    \axi_rdata[27]_i_3 
       (.I0(reg_dma_adr[27]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[26]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0A3A0A0A0A0A)) 
    \axi_rdata[28]_i_1 
       (.I0(\axi_rdata[28]_i_2_n_0 ),
        .I1(Q[0]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(reg_scratch[28]),
        .I5(Q[1]),
        .O(\axi_rdata[28]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[28]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[27]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[28]),
        .I4(wr_idx_reg__0[12]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h33303030B8B83030)) 
    \axi_rdata[29]_i_1 
       (.I0(reg_scratch[29]),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[29]_i_2_n_0 ),
        .I3(wr_idx_reg__0[13]),
        .I4(\axi_rdata[31]_i_4_n_0 ),
        .I5(p_0_in[2]),
        .O(\axi_rdata[29]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF200020002000)) 
    \axi_rdata[29]_i_2 
       (.I0(reg_dma_adr[29]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[28]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[29]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00CCF0AA)) 
    \axi_rdata[2]_i_1 
       (.I0(\axi_rdata_reg[2]_0 ),
        .I1(\axi_rdata[2]_i_3_n_0 ),
        .I2(\axi_rdata[2]_i_4_n_0 ),
        .I3(p_0_in[2]),
        .I4(p_0_in[3]),
        .O(\axi_rdata[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[2]_i_3 
       (.I0(\reg_led_reg_n_0_[2] ),
        .I1(ms_cnt_reg[2]),
        .I2(reg_scratch[2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[2]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [0]),
        .I1(wr_idx_reg[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[2]),
        .I5(\reg_dma_msk_reg[15]_0 [2]),
        .O(\axi_rdata[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0A3A0A0A0A0A)) 
    \axi_rdata[30]_i_1 
       (.I0(\axi_rdata[30]_i_2_n_0 ),
        .I1(Q[0]),
        .I2(p_0_in[3]),
        .I3(p_0_in[2]),
        .I4(reg_scratch[30]),
        .I5(Q[1]),
        .O(\axi_rdata[30]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFF888F888F888)) 
    \axi_rdata[30]_i_2 
       (.I0(\axi_rdata[19]_i_3_n_0 ),
        .I1(D[29]),
        .I2(\axi_rdata[30]_i_3_n_0 ),
        .I3(reg_dma_adr[30]),
        .I4(wr_idx_reg__0[14]),
        .I5(\axi_rdata[30]_i_4_n_0 ),
        .O(\axi_rdata[30]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \axi_rdata[30]_i_3 
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(p_0_in[2]),
        .O(\axi_rdata[30]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \axi_rdata[30]_i_4 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(p_0_in[2]),
        .O(\axi_rdata[30]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \axi_rdata[31]_i_1 
       (.I0(axi_rvalid_reg_0),
        .I1(s00_axi_arvalid),
        .I2(axi_arready_reg_0),
        .O(axi_rvalid06_out));
  LUT6 #(
    .INIT(64'h33303030B8B83030)) 
    \axi_rdata[31]_i_2 
       (.I0(reg_scratch[31]),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[31]_i_3_n_0 ),
        .I3(wr_idx_reg__0[15]),
        .I4(\axi_rdata[31]_i_4_n_0 ),
        .I5(p_0_in[2]),
        .O(\axi_rdata[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF200020002000)) 
    \axi_rdata[31]_i_3 
       (.I0(reg_dma_adr[31]),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[30]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[31]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \axi_rdata[31]_i_4 
       (.I0(Q[1]),
        .I1(Q[0]),
        .O(\axi_rdata[31]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[3]_i_1 
       (.I0(\axi_rdata[3]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[3]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[3]_i_4_n_0 ),
        .O(\axi_rdata[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[3]_i_2 
       (.I0(\reg_led_reg_n_0_[3] ),
        .I1(ms_cnt_reg[3]),
        .I2(reg_scratch[3]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF002000200020)) 
    \axi_rdata[3]_i_3 
       (.I0(locked),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[2]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[3]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [1]),
        .I1(wr_idx_reg[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[3]),
        .I5(\reg_dma_msk_reg[15]_0 [3]),
        .O(\axi_rdata[3]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[4]_i_1 
       (.I0(\axi_rdata[4]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[4]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[4]_i_4_n_0 ),
        .O(\axi_rdata[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[4]_i_2 
       (.I0(\reg_led_reg_n_0_[4] ),
        .I1(ms_cnt_reg[4]),
        .I2(reg_scratch[4]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000CC0200)) 
    \axi_rdata[4]_i_3 
       (.I0(D[3]),
        .I1(ev_empty),
        .I2(dma_en),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(p_0_in[2]),
        .O(\axi_rdata[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[4]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [2]),
        .I1(wr_idx_reg[4]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[4]),
        .I5(\reg_dma_msk_reg[15]_0 [4]),
        .O(\axi_rdata[4]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[5]_i_1 
       (.I0(\axi_rdata[5]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[5]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[5]_i_4_n_0 ),
        .O(\axi_rdata[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[5]_i_2 
       (.I0(\reg_led_reg_n_0_[5] ),
        .I1(ms_cnt_reg[5]),
        .I2(reg_scratch[5]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF002000200020)) 
    \axi_rdata[5]_i_3 
       (.I0(ev_full),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[4]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[5]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [3]),
        .I1(wr_idx_reg[5]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[5]),
        .I5(\reg_dma_msk_reg[15]_0 [5]),
        .O(\axi_rdata[5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[6]_i_1 
       (.I0(\axi_rdata[6]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[6]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[6]_i_4_n_0 ),
        .O(\axi_rdata[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[6]_i_2 
       (.I0(\reg_led_reg_n_0_[6] ),
        .I1(ms_cnt_reg[6]),
        .I2(reg_scratch[6]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF002000200020)) 
    \axi_rdata[6]_i_3 
       (.I0(s_overflow),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[5]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[6]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [4]),
        .I1(wr_idx_reg[6]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[6]),
        .I5(\reg_dma_msk_reg[15]_0 [6]),
        .O(\axi_rdata[6]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[7]_i_1 
       (.I0(\axi_rdata[7]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[7]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[7]_i_4_n_0 ),
        .O(\axi_rdata[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hF0CC00AA)) 
    \axi_rdata[7]_i_2 
       (.I0(\reg_led_reg_n_0_[7] ),
        .I1(ms_cnt_reg[7]),
        .I2(reg_scratch[7]),
        .I3(Q[1]),
        .I4(Q[0]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF002000200020)) 
    \axi_rdata[7]_i_3 
       (.I0(inflight),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[6]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[7]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [5]),
        .I1(wr_idx_reg[7]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[7]),
        .I5(\reg_dma_msk_reg[15]_0 [7]),
        .O(\axi_rdata[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h33B830B8)) 
    \axi_rdata[8]_i_1 
       (.I0(\axi_rdata[8]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[8]_i_3_n_0 ),
        .I3(p_0_in[2]),
        .I4(\axi_rdata[8]_i_4_n_0 ),
        .O(\axi_rdata[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'hCAFFCAF0)) 
    \axi_rdata[8]_i_2 
       (.I0(ms_cnt_reg[8]),
        .I1(reg_scratch[8]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(r0),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFF002000200020)) 
    \axi_rdata[8]_i_3 
       (.I0(dma_err_q),
        .I1(Q[1]),
        .I2(Q[0]),
        .I3(p_0_in[2]),
        .I4(D[7]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(\axi_rdata[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[8]_i_4 
       (.I0(\reg_dma_adr_reg[17]_0 [6]),
        .I1(wr_idx_reg[8]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[8]),
        .I5(\reg_dma_msk_reg[15]_0 [8]),
        .O(\axi_rdata[8]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBAAABAAABAAA)) 
    \axi_rdata[9]_i_1 
       (.I0(\axi_rdata[9]_i_2_n_0 ),
        .I1(p_0_in[3]),
        .I2(\axi_rdata[19]_i_3_n_0 ),
        .I3(D[8]),
        .I4(p_0_in[2]),
        .I5(\axi_rdata[9]_i_3_n_0 ),
        .O(\axi_rdata[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0A000C0000000000)) 
    \axi_rdata[9]_i_2 
       (.I0(reg_scratch[9]),
        .I1(ms_cnt_reg[9]),
        .I2(p_0_in[2]),
        .I3(p_0_in[3]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCFAFCFA0C0AFC0A0)) 
    \axi_rdata[9]_i_3 
       (.I0(\reg_dma_adr_reg[17]_0 [7]),
        .I1(wr_idx_reg[9]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(reg_lock_ms[9]),
        .I5(\reg_dma_msk_reg[15]_0 [9]),
        .O(\axi_rdata[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[0]_i_1_n_0 ),
        .Q(s00_axi_rdata[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[10]_i_1_n_0 ),
        .Q(s00_axi_rdata[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[11]_i_1_n_0 ),
        .Q(s00_axi_rdata[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[12]_i_1_n_0 ),
        .Q(s00_axi_rdata[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[13]_i_1_n_0 ),
        .Q(s00_axi_rdata[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[14]_i_1_n_0 ),
        .Q(s00_axi_rdata[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[15]_i_1_n_0 ),
        .Q(s00_axi_rdata[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[16]_i_1_n_0 ),
        .Q(s00_axi_rdata[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[17]_i_1_n_0 ),
        .Q(s00_axi_rdata[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[18]_i_1_n_0 ),
        .Q(s00_axi_rdata[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[19]_i_1_n_0 ),
        .Q(s00_axi_rdata[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[1]_i_1_n_0 ),
        .Q(s00_axi_rdata[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[20]_i_1_n_0 ),
        .Q(s00_axi_rdata[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[21]_i_1_n_0 ),
        .Q(s00_axi_rdata[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[22]_i_1_n_0 ),
        .Q(s00_axi_rdata[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[23]_i_1_n_0 ),
        .Q(s00_axi_rdata[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[24]_i_1_n_0 ),
        .Q(s00_axi_rdata[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[25]_i_1_n_0 ),
        .Q(s00_axi_rdata[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[26]_i_1_n_0 ),
        .Q(s00_axi_rdata[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[27]_i_1_n_0 ),
        .Q(s00_axi_rdata[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[28]_i_1_n_0 ),
        .Q(s00_axi_rdata[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[29]_i_1_n_0 ),
        .Q(s00_axi_rdata[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[2]_i_1_n_0 ),
        .Q(s00_axi_rdata[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[30]_i_1_n_0 ),
        .Q(s00_axi_rdata[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[31]_i_2_n_0 ),
        .Q(s00_axi_rdata[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[3]_i_1_n_0 ),
        .Q(s00_axi_rdata[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[4]_i_1_n_0 ),
        .Q(s00_axi_rdata[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[5]_i_1_n_0 ),
        .Q(s00_axi_rdata[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[6]_i_1_n_0 ),
        .Q(s00_axi_rdata[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[7]_i_1_n_0 ),
        .Q(s00_axi_rdata[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[8]_i_1_n_0 ),
        .Q(s00_axi_rdata[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(axi_rvalid06_out),
        .D(\axi_rdata[9]_i_1_n_0 ),
        .Q(s00_axi_rdata[9]),
        .R(SR));
  LUT4 #(
    .INIT(16'h55C0)) 
    axi_rvalid_i_1
       (.I0(s00_axi_rready),
        .I1(axi_arready_reg_0),
        .I2(s00_axi_arvalid),
        .I3(axi_rvalid_reg_0),
        .O(axi_rvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(SR));
  LUT2 #(
    .INIT(4'h8)) 
    irq_INST_0
       (.I0(p_5_in),
        .I1(\reg_ctrl_reg_n_0_[1] ),
        .O(irq));
  LUT5 #(
    .INIT(32'hDDFDCCFC)) 
    irq_pending_i_1
       (.I0(irq_pending_i_2_n_0),
        .I1(m_done),
        .I2(ev_push),
        .I3(dma_en),
        .I4(p_5_in),
        .O(irq_pending_i_1_n_0));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    irq_pending_i_2
       (.I0(s00_axi_wdata[0]),
        .I1(s00_axi_awaddr[0]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_awaddr[2]),
        .I4(s00_axi_wstrb[0]),
        .I5(irq_pending_i_3_n_0),
        .O(irq_pending_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    irq_pending_i_3
       (.I0(axi_awready_reg_0),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(s00_axi_awaddr[3]),
        .O(irq_pending_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    irq_pending_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(irq_pending_i_1_n_0),
        .Q(p_5_in),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \led[0]_INST_0 
       (.I0(\reg_led_reg_n_0_[0] ),
        .I1(r0),
        .I2(btn_level[0]),
        .O(led[0]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \led[1]_INST_0 
       (.I0(\reg_led_reg_n_0_[1] ),
        .I1(r0),
        .I2(btn_level[1]),
        .O(led[1]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \led[2]_INST_0 
       (.I0(\reg_led_reg_n_0_[2] ),
        .I1(r0),
        .I2(btn_level[2]),
        .O(led[2]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \led[3]_INST_0 
       (.I0(r0),
        .I1(\reg_led_reg_n_0_[3] ),
        .O(led[3]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \led[4]_INST_0 
       (.I0(r0),
        .I1(\reg_led_reg_n_0_[4] ),
        .O(led[4]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \led[5]_INST_0 
       (.I0(r0),
        .I1(\reg_led_reg_n_0_[5] ),
        .O(led[5]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \led[6]_INST_0 
       (.I0(\reg_led_reg_n_0_[6] ),
        .I1(r0),
        .I2(enable),
        .O(led[6]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \led[7]_INST_0 
       (.I0(\reg_led_reg_n_0_[7] ),
        .I1(r0),
        .I2(locked),
        .O(led[7]));
  LUT5 #(
    .INIT(32'h80000000)) 
    p_dma_rst_i_1
       (.I0(p_fifo_clr_i_2_n_0),
        .I1(s00_axi_wdata[10]),
        .I2(s00_axi_wstrb[1]),
        .I3(s00_axi_aresetn),
        .I4(axi_bvalid07_out),
        .O(p_dma_rst_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    p_dma_rst_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_dma_rst_i_1_n_0),
        .Q(dma_rst),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h80000000)) 
    p_fifo_clr_i_1
       (.I0(p_fifo_clr_i_2_n_0),
        .I1(s00_axi_wdata[8]),
        .I2(s00_axi_wstrb[1]),
        .I3(s00_axi_aresetn),
        .I4(axi_bvalid07_out),
        .O(p_fifo_clr_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    p_fifo_clr_i_2
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awaddr[0]),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[2]),
        .O(p_fifo_clr_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    p_fifo_clr_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_fifo_clr_i_1_n_0),
        .Q(fifo_clr),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h80000000)) 
    p_lock_i_1
       (.I0(p_fifo_clr_i_2_n_0),
        .I1(s00_axi_wdata[9]),
        .I2(s00_axi_wstrb[1]),
        .I3(s00_axi_aresetn),
        .I4(axi_bvalid07_out),
        .O(p_lock_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    p_lock_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_lock_i_1_n_0),
        .Q(lock_trig),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    p_pop_i_1
       (.I0(s00_axi_aresetn),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(axi_arready_reg_0),
        .I4(p_0_in[3]),
        .I5(\axi_rdata[19]_i_3_n_0 ),
        .O(p_pop_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    p_pop_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(p_pop_i_1_n_0),
        .Q(slv_pop),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h22223222)) 
    \rd_ptr[2]_i_1 
       (.I0(slv_pop),
        .I1(ev_empty),
        .I2(\rd_ptr_reg[3] ),
        .I3(dma_en),
        .I4(inflight),
        .O(do_rd));
  LUT3 #(
    .INIT(8'hB8)) 
    \reg_ctrl[0]_i_1 
       (.I0(s00_axi_wdata[0]),
        .I1(reg_ctrl),
        .I2(enable),
        .O(\reg_ctrl[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \reg_ctrl[1]_i_1 
       (.I0(s00_axi_wdata[1]),
        .I1(reg_ctrl),
        .I2(\reg_ctrl_reg_n_0_[1] ),
        .O(\reg_ctrl[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \reg_ctrl[2]_i_1 
       (.I0(s00_axi_wdata[2]),
        .I1(reg_ctrl),
        .I2(dma_en),
        .O(\reg_ctrl[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000008)) 
    \reg_ctrl[2]_i_2 
       (.I0(s00_axi_wstrb[0]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .I4(s00_axi_awaddr[0]),
        .I5(s00_axi_awaddr[1]),
        .O(reg_ctrl));
  FDRE #(
    .INIT(1'b0)) 
    \reg_ctrl_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\reg_ctrl[0]_i_1_n_0 ),
        .Q(enable),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_ctrl_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\reg_ctrl[1]_i_1_n_0 ),
        .Q(\reg_ctrl_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_ctrl_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\reg_ctrl[2]_i_1_n_0 ),
        .Q(dma_en),
        .R(SR));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \reg_dma_adr[15]_i_1 
       (.I0(s00_axi_wstrb[1]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[1]),
        .I4(s00_axi_awaddr[2]),
        .I5(s00_axi_awaddr[0]),
        .O(\reg_dma_adr[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \reg_dma_adr[23]_i_1 
       (.I0(s00_axi_wstrb[2]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[1]),
        .I4(s00_axi_awaddr[2]),
        .I5(s00_axi_awaddr[0]),
        .O(\reg_dma_adr[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \reg_dma_adr[31]_i_1 
       (.I0(s00_axi_wstrb[3]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[1]),
        .I4(s00_axi_awaddr[2]),
        .I5(s00_axi_awaddr[0]),
        .O(\reg_dma_adr[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \reg_dma_adr[7]_i_1 
       (.I0(s00_axi_wstrb[0]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[1]),
        .I4(s00_axi_awaddr[2]),
        .I5(s00_axi_awaddr[0]),
        .O(\reg_dma_adr[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\reg_dma_adr_reg[17]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\reg_dma_adr_reg[17]_0 [9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\reg_dma_adr_reg[17]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\reg_dma_adr_reg[17]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(\reg_dma_adr_reg[17]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(\reg_dma_adr_reg[17]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(\reg_dma_adr_reg[17]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(\reg_dma_adr_reg[17]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(reg_dma_adr[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(reg_dma_adr[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(reg_dma_adr[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(reg_dma_adr[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(reg_dma_adr[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(reg_dma_adr[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(reg_dma_adr[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(reg_dma_adr[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(reg_dma_adr[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(reg_dma_adr[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(reg_dma_adr[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(reg_dma_adr[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\reg_dma_adr_reg[17]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(reg_dma_adr[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(reg_dma_adr[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\reg_dma_adr_reg[17]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\reg_dma_adr_reg[17]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\reg_dma_adr_reg[17]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\reg_dma_adr_reg[17]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\reg_dma_adr_reg[17]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\reg_dma_adr_reg[17]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_adr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_adr[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\reg_dma_adr_reg[17]_0 [7]),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000200000000000)) 
    \reg_dma_msk[15]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_awaddr[0]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_wstrb[1]),
        .I4(s00_axi_awaddr[3]),
        .I5(axi_bvalid07_out),
        .O(\reg_dma_msk[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \reg_dma_msk[15]_i_2 
       (.I0(s00_axi_awvalid),
        .I1(s00_axi_wvalid),
        .I2(axi_awready_reg_0),
        .O(axi_bvalid07_out));
  LUT6 #(
    .INIT(64'h0000000008000000)) 
    \reg_dma_msk[7]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[0]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_awaddr[3]),
        .O(\reg_dma_msk[7]_i_1_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\reg_dma_msk_reg[15]_0 [0]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\reg_dma_msk_reg[15]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\reg_dma_msk_reg[15]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\reg_dma_msk_reg[15]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\reg_dma_msk_reg[15]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(\reg_dma_msk_reg[15]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(\reg_dma_msk_reg[15]_0 [15]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\reg_dma_msk_reg[15]_0 [1]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\reg_dma_msk_reg[15]_0 [2]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\reg_dma_msk_reg[15]_0 [3]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\reg_dma_msk_reg[15]_0 [4]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\reg_dma_msk_reg[15]_0 [5]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\reg_dma_msk_reg[15]_0 [6]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_dma_msk_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\reg_dma_msk_reg[15]_0 [7]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\reg_dma_msk_reg[15]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_dma_msk_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\reg_dma_msk[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\reg_dma_msk_reg[15]_0 [9]),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \reg_led[7]_i_1 
       (.I0(s00_axi_wstrb[0]),
        .I1(axi_bvalid07_out),
        .I2(s00_axi_awaddr[3]),
        .I3(s00_axi_awaddr[2]),
        .I4(s00_axi_awaddr[0]),
        .I5(s00_axi_awaddr[1]),
        .O(\reg_led[7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFFF8000)) 
    \reg_led[8]_i_1 
       (.I0(s00_axi_wdata[8]),
        .I1(s00_axi_wstrb[1]),
        .I2(axi_bvalid07_out),
        .I3(\reg_led[8]_i_2_n_0 ),
        .I4(r0),
        .O(\reg_led[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \reg_led[8]_i_2 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awaddr[0]),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .O(\reg_led[8]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\reg_led_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\reg_led_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\reg_led_reg_n_0_[2] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\reg_led_reg_n_0_[3] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\reg_led_reg_n_0_[4] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\reg_led_reg_n_0_[5] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\reg_led_reg_n_0_[6] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\reg_led[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\reg_led_reg_n_0_[7] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_led_reg[8] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\reg_led[8]_i_1_n_0 ),
        .Q(r0),
        .R(SR));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \reg_lock_ms[15]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_awaddr[0]),
        .I2(s00_axi_wstrb[1]),
        .I3(s00_axi_awaddr[1]),
        .I4(s00_axi_awaddr[3]),
        .I5(axi_bvalid07_out),
        .O(\reg_lock_ms[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000004000000)) 
    \reg_lock_ms[7]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[0]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_awaddr[3]),
        .O(\reg_lock_ms[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(reg_lock_ms[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(reg_lock_ms[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(reg_lock_ms[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(reg_lock_ms[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(reg_lock_ms[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(reg_lock_ms[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(reg_lock_ms[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(reg_lock_ms[1]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(reg_lock_ms[2]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(reg_lock_ms[3]),
        .R(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(reg_lock_ms[4]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(reg_lock_ms[5]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(reg_lock_ms[6]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(reg_lock_ms[7]),
        .S(SR));
  FDSE #(
    .INIT(1'b1)) 
    \reg_lock_ms_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(reg_lock_ms[8]),
        .S(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_lock_ms_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\reg_lock_ms[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(reg_lock_ms[9]),
        .R(SR));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \reg_scratch[15]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awaddr[1]),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_wstrb[1]),
        .O(\reg_scratch[15]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \reg_scratch[23]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awaddr[1]),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_wstrb[2]),
        .O(\reg_scratch[23]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \reg_scratch[31]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awaddr[1]),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_wstrb[3]),
        .O(\reg_scratch[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0800000000000000)) 
    \reg_scratch[7]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awaddr[1]),
        .I2(s00_axi_awaddr[2]),
        .I3(s00_axi_awaddr[3]),
        .I4(axi_bvalid07_out),
        .I5(s00_axi_wstrb[0]),
        .O(\reg_scratch[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(reg_scratch[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(reg_scratch[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(reg_scratch[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(reg_scratch[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(reg_scratch[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(reg_scratch[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(reg_scratch[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(reg_scratch[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(reg_scratch[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(reg_scratch[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(reg_scratch[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(reg_scratch[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(reg_scratch[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(reg_scratch[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(reg_scratch[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(reg_scratch[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(reg_scratch[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(reg_scratch[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(reg_scratch[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(reg_scratch[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(reg_scratch[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(reg_scratch[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(reg_scratch[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(reg_scratch[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(reg_scratch[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(reg_scratch[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(reg_scratch[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(reg_scratch[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(reg_scratch[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(reg_scratch[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(reg_scratch[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \reg_scratch_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\reg_scratch[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(reg_scratch[9]),
        .R(SR));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[0]_i_10 
       (.I0(remaining_reg[0]),
        .I1(reg_lock_ms[0]),
        .I2(lock_trig),
        .O(\remaining[0]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[0]_i_3 
       (.I0(reg_lock_ms[3]),
        .I1(lock_trig),
        .I2(remaining_reg[3]),
        .O(\remaining[0]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[0]_i_4 
       (.I0(reg_lock_ms[2]),
        .I1(lock_trig),
        .I2(remaining_reg[2]),
        .O(\remaining[0]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[0]_i_5 
       (.I0(reg_lock_ms[1]),
        .I1(lock_trig),
        .I2(remaining_reg[1]),
        .O(\remaining[0]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[0]_i_6 
       (.I0(reg_lock_ms[0]),
        .I1(lock_trig),
        .I2(remaining_reg[0]),
        .O(\remaining[0]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[0]_i_7 
       (.I0(remaining_reg[3]),
        .I1(reg_lock_ms[3]),
        .I2(lock_trig),
        .O(\remaining[0]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[0]_i_8 
       (.I0(remaining_reg[2]),
        .I1(reg_lock_ms[2]),
        .I2(lock_trig),
        .O(\remaining[0]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[0]_i_9 
       (.I0(remaining_reg[1]),
        .I1(reg_lock_ms[1]),
        .I2(lock_trig),
        .O(\remaining[0]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[12]_i_2 
       (.I0(reg_lock_ms[14]),
        .I1(lock_trig),
        .I2(remaining_reg[14]),
        .O(\remaining[12]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[12]_i_3 
       (.I0(reg_lock_ms[13]),
        .I1(lock_trig),
        .I2(remaining_reg[13]),
        .O(\remaining[12]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[12]_i_4 
       (.I0(reg_lock_ms[12]),
        .I1(lock_trig),
        .I2(remaining_reg[12]),
        .O(\remaining[12]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[12]_i_5 
       (.I0(remaining_reg[15]),
        .I1(reg_lock_ms[15]),
        .I2(lock_trig),
        .O(\remaining[12]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[12]_i_6 
       (.I0(remaining_reg[14]),
        .I1(reg_lock_ms[14]),
        .I2(lock_trig),
        .O(\remaining[12]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[12]_i_7 
       (.I0(remaining_reg[13]),
        .I1(reg_lock_ms[13]),
        .I2(lock_trig),
        .O(\remaining[12]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[12]_i_8 
       (.I0(remaining_reg[12]),
        .I1(reg_lock_ms[12]),
        .I2(lock_trig),
        .O(\remaining[12]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[4]_i_2 
       (.I0(reg_lock_ms[7]),
        .I1(lock_trig),
        .I2(remaining_reg[7]),
        .O(\remaining[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[4]_i_3 
       (.I0(reg_lock_ms[6]),
        .I1(lock_trig),
        .I2(remaining_reg[6]),
        .O(\remaining[4]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[4]_i_4 
       (.I0(reg_lock_ms[5]),
        .I1(lock_trig),
        .I2(remaining_reg[5]),
        .O(\remaining[4]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[4]_i_5 
       (.I0(reg_lock_ms[4]),
        .I1(lock_trig),
        .I2(remaining_reg[4]),
        .O(\remaining[4]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[4]_i_6 
       (.I0(remaining_reg[7]),
        .I1(reg_lock_ms[7]),
        .I2(lock_trig),
        .O(\remaining[4]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[4]_i_7 
       (.I0(remaining_reg[6]),
        .I1(reg_lock_ms[6]),
        .I2(lock_trig),
        .O(\remaining[4]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[4]_i_8 
       (.I0(remaining_reg[5]),
        .I1(reg_lock_ms[5]),
        .I2(lock_trig),
        .O(\remaining[4]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[4]_i_9 
       (.I0(remaining_reg[4]),
        .I1(reg_lock_ms[4]),
        .I2(lock_trig),
        .O(\remaining[4]_i_9_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[8]_i_2 
       (.I0(reg_lock_ms[11]),
        .I1(lock_trig),
        .I2(remaining_reg[11]),
        .O(\remaining[8]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[8]_i_3 
       (.I0(reg_lock_ms[10]),
        .I1(lock_trig),
        .I2(remaining_reg[10]),
        .O(\remaining[8]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[8]_i_4 
       (.I0(reg_lock_ms[9]),
        .I1(lock_trig),
        .I2(remaining_reg[9]),
        .O(\remaining[8]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'hB8)) 
    \remaining[8]_i_5 
       (.I0(reg_lock_ms[8]),
        .I1(lock_trig),
        .I2(remaining_reg[8]),
        .O(\remaining[8]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[8]_i_6 
       (.I0(remaining_reg[11]),
        .I1(reg_lock_ms[11]),
        .I2(lock_trig),
        .O(\remaining[8]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[8]_i_7 
       (.I0(remaining_reg[10]),
        .I1(reg_lock_ms[10]),
        .I2(lock_trig),
        .O(\remaining[8]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[8]_i_8 
       (.I0(remaining_reg[9]),
        .I1(reg_lock_ms[9]),
        .I2(lock_trig),
        .O(\remaining[8]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'hC5)) 
    \remaining[8]_i_9 
       (.I0(remaining_reg[8]),
        .I1(reg_lock_ms[8]),
        .I2(lock_trig),
        .O(\remaining[8]_i_9_n_0 ));
  CARRY4 \remaining_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\remaining_reg[0]_i_2_n_0 ,\remaining_reg[0]_i_2_n_1 ,\remaining_reg[0]_i_2_n_2 ,\remaining_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({\remaining[0]_i_3_n_0 ,\remaining[0]_i_4_n_0 ,\remaining[0]_i_5_n_0 ,\remaining[0]_i_6_n_0 }),
        .O(O),
        .S({\remaining[0]_i_7_n_0 ,\remaining[0]_i_8_n_0 ,\remaining[0]_i_9_n_0 ,\remaining[0]_i_10_n_0 }));
  CARRY4 \remaining_reg[12]_i_1 
       (.CI(\remaining_reg[8]_i_1_n_0 ),
        .CO({\NLW_remaining_reg[12]_i_1_CO_UNCONNECTED [3],\remaining_reg[12]_i_1_n_1 ,\remaining_reg[12]_i_1_n_2 ,\remaining_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,\remaining[12]_i_2_n_0 ,\remaining[12]_i_3_n_0 ,\remaining[12]_i_4_n_0 }),
        .O(\reg_lock_ms_reg[14]_0 ),
        .S({\remaining[12]_i_5_n_0 ,\remaining[12]_i_6_n_0 ,\remaining[12]_i_7_n_0 ,\remaining[12]_i_8_n_0 }));
  CARRY4 \remaining_reg[4]_i_1 
       (.CI(\remaining_reg[0]_i_2_n_0 ),
        .CO({\remaining_reg[4]_i_1_n_0 ,\remaining_reg[4]_i_1_n_1 ,\remaining_reg[4]_i_1_n_2 ,\remaining_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\remaining[4]_i_2_n_0 ,\remaining[4]_i_3_n_0 ,\remaining[4]_i_4_n_0 ,\remaining[4]_i_5_n_0 }),
        .O(\reg_lock_ms_reg[7]_0 ),
        .S({\remaining[4]_i_6_n_0 ,\remaining[4]_i_7_n_0 ,\remaining[4]_i_8_n_0 ,\remaining[4]_i_9_n_0 }));
  CARRY4 \remaining_reg[8]_i_1 
       (.CI(\remaining_reg[4]_i_1_n_0 ),
        .CO({\remaining_reg[8]_i_1_n_0 ,\remaining_reg[8]_i_1_n_1 ,\remaining_reg[8]_i_1_n_2 ,\remaining_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\remaining[8]_i_2_n_0 ,\remaining[8]_i_3_n_0 ,\remaining[8]_i_4_n_0 ,\remaining[8]_i_5_n_0 }),
        .O(\reg_lock_ms_reg[11]_0 ),
        .S({\remaining[8]_i_6_n_0 ,\remaining[8]_i_7_n_0 ,\remaining[8]_i_8_n_0 ,\remaining[8]_i_9_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \wr_idx[0]_i_1 
       (.I0(dma_rst),
        .I1(s00_axi_aresetn),
        .O(inflight0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \wr_ptr[3]_i_1 
       (.I0(fifo_clr),
        .I1(s00_axi_aresetn),
        .O(fifo_rst));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

endmodule
`endif
