//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Mon Nov 30 05:35:15 2026
//Host        : xcoapps66 running 64-bit Ubuntu 20.04.6 LTS
//Command     : generate_target top_led_wrapper.bd
//Design      : top_led_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module top_led_wrapper
   (Dout_0,
    Dout_1,
    Dout_2,
    Dout_3,
    ext_reset_in_0,
    lpddr5_Controller_c0_ca,
    lpddr5_Controller_c0_ck_c,
    lpddr5_Controller_c0_ck_t,
    lpddr5_Controller_c0_cs,
    lpddr5_Controller_c0_dmi,
    lpddr5_Controller_c0_dq,
    lpddr5_Controller_c0_rdqs_c,
    lpddr5_Controller_c0_rdqs_t,
    lpddr5_Controller_c0_reset_n,
    lpddr5_Controller_c0_wck_c,
    lpddr5_Controller_c0_wck_t,
    lpddr5_clk0_1_clk_n,
    lpddr5_clk0_1_clk_p);
  output [0:0]Dout_0;
  output [0:0]Dout_1;
  output [0:0]Dout_2;
  output [0:0]Dout_3;
  input ext_reset_in_0;
  output [6:0]lpddr5_Controller_c0_ca;
  output lpddr5_Controller_c0_ck_c;
  output lpddr5_Controller_c0_ck_t;
  output [1:0]lpddr5_Controller_c0_cs;
  inout [3:0]lpddr5_Controller_c0_dmi;
  inout [31:0]lpddr5_Controller_c0_dq;
  input [3:0]lpddr5_Controller_c0_rdqs_c;
  input [3:0]lpddr5_Controller_c0_rdqs_t;
  output lpddr5_Controller_c0_reset_n;
  output [3:0]lpddr5_Controller_c0_wck_c;
  output [3:0]lpddr5_Controller_c0_wck_t;
  input lpddr5_clk0_1_clk_n;
  input lpddr5_clk0_1_clk_p;

  wire [0:0]Dout_0;
  wire [0:0]Dout_1;
  wire [0:0]Dout_2;
  wire [0:0]Dout_3;
  wire ext_reset_in_0;
  wire [6:0]lpddr5_Controller_c0_ca;
  wire lpddr5_Controller_c0_ck_c;
  wire lpddr5_Controller_c0_ck_t;
  wire [1:0]lpddr5_Controller_c0_cs;
  wire [3:0]lpddr5_Controller_c0_dmi;
  wire [31:0]lpddr5_Controller_c0_dq;
  wire [3:0]lpddr5_Controller_c0_rdqs_c;
  wire [3:0]lpddr5_Controller_c0_rdqs_t;
  wire lpddr5_Controller_c0_reset_n;
  wire [3:0]lpddr5_Controller_c0_wck_c;
  wire [3:0]lpddr5_Controller_c0_wck_t;
  wire lpddr5_clk0_1_clk_n;
  wire lpddr5_clk0_1_clk_p;

  top_led top_led_i
       (.Dout_0(Dout_0),
        .Dout_1(Dout_1),
        .Dout_2(Dout_2),
        .Dout_3(Dout_3),
        .ext_reset_in_0(ext_reset_in_0),
        .lpddr5_Controller_c0_ca(lpddr5_Controller_c0_ca),
        .lpddr5_Controller_c0_ck_c(lpddr5_Controller_c0_ck_c),
        .lpddr5_Controller_c0_ck_t(lpddr5_Controller_c0_ck_t),
        .lpddr5_Controller_c0_cs(lpddr5_Controller_c0_cs),
        .lpddr5_Controller_c0_dmi(lpddr5_Controller_c0_dmi),
        .lpddr5_Controller_c0_dq(lpddr5_Controller_c0_dq),
        .lpddr5_Controller_c0_rdqs_c(lpddr5_Controller_c0_rdqs_c),
        .lpddr5_Controller_c0_rdqs_t(lpddr5_Controller_c0_rdqs_t),
        .lpddr5_Controller_c0_reset_n(lpddr5_Controller_c0_reset_n),
        .lpddr5_Controller_c0_wck_c(lpddr5_Controller_c0_wck_c),
        .lpddr5_Controller_c0_wck_t(lpddr5_Controller_c0_wck_t),
        .lpddr5_clk0_1_clk_n(lpddr5_clk0_1_clk_n),
        .lpddr5_clk0_1_clk_p(lpddr5_clk0_1_clk_p));
endmodule
