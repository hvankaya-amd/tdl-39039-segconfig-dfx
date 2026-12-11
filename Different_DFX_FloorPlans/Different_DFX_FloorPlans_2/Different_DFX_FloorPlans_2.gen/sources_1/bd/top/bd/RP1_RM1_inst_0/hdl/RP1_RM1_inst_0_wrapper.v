//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Tue Nov 10 22:16:23 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target RP1_RM1_inst_0_wrapper.bd
//Design      : RP1_RM1_inst_0_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module RP1_RM1_inst_0_wrapper
   (CE,
    Q_1,
    S00_INI_internoc,
    aclk0,
    s_axi_aresetn);
  output [0:0]CE;
  output [3:0]Q_1;
  input [0:0]S00_INI_internoc;
  input aclk0;
  input s_axi_aresetn;

  wire [0:0]CE;
  wire [3:0]Q_1;
  wire [0:0]S00_INI_internoc;
  wire aclk0;
  wire s_axi_aresetn;

  RP1_RM1_inst_0 RP1_RM1_inst_0_i
       (.CE(CE),
        .Q_1(Q_1),
        .S00_INI_internoc(S00_INI_internoc),
        .aclk0(aclk0),
        .s_axi_aresetn(s_axi_aresetn));
endmodule
