// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Sat Dec 13 23:54:56 2025
// Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_pps_capture_0_0/board_pps_capture_0_0_sim_netlist.v
// Design      : board_pps_capture_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "board_pps_capture_0_0,pps_capture,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "pps_capture,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module board_pps_capture_0_0
   (sys_clk,
    reset,
    pps_in,
    pps_valid,
    holdover);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 sys_clk CLK" *) (* x_interface_mode = "slave sys_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME sys_clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input sys_clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  input pps_in;
  output pps_valid;
  output holdover;

  wire holdover;
  wire pps_in;
  wire pps_valid;
  wire reset;
  wire sys_clk;

  board_pps_capture_0_0_pps_capture U0
       (.holdover(holdover),
        .pps_in(pps_in),
        .pps_valid(pps_valid),
        .reset(reset),
        .sys_clk(sys_clk));
endmodule

(* ORIG_REF_NAME = "pps_capture" *) 
module board_pps_capture_0_0_pps_capture
   (pps_valid,
    holdover,
    reset,
    pps_in,
    sys_clk);
  output pps_valid;
  output holdover;
  input reset;
  input pps_in;
  input sys_clk;

  wire holdover;
  wire holdover_int_i_10_n_0;
  wire holdover_int_i_1_n_0;
  wire holdover_int_i_3_n_0;
  wire holdover_int_i_4_n_0;
  wire holdover_int_i_5_n_0;
  wire holdover_int_i_6_n_0;
  wire holdover_int_i_7_n_0;
  wire holdover_int_i_8_n_0;
  wire holdover_int_i_9_n_0;
  wire pps_in;
  wire pps_prev;
  wire pps_sync1;
  wire pps_sync2;
  wire pps_valid;
  wire pps_valid0;
  wire pps_valid_i_1_n_0;
  wire pps_valid_i_2_n_0;
  wire pps_valid_i_3_n_0;
  wire pps_valid_i_4_n_0;
  wire pps_valid_i_5_n_0;
  wire pps_valid_i_6_n_0;
  wire pps_valid_i_7_n_0;
  wire reset;
  wire \second_count[0]_i_1_n_0 ;
  wire \second_count[0]_i_3_n_0 ;
  wire [26:0]second_count_reg;
  wire \second_count_reg[0]_i_2_n_0 ;
  wire \second_count_reg[0]_i_2_n_1 ;
  wire \second_count_reg[0]_i_2_n_2 ;
  wire \second_count_reg[0]_i_2_n_3 ;
  wire \second_count_reg[0]_i_2_n_4 ;
  wire \second_count_reg[0]_i_2_n_5 ;
  wire \second_count_reg[0]_i_2_n_6 ;
  wire \second_count_reg[0]_i_2_n_7 ;
  wire \second_count_reg[12]_i_1_n_0 ;
  wire \second_count_reg[12]_i_1_n_1 ;
  wire \second_count_reg[12]_i_1_n_2 ;
  wire \second_count_reg[12]_i_1_n_3 ;
  wire \second_count_reg[12]_i_1_n_4 ;
  wire \second_count_reg[12]_i_1_n_5 ;
  wire \second_count_reg[12]_i_1_n_6 ;
  wire \second_count_reg[12]_i_1_n_7 ;
  wire \second_count_reg[16]_i_1_n_0 ;
  wire \second_count_reg[16]_i_1_n_1 ;
  wire \second_count_reg[16]_i_1_n_2 ;
  wire \second_count_reg[16]_i_1_n_3 ;
  wire \second_count_reg[16]_i_1_n_4 ;
  wire \second_count_reg[16]_i_1_n_5 ;
  wire \second_count_reg[16]_i_1_n_6 ;
  wire \second_count_reg[16]_i_1_n_7 ;
  wire \second_count_reg[20]_i_1_n_0 ;
  wire \second_count_reg[20]_i_1_n_1 ;
  wire \second_count_reg[20]_i_1_n_2 ;
  wire \second_count_reg[20]_i_1_n_3 ;
  wire \second_count_reg[20]_i_1_n_4 ;
  wire \second_count_reg[20]_i_1_n_5 ;
  wire \second_count_reg[20]_i_1_n_6 ;
  wire \second_count_reg[20]_i_1_n_7 ;
  wire \second_count_reg[24]_i_1_n_2 ;
  wire \second_count_reg[24]_i_1_n_3 ;
  wire \second_count_reg[24]_i_1_n_5 ;
  wire \second_count_reg[24]_i_1_n_6 ;
  wire \second_count_reg[24]_i_1_n_7 ;
  wire \second_count_reg[4]_i_1_n_0 ;
  wire \second_count_reg[4]_i_1_n_1 ;
  wire \second_count_reg[4]_i_1_n_2 ;
  wire \second_count_reg[4]_i_1_n_3 ;
  wire \second_count_reg[4]_i_1_n_4 ;
  wire \second_count_reg[4]_i_1_n_5 ;
  wire \second_count_reg[4]_i_1_n_6 ;
  wire \second_count_reg[4]_i_1_n_7 ;
  wire \second_count_reg[8]_i_1_n_0 ;
  wire \second_count_reg[8]_i_1_n_1 ;
  wire \second_count_reg[8]_i_1_n_2 ;
  wire \second_count_reg[8]_i_1_n_3 ;
  wire \second_count_reg[8]_i_1_n_4 ;
  wire \second_count_reg[8]_i_1_n_5 ;
  wire \second_count_reg[8]_i_1_n_6 ;
  wire \second_count_reg[8]_i_1_n_7 ;
  wire sel;
  wire sys_clk;
  wire \timeout_count[0]_i_1_n_0 ;
  wire \timeout_count[0]_i_4_n_0 ;
  wire \timeout_count[0]_i_5_n_0 ;
  wire \timeout_count[0]_i_6_n_0 ;
  wire \timeout_count[0]_i_7_n_0 ;
  wire \timeout_count[0]_i_8_n_0 ;
  wire \timeout_count[0]_i_9_n_0 ;
  wire [27:0]timeout_count_reg;
  wire \timeout_count_reg[0]_i_3_n_0 ;
  wire \timeout_count_reg[0]_i_3_n_1 ;
  wire \timeout_count_reg[0]_i_3_n_2 ;
  wire \timeout_count_reg[0]_i_3_n_3 ;
  wire \timeout_count_reg[0]_i_3_n_4 ;
  wire \timeout_count_reg[0]_i_3_n_5 ;
  wire \timeout_count_reg[0]_i_3_n_6 ;
  wire \timeout_count_reg[0]_i_3_n_7 ;
  wire \timeout_count_reg[12]_i_1_n_0 ;
  wire \timeout_count_reg[12]_i_1_n_1 ;
  wire \timeout_count_reg[12]_i_1_n_2 ;
  wire \timeout_count_reg[12]_i_1_n_3 ;
  wire \timeout_count_reg[12]_i_1_n_4 ;
  wire \timeout_count_reg[12]_i_1_n_5 ;
  wire \timeout_count_reg[12]_i_1_n_6 ;
  wire \timeout_count_reg[12]_i_1_n_7 ;
  wire \timeout_count_reg[16]_i_1_n_0 ;
  wire \timeout_count_reg[16]_i_1_n_1 ;
  wire \timeout_count_reg[16]_i_1_n_2 ;
  wire \timeout_count_reg[16]_i_1_n_3 ;
  wire \timeout_count_reg[16]_i_1_n_4 ;
  wire \timeout_count_reg[16]_i_1_n_5 ;
  wire \timeout_count_reg[16]_i_1_n_6 ;
  wire \timeout_count_reg[16]_i_1_n_7 ;
  wire \timeout_count_reg[20]_i_1_n_0 ;
  wire \timeout_count_reg[20]_i_1_n_1 ;
  wire \timeout_count_reg[20]_i_1_n_2 ;
  wire \timeout_count_reg[20]_i_1_n_3 ;
  wire \timeout_count_reg[20]_i_1_n_4 ;
  wire \timeout_count_reg[20]_i_1_n_5 ;
  wire \timeout_count_reg[20]_i_1_n_6 ;
  wire \timeout_count_reg[20]_i_1_n_7 ;
  wire \timeout_count_reg[24]_i_1_n_1 ;
  wire \timeout_count_reg[24]_i_1_n_2 ;
  wire \timeout_count_reg[24]_i_1_n_3 ;
  wire \timeout_count_reg[24]_i_1_n_4 ;
  wire \timeout_count_reg[24]_i_1_n_5 ;
  wire \timeout_count_reg[24]_i_1_n_6 ;
  wire \timeout_count_reg[24]_i_1_n_7 ;
  wire \timeout_count_reg[4]_i_1_n_0 ;
  wire \timeout_count_reg[4]_i_1_n_1 ;
  wire \timeout_count_reg[4]_i_1_n_2 ;
  wire \timeout_count_reg[4]_i_1_n_3 ;
  wire \timeout_count_reg[4]_i_1_n_4 ;
  wire \timeout_count_reg[4]_i_1_n_5 ;
  wire \timeout_count_reg[4]_i_1_n_6 ;
  wire \timeout_count_reg[4]_i_1_n_7 ;
  wire \timeout_count_reg[8]_i_1_n_0 ;
  wire \timeout_count_reg[8]_i_1_n_1 ;
  wire \timeout_count_reg[8]_i_1_n_2 ;
  wire \timeout_count_reg[8]_i_1_n_3 ;
  wire \timeout_count_reg[8]_i_1_n_4 ;
  wire \timeout_count_reg[8]_i_1_n_5 ;
  wire \timeout_count_reg[8]_i_1_n_6 ;
  wire \timeout_count_reg[8]_i_1_n_7 ;
  wire [3:2]\NLW_second_count_reg[24]_i_1_CO_UNCONNECTED ;
  wire [3:3]\NLW_second_count_reg[24]_i_1_O_UNCONNECTED ;
  wire [3:3]\NLW_timeout_count_reg[24]_i_1_CO_UNCONNECTED ;

  LUT6 #(
    .INIT(64'h5555555555550054)) 
    holdover_int_i_1
       (.I0(pps_valid0),
        .I1(holdover_int_i_3_n_0),
        .I2(timeout_count_reg[24]),
        .I3(holdover_int_i_4_n_0),
        .I4(timeout_count_reg[27]),
        .I5(holdover),
        .O(holdover_int_i_1_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    holdover_int_i_10
       (.I0(timeout_count_reg[13]),
        .I1(timeout_count_reg[12]),
        .O(holdover_int_i_10_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h2)) 
    holdover_int_i_2
       (.I0(pps_sync2),
        .I1(pps_prev),
        .O(pps_valid0));
  LUT6 #(
    .INIT(64'h88888888AAA8AAAA)) 
    holdover_int_i_3
       (.I0(timeout_count_reg[23]),
        .I1(holdover_int_i_5_n_0),
        .I2(timeout_count_reg[16]),
        .I3(timeout_count_reg[15]),
        .I4(holdover_int_i_6_n_0),
        .I5(holdover_int_i_7_n_0),
        .O(holdover_int_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    holdover_int_i_4
       (.I0(timeout_count_reg[26]),
        .I1(timeout_count_reg[25]),
        .O(holdover_int_i_4_n_0));
  LUT3 #(
    .INIT(8'hFE)) 
    holdover_int_i_5
       (.I0(timeout_count_reg[22]),
        .I1(timeout_count_reg[20]),
        .I2(timeout_count_reg[21]),
        .O(holdover_int_i_5_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF4445FFFF)) 
    holdover_int_i_6
       (.I0(timeout_count_reg[11]),
        .I1(\timeout_count[0]_i_4_n_0 ),
        .I2(holdover_int_i_8_n_0),
        .I3(holdover_int_i_9_n_0),
        .I4(timeout_count_reg[14]),
        .I5(holdover_int_i_10_n_0),
        .O(holdover_int_i_6_n_0));
  LUT3 #(
    .INIT(8'h7F)) 
    holdover_int_i_7
       (.I0(timeout_count_reg[17]),
        .I1(timeout_count_reg[18]),
        .I2(timeout_count_reg[19]),
        .O(holdover_int_i_7_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    holdover_int_i_8
       (.I0(timeout_count_reg[5]),
        .I1(timeout_count_reg[0]),
        .I2(timeout_count_reg[1]),
        .I3(timeout_count_reg[6]),
        .O(holdover_int_i_8_n_0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    holdover_int_i_9
       (.I0(timeout_count_reg[3]),
        .I1(timeout_count_reg[2]),
        .I2(timeout_count_reg[4]),
        .O(holdover_int_i_9_n_0));
  FDSE #(
    .INIT(1'b1)) 
    holdover_int_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(holdover_int_i_1_n_0),
        .Q(holdover),
        .S(reset));
  FDRE #(
    .INIT(1'b0)) 
    pps_prev_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(pps_sync2),
        .Q(pps_prev),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    pps_sync1_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(pps_in),
        .Q(pps_sync1),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    pps_sync2_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(pps_sync1),
        .Q(pps_sync2),
        .R(reset));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hD0FFD0D0)) 
    pps_valid_i_1
       (.I0(pps_valid_i_2_n_0),
        .I1(second_count_reg[25]),
        .I2(second_count_reg[26]),
        .I3(pps_prev),
        .I4(pps_sync2),
        .O(pps_valid_i_1_n_0));
  LUT6 #(
    .INIT(64'hAAAAAAAABFBBBFBF)) 
    pps_valid_i_2
       (.I0(pps_valid_i_3_n_0),
        .I1(second_count_reg[18]),
        .I2(second_count_reg[17]),
        .I3(pps_valid_i_4_n_0),
        .I4(pps_valid_i_5_n_0),
        .I5(second_count_reg[19]),
        .O(pps_valid_i_2_n_0));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    pps_valid_i_3
       (.I0(second_count_reg[23]),
        .I1(second_count_reg[24]),
        .I2(second_count_reg[21]),
        .I3(second_count_reg[20]),
        .I4(second_count_reg[22]),
        .O(pps_valid_i_3_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    pps_valid_i_4
       (.I0(second_count_reg[13]),
        .I1(second_count_reg[14]),
        .I2(second_count_reg[15]),
        .I3(second_count_reg[16]),
        .O(pps_valid_i_4_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFF40000000)) 
    pps_valid_i_5
       (.I0(pps_valid_i_6_n_0),
        .I1(second_count_reg[1]),
        .I2(second_count_reg[3]),
        .I3(second_count_reg[6]),
        .I4(second_count_reg[0]),
        .I5(pps_valid_i_7_n_0),
        .O(pps_valid_i_5_n_0));
  LUT4 #(
    .INIT(16'h7FFF)) 
    pps_valid_i_6
       (.I0(second_count_reg[5]),
        .I1(second_count_reg[7]),
        .I2(second_count_reg[2]),
        .I3(second_count_reg[4]),
        .O(pps_valid_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    pps_valid_i_7
       (.I0(second_count_reg[10]),
        .I1(second_count_reg[12]),
        .I2(second_count_reg[9]),
        .I3(second_count_reg[8]),
        .I4(second_count_reg[11]),
        .O(pps_valid_i_7_n_0));
  FDRE pps_valid_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(pps_valid_i_1_n_0),
        .Q(pps_valid),
        .R(reset));
  LUT6 #(
    .INIT(64'hFFFFF2FFF2F2F2F2)) 
    \second_count[0]_i_1 
       (.I0(pps_sync2),
        .I1(pps_prev),
        .I2(reset),
        .I3(pps_valid_i_2_n_0),
        .I4(second_count_reg[25]),
        .I5(second_count_reg[26]),
        .O(\second_count[0]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \second_count[0]_i_3 
       (.I0(second_count_reg[0]),
        .O(\second_count[0]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[0]_i_2_n_7 ),
        .Q(second_count_reg[0]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[0]_i_2 
       (.CI(1'b0),
        .CO({\second_count_reg[0]_i_2_n_0 ,\second_count_reg[0]_i_2_n_1 ,\second_count_reg[0]_i_2_n_2 ,\second_count_reg[0]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\second_count_reg[0]_i_2_n_4 ,\second_count_reg[0]_i_2_n_5 ,\second_count_reg[0]_i_2_n_6 ,\second_count_reg[0]_i_2_n_7 }),
        .S({second_count_reg[3:1],\second_count[0]_i_3_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[8]_i_1_n_5 ),
        .Q(second_count_reg[10]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[8]_i_1_n_4 ),
        .Q(second_count_reg[11]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[12]_i_1_n_7 ),
        .Q(second_count_reg[12]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[12]_i_1 
       (.CI(\second_count_reg[8]_i_1_n_0 ),
        .CO({\second_count_reg[12]_i_1_n_0 ,\second_count_reg[12]_i_1_n_1 ,\second_count_reg[12]_i_1_n_2 ,\second_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\second_count_reg[12]_i_1_n_4 ,\second_count_reg[12]_i_1_n_5 ,\second_count_reg[12]_i_1_n_6 ,\second_count_reg[12]_i_1_n_7 }),
        .S(second_count_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[12]_i_1_n_6 ),
        .Q(second_count_reg[13]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[12]_i_1_n_5 ),
        .Q(second_count_reg[14]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[12]_i_1_n_4 ),
        .Q(second_count_reg[15]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[16]_i_1_n_7 ),
        .Q(second_count_reg[16]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[16]_i_1 
       (.CI(\second_count_reg[12]_i_1_n_0 ),
        .CO({\second_count_reg[16]_i_1_n_0 ,\second_count_reg[16]_i_1_n_1 ,\second_count_reg[16]_i_1_n_2 ,\second_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\second_count_reg[16]_i_1_n_4 ,\second_count_reg[16]_i_1_n_5 ,\second_count_reg[16]_i_1_n_6 ,\second_count_reg[16]_i_1_n_7 }),
        .S(second_count_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[16]_i_1_n_6 ),
        .Q(second_count_reg[17]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[16]_i_1_n_5 ),
        .Q(second_count_reg[18]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[16]_i_1_n_4 ),
        .Q(second_count_reg[19]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[0]_i_2_n_6 ),
        .Q(second_count_reg[1]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[20]_i_1_n_7 ),
        .Q(second_count_reg[20]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[20]_i_1 
       (.CI(\second_count_reg[16]_i_1_n_0 ),
        .CO({\second_count_reg[20]_i_1_n_0 ,\second_count_reg[20]_i_1_n_1 ,\second_count_reg[20]_i_1_n_2 ,\second_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\second_count_reg[20]_i_1_n_4 ,\second_count_reg[20]_i_1_n_5 ,\second_count_reg[20]_i_1_n_6 ,\second_count_reg[20]_i_1_n_7 }),
        .S(second_count_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[20]_i_1_n_6 ),
        .Q(second_count_reg[21]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[20]_i_1_n_5 ),
        .Q(second_count_reg[22]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[20]_i_1_n_4 ),
        .Q(second_count_reg[23]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[24]_i_1_n_7 ),
        .Q(second_count_reg[24]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[24]_i_1 
       (.CI(\second_count_reg[20]_i_1_n_0 ),
        .CO({\NLW_second_count_reg[24]_i_1_CO_UNCONNECTED [3:2],\second_count_reg[24]_i_1_n_2 ,\second_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_second_count_reg[24]_i_1_O_UNCONNECTED [3],\second_count_reg[24]_i_1_n_5 ,\second_count_reg[24]_i_1_n_6 ,\second_count_reg[24]_i_1_n_7 }),
        .S({1'b0,second_count_reg[26:24]}));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[24]_i_1_n_6 ),
        .Q(second_count_reg[25]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[24]_i_1_n_5 ),
        .Q(second_count_reg[26]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[2] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[0]_i_2_n_5 ),
        .Q(second_count_reg[2]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[0]_i_2_n_4 ),
        .Q(second_count_reg[3]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[4]_i_1_n_7 ),
        .Q(second_count_reg[4]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[4]_i_1 
       (.CI(\second_count_reg[0]_i_2_n_0 ),
        .CO({\second_count_reg[4]_i_1_n_0 ,\second_count_reg[4]_i_1_n_1 ,\second_count_reg[4]_i_1_n_2 ,\second_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\second_count_reg[4]_i_1_n_4 ,\second_count_reg[4]_i_1_n_5 ,\second_count_reg[4]_i_1_n_6 ,\second_count_reg[4]_i_1_n_7 }),
        .S(second_count_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[4]_i_1_n_6 ),
        .Q(second_count_reg[5]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[4]_i_1_n_5 ),
        .Q(second_count_reg[6]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[4]_i_1_n_4 ),
        .Q(second_count_reg[7]),
        .R(\second_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[8]_i_1_n_7 ),
        .Q(second_count_reg[8]),
        .R(\second_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \second_count_reg[8]_i_1 
       (.CI(\second_count_reg[4]_i_1_n_0 ),
        .CO({\second_count_reg[8]_i_1_n_0 ,\second_count_reg[8]_i_1_n_1 ,\second_count_reg[8]_i_1_n_2 ,\second_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\second_count_reg[8]_i_1_n_4 ,\second_count_reg[8]_i_1_n_5 ,\second_count_reg[8]_i_1_n_6 ,\second_count_reg[8]_i_1_n_7 }),
        .S(second_count_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \second_count_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\second_count_reg[8]_i_1_n_6 ),
        .Q(second_count_reg[9]),
        .R(\second_count[0]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hBA)) 
    \timeout_count[0]_i_1 
       (.I0(reset),
        .I1(pps_prev),
        .I2(pps_sync2),
        .O(\timeout_count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFBFFF)) 
    \timeout_count[0]_i_2 
       (.I0(\timeout_count[0]_i_4_n_0 ),
        .I1(timeout_count_reg[19]),
        .I2(timeout_count_reg[18]),
        .I3(timeout_count_reg[17]),
        .I4(\timeout_count[0]_i_5_n_0 ),
        .I5(\timeout_count[0]_i_6_n_0 ),
        .O(sel));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \timeout_count[0]_i_4 
       (.I0(timeout_count_reg[8]),
        .I1(timeout_count_reg[9]),
        .I2(timeout_count_reg[7]),
        .I3(timeout_count_reg[10]),
        .O(\timeout_count[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF7FFFFFFF)) 
    \timeout_count[0]_i_5 
       (.I0(timeout_count_reg[23]),
        .I1(timeout_count_reg[16]),
        .I2(timeout_count_reg[24]),
        .I3(timeout_count_reg[27]),
        .I4(timeout_count_reg[11]),
        .I5(holdover_int_i_4_n_0),
        .O(\timeout_count[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hEFFFFFFFFFFFFFFF)) 
    \timeout_count[0]_i_6 
       (.I0(\timeout_count[0]_i_8_n_0 ),
        .I1(\timeout_count[0]_i_9_n_0 ),
        .I2(timeout_count_reg[5]),
        .I3(timeout_count_reg[14]),
        .I4(timeout_count_reg[15]),
        .I5(timeout_count_reg[0]),
        .O(\timeout_count[0]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \timeout_count[0]_i_7 
       (.I0(timeout_count_reg[0]),
        .O(\timeout_count[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \timeout_count[0]_i_8 
       (.I0(timeout_count_reg[12]),
        .I1(timeout_count_reg[13]),
        .I2(timeout_count_reg[6]),
        .I3(timeout_count_reg[1]),
        .I4(timeout_count_reg[22]),
        .I5(timeout_count_reg[20]),
        .O(\timeout_count[0]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \timeout_count[0]_i_9 
       (.I0(timeout_count_reg[2]),
        .I1(timeout_count_reg[21]),
        .I2(timeout_count_reg[3]),
        .I3(timeout_count_reg[4]),
        .O(\timeout_count[0]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[0] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[0]_i_3_n_7 ),
        .Q(timeout_count_reg[0]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[0]_i_3 
       (.CI(1'b0),
        .CO({\timeout_count_reg[0]_i_3_n_0 ,\timeout_count_reg[0]_i_3_n_1 ,\timeout_count_reg[0]_i_3_n_2 ,\timeout_count_reg[0]_i_3_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\timeout_count_reg[0]_i_3_n_4 ,\timeout_count_reg[0]_i_3_n_5 ,\timeout_count_reg[0]_i_3_n_6 ,\timeout_count_reg[0]_i_3_n_7 }),
        .S({timeout_count_reg[3:1],\timeout_count[0]_i_7_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[10] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[8]_i_1_n_5 ),
        .Q(timeout_count_reg[10]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[11] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[8]_i_1_n_4 ),
        .Q(timeout_count_reg[11]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[12] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[12]_i_1_n_7 ),
        .Q(timeout_count_reg[12]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[12]_i_1 
       (.CI(\timeout_count_reg[8]_i_1_n_0 ),
        .CO({\timeout_count_reg[12]_i_1_n_0 ,\timeout_count_reg[12]_i_1_n_1 ,\timeout_count_reg[12]_i_1_n_2 ,\timeout_count_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[12]_i_1_n_4 ,\timeout_count_reg[12]_i_1_n_5 ,\timeout_count_reg[12]_i_1_n_6 ,\timeout_count_reg[12]_i_1_n_7 }),
        .S(timeout_count_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[13] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[12]_i_1_n_6 ),
        .Q(timeout_count_reg[13]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[14] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[12]_i_1_n_5 ),
        .Q(timeout_count_reg[14]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[15] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[12]_i_1_n_4 ),
        .Q(timeout_count_reg[15]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[16] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[16]_i_1_n_7 ),
        .Q(timeout_count_reg[16]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[16]_i_1 
       (.CI(\timeout_count_reg[12]_i_1_n_0 ),
        .CO({\timeout_count_reg[16]_i_1_n_0 ,\timeout_count_reg[16]_i_1_n_1 ,\timeout_count_reg[16]_i_1_n_2 ,\timeout_count_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[16]_i_1_n_4 ,\timeout_count_reg[16]_i_1_n_5 ,\timeout_count_reg[16]_i_1_n_6 ,\timeout_count_reg[16]_i_1_n_7 }),
        .S(timeout_count_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[17] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[16]_i_1_n_6 ),
        .Q(timeout_count_reg[17]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[18] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[16]_i_1_n_5 ),
        .Q(timeout_count_reg[18]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[19] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[16]_i_1_n_4 ),
        .Q(timeout_count_reg[19]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[1] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[0]_i_3_n_6 ),
        .Q(timeout_count_reg[1]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[20] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[20]_i_1_n_7 ),
        .Q(timeout_count_reg[20]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[20]_i_1 
       (.CI(\timeout_count_reg[16]_i_1_n_0 ),
        .CO({\timeout_count_reg[20]_i_1_n_0 ,\timeout_count_reg[20]_i_1_n_1 ,\timeout_count_reg[20]_i_1_n_2 ,\timeout_count_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[20]_i_1_n_4 ,\timeout_count_reg[20]_i_1_n_5 ,\timeout_count_reg[20]_i_1_n_6 ,\timeout_count_reg[20]_i_1_n_7 }),
        .S(timeout_count_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[21] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[20]_i_1_n_6 ),
        .Q(timeout_count_reg[21]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[22] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[20]_i_1_n_5 ),
        .Q(timeout_count_reg[22]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[23] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[20]_i_1_n_4 ),
        .Q(timeout_count_reg[23]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[24] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[24]_i_1_n_7 ),
        .Q(timeout_count_reg[24]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[24]_i_1 
       (.CI(\timeout_count_reg[20]_i_1_n_0 ),
        .CO({\NLW_timeout_count_reg[24]_i_1_CO_UNCONNECTED [3],\timeout_count_reg[24]_i_1_n_1 ,\timeout_count_reg[24]_i_1_n_2 ,\timeout_count_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[24]_i_1_n_4 ,\timeout_count_reg[24]_i_1_n_5 ,\timeout_count_reg[24]_i_1_n_6 ,\timeout_count_reg[24]_i_1_n_7 }),
        .S(timeout_count_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[25] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[24]_i_1_n_6 ),
        .Q(timeout_count_reg[25]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[26] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[24]_i_1_n_5 ),
        .Q(timeout_count_reg[26]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[27] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[24]_i_1_n_4 ),
        .Q(timeout_count_reg[27]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[2] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[0]_i_3_n_5 ),
        .Q(timeout_count_reg[2]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[3] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[0]_i_3_n_4 ),
        .Q(timeout_count_reg[3]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[4] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[4]_i_1_n_7 ),
        .Q(timeout_count_reg[4]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[4]_i_1 
       (.CI(\timeout_count_reg[0]_i_3_n_0 ),
        .CO({\timeout_count_reg[4]_i_1_n_0 ,\timeout_count_reg[4]_i_1_n_1 ,\timeout_count_reg[4]_i_1_n_2 ,\timeout_count_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[4]_i_1_n_4 ,\timeout_count_reg[4]_i_1_n_5 ,\timeout_count_reg[4]_i_1_n_6 ,\timeout_count_reg[4]_i_1_n_7 }),
        .S(timeout_count_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[5] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[4]_i_1_n_6 ),
        .Q(timeout_count_reg[5]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[6] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[4]_i_1_n_5 ),
        .Q(timeout_count_reg[6]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[7] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[4]_i_1_n_4 ),
        .Q(timeout_count_reg[7]),
        .R(\timeout_count[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[8] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[8]_i_1_n_7 ),
        .Q(timeout_count_reg[8]),
        .R(\timeout_count[0]_i_1_n_0 ));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \timeout_count_reg[8]_i_1 
       (.CI(\timeout_count_reg[4]_i_1_n_0 ),
        .CO({\timeout_count_reg[8]_i_1_n_0 ,\timeout_count_reg[8]_i_1_n_1 ,\timeout_count_reg[8]_i_1_n_2 ,\timeout_count_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\timeout_count_reg[8]_i_1_n_4 ,\timeout_count_reg[8]_i_1_n_5 ,\timeout_count_reg[8]_i_1_n_6 ,\timeout_count_reg[8]_i_1_n_7 }),
        .S(timeout_count_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \timeout_count_reg[9] 
       (.C(sys_clk),
        .CE(sel),
        .D(\timeout_count_reg[8]_i_1_n_6 ),
        .Q(timeout_count_reg[9]),
        .R(\timeout_count[0]_i_1_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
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
    reg GRESTORE_int;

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
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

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

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
