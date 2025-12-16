// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.1.1 (win64) Build 6233196 Thu Sep 11 21:27:30 MDT 2025
// Date        : Sat Dec 13 23:54:58 2025
// Host        : DESKTOP-44QBMCF running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Faisal/synchron/synchron.gen/sources_1/bd/board/ip/board_hardware_pll_0_2/board_hardware_pll_0_2_sim_netlist.v
// Design      : board_hardware_pll_0_2
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tcpg236-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "board_hardware_pll_0_2,hardware_pll,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "hardware_pll,Vivado 2025.1.1" *) 
(* NotValidForBitStream *)
module board_hardware_pll_0_2
   (sys_clk,
    reset,
    pps_valid,
    current_time,
    internal_pps,
    nco_msb,
    phase_error,
    nco_frequency);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 sys_clk CLK" *) (* x_interface_mode = "slave sys_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME sys_clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input sys_clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input reset;
  input pps_valid;
  output [63:0]current_time;
  output internal_pps;
  output nco_msb;
  output [31:0]phase_error;
  output [31:0]nco_frequency;

  wire \<const0> ;
  wire \<const1> ;
  wire [63:0]current_time;
  wire internal_pps;
  wire [31:6]\^nco_frequency ;
  wire nco_msb;
  wire [19:0]\^phase_error ;
  wire pps_valid;
  wire reset;
  wire sys_clk;

  assign nco_frequency[31:6] = \^nco_frequency [31:6];
  assign nco_frequency[5] = \<const1> ;
  assign nco_frequency[4] = \<const0> ;
  assign nco_frequency[3] = \<const1> ;
  assign nco_frequency[2] = \<const0> ;
  assign nco_frequency[1] = \<const0> ;
  assign nco_frequency[0] = \<const0> ;
  assign phase_error[31] = \<const0> ;
  assign phase_error[30] = \<const0> ;
  assign phase_error[29] = \<const0> ;
  assign phase_error[28] = \<const0> ;
  assign phase_error[27] = \<const0> ;
  assign phase_error[26] = \<const0> ;
  assign phase_error[25] = \<const0> ;
  assign phase_error[24] = \<const0> ;
  assign phase_error[23] = \<const0> ;
  assign phase_error[22] = \<const0> ;
  assign phase_error[21] = \<const0> ;
  assign phase_error[20] = \<const0> ;
  assign phase_error[19:0] = \^phase_error [19:0];
  GND GND
       (.G(\<const0> ));
  board_hardware_pll_0_2_hardware_pll U0
       (.current_time(current_time),
        .internal_pps(internal_pps),
        .nco_frequency(\^nco_frequency ),
        .nco_msb(nco_msb),
        .phase_error(\^phase_error ),
        .pps_valid(pps_valid),
        .reset(reset),
        .sys_clk(sys_clk));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* ORIG_REF_NAME = "hardware_pll" *) 
module board_hardware_pll_0_2_hardware_pll
   (nco_frequency,
    internal_pps,
    nco_msb,
    phase_error,
    current_time,
    reset,
    sys_clk,
    pps_valid);
  output [25:0]nco_frequency;
  output internal_pps;
  output nco_msb;
  output [19:0]phase_error;
  output [63:0]current_time;
  input reset;
  input sys_clk;
  input pps_valid;

  wire clk_1mhz_en;
  wire [63:0]current_time;
  wire [19:1]data0;
  wire [0:0]detector_err_d;
  wire \detector_err_d_reg_n_0_[1] ;
  wire detector_n_0;
  wire detector_n_1;
  wire [7:7]in;
  wire internal_pps;
  wire internal_pps_reg0_out;
  wire internal_pps_reg_i_2_n_0;
  wire internal_pps_reg_i_3_n_0;
  wire \nco_ctr[12]_i_2_n_0 ;
  wire \nco_ctr[12]_i_3_n_0 ;
  wire \nco_ctr[12]_i_4_n_0 ;
  wire \nco_ctr[12]_i_5_n_0 ;
  wire \nco_ctr[16]_i_2_n_0 ;
  wire \nco_ctr[16]_i_3_n_0 ;
  wire \nco_ctr[16]_i_4_n_0 ;
  wire \nco_ctr[16]_i_5_n_0 ;
  wire \nco_ctr[20]_i_2_n_0 ;
  wire \nco_ctr[20]_i_3_n_0 ;
  wire \nco_ctr[20]_i_4_n_0 ;
  wire \nco_ctr[20]_i_5_n_0 ;
  wire \nco_ctr[24]_i_2_n_0 ;
  wire \nco_ctr[24]_i_3_n_0 ;
  wire \nco_ctr[24]_i_4_n_0 ;
  wire \nco_ctr[24]_i_5_n_0 ;
  wire \nco_ctr[28]_i_2_n_0 ;
  wire \nco_ctr[28]_i_3_n_0 ;
  wire \nco_ctr[28]_i_4_n_0 ;
  wire \nco_ctr[28]_i_5_n_0 ;
  wire \nco_ctr[3]_i_1_n_0 ;
  wire \nco_ctr[4]_i_2_n_0 ;
  wire \nco_ctr[4]_i_3_n_0 ;
  wire \nco_ctr[4]_i_4_n_0 ;
  wire \nco_ctr[8]_i_2_n_0 ;
  wire \nco_ctr[8]_i_3_n_0 ;
  wire \nco_ctr[8]_i_4_n_0 ;
  wire \nco_ctr[8]_i_5_n_0 ;
  wire \nco_ctr_reg[12]_i_1_n_0 ;
  wire \nco_ctr_reg[12]_i_1_n_1 ;
  wire \nco_ctr_reg[12]_i_1_n_2 ;
  wire \nco_ctr_reg[12]_i_1_n_3 ;
  wire \nco_ctr_reg[12]_i_1_n_4 ;
  wire \nco_ctr_reg[12]_i_1_n_5 ;
  wire \nco_ctr_reg[12]_i_1_n_6 ;
  wire \nco_ctr_reg[12]_i_1_n_7 ;
  wire \nco_ctr_reg[16]_i_1_n_0 ;
  wire \nco_ctr_reg[16]_i_1_n_1 ;
  wire \nco_ctr_reg[16]_i_1_n_2 ;
  wire \nco_ctr_reg[16]_i_1_n_3 ;
  wire \nco_ctr_reg[16]_i_1_n_4 ;
  wire \nco_ctr_reg[16]_i_1_n_5 ;
  wire \nco_ctr_reg[16]_i_1_n_6 ;
  wire \nco_ctr_reg[16]_i_1_n_7 ;
  wire \nco_ctr_reg[20]_i_1_n_0 ;
  wire \nco_ctr_reg[20]_i_1_n_1 ;
  wire \nco_ctr_reg[20]_i_1_n_2 ;
  wire \nco_ctr_reg[20]_i_1_n_3 ;
  wire \nco_ctr_reg[20]_i_1_n_4 ;
  wire \nco_ctr_reg[20]_i_1_n_5 ;
  wire \nco_ctr_reg[20]_i_1_n_6 ;
  wire \nco_ctr_reg[20]_i_1_n_7 ;
  wire \nco_ctr_reg[24]_i_1_n_0 ;
  wire \nco_ctr_reg[24]_i_1_n_1 ;
  wire \nco_ctr_reg[24]_i_1_n_2 ;
  wire \nco_ctr_reg[24]_i_1_n_3 ;
  wire \nco_ctr_reg[24]_i_1_n_4 ;
  wire \nco_ctr_reg[24]_i_1_n_5 ;
  wire \nco_ctr_reg[24]_i_1_n_6 ;
  wire \nco_ctr_reg[24]_i_1_n_7 ;
  wire \nco_ctr_reg[28]_i_1_n_1 ;
  wire \nco_ctr_reg[28]_i_1_n_2 ;
  wire \nco_ctr_reg[28]_i_1_n_3 ;
  wire \nco_ctr_reg[28]_i_1_n_4 ;
  wire \nco_ctr_reg[28]_i_1_n_5 ;
  wire \nco_ctr_reg[28]_i_1_n_6 ;
  wire \nco_ctr_reg[28]_i_1_n_7 ;
  wire \nco_ctr_reg[4]_i_1_n_0 ;
  wire \nco_ctr_reg[4]_i_1_n_1 ;
  wire \nco_ctr_reg[4]_i_1_n_2 ;
  wire \nco_ctr_reg[4]_i_1_n_3 ;
  wire \nco_ctr_reg[4]_i_1_n_4 ;
  wire \nco_ctr_reg[4]_i_1_n_5 ;
  wire \nco_ctr_reg[4]_i_1_n_6 ;
  wire \nco_ctr_reg[4]_i_1_n_7 ;
  wire \nco_ctr_reg[8]_i_1_n_0 ;
  wire \nco_ctr_reg[8]_i_1_n_1 ;
  wire \nco_ctr_reg[8]_i_1_n_2 ;
  wire \nco_ctr_reg[8]_i_1_n_3 ;
  wire \nco_ctr_reg[8]_i_1_n_4 ;
  wire \nco_ctr_reg[8]_i_1_n_5 ;
  wire \nco_ctr_reg[8]_i_1_n_6 ;
  wire \nco_ctr_reg[8]_i_1_n_7 ;
  wire \nco_ctr_reg_n_0_[10] ;
  wire \nco_ctr_reg_n_0_[11] ;
  wire \nco_ctr_reg_n_0_[12] ;
  wire \nco_ctr_reg_n_0_[13] ;
  wire \nco_ctr_reg_n_0_[14] ;
  wire \nco_ctr_reg_n_0_[15] ;
  wire \nco_ctr_reg_n_0_[16] ;
  wire \nco_ctr_reg_n_0_[17] ;
  wire \nco_ctr_reg_n_0_[18] ;
  wire \nco_ctr_reg_n_0_[19] ;
  wire \nco_ctr_reg_n_0_[20] ;
  wire \nco_ctr_reg_n_0_[21] ;
  wire \nco_ctr_reg_n_0_[22] ;
  wire \nco_ctr_reg_n_0_[23] ;
  wire \nco_ctr_reg_n_0_[24] ;
  wire \nco_ctr_reg_n_0_[25] ;
  wire \nco_ctr_reg_n_0_[26] ;
  wire \nco_ctr_reg_n_0_[27] ;
  wire \nco_ctr_reg_n_0_[28] ;
  wire \nco_ctr_reg_n_0_[29] ;
  wire \nco_ctr_reg_n_0_[30] ;
  wire \nco_ctr_reg_n_0_[3] ;
  wire \nco_ctr_reg_n_0_[4] ;
  wire \nco_ctr_reg_n_0_[5] ;
  wire \nco_ctr_reg_n_0_[6] ;
  wire \nco_ctr_reg_n_0_[7] ;
  wire \nco_ctr_reg_n_0_[8] ;
  wire \nco_ctr_reg_n_0_[9] ;
  wire [25:0]nco_frequency;
  wire nco_msb;
  wire nco_msb_d;
  wire nco_tick;
  wire nco_tick0;
  wire p_0_in;
  wire [19:0]phase_error;
  wire phase_error_reg;
  wire \phase_error_reg[19]_i_1_n_0 ;
  wire phase_step;
  wire \phase_step[13]_i_2_n_0 ;
  wire \phase_step[13]_i_3_n_0 ;
  wire \phase_step[13]_i_4_n_0 ;
  wire \phase_step[13]_i_5_n_0 ;
  wire \phase_step[13]_i_6_n_0 ;
  wire \phase_step[13]_i_7_n_0 ;
  wire \phase_step[13]_i_8_n_0 ;
  wire \phase_step[13]_i_9_n_0 ;
  wire \phase_step[17]_i_2_n_0 ;
  wire \phase_step[17]_i_3_n_0 ;
  wire \phase_step[17]_i_4_n_0 ;
  wire \phase_step[17]_i_5_n_0 ;
  wire \phase_step[17]_i_6_n_0 ;
  wire \phase_step[17]_i_7_n_0 ;
  wire \phase_step[17]_i_8_n_0 ;
  wire \phase_step[17]_i_9_n_0 ;
  wire \phase_step[21]_i_2_n_0 ;
  wire \phase_step[21]_i_3_n_0 ;
  wire \phase_step[21]_i_4_n_0 ;
  wire \phase_step[21]_i_5_n_0 ;
  wire \phase_step[21]_i_6_n_0 ;
  wire \phase_step[21]_i_7_n_0 ;
  wire \phase_step[21]_i_8_n_0 ;
  wire \phase_step[21]_i_9_n_0 ;
  wire \phase_step[25]_i_2_n_0 ;
  wire \phase_step[25]_i_3_n_0 ;
  wire \phase_step[25]_i_4_n_0 ;
  wire \phase_step[25]_i_5_n_0 ;
  wire \phase_step[25]_i_6_n_0 ;
  wire \phase_step[25]_i_7_n_0 ;
  wire \phase_step[25]_i_8_n_0 ;
  wire \phase_step[25]_i_9_n_0 ;
  wire \phase_step[29]_i_2_n_0 ;
  wire \phase_step[29]_i_3_n_0 ;
  wire \phase_step[29]_i_4_n_0 ;
  wire \phase_step[29]_i_5_n_0 ;
  wire \phase_step[29]_i_6_n_0 ;
  wire \phase_step[29]_i_7_n_0 ;
  wire \phase_step[29]_i_8_n_0 ;
  wire \phase_step[29]_i_9_n_0 ;
  wire \phase_step[31]_i_4_n_0 ;
  wire \phase_step[31]_i_5_n_0 ;
  wire \phase_step[9]_i_2_n_0 ;
  wire \phase_step[9]_i_3_n_0 ;
  wire \phase_step[9]_i_4_n_0 ;
  wire \phase_step[9]_i_5_n_0 ;
  wire \phase_step[9]_i_6_n_0 ;
  wire \phase_step[9]_i_7_n_0 ;
  wire \phase_step[9]_i_8_n_0 ;
  wire \phase_step_reg[13]_i_1_n_0 ;
  wire \phase_step_reg[13]_i_1_n_1 ;
  wire \phase_step_reg[13]_i_1_n_2 ;
  wire \phase_step_reg[13]_i_1_n_3 ;
  wire \phase_step_reg[13]_i_1_n_4 ;
  wire \phase_step_reg[13]_i_1_n_5 ;
  wire \phase_step_reg[13]_i_1_n_6 ;
  wire \phase_step_reg[13]_i_1_n_7 ;
  wire \phase_step_reg[17]_i_1_n_0 ;
  wire \phase_step_reg[17]_i_1_n_1 ;
  wire \phase_step_reg[17]_i_1_n_2 ;
  wire \phase_step_reg[17]_i_1_n_3 ;
  wire \phase_step_reg[17]_i_1_n_4 ;
  wire \phase_step_reg[17]_i_1_n_5 ;
  wire \phase_step_reg[17]_i_1_n_6 ;
  wire \phase_step_reg[17]_i_1_n_7 ;
  wire \phase_step_reg[21]_i_1_n_0 ;
  wire \phase_step_reg[21]_i_1_n_1 ;
  wire \phase_step_reg[21]_i_1_n_2 ;
  wire \phase_step_reg[21]_i_1_n_3 ;
  wire \phase_step_reg[21]_i_1_n_4 ;
  wire \phase_step_reg[21]_i_1_n_5 ;
  wire \phase_step_reg[21]_i_1_n_6 ;
  wire \phase_step_reg[21]_i_1_n_7 ;
  wire \phase_step_reg[25]_i_1_n_0 ;
  wire \phase_step_reg[25]_i_1_n_1 ;
  wire \phase_step_reg[25]_i_1_n_2 ;
  wire \phase_step_reg[25]_i_1_n_3 ;
  wire \phase_step_reg[25]_i_1_n_4 ;
  wire \phase_step_reg[25]_i_1_n_5 ;
  wire \phase_step_reg[25]_i_1_n_6 ;
  wire \phase_step_reg[25]_i_1_n_7 ;
  wire \phase_step_reg[29]_i_1_n_0 ;
  wire \phase_step_reg[29]_i_1_n_1 ;
  wire \phase_step_reg[29]_i_1_n_2 ;
  wire \phase_step_reg[29]_i_1_n_3 ;
  wire \phase_step_reg[29]_i_1_n_4 ;
  wire \phase_step_reg[29]_i_1_n_5 ;
  wire \phase_step_reg[29]_i_1_n_6 ;
  wire \phase_step_reg[29]_i_1_n_7 ;
  wire \phase_step_reg[31]_i_2_n_3 ;
  wire \phase_step_reg[31]_i_2_n_6 ;
  wire \phase_step_reg[31]_i_2_n_7 ;
  wire \phase_step_reg[9]_i_1_n_0 ;
  wire \phase_step_reg[9]_i_1_n_1 ;
  wire \phase_step_reg[9]_i_1_n_2 ;
  wire \phase_step_reg[9]_i_1_n_3 ;
  wire \phase_step_reg[9]_i_1_n_4 ;
  wire \phase_step_reg[9]_i_1_n_5 ;
  wire \phase_step_reg[9]_i_1_n_6 ;
  wire \phase_step_reg[9]_i_1_n_7 ;
  wire plusOp_carry__0_n_0;
  wire plusOp_carry__0_n_1;
  wire plusOp_carry__0_n_2;
  wire plusOp_carry__0_n_3;
  wire plusOp_carry__1_n_0;
  wire plusOp_carry__1_n_1;
  wire plusOp_carry__1_n_2;
  wire plusOp_carry__1_n_3;
  wire plusOp_carry__2_n_0;
  wire plusOp_carry__2_n_1;
  wire plusOp_carry__2_n_2;
  wire plusOp_carry__2_n_3;
  wire plusOp_carry__3_n_2;
  wire plusOp_carry__3_n_3;
  wire plusOp_carry_n_0;
  wire plusOp_carry_n_1;
  wire plusOp_carry_n_2;
  wire plusOp_carry_n_3;
  wire pps_valid;
  wire reset;
  wire sys_clk;
  wire \us_counter[3]_i_2_n_0 ;
  wire \us_counter_reg[11]_i_1_n_0 ;
  wire \us_counter_reg[11]_i_1_n_1 ;
  wire \us_counter_reg[11]_i_1_n_2 ;
  wire \us_counter_reg[11]_i_1_n_3 ;
  wire \us_counter_reg[11]_i_1_n_4 ;
  wire \us_counter_reg[11]_i_1_n_5 ;
  wire \us_counter_reg[11]_i_1_n_6 ;
  wire \us_counter_reg[11]_i_1_n_7 ;
  wire \us_counter_reg[15]_i_1_n_0 ;
  wire \us_counter_reg[15]_i_1_n_1 ;
  wire \us_counter_reg[15]_i_1_n_2 ;
  wire \us_counter_reg[15]_i_1_n_3 ;
  wire \us_counter_reg[15]_i_1_n_4 ;
  wire \us_counter_reg[15]_i_1_n_5 ;
  wire \us_counter_reg[15]_i_1_n_6 ;
  wire \us_counter_reg[15]_i_1_n_7 ;
  wire \us_counter_reg[19]_i_1_n_0 ;
  wire \us_counter_reg[19]_i_1_n_1 ;
  wire \us_counter_reg[19]_i_1_n_2 ;
  wire \us_counter_reg[19]_i_1_n_3 ;
  wire \us_counter_reg[19]_i_1_n_4 ;
  wire \us_counter_reg[19]_i_1_n_5 ;
  wire \us_counter_reg[19]_i_1_n_6 ;
  wire \us_counter_reg[19]_i_1_n_7 ;
  wire \us_counter_reg[23]_i_1_n_0 ;
  wire \us_counter_reg[23]_i_1_n_1 ;
  wire \us_counter_reg[23]_i_1_n_2 ;
  wire \us_counter_reg[23]_i_1_n_3 ;
  wire \us_counter_reg[23]_i_1_n_4 ;
  wire \us_counter_reg[23]_i_1_n_5 ;
  wire \us_counter_reg[23]_i_1_n_6 ;
  wire \us_counter_reg[23]_i_1_n_7 ;
  wire \us_counter_reg[27]_i_1_n_0 ;
  wire \us_counter_reg[27]_i_1_n_1 ;
  wire \us_counter_reg[27]_i_1_n_2 ;
  wire \us_counter_reg[27]_i_1_n_3 ;
  wire \us_counter_reg[27]_i_1_n_4 ;
  wire \us_counter_reg[27]_i_1_n_5 ;
  wire \us_counter_reg[27]_i_1_n_6 ;
  wire \us_counter_reg[27]_i_1_n_7 ;
  wire \us_counter_reg[31]_i_1_n_0 ;
  wire \us_counter_reg[31]_i_1_n_1 ;
  wire \us_counter_reg[31]_i_1_n_2 ;
  wire \us_counter_reg[31]_i_1_n_3 ;
  wire \us_counter_reg[31]_i_1_n_4 ;
  wire \us_counter_reg[31]_i_1_n_5 ;
  wire \us_counter_reg[31]_i_1_n_6 ;
  wire \us_counter_reg[31]_i_1_n_7 ;
  wire \us_counter_reg[35]_i_1_n_0 ;
  wire \us_counter_reg[35]_i_1_n_1 ;
  wire \us_counter_reg[35]_i_1_n_2 ;
  wire \us_counter_reg[35]_i_1_n_3 ;
  wire \us_counter_reg[35]_i_1_n_4 ;
  wire \us_counter_reg[35]_i_1_n_5 ;
  wire \us_counter_reg[35]_i_1_n_6 ;
  wire \us_counter_reg[35]_i_1_n_7 ;
  wire \us_counter_reg[39]_i_1_n_0 ;
  wire \us_counter_reg[39]_i_1_n_1 ;
  wire \us_counter_reg[39]_i_1_n_2 ;
  wire \us_counter_reg[39]_i_1_n_3 ;
  wire \us_counter_reg[39]_i_1_n_4 ;
  wire \us_counter_reg[39]_i_1_n_5 ;
  wire \us_counter_reg[39]_i_1_n_6 ;
  wire \us_counter_reg[39]_i_1_n_7 ;
  wire \us_counter_reg[3]_i_1_n_0 ;
  wire \us_counter_reg[3]_i_1_n_1 ;
  wire \us_counter_reg[3]_i_1_n_2 ;
  wire \us_counter_reg[3]_i_1_n_3 ;
  wire \us_counter_reg[3]_i_1_n_4 ;
  wire \us_counter_reg[3]_i_1_n_5 ;
  wire \us_counter_reg[3]_i_1_n_6 ;
  wire \us_counter_reg[3]_i_1_n_7 ;
  wire \us_counter_reg[43]_i_1_n_0 ;
  wire \us_counter_reg[43]_i_1_n_1 ;
  wire \us_counter_reg[43]_i_1_n_2 ;
  wire \us_counter_reg[43]_i_1_n_3 ;
  wire \us_counter_reg[43]_i_1_n_4 ;
  wire \us_counter_reg[43]_i_1_n_5 ;
  wire \us_counter_reg[43]_i_1_n_6 ;
  wire \us_counter_reg[43]_i_1_n_7 ;
  wire \us_counter_reg[47]_i_1_n_0 ;
  wire \us_counter_reg[47]_i_1_n_1 ;
  wire \us_counter_reg[47]_i_1_n_2 ;
  wire \us_counter_reg[47]_i_1_n_3 ;
  wire \us_counter_reg[47]_i_1_n_4 ;
  wire \us_counter_reg[47]_i_1_n_5 ;
  wire \us_counter_reg[47]_i_1_n_6 ;
  wire \us_counter_reg[47]_i_1_n_7 ;
  wire \us_counter_reg[51]_i_1_n_0 ;
  wire \us_counter_reg[51]_i_1_n_1 ;
  wire \us_counter_reg[51]_i_1_n_2 ;
  wire \us_counter_reg[51]_i_1_n_3 ;
  wire \us_counter_reg[51]_i_1_n_4 ;
  wire \us_counter_reg[51]_i_1_n_5 ;
  wire \us_counter_reg[51]_i_1_n_6 ;
  wire \us_counter_reg[51]_i_1_n_7 ;
  wire \us_counter_reg[55]_i_1_n_0 ;
  wire \us_counter_reg[55]_i_1_n_1 ;
  wire \us_counter_reg[55]_i_1_n_2 ;
  wire \us_counter_reg[55]_i_1_n_3 ;
  wire \us_counter_reg[55]_i_1_n_4 ;
  wire \us_counter_reg[55]_i_1_n_5 ;
  wire \us_counter_reg[55]_i_1_n_6 ;
  wire \us_counter_reg[55]_i_1_n_7 ;
  wire \us_counter_reg[59]_i_1_n_0 ;
  wire \us_counter_reg[59]_i_1_n_1 ;
  wire \us_counter_reg[59]_i_1_n_2 ;
  wire \us_counter_reg[59]_i_1_n_3 ;
  wire \us_counter_reg[59]_i_1_n_4 ;
  wire \us_counter_reg[59]_i_1_n_5 ;
  wire \us_counter_reg[59]_i_1_n_6 ;
  wire \us_counter_reg[59]_i_1_n_7 ;
  wire \us_counter_reg[63]_i_1_n_1 ;
  wire \us_counter_reg[63]_i_1_n_2 ;
  wire \us_counter_reg[63]_i_1_n_3 ;
  wire \us_counter_reg[63]_i_1_n_4 ;
  wire \us_counter_reg[63]_i_1_n_5 ;
  wire \us_counter_reg[63]_i_1_n_6 ;
  wire \us_counter_reg[63]_i_1_n_7 ;
  wire \us_counter_reg[7]_i_1_n_0 ;
  wire \us_counter_reg[7]_i_1_n_1 ;
  wire \us_counter_reg[7]_i_1_n_2 ;
  wire \us_counter_reg[7]_i_1_n_3 ;
  wire \us_counter_reg[7]_i_1_n_4 ;
  wire \us_counter_reg[7]_i_1_n_5 ;
  wire \us_counter_reg[7]_i_1_n_6 ;
  wire \us_counter_reg[7]_i_1_n_7 ;
  wire [19:0]us_local;
  wire \us_local[19]_i_2_n_0 ;
  wire \us_local[19]_i_3_n_0 ;
  wire \us_local[19]_i_4_n_0 ;
  wire [19:0]us_local_0;
  wire [3:3]\NLW_nco_ctr_reg[28]_i_1_CO_UNCONNECTED ;
  wire [3:1]\NLW_phase_step_reg[31]_i_2_CO_UNCONNECTED ;
  wire [3:2]\NLW_phase_step_reg[31]_i_2_O_UNCONNECTED ;
  wire [3:2]NLW_plusOp_carry__3_CO_UNCONNECTED;
  wire [3:3]NLW_plusOp_carry__3_O_UNCONNECTED;
  wire [3:3]\NLW_us_counter_reg[63]_i_1_CO_UNCONNECTED ;

  FDRE #(
    .INIT(1'b0)) 
    clk_1mhz_en_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(nco_tick),
        .Q(clk_1mhz_en),
        .R(reset));
  board_hardware_pll_0_2_logic_phase_detector detector
       (.D({detector_n_0,detector_n_1}),
        .clk_1mhz_en(clk_1mhz_en),
        .internal_pps(internal_pps),
        .pps_valid(pps_valid),
        .sys_clk(sys_clk));
  FDRE #(
    .INIT(1'b0)) 
    \detector_err_d_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(detector_n_1),
        .Q(detector_err_d),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \detector_err_d_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(detector_n_0),
        .Q(\detector_err_d_reg_n_0_[1] ),
        .R(reset));
  LUT4 #(
    .INIT(16'h0020)) 
    internal_pps_reg_i_1
       (.I0(internal_pps_reg_i_2_n_0),
        .I1(us_local[15]),
        .I2(clk_1mhz_en),
        .I3(internal_pps_reg_i_3_n_0),
        .O(internal_pps_reg0_out));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00000020)) 
    internal_pps_reg_i_2
       (.I0(\us_local[19]_i_4_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(us_local[14]),
        .I3(us_local[11]),
        .I4(us_local[13]),
        .O(internal_pps_reg_i_2_n_0));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    internal_pps_reg_i_3
       (.I0(us_local[3]),
        .I1(us_local[4]),
        .I2(us_local[1]),
        .I3(us_local[5]),
        .I4(us_local[0]),
        .I5(us_local[2]),
        .O(internal_pps_reg_i_3_n_0));
  FDRE #(
    .INIT(1'b0)) 
    internal_pps_reg_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(internal_pps_reg0_out),
        .Q(internal_pps),
        .R(reset));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[12]_i_2 
       (.I0(nco_frequency[9]),
        .I1(\nco_ctr_reg_n_0_[15] ),
        .O(\nco_ctr[12]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[12]_i_3 
       (.I0(nco_frequency[8]),
        .I1(\nco_ctr_reg_n_0_[14] ),
        .O(\nco_ctr[12]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[12]_i_4 
       (.I0(nco_frequency[7]),
        .I1(\nco_ctr_reg_n_0_[13] ),
        .O(\nco_ctr[12]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[12]_i_5 
       (.I0(nco_frequency[6]),
        .I1(\nco_ctr_reg_n_0_[12] ),
        .O(\nco_ctr[12]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[16]_i_2 
       (.I0(nco_frequency[13]),
        .I1(\nco_ctr_reg_n_0_[19] ),
        .O(\nco_ctr[16]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[16]_i_3 
       (.I0(nco_frequency[12]),
        .I1(\nco_ctr_reg_n_0_[18] ),
        .O(\nco_ctr[16]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[16]_i_4 
       (.I0(nco_frequency[11]),
        .I1(\nco_ctr_reg_n_0_[17] ),
        .O(\nco_ctr[16]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[16]_i_5 
       (.I0(nco_frequency[10]),
        .I1(\nco_ctr_reg_n_0_[16] ),
        .O(\nco_ctr[16]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[20]_i_2 
       (.I0(nco_frequency[17]),
        .I1(\nco_ctr_reg_n_0_[23] ),
        .O(\nco_ctr[20]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[20]_i_3 
       (.I0(nco_frequency[16]),
        .I1(\nco_ctr_reg_n_0_[22] ),
        .O(\nco_ctr[20]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[20]_i_4 
       (.I0(nco_frequency[15]),
        .I1(\nco_ctr_reg_n_0_[21] ),
        .O(\nco_ctr[20]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[20]_i_5 
       (.I0(nco_frequency[14]),
        .I1(\nco_ctr_reg_n_0_[20] ),
        .O(\nco_ctr[20]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[24]_i_2 
       (.I0(nco_frequency[21]),
        .I1(\nco_ctr_reg_n_0_[27] ),
        .O(\nco_ctr[24]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[24]_i_3 
       (.I0(nco_frequency[20]),
        .I1(\nco_ctr_reg_n_0_[26] ),
        .O(\nco_ctr[24]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[24]_i_4 
       (.I0(nco_frequency[19]),
        .I1(\nco_ctr_reg_n_0_[25] ),
        .O(\nco_ctr[24]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[24]_i_5 
       (.I0(nco_frequency[18]),
        .I1(\nco_ctr_reg_n_0_[24] ),
        .O(\nco_ctr[24]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[28]_i_2 
       (.I0(nco_frequency[25]),
        .I1(p_0_in),
        .O(\nco_ctr[28]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[28]_i_3 
       (.I0(nco_frequency[24]),
        .I1(\nco_ctr_reg_n_0_[30] ),
        .O(\nco_ctr[28]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[28]_i_4 
       (.I0(nco_frequency[23]),
        .I1(\nco_ctr_reg_n_0_[29] ),
        .O(\nco_ctr[28]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[28]_i_5 
       (.I0(nco_frequency[22]),
        .I1(\nco_ctr_reg_n_0_[28] ),
        .O(\nco_ctr[28]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \nco_ctr[3]_i_1 
       (.I0(\nco_ctr_reg_n_0_[3] ),
        .O(\nco_ctr[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[4]_i_2 
       (.I0(nco_frequency[1]),
        .I1(\nco_ctr_reg_n_0_[7] ),
        .O(\nco_ctr[4]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[4]_i_3 
       (.I0(nco_frequency[0]),
        .I1(\nco_ctr_reg_n_0_[6] ),
        .O(\nco_ctr[4]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \nco_ctr[4]_i_4 
       (.I0(\nco_ctr_reg_n_0_[5] ),
        .O(\nco_ctr[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[8]_i_2 
       (.I0(nco_frequency[5]),
        .I1(\nco_ctr_reg_n_0_[11] ),
        .O(\nco_ctr[8]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[8]_i_3 
       (.I0(nco_frequency[4]),
        .I1(\nco_ctr_reg_n_0_[10] ),
        .O(\nco_ctr[8]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[8]_i_4 
       (.I0(nco_frequency[3]),
        .I1(\nco_ctr_reg_n_0_[9] ),
        .O(\nco_ctr[8]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \nco_ctr[8]_i_5 
       (.I0(nco_frequency[2]),
        .I1(\nco_ctr_reg_n_0_[8] ),
        .O(\nco_ctr[8]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[10] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[8]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[10] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[11] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[8]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[11] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[12] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[12]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[12] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[12]_i_1 
       (.CI(\nco_ctr_reg[8]_i_1_n_0 ),
        .CO({\nco_ctr_reg[12]_i_1_n_0 ,\nco_ctr_reg[12]_i_1_n_1 ,\nco_ctr_reg[12]_i_1_n_2 ,\nco_ctr_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(nco_frequency[9:6]),
        .O({\nco_ctr_reg[12]_i_1_n_4 ,\nco_ctr_reg[12]_i_1_n_5 ,\nco_ctr_reg[12]_i_1_n_6 ,\nco_ctr_reg[12]_i_1_n_7 }),
        .S({\nco_ctr[12]_i_2_n_0 ,\nco_ctr[12]_i_3_n_0 ,\nco_ctr[12]_i_4_n_0 ,\nco_ctr[12]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[13] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[12]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[13] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[14] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[12]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[14] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[15] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[12]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[15] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[16] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[16]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[16] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[16]_i_1 
       (.CI(\nco_ctr_reg[12]_i_1_n_0 ),
        .CO({\nco_ctr_reg[16]_i_1_n_0 ,\nco_ctr_reg[16]_i_1_n_1 ,\nco_ctr_reg[16]_i_1_n_2 ,\nco_ctr_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(nco_frequency[13:10]),
        .O({\nco_ctr_reg[16]_i_1_n_4 ,\nco_ctr_reg[16]_i_1_n_5 ,\nco_ctr_reg[16]_i_1_n_6 ,\nco_ctr_reg[16]_i_1_n_7 }),
        .S({\nco_ctr[16]_i_2_n_0 ,\nco_ctr[16]_i_3_n_0 ,\nco_ctr[16]_i_4_n_0 ,\nco_ctr[16]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[17] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[16]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[17] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[18] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[16]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[18] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[19] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[16]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[19] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[20] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[20]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[20] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[20]_i_1 
       (.CI(\nco_ctr_reg[16]_i_1_n_0 ),
        .CO({\nco_ctr_reg[20]_i_1_n_0 ,\nco_ctr_reg[20]_i_1_n_1 ,\nco_ctr_reg[20]_i_1_n_2 ,\nco_ctr_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(nco_frequency[17:14]),
        .O({\nco_ctr_reg[20]_i_1_n_4 ,\nco_ctr_reg[20]_i_1_n_5 ,\nco_ctr_reg[20]_i_1_n_6 ,\nco_ctr_reg[20]_i_1_n_7 }),
        .S({\nco_ctr[20]_i_2_n_0 ,\nco_ctr[20]_i_3_n_0 ,\nco_ctr[20]_i_4_n_0 ,\nco_ctr[20]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[21] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[20]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[21] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[22] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[20]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[22] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[23] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[20]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[23] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[24] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[24]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[24] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[24]_i_1 
       (.CI(\nco_ctr_reg[20]_i_1_n_0 ),
        .CO({\nco_ctr_reg[24]_i_1_n_0 ,\nco_ctr_reg[24]_i_1_n_1 ,\nco_ctr_reg[24]_i_1_n_2 ,\nco_ctr_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(nco_frequency[21:18]),
        .O({\nco_ctr_reg[24]_i_1_n_4 ,\nco_ctr_reg[24]_i_1_n_5 ,\nco_ctr_reg[24]_i_1_n_6 ,\nco_ctr_reg[24]_i_1_n_7 }),
        .S({\nco_ctr[24]_i_2_n_0 ,\nco_ctr[24]_i_3_n_0 ,\nco_ctr[24]_i_4_n_0 ,\nco_ctr[24]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[25] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[24]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[25] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[26] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[24]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[26] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[27] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[24]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[27] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[28] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[28]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[28] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[28]_i_1 
       (.CI(\nco_ctr_reg[24]_i_1_n_0 ),
        .CO({\NLW_nco_ctr_reg[28]_i_1_CO_UNCONNECTED [3],\nco_ctr_reg[28]_i_1_n_1 ,\nco_ctr_reg[28]_i_1_n_2 ,\nco_ctr_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,nco_frequency[24:22]}),
        .O({\nco_ctr_reg[28]_i_1_n_4 ,\nco_ctr_reg[28]_i_1_n_5 ,\nco_ctr_reg[28]_i_1_n_6 ,\nco_ctr_reg[28]_i_1_n_7 }),
        .S({\nco_ctr[28]_i_2_n_0 ,\nco_ctr[28]_i_3_n_0 ,\nco_ctr[28]_i_4_n_0 ,\nco_ctr[28]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[29] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[28]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[29] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[30] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[28]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[30] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[31] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[28]_i_1_n_4 ),
        .Q(p_0_in),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[3] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr[3]_i_1_n_0 ),
        .Q(\nco_ctr_reg_n_0_[3] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[4] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[4]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[4] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[4]_i_1 
       (.CI(1'b0),
        .CO({\nco_ctr_reg[4]_i_1_n_0 ,\nco_ctr_reg[4]_i_1_n_1 ,\nco_ctr_reg[4]_i_1_n_2 ,\nco_ctr_reg[4]_i_1_n_3 }),
        .CYINIT(\nco_ctr_reg_n_0_[3] ),
        .DI({nco_frequency[1:0],1'b1,1'b0}),
        .O({\nco_ctr_reg[4]_i_1_n_4 ,\nco_ctr_reg[4]_i_1_n_5 ,\nco_ctr_reg[4]_i_1_n_6 ,\nco_ctr_reg[4]_i_1_n_7 }),
        .S({\nco_ctr[4]_i_2_n_0 ,\nco_ctr[4]_i_3_n_0 ,\nco_ctr[4]_i_4_n_0 ,\nco_ctr_reg_n_0_[4] }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[5] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[4]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[5] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[6] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[4]_i_1_n_5 ),
        .Q(\nco_ctr_reg_n_0_[6] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[7] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[4]_i_1_n_4 ),
        .Q(\nco_ctr_reg_n_0_[7] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[8] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[8]_i_1_n_7 ),
        .Q(\nco_ctr_reg_n_0_[8] ),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \nco_ctr_reg[8]_i_1 
       (.CI(\nco_ctr_reg[4]_i_1_n_0 ),
        .CO({\nco_ctr_reg[8]_i_1_n_0 ,\nco_ctr_reg[8]_i_1_n_1 ,\nco_ctr_reg[8]_i_1_n_2 ,\nco_ctr_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI(nco_frequency[5:2]),
        .O({\nco_ctr_reg[8]_i_1_n_4 ,\nco_ctr_reg[8]_i_1_n_5 ,\nco_ctr_reg[8]_i_1_n_6 ,\nco_ctr_reg[8]_i_1_n_7 }),
        .S({\nco_ctr[8]_i_2_n_0 ,\nco_ctr[8]_i_3_n_0 ,\nco_ctr[8]_i_4_n_0 ,\nco_ctr[8]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \nco_ctr_reg[9] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\nco_ctr_reg[8]_i_1_n_6 ),
        .Q(\nco_ctr_reg_n_0_[9] ),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    nco_msb_d_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(nco_msb),
        .Q(nco_msb_d),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    nco_msb_reg_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(p_0_in),
        .Q(nco_msb),
        .R(reset));
  LUT2 #(
    .INIT(4'h2)) 
    nco_tick_i_1
       (.I0(nco_msb),
        .I1(nco_msb_d),
        .O(nco_tick0));
  FDRE #(
    .INIT(1'b0)) 
    nco_tick_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(nco_tick0),
        .Q(nco_tick),
        .R(reset));
  LUT6 #(
    .INIT(64'hAAAAABAAAAAAAAAA)) 
    \phase_error_reg[19]_i_1 
       (.I0(reset),
        .I1(internal_pps_reg_i_3_n_0),
        .I2(us_local[15]),
        .I3(clk_1mhz_en),
        .I4(pps_valid),
        .I5(internal_pps_reg_i_2_n_0),
        .O(\phase_error_reg[19]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \phase_error_reg[19]_i_2 
       (.I0(pps_valid),
        .I1(clk_1mhz_en),
        .O(phase_error_reg));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[0] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[0]),
        .Q(phase_error[0]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[10] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[10]),
        .Q(phase_error[10]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[11] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[11]),
        .Q(phase_error[11]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[12] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[12]),
        .Q(phase_error[12]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[13] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[13]),
        .Q(phase_error[13]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[14] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[14]),
        .Q(phase_error[14]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[15] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[15]),
        .Q(phase_error[15]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[16] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[16]),
        .Q(phase_error[16]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[17] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[17]),
        .Q(phase_error[17]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[18] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[18]),
        .Q(phase_error[18]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[19] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[19]),
        .Q(phase_error[19]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[1] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[1]),
        .Q(phase_error[1]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[2] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[2]),
        .Q(phase_error[2]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[3] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[3]),
        .Q(phase_error[3]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[4] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[4]),
        .Q(phase_error[4]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[5] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[5]),
        .Q(phase_error[5]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[6] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[6]),
        .Q(phase_error[6]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[7] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[7]),
        .Q(phase_error[7]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[8] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[8]),
        .Q(phase_error[8]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \phase_error_reg_reg[9] 
       (.C(sys_clk),
        .CE(phase_error_reg),
        .D(us_local[9]),
        .Q(phase_error[9]),
        .R(\phase_error_reg[19]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[13]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[13]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[13]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[13]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[13]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[13]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[13]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[13]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[13]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[7]),
        .O(\phase_step[13]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[13]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[6]),
        .O(\phase_step[13]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[13]_i_8 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[5]),
        .O(\phase_step[13]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[13]_i_9 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[4]),
        .O(\phase_step[13]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[17]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[17]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[17]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[17]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[17]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[17]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[17]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[17]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[17]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[11]),
        .O(\phase_step[17]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[17]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[10]),
        .O(\phase_step[17]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[17]_i_8 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[9]),
        .O(\phase_step[17]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[17]_i_9 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[8]),
        .O(\phase_step[17]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[21]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[21]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[21]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[21]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[21]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[21]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[21]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[21]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[21]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[15]),
        .O(\phase_step[21]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[21]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[14]),
        .O(\phase_step[21]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[21]_i_8 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[13]),
        .O(\phase_step[21]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[21]_i_9 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[12]),
        .O(\phase_step[21]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[25]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[25]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[25]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[25]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[25]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[25]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[25]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[25]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[25]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[19]),
        .O(\phase_step[25]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[25]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[18]),
        .O(\phase_step[25]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[25]_i_8 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[17]),
        .O(\phase_step[25]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[25]_i_9 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[16]),
        .O(\phase_step[25]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[29]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[29]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[29]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[29]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[29]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[29]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[29]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[29]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[29]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[23]),
        .O(\phase_step[29]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[29]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[22]),
        .O(\phase_step[29]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[29]_i_8 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[21]),
        .O(\phase_step[29]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[29]_i_9 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[20]),
        .O(\phase_step[29]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \phase_step[31]_i_1 
       (.I0(pps_valid),
        .I1(detector_err_d),
        .O(phase_step));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[31]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(in));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[31]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[25]),
        .O(\phase_step[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[31]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[24]),
        .O(\phase_step[31]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[9]_i_2 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[9]_i_2_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[9]_i_3 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[9]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[9]_i_4 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .O(\phase_step[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[9]_i_5 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[3]),
        .O(\phase_step[9]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[9]_i_6 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[2]),
        .O(\phase_step[9]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \phase_step[9]_i_7 
       (.I0(\detector_err_d_reg_n_0_[1] ),
        .I1(nco_frequency[1]),
        .O(\phase_step[9]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \phase_step[9]_i_8 
       (.I0(nco_frequency[0]),
        .O(\phase_step[9]_i_8_n_0 ));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[10] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[13]_i_1_n_7 ),
        .Q(nco_frequency[4]),
        .S(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[11] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[13]_i_1_n_6 ),
        .Q(nco_frequency[5]),
        .S(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[12] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[13]_i_1_n_5 ),
        .Q(nco_frequency[6]),
        .S(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[13] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[13]_i_1_n_4 ),
        .Q(nco_frequency[7]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[13]_i_1 
       (.CI(\phase_step_reg[9]_i_1_n_0 ),
        .CO({\phase_step_reg[13]_i_1_n_0 ,\phase_step_reg[13]_i_1_n_1 ,\phase_step_reg[13]_i_1_n_2 ,\phase_step_reg[13]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[13]_i_2_n_0 ,\phase_step[13]_i_3_n_0 ,\phase_step[13]_i_4_n_0 ,\phase_step[13]_i_5_n_0 }),
        .O({\phase_step_reg[13]_i_1_n_4 ,\phase_step_reg[13]_i_1_n_5 ,\phase_step_reg[13]_i_1_n_6 ,\phase_step_reg[13]_i_1_n_7 }),
        .S({\phase_step[13]_i_6_n_0 ,\phase_step[13]_i_7_n_0 ,\phase_step[13]_i_8_n_0 ,\phase_step[13]_i_9_n_0 }));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[14] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[17]_i_1_n_7 ),
        .Q(nco_frequency[8]),
        .S(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[15] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[17]_i_1_n_6 ),
        .Q(nco_frequency[9]),
        .R(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[16] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[17]_i_1_n_5 ),
        .Q(nco_frequency[10]),
        .S(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[17] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[17]_i_1_n_4 ),
        .Q(nco_frequency[11]),
        .S(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[17]_i_1 
       (.CI(\phase_step_reg[13]_i_1_n_0 ),
        .CO({\phase_step_reg[17]_i_1_n_0 ,\phase_step_reg[17]_i_1_n_1 ,\phase_step_reg[17]_i_1_n_2 ,\phase_step_reg[17]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[17]_i_2_n_0 ,\phase_step[17]_i_3_n_0 ,\phase_step[17]_i_4_n_0 ,\phase_step[17]_i_5_n_0 }),
        .O({\phase_step_reg[17]_i_1_n_4 ,\phase_step_reg[17]_i_1_n_5 ,\phase_step_reg[17]_i_1_n_6 ,\phase_step_reg[17]_i_1_n_7 }),
        .S({\phase_step[17]_i_6_n_0 ,\phase_step[17]_i_7_n_0 ,\phase_step[17]_i_8_n_0 ,\phase_step[17]_i_9_n_0 }));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[18] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[21]_i_1_n_7 ),
        .Q(nco_frequency[12]),
        .S(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[19] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[21]_i_1_n_6 ),
        .Q(nco_frequency[13]),
        .S(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[20] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[21]_i_1_n_5 ),
        .Q(nco_frequency[14]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[21] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[21]_i_1_n_4 ),
        .Q(nco_frequency[15]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[21]_i_1 
       (.CI(\phase_step_reg[17]_i_1_n_0 ),
        .CO({\phase_step_reg[21]_i_1_n_0 ,\phase_step_reg[21]_i_1_n_1 ,\phase_step_reg[21]_i_1_n_2 ,\phase_step_reg[21]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[21]_i_2_n_0 ,\phase_step[21]_i_3_n_0 ,\phase_step[21]_i_4_n_0 ,\phase_step[21]_i_5_n_0 }),
        .O({\phase_step_reg[21]_i_1_n_4 ,\phase_step_reg[21]_i_1_n_5 ,\phase_step_reg[21]_i_1_n_6 ,\phase_step_reg[21]_i_1_n_7 }),
        .S({\phase_step[21]_i_6_n_0 ,\phase_step[21]_i_7_n_0 ,\phase_step[21]_i_8_n_0 ,\phase_step[21]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[22] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[25]_i_1_n_7 ),
        .Q(nco_frequency[16]),
        .R(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[23] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[25]_i_1_n_6 ),
        .Q(nco_frequency[17]),
        .S(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[24] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[25]_i_1_n_5 ),
        .Q(nco_frequency[18]),
        .R(reset));
  FDSE #(
    .INIT(1'b1)) 
    \phase_step_reg[25] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[25]_i_1_n_4 ),
        .Q(nco_frequency[19]),
        .S(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[25]_i_1 
       (.CI(\phase_step_reg[21]_i_1_n_0 ),
        .CO({\phase_step_reg[25]_i_1_n_0 ,\phase_step_reg[25]_i_1_n_1 ,\phase_step_reg[25]_i_1_n_2 ,\phase_step_reg[25]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[25]_i_2_n_0 ,\phase_step[25]_i_3_n_0 ,\phase_step[25]_i_4_n_0 ,\phase_step[25]_i_5_n_0 }),
        .O({\phase_step_reg[25]_i_1_n_4 ,\phase_step_reg[25]_i_1_n_5 ,\phase_step_reg[25]_i_1_n_6 ,\phase_step_reg[25]_i_1_n_7 }),
        .S({\phase_step[25]_i_6_n_0 ,\phase_step[25]_i_7_n_0 ,\phase_step[25]_i_8_n_0 ,\phase_step[25]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[26] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[29]_i_1_n_7 ),
        .Q(nco_frequency[20]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[27] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[29]_i_1_n_6 ),
        .Q(nco_frequency[21]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[28] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[29]_i_1_n_5 ),
        .Q(nco_frequency[22]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[29] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[29]_i_1_n_4 ),
        .Q(nco_frequency[23]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[29]_i_1 
       (.CI(\phase_step_reg[25]_i_1_n_0 ),
        .CO({\phase_step_reg[29]_i_1_n_0 ,\phase_step_reg[29]_i_1_n_1 ,\phase_step_reg[29]_i_1_n_2 ,\phase_step_reg[29]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[29]_i_2_n_0 ,\phase_step[29]_i_3_n_0 ,\phase_step[29]_i_4_n_0 ,\phase_step[29]_i_5_n_0 }),
        .O({\phase_step_reg[29]_i_1_n_4 ,\phase_step_reg[29]_i_1_n_5 ,\phase_step_reg[29]_i_1_n_6 ,\phase_step_reg[29]_i_1_n_7 }),
        .S({\phase_step[29]_i_6_n_0 ,\phase_step[29]_i_7_n_0 ,\phase_step[29]_i_8_n_0 ,\phase_step[29]_i_9_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[30] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[31]_i_2_n_7 ),
        .Q(nco_frequency[24]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[31] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[31]_i_2_n_6 ),
        .Q(nco_frequency[25]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[31]_i_2 
       (.CI(\phase_step_reg[29]_i_1_n_0 ),
        .CO({\NLW_phase_step_reg[31]_i_2_CO_UNCONNECTED [3:1],\phase_step_reg[31]_i_2_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,in}),
        .O({\NLW_phase_step_reg[31]_i_2_O_UNCONNECTED [3:2],\phase_step_reg[31]_i_2_n_6 ,\phase_step_reg[31]_i_2_n_7 }),
        .S({1'b0,1'b0,\phase_step[31]_i_4_n_0 ,\phase_step[31]_i_5_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[6] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[9]_i_1_n_7 ),
        .Q(nco_frequency[0]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[7] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[9]_i_1_n_6 ),
        .Q(nco_frequency[1]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[8] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[9]_i_1_n_5 ),
        .Q(nco_frequency[2]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \phase_step_reg[9] 
       (.C(sys_clk),
        .CE(phase_step),
        .D(\phase_step_reg[9]_i_1_n_4 ),
        .Q(nco_frequency[3]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \phase_step_reg[9]_i_1 
       (.CI(1'b0),
        .CO({\phase_step_reg[9]_i_1_n_0 ,\phase_step_reg[9]_i_1_n_1 ,\phase_step_reg[9]_i_1_n_2 ,\phase_step_reg[9]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({\phase_step[9]_i_2_n_0 ,\phase_step[9]_i_3_n_0 ,\phase_step[9]_i_4_n_0 ,1'b1}),
        .O({\phase_step_reg[9]_i_1_n_4 ,\phase_step_reg[9]_i_1_n_5 ,\phase_step_reg[9]_i_1_n_6 ,\phase_step_reg[9]_i_1_n_7 }),
        .S({\phase_step[9]_i_5_n_0 ,\phase_step[9]_i_6_n_0 ,\phase_step[9]_i_7_n_0 ,\phase_step[9]_i_8_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry
       (.CI(1'b0),
        .CO({plusOp_carry_n_0,plusOp_carry_n_1,plusOp_carry_n_2,plusOp_carry_n_3}),
        .CYINIT(us_local[0]),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S(us_local[4:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__0
       (.CI(plusOp_carry_n_0),
        .CO({plusOp_carry__0_n_0,plusOp_carry__0_n_1,plusOp_carry__0_n_2,plusOp_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S(us_local[8:5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__1
       (.CI(plusOp_carry__0_n_0),
        .CO({plusOp_carry__1_n_0,plusOp_carry__1_n_1,plusOp_carry__1_n_2,plusOp_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S(us_local[12:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__2
       (.CI(plusOp_carry__1_n_0),
        .CO({plusOp_carry__2_n_0,plusOp_carry__2_n_1,plusOp_carry__2_n_2,plusOp_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S(us_local[16:13]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 plusOp_carry__3
       (.CI(plusOp_carry__2_n_0),
        .CO({NLW_plusOp_carry__3_CO_UNCONNECTED[3:2],plusOp_carry__3_n_2,plusOp_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_plusOp_carry__3_O_UNCONNECTED[3],data0[19:17]}),
        .S({1'b0,us_local[19:17]}));
  LUT1 #(
    .INIT(2'h1)) 
    \us_counter[3]_i_2 
       (.I0(current_time[0]),
        .O(\us_counter[3]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[0] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[3]_i_1_n_7 ),
        .Q(current_time[0]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[10] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[11]_i_1_n_5 ),
        .Q(current_time[10]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[11] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[11]_i_1_n_4 ),
        .Q(current_time[11]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[11]_i_1 
       (.CI(\us_counter_reg[7]_i_1_n_0 ),
        .CO({\us_counter_reg[11]_i_1_n_0 ,\us_counter_reg[11]_i_1_n_1 ,\us_counter_reg[11]_i_1_n_2 ,\us_counter_reg[11]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[11]_i_1_n_4 ,\us_counter_reg[11]_i_1_n_5 ,\us_counter_reg[11]_i_1_n_6 ,\us_counter_reg[11]_i_1_n_7 }),
        .S(current_time[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[12] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[15]_i_1_n_7 ),
        .Q(current_time[12]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[13] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[15]_i_1_n_6 ),
        .Q(current_time[13]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[14] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[15]_i_1_n_5 ),
        .Q(current_time[14]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[15] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[15]_i_1_n_4 ),
        .Q(current_time[15]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[15]_i_1 
       (.CI(\us_counter_reg[11]_i_1_n_0 ),
        .CO({\us_counter_reg[15]_i_1_n_0 ,\us_counter_reg[15]_i_1_n_1 ,\us_counter_reg[15]_i_1_n_2 ,\us_counter_reg[15]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[15]_i_1_n_4 ,\us_counter_reg[15]_i_1_n_5 ,\us_counter_reg[15]_i_1_n_6 ,\us_counter_reg[15]_i_1_n_7 }),
        .S(current_time[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[16] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[19]_i_1_n_7 ),
        .Q(current_time[16]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[17] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[19]_i_1_n_6 ),
        .Q(current_time[17]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[18] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[19]_i_1_n_5 ),
        .Q(current_time[18]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[19] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[19]_i_1_n_4 ),
        .Q(current_time[19]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[19]_i_1 
       (.CI(\us_counter_reg[15]_i_1_n_0 ),
        .CO({\us_counter_reg[19]_i_1_n_0 ,\us_counter_reg[19]_i_1_n_1 ,\us_counter_reg[19]_i_1_n_2 ,\us_counter_reg[19]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[19]_i_1_n_4 ,\us_counter_reg[19]_i_1_n_5 ,\us_counter_reg[19]_i_1_n_6 ,\us_counter_reg[19]_i_1_n_7 }),
        .S(current_time[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[1] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[3]_i_1_n_6 ),
        .Q(current_time[1]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[20] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[23]_i_1_n_7 ),
        .Q(current_time[20]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[21] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[23]_i_1_n_6 ),
        .Q(current_time[21]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[22] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[23]_i_1_n_5 ),
        .Q(current_time[22]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[23] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[23]_i_1_n_4 ),
        .Q(current_time[23]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[23]_i_1 
       (.CI(\us_counter_reg[19]_i_1_n_0 ),
        .CO({\us_counter_reg[23]_i_1_n_0 ,\us_counter_reg[23]_i_1_n_1 ,\us_counter_reg[23]_i_1_n_2 ,\us_counter_reg[23]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[23]_i_1_n_4 ,\us_counter_reg[23]_i_1_n_5 ,\us_counter_reg[23]_i_1_n_6 ,\us_counter_reg[23]_i_1_n_7 }),
        .S(current_time[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[24] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[27]_i_1_n_7 ),
        .Q(current_time[24]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[25] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[27]_i_1_n_6 ),
        .Q(current_time[25]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[26] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[27]_i_1_n_5 ),
        .Q(current_time[26]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[27] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[27]_i_1_n_4 ),
        .Q(current_time[27]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[27]_i_1 
       (.CI(\us_counter_reg[23]_i_1_n_0 ),
        .CO({\us_counter_reg[27]_i_1_n_0 ,\us_counter_reg[27]_i_1_n_1 ,\us_counter_reg[27]_i_1_n_2 ,\us_counter_reg[27]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[27]_i_1_n_4 ,\us_counter_reg[27]_i_1_n_5 ,\us_counter_reg[27]_i_1_n_6 ,\us_counter_reg[27]_i_1_n_7 }),
        .S(current_time[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[28] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[31]_i_1_n_7 ),
        .Q(current_time[28]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[29] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[31]_i_1_n_6 ),
        .Q(current_time[29]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[2] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[3]_i_1_n_5 ),
        .Q(current_time[2]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[30] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[31]_i_1_n_5 ),
        .Q(current_time[30]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[31] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[31]_i_1_n_4 ),
        .Q(current_time[31]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[31]_i_1 
       (.CI(\us_counter_reg[27]_i_1_n_0 ),
        .CO({\us_counter_reg[31]_i_1_n_0 ,\us_counter_reg[31]_i_1_n_1 ,\us_counter_reg[31]_i_1_n_2 ,\us_counter_reg[31]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[31]_i_1_n_4 ,\us_counter_reg[31]_i_1_n_5 ,\us_counter_reg[31]_i_1_n_6 ,\us_counter_reg[31]_i_1_n_7 }),
        .S(current_time[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[32] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[35]_i_1_n_7 ),
        .Q(current_time[32]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[33] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[35]_i_1_n_6 ),
        .Q(current_time[33]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[34] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[35]_i_1_n_5 ),
        .Q(current_time[34]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[35] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[35]_i_1_n_4 ),
        .Q(current_time[35]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[35]_i_1 
       (.CI(\us_counter_reg[31]_i_1_n_0 ),
        .CO({\us_counter_reg[35]_i_1_n_0 ,\us_counter_reg[35]_i_1_n_1 ,\us_counter_reg[35]_i_1_n_2 ,\us_counter_reg[35]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[35]_i_1_n_4 ,\us_counter_reg[35]_i_1_n_5 ,\us_counter_reg[35]_i_1_n_6 ,\us_counter_reg[35]_i_1_n_7 }),
        .S(current_time[35:32]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[36] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[39]_i_1_n_7 ),
        .Q(current_time[36]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[37] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[39]_i_1_n_6 ),
        .Q(current_time[37]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[38] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[39]_i_1_n_5 ),
        .Q(current_time[38]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[39] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[39]_i_1_n_4 ),
        .Q(current_time[39]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[39]_i_1 
       (.CI(\us_counter_reg[35]_i_1_n_0 ),
        .CO({\us_counter_reg[39]_i_1_n_0 ,\us_counter_reg[39]_i_1_n_1 ,\us_counter_reg[39]_i_1_n_2 ,\us_counter_reg[39]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[39]_i_1_n_4 ,\us_counter_reg[39]_i_1_n_5 ,\us_counter_reg[39]_i_1_n_6 ,\us_counter_reg[39]_i_1_n_7 }),
        .S(current_time[39:36]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[3] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[3]_i_1_n_4 ),
        .Q(current_time[3]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[3]_i_1 
       (.CI(1'b0),
        .CO({\us_counter_reg[3]_i_1_n_0 ,\us_counter_reg[3]_i_1_n_1 ,\us_counter_reg[3]_i_1_n_2 ,\us_counter_reg[3]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\us_counter_reg[3]_i_1_n_4 ,\us_counter_reg[3]_i_1_n_5 ,\us_counter_reg[3]_i_1_n_6 ,\us_counter_reg[3]_i_1_n_7 }),
        .S({current_time[3:1],\us_counter[3]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[40] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[43]_i_1_n_7 ),
        .Q(current_time[40]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[41] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[43]_i_1_n_6 ),
        .Q(current_time[41]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[42] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[43]_i_1_n_5 ),
        .Q(current_time[42]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[43] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[43]_i_1_n_4 ),
        .Q(current_time[43]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[43]_i_1 
       (.CI(\us_counter_reg[39]_i_1_n_0 ),
        .CO({\us_counter_reg[43]_i_1_n_0 ,\us_counter_reg[43]_i_1_n_1 ,\us_counter_reg[43]_i_1_n_2 ,\us_counter_reg[43]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[43]_i_1_n_4 ,\us_counter_reg[43]_i_1_n_5 ,\us_counter_reg[43]_i_1_n_6 ,\us_counter_reg[43]_i_1_n_7 }),
        .S(current_time[43:40]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[44] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[47]_i_1_n_7 ),
        .Q(current_time[44]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[45] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[47]_i_1_n_6 ),
        .Q(current_time[45]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[46] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[47]_i_1_n_5 ),
        .Q(current_time[46]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[47] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[47]_i_1_n_4 ),
        .Q(current_time[47]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[47]_i_1 
       (.CI(\us_counter_reg[43]_i_1_n_0 ),
        .CO({\us_counter_reg[47]_i_1_n_0 ,\us_counter_reg[47]_i_1_n_1 ,\us_counter_reg[47]_i_1_n_2 ,\us_counter_reg[47]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[47]_i_1_n_4 ,\us_counter_reg[47]_i_1_n_5 ,\us_counter_reg[47]_i_1_n_6 ,\us_counter_reg[47]_i_1_n_7 }),
        .S(current_time[47:44]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[48] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[51]_i_1_n_7 ),
        .Q(current_time[48]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[49] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[51]_i_1_n_6 ),
        .Q(current_time[49]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[4] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[7]_i_1_n_7 ),
        .Q(current_time[4]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[50] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[51]_i_1_n_5 ),
        .Q(current_time[50]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[51] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[51]_i_1_n_4 ),
        .Q(current_time[51]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[51]_i_1 
       (.CI(\us_counter_reg[47]_i_1_n_0 ),
        .CO({\us_counter_reg[51]_i_1_n_0 ,\us_counter_reg[51]_i_1_n_1 ,\us_counter_reg[51]_i_1_n_2 ,\us_counter_reg[51]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[51]_i_1_n_4 ,\us_counter_reg[51]_i_1_n_5 ,\us_counter_reg[51]_i_1_n_6 ,\us_counter_reg[51]_i_1_n_7 }),
        .S(current_time[51:48]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[52] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[55]_i_1_n_7 ),
        .Q(current_time[52]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[53] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[55]_i_1_n_6 ),
        .Q(current_time[53]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[54] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[55]_i_1_n_5 ),
        .Q(current_time[54]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[55] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[55]_i_1_n_4 ),
        .Q(current_time[55]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[55]_i_1 
       (.CI(\us_counter_reg[51]_i_1_n_0 ),
        .CO({\us_counter_reg[55]_i_1_n_0 ,\us_counter_reg[55]_i_1_n_1 ,\us_counter_reg[55]_i_1_n_2 ,\us_counter_reg[55]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[55]_i_1_n_4 ,\us_counter_reg[55]_i_1_n_5 ,\us_counter_reg[55]_i_1_n_6 ,\us_counter_reg[55]_i_1_n_7 }),
        .S(current_time[55:52]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[56] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[59]_i_1_n_7 ),
        .Q(current_time[56]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[57] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[59]_i_1_n_6 ),
        .Q(current_time[57]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[58] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[59]_i_1_n_5 ),
        .Q(current_time[58]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[59] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[59]_i_1_n_4 ),
        .Q(current_time[59]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[59]_i_1 
       (.CI(\us_counter_reg[55]_i_1_n_0 ),
        .CO({\us_counter_reg[59]_i_1_n_0 ,\us_counter_reg[59]_i_1_n_1 ,\us_counter_reg[59]_i_1_n_2 ,\us_counter_reg[59]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[59]_i_1_n_4 ,\us_counter_reg[59]_i_1_n_5 ,\us_counter_reg[59]_i_1_n_6 ,\us_counter_reg[59]_i_1_n_7 }),
        .S(current_time[59:56]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[5] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[7]_i_1_n_6 ),
        .Q(current_time[5]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[60] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[63]_i_1_n_7 ),
        .Q(current_time[60]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[61] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[63]_i_1_n_6 ),
        .Q(current_time[61]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[62] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[63]_i_1_n_5 ),
        .Q(current_time[62]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[63] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[63]_i_1_n_4 ),
        .Q(current_time[63]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[63]_i_1 
       (.CI(\us_counter_reg[59]_i_1_n_0 ),
        .CO({\NLW_us_counter_reg[63]_i_1_CO_UNCONNECTED [3],\us_counter_reg[63]_i_1_n_1 ,\us_counter_reg[63]_i_1_n_2 ,\us_counter_reg[63]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[63]_i_1_n_4 ,\us_counter_reg[63]_i_1_n_5 ,\us_counter_reg[63]_i_1_n_6 ,\us_counter_reg[63]_i_1_n_7 }),
        .S(current_time[63:60]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[6] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[7]_i_1_n_5 ),
        .Q(current_time[6]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[7] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[7]_i_1_n_4 ),
        .Q(current_time[7]),
        .R(reset));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \us_counter_reg[7]_i_1 
       (.CI(\us_counter_reg[3]_i_1_n_0 ),
        .CO({\us_counter_reg[7]_i_1_n_0 ,\us_counter_reg[7]_i_1_n_1 ,\us_counter_reg[7]_i_1_n_2 ,\us_counter_reg[7]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\us_counter_reg[7]_i_1_n_4 ,\us_counter_reg[7]_i_1_n_5 ,\us_counter_reg[7]_i_1_n_6 ,\us_counter_reg[7]_i_1_n_7 }),
        .S(current_time[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[8] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[11]_i_1_n_7 ),
        .Q(current_time[8]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_counter_reg[9] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(\us_counter_reg[11]_i_1_n_6 ),
        .Q(current_time[9]),
        .R(reset));
  LUT1 #(
    .INIT(2'h1)) 
    \us_local[0]_i_1 
       (.I0(us_local[0]),
        .O(us_local_0[0]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[10]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[10]),
        .O(us_local_0[10]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[11]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[11]),
        .O(us_local_0[11]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[12]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[12]),
        .O(us_local_0[12]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[13]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[13]),
        .O(us_local_0[13]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[14]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[14]),
        .O(us_local_0[14]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[15]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[15]),
        .O(us_local_0[15]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[16]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[16]),
        .O(us_local_0[16]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[17]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[17]),
        .O(us_local_0[17]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[18]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[18]),
        .O(us_local_0[18]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[19]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[19]),
        .O(us_local_0[19]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hFD)) 
    \us_local[19]_i_2 
       (.I0(us_local[14]),
        .I1(us_local[11]),
        .I2(us_local[13]),
        .O(\us_local[19]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \us_local[19]_i_3 
       (.I0(us_local[16]),
        .I1(us_local[12]),
        .I2(us_local[18]),
        .I3(us_local[6]),
        .O(\us_local[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \us_local[19]_i_4 
       (.I0(us_local[17]),
        .I1(us_local[19]),
        .I2(us_local[10]),
        .I3(us_local[9]),
        .I4(us_local[7]),
        .I5(us_local[8]),
        .O(\us_local[19]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[1]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[1]),
        .O(us_local_0[1]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[2]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[2]),
        .O(us_local_0[2]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[3]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[3]),
        .O(us_local_0[3]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[4]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[4]),
        .O(us_local_0[4]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[5]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[5]),
        .O(us_local_0[5]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[6]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[6]),
        .O(us_local_0[6]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[7]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[7]),
        .O(us_local_0[7]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[8]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[8]),
        .O(us_local_0[8]));
  LUT6 #(
    .INIT(64'hFFFFFFEF00000000)) 
    \us_local[9]_i_1 
       (.I0(\us_local[19]_i_2_n_0 ),
        .I1(\us_local[19]_i_3_n_0 ),
        .I2(\us_local[19]_i_4_n_0 ),
        .I3(internal_pps_reg_i_3_n_0),
        .I4(us_local[15]),
        .I5(data0[9]),
        .O(us_local_0[9]));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[0] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[0]),
        .Q(us_local[0]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[10] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[10]),
        .Q(us_local[10]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[11] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[11]),
        .Q(us_local[11]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[12] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[12]),
        .Q(us_local[12]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[13] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[13]),
        .Q(us_local[13]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[14] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[14]),
        .Q(us_local[14]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[15] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[15]),
        .Q(us_local[15]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[16] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[16]),
        .Q(us_local[16]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[17] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[17]),
        .Q(us_local[17]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[18] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[18]),
        .Q(us_local[18]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[19] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[19]),
        .Q(us_local[19]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[1] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[1]),
        .Q(us_local[1]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[2] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[2]),
        .Q(us_local[2]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[3] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[3]),
        .Q(us_local[3]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[4] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[4]),
        .Q(us_local[4]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[5] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[5]),
        .Q(us_local[5]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[6] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[6]),
        .Q(us_local[6]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[7] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[7]),
        .Q(us_local[7]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[8] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[8]),
        .Q(us_local[8]),
        .R(reset));
  FDRE #(
    .INIT(1'b0)) 
    \us_local_reg[9] 
       (.C(sys_clk),
        .CE(clk_1mhz_en),
        .D(us_local_0[9]),
        .Q(us_local[9]),
        .R(reset));
endmodule

(* ORIG_REF_NAME = "logic_phase_detector" *) 
module board_hardware_pll_0_2_logic_phase_detector
   (D,
    sys_clk,
    clk_1mhz_en,
    pps_valid,
    internal_pps);
  output [1:0]D;
  input sys_clk;
  input clk_1mhz_en;
  input pps_valid;
  input internal_pps;

  wire [1:0]D;
  wire agreed_output_i_1_n_0;
  wire agreed_output_reg_n_0;
  wire clk_1mhz_en;
  wire internal_pps;
  wire \o_err[0]_i_1_n_0 ;
  wire \o_err[1]_i_1_n_0 ;
  wire pps_valid;
  wire sys_clk;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'hFD80)) 
    agreed_output_i_1
       (.I0(clk_1mhz_en),
        .I1(pps_valid),
        .I2(internal_pps),
        .I3(agreed_output_reg_n_0),
        .O(agreed_output_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    agreed_output_reg
       (.C(sys_clk),
        .CE(1'b1),
        .D(agreed_output_i_1_n_0),
        .Q(agreed_output_reg_n_0),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h6F60)) 
    \o_err[0]_i_1 
       (.I0(internal_pps),
        .I1(pps_valid),
        .I2(clk_1mhz_en),
        .I3(D[0]),
        .O(\o_err[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h24FF2400)) 
    \o_err[1]_i_1 
       (.I0(agreed_output_reg_n_0),
        .I1(internal_pps),
        .I2(pps_valid),
        .I3(clk_1mhz_en),
        .I4(D[1]),
        .O(\o_err[1]_i_1_n_0 ));
  FDRE \o_err_reg[0] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\o_err[0]_i_1_n_0 ),
        .Q(D[0]),
        .R(1'b0));
  FDRE \o_err_reg[1] 
       (.C(sys_clk),
        .CE(1'b1),
        .D(\o_err[1]_i_1_n_0 ),
        .Q(D[1]),
        .R(1'b0));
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
