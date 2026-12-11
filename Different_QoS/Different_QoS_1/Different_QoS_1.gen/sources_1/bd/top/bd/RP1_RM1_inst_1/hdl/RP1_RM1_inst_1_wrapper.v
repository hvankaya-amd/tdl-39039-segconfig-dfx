//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Dec  8 21:44:03 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP1_RM1_inst_1_wrapper.bd
//Design      : RP1_RM1_inst_1_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RP1_RM1_inst_1_wrapper
   (Q_0,
    S00_INI_0_internoc,
    aclk0_0,
    s_axi_aresetn_0);
  output [15:0]Q_0;
  input [0:0]S00_INI_0_internoc;
  input aclk0_0;
  input s_axi_aresetn_0;

  wire [15:0]Q_0;
  wire [0:0]S00_INI_0_internoc;
  wire aclk0_0;
  wire s_axi_aresetn_0;

  RP1_RM1_inst_1 RP1_RM1_inst_1_i
       (.Q_0(Q_0),
        .S00_INI_0_internoc(S00_INI_0_internoc),
        .aclk0_0(aclk0_0),
        .s_axi_aresetn_0(s_axi_aresetn_0));
endmodule
