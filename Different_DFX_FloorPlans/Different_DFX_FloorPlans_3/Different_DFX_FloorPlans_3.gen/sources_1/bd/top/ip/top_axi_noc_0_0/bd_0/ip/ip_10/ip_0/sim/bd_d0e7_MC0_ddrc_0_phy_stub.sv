// (c) Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// (c) Copyright 2022-2026 Advanced Micro Devices, Inc. All rights reserved.
// 
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
// 
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
// 
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
// 
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
// 
// DO NOT MODIFY THIS FILE.


//------------------------------------------------------------------------------------
// Filename:    bd_d0e7_MC0_ddrc_0_phy_stub.sv
// Description: This HDL file is intended to be used with following simulators only:
//
//   Vivado Simulator (XSim)
//   Cadence Xcelium Simulator
//
//------------------------------------------------------------------------------------
`timescale 1ps/1ps

`ifdef XILINX_SIMULATOR

`ifndef XILINX_SIMULATOR_BITASBOOL
`define XILINX_SIMULATOR_BITASBOOL
typedef bit bit_as_bool;
`endif

(* SC_MODULE_EXPORT *)
module bd_d0e7_MC0_ddrc_0_phy (
  input bit_as_bool sys_clk_i,
  output bit [31 : 0] ch0_lpddr5_dq,
  input bit [3 : 0] ch0_lpddr5_rdqs_t,
  input bit [3 : 0] ch0_lpddr5_rdqs_c,
  output bit [6 : 0] ch0_lpddr5_ca,
  output bit [3 : 0] ch0_lpddr5_wck_t,
  output bit [3 : 0] ch0_lpddr5_wck_c,
  output bit [0 : 0] ch0_lpddr5_ck_t,
  output bit [0 : 0] ch0_lpddr5_ck_c,
  output bit [1 : 0] ch0_lpddr5_cs,
  output bit_as_bool ch0_lpddr5_reset_n,
  output bit [3 : 0] ch0_lpddr5_dmi,
  input bit [4 : 0] noc2dmc_valid_in_0,
  input bit [181 : 0] noc2dmc_data_in_0,
  output bit [4 : 0] noc2dmc_credit_rtn_0,
  input bit_as_bool noc2dmc_credit_rdy_0,
  input bit [1 : 0] noc2dmc_pdest_id_in_0,
  output bit [4 : 0] dmc2noc_valid_out_0,
  output bit [181 : 0] dmc2noc_data_out_0,
  input bit [4 : 0] dmc2noc_credit_rtn_0,
  output bit_as_bool dmc2noc_credit_rdy_0,
  output bit [1 : 0] dmc2noc_pdest_id_out_0,
  input bit [4 : 0] noc2dmc_valid_in_1,
  input bit [181 : 0] noc2dmc_data_in_1,
  output bit [4 : 0] noc2dmc_credit_rtn_1,
  input bit_as_bool noc2dmc_credit_rdy_1,
  input bit [1 : 0] noc2dmc_pdest_id_in_1,
  output bit [4 : 0] dmc2noc_valid_out_1,
  output bit [181 : 0] dmc2noc_data_out_1,
  input bit [4 : 0] dmc2noc_credit_rtn_1,
  output bit_as_bool dmc2noc_credit_rdy_1,
  output bit [1 : 0] dmc2noc_pdest_id_out_1,
  input bit_as_bool from_noc_0,
  input bit_as_bool from_noc_1
);
endmodule
`endif

`ifdef XCELIUM
(* XMSC_MODULE_EXPORT *)
module bd_d0e7_MC0_ddrc_0_phy (sys_clk_i,ch0_lpddr5_dq,ch0_lpddr5_rdqs_t,ch0_lpddr5_rdqs_c,ch0_lpddr5_ca,ch0_lpddr5_wck_t,ch0_lpddr5_wck_c,ch0_lpddr5_ck_t,ch0_lpddr5_ck_c,ch0_lpddr5_cs,ch0_lpddr5_reset_n,ch0_lpddr5_dmi,noc2dmc_valid_in_0,noc2dmc_data_in_0,noc2dmc_credit_rtn_0,noc2dmc_credit_rdy_0,noc2dmc_pdest_id_in_0,dmc2noc_valid_out_0,dmc2noc_data_out_0,dmc2noc_credit_rtn_0,dmc2noc_credit_rdy_0,dmc2noc_pdest_id_out_0,noc2dmc_valid_in_1,noc2dmc_data_in_1,noc2dmc_credit_rtn_1,noc2dmc_credit_rdy_1,noc2dmc_pdest_id_in_1,dmc2noc_valid_out_1,dmc2noc_data_out_1,dmc2noc_credit_rtn_1,dmc2noc_credit_rdy_1,dmc2noc_pdest_id_out_1,from_noc_0,from_noc_1)
(* integer foreign = "SystemC";
*);
  input bit sys_clk_i;
  inout wire [31 : 0] ch0_lpddr5_dq;
  input bit [3 : 0] ch0_lpddr5_rdqs_t;
  input bit [3 : 0] ch0_lpddr5_rdqs_c;
  output wire [6 : 0] ch0_lpddr5_ca;
  output wire [3 : 0] ch0_lpddr5_wck_t;
  output wire [3 : 0] ch0_lpddr5_wck_c;
  output wire [0 : 0] ch0_lpddr5_ck_t;
  output wire [0 : 0] ch0_lpddr5_ck_c;
  output wire [1 : 0] ch0_lpddr5_cs;
  output wire ch0_lpddr5_reset_n;
  inout wire [3 : 0] ch0_lpddr5_dmi;
  input bit [4 : 0] noc2dmc_valid_in_0;
  input bit [181 : 0] noc2dmc_data_in_0;
  output wire [4 : 0] noc2dmc_credit_rtn_0;
  input bit noc2dmc_credit_rdy_0;
  input bit [1 : 0] noc2dmc_pdest_id_in_0;
  output wire [4 : 0] dmc2noc_valid_out_0;
  output wire [181 : 0] dmc2noc_data_out_0;
  input bit [4 : 0] dmc2noc_credit_rtn_0;
  output wire dmc2noc_credit_rdy_0;
  output wire [1 : 0] dmc2noc_pdest_id_out_0;
  input bit [4 : 0] noc2dmc_valid_in_1;
  input bit [181 : 0] noc2dmc_data_in_1;
  output wire [4 : 0] noc2dmc_credit_rtn_1;
  input bit noc2dmc_credit_rdy_1;
  input bit [1 : 0] noc2dmc_pdest_id_in_1;
  output wire [4 : 0] dmc2noc_valid_out_1;
  output wire [181 : 0] dmc2noc_data_out_1;
  input bit [4 : 0] dmc2noc_credit_rtn_1;
  output wire dmc2noc_credit_rdy_1;
  output wire [1 : 0] dmc2noc_pdest_id_out_1;
  input bit from_noc_0;
  input bit from_noc_1;
endmodule
`endif
