/******************************************************************************
// (c) Copyright 2017 - 2018 Xilinx, Inc. All rights reserved.
//
// This file contains confidential and proprietary information
// of Xilinx, Inc. and is protected under U.S. and
// international copyright and other intellectual property
// laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// Xilinx, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) Xilinx shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or Xilinx had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// Xilinx products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of Xilinx products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
/******************************************************************************/
//   ____  ____
//  /   /\/   /
// /___/  \  /    Vendor             : Xilinx
// \   \   \/     Version            : 1.0
//  \   \         Application        : DDR5, LPDDR5
//  /   /         Filename           : bd_d0e7_MC0_ddrc_0_phy_pll_wrapper.sv
// /___/   /\     Date Last Modified : $Date: 2021/07/07 $
// \   \  /  \    Date Created       : July 7 2021
//  \___\/\___\
//
// Device           : Versal
// Design Name      : MC (Memory Controller)
// Purpose          : Top 
// 
// Reference        :
// Revision History :
//*****************************************************************************


module bd_d0e7_MC0_ddrc_0_phy_pll_wrapper #(

  parameter [5:0]PLL_EN                  = 6'b000000,
  parameter [3:0]CONFIG_NUM              = 3,
  parameter real CLKIN_PERIOD            = 4000,    
  parameter CHA_EN                       = "FALSE",
  parameter CHB_EN                       = "FALSE",
  parameter CH_FLIPINTF                  = "FALSE",  
  parameter [15:0]APBCLK_FREQ[5:0]       = '{100, 100, 100, 100, 100, 100},
  parameter [5:0]CLKFBOUT_MULT[5:0]      = '{42, 42, 42, 42, 42, 42}, 
  parameter [7:0]CLKOUT0_DIVIDE[5:0]     = '{2, 2, 2, 2, 2, 2}, 
  parameter [7:0]CLKOUT1_DIVIDE[5:0]     = '{2, 2, 2, 2, 2, 2},         
  parameter [7:0]CLKOUT2_DIVIDE[5:0]     = '{2, 2, 2, 2, 2, 2},       
  parameter [7:0]CLKOUT3_DIVIDE[5:0]     = '{2, 2, 2, 2, 2, 2},         
  parameter string CLKOUTPHY_DIVIDE[5:0] = '{"DIV8", "DIV8", "DIV8", "DIV8", "DIV8", "DIV8"},                 
  parameter [3:0]DIVCLK_DIVIDE[5:0]      = '{1, 1, 1, 1, 1, 1} 
  ) (
  //APB3 ports
  output [6*16 -1:0]prdata,
  output [6*1  -1:0]pready,
  output [6*1  -1:0]pslverr,
  input  [6*1  -1:0]pclk,
  input  [6*1  -1:0]presetn,
  input  [6*10 -1:0]paddr,
  input  [6*16 -1:0]pwdata,
  input  [6*1  -1:0]pwrite,
  input  [6*1  -1:0]psel,
  input  [6*1  -1:0]penable,

 //phase shift port
  output [6*1  -1:0]psdone,
  input  [6*1  -1:0]psclk,
  input  [6*1  -1:0]psen,
  input  [6*1  -1:0]psincdec,
  
  input  [6*1  -1:0]bypass_srlck_frq_dblr,

//X5PLL ports 
  input  sys_reset,
  input  pll_clkin,
  output dmc_clk_0,   //for MC0
  output dmc_clk_1,   //for MC1
  output ub_clk_0,    //for MC0
  output ub_clk_1,    //for MC1
  output crypto_clk_0,    //for MC0
  output crypto_clk_1,    //for MC1
  output [5:0]clkoutphy_0, 
  output [5:0]clkoutphy_90 
  );

localparam real CLKIN_PERIOD_NS = CLKIN_PERIOD / 1000.0;

wire [6*1 -1:0]clkout0;
wire [6*1 -1:0]clkout1;
wire [6*1 -1:0]clkout2;
wire [6*1 -1:0]clkout3;
 
wire [6*1 -1:0]locked;
wire [6*1 -1:0]locked_fb;

wire [6*1 -1:0]clkoutphyen;
wire [6*1 -1:0]clkoutphy_casc_in_0;
wire [6*1 -1:0]clkoutphy_casc_in_90;
wire [6*1 -1:0]clkoutphy_casc_out_0;
wire [6*1 -1:0]clkoutphy_casc_out_90;
wire [6*1 -1:0]pwrdwn;           

// CLKOUTPHY CASCIN/CASCOUT attribute logic

localparam [5:0] CLKOUTPHY_CASCIN_EN   =  (((CONFIG_NUM == 2) || (CONFIG_NUM == 3) || (CONFIG_NUM == 4) || (CONFIG_NUM == 7) || (CONFIG_NUM == 8) || (CONFIG_NUM == 9) || (CONFIG_NUM == 15)) ? 6'b101101 : ((CONFIG_NUM == 0) || (CONFIG_NUM == 10) || (CONFIG_NUM == 12)) ? 6'b101101 : ((CONFIG_NUM == 1) ||(CONFIG_NUM == 11) || (CONFIG_NUM == 13)) ? 6'b000000 : (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "TRUE")) ? 6'b101010 : (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "FALSE")) ? 6'b101101 : 6'b000000); 

localparam [5:0] CLKOUTPHY_CASCOUT_EN   =  (((CONFIG_NUM == 2) || (CONFIG_NUM == 3) || (CONFIG_NUM == 4) || (CONFIG_NUM == 7) || (CONFIG_NUM == 8) || (CONFIG_NUM == 9) || (CONFIG_NUM == 15)) ? 6'b001101 : ((CONFIG_NUM == 0) || (CONFIG_NUM == 10) || (CONFIG_NUM == 12)) ? 6'b001100 : ((CONFIG_NUM == 1) || (CONFIG_NUM == 11) || (CONFIG_NUM == 13)) ? 6'b000000 : (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "TRUE")) ? 6'b001000 : (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "FALSE")) ? 6'b001101 : 6'b000000); 

genvar i;

generate for (i = 0; i < 6; i++) begin : pll_loop
 if(PLL_EN[i] == 1'b1) begin: x5pll 
 x5pll_wrapper #(
  .DESKEW_SEL                 ("FALSE"),
  .DMC_APB_SEL_XPLL           ("TRUE"),
  .DMC_PD_SEL                 ("TRUE"),
  .APBCLK_FREQ                (APBCLK_FREQ[i]),
  .CLKFBOUT_MULT              (CLKFBOUT_MULT[i]),
  .CLKFBOUT_PHASE             (0.000),
  .CLKIN_PERIOD               (CLKIN_PERIOD_NS),
  .CLKOUT0_DIVIDE             (CLKOUT0_DIVIDE[i]),
  .CLKOUT0_DUTY_CYCLE         (0.500),
  .CLKOUT0_PHASE              (0.000),
  .CLKOUT0_PHASE_CTRL         (2'b00),
  .CLKOUT1_DIVIDE             (CLKOUT1_DIVIDE[i]),
  .CLKOUT1_DUTY_CYCLE         (0.500),
  .CLKOUT1_PHASE              (0.000),
  .CLKOUT1_PHASE_CTRL         (2'b00),
  .CLKOUT2_DIVIDE             (CLKOUT2_DIVIDE[i]),
  .CLKOUT2_DUTY_CYCLE         (0.500),
  .CLKOUT2_PHASE              (0.000),
  .CLKOUT2_PHASE_CTRL         (2'b00),
  .CLKOUT3_DIVIDE             (CLKOUT3_DIVIDE[i]),
  .CLKOUT3_DUTY_CYCLE         (0.500),
  .CLKOUT3_PHASE              (0.000),
  .CLKOUT3_PHASE_CTRL         (2'b00),
  .CLKOUTPHY_CASCIN_EN        (CLKOUTPHY_CASCIN_EN[i]),
  .CLKOUTPHY_CASCOUT_EN       (CLKOUTPHY_CASCOUT_EN[i]),
  .CLKOUTPHY_DIVIDE           (CLKOUTPHY_DIVIDE[i]),
  .DESKEW2_MUXIN_SEL          (1'b0),
  .DESKEW_DELAY1              (0),
  .DESKEW_DELAY2              (0),
  .DESKEW_DELAY_EN1           ("FALSE"),
  .DESKEW_DELAY_EN2           ("FALSE"),
  .DESKEW_DELAY_PATH1         ("FALSE"),
  .DESKEW_DELAY_PATH2         ("FALSE"),
  .DESKEW_MUXIN_SEL           (1'b0),
  .DIV4_CLKOUT012             (1'b0),
  .DIV4_CLKOUT3               (1'b0),
  .DIVCLK_DIVIDE              (DIVCLK_DIVIDE[i]),
  .IS_CLKFB1_DESKEW_INVERTED  (1'b0),
  .IS_CLKFB2_DESKEW_INVERTED  (1'b0),
  .IS_CLKIN1_DESKEW_INVERTED  (1'b0),
  .IS_CLKIN2_DESKEW_INVERTED  (1'b0),
  .IS_CLKIN_INVERTED          (1'b0),
  .IS_PSEN_INVERTED           (1'b0),
  .IS_PSINCDEC_INVERTED       (1'b0),
  .IS_PWRDWN_INVERTED         (1'b0),
  .IS_RST_INVERTED            (1'b0),
  .LOCK_WAIT                  ("FALSE"),
  .REF_JITTER                 (0.010),
  .XPLL_CONNECT_TO_NOCMC      ("NONE")
 )  I_xpll_wrapper  (
  .PRDATA                     (prdata[(i+1)*16-1 : i*16]),
  .PREADY                     (pready[i]),
  .PSLVERR                    (pslverr[i]),
  .PCLK                       (pclk[i]),
  .PRESETN                    (presetn[i]),
  .PADDR                      (paddr[(i+1)*10-1 : i*10]),
  .PWDATA                     (pwdata[(i+1)*16-1 : i*16]),
  .PWRITE                     (pwrite[i]),
  .PSEL                       (psel[i]),
  .PENABLE                    (penable[i]),
  .CLKOUT0                    (clkout0[i]),
  .CLKOUT1                    (clkout1[i]),
  .CLKOUT2                    (clkout2[i]),
  .CLKOUT3                    (clkout3[i]),
  .CLKOUTPHY_0                (clkoutphy_0[i]),
  .CLKOUTPHY_90               (clkoutphy_90[i]),
  .CLKOUTPHY_CASC_OUT_0       (clkoutphy_casc_out_0[i]),
  .CLKOUTPHY_CASC_OUT_90      (clkoutphy_casc_out_90[i]),
  .LOCKED                     (locked[i]),
  .LOCKED1_DESKEW             (),
  .LOCKED2_DESKEW             (),
  .LOCKED_FB                  (locked_fb[i]),      
  .PSDONE                     (psdone[i]),  
  .PSCLK                      (psclk[i]),
  .PSEN                       (psen[i]),
  .PSINCDEC                   (psincdec[i]),
  .BYPASS_SRLCK_FRQ_DBLR      (bypass_srlck_frq_dblr[i]),  
  .CLKFB1_DESKEW              (),
  .CLKFB2_DESKEW              (),
  .CLKIN1_DESKEW              (),
  .CLKIN2_DESKEW              (),
  .RST                        (sys_rst),
  .CLKIN                      (pll_clkin),
  .CLKOUTPHYEN                (clkoutphyen[i]),
  .CLKOUTPHY_CASC_IN_0        (clkoutphy_casc_in_0[i]),
  .CLKOUTPHY_CASC_IN_90       (clkoutphy_casc_in_90[i]),
  .PWRDWN                     (pwrdwn[i])                       
);

 end else begin
   if ((CONFIG_NUM == 5) || (CONFIG_NUM == 6) || (CONFIG_NUM == 4) ) begin
      if (i == 4) begin
         assign clkoutphy_0[i]              = clkoutphy_0[i+1];   
         assign clkoutphy_90[i]             = clkoutphy_90[i+1];
      end else begin
         assign clkoutphy_0[i]              = clkoutphy_0[i-1];   
         assign clkoutphy_90[i]             = clkoutphy_90[i-1];
      end
   end else begin
        assign clkoutphy_0[i]              = clkoutphy_0[i-1];   
        assign clkoutphy_90[i]             = clkoutphy_90[i-1];
   end
// assign prdata[(i+1)*16-1 : i*16]   = 16'd0; 
// assign pready[i]                   = 1'b0;
// assign pslverr[i]                  = 1'b0;
// assign psdone[i]                   = 1'b0;
 end
end
endgenerate

generate 
  if ((CONFIG_NUM == 2) || (CONFIG_NUM == 3) || (CONFIG_NUM == 4) || (CONFIG_NUM == 7) || (CONFIG_NUM == 8) || (CONFIG_NUM == 9) || (CONFIG_NUM == 15) || (CONFIG_NUM == 5) || (CONFIG_NUM == 6)) begin
    if (CHA_EN == "TRUE") begin
      assign  dmc_clk_0  = clkout0[2];
      assign  ub_clk_0   = clkout1[0];
      assign  crypto_clk_0   = clkout2[0];
      assign  clkoutphy_casc_in_0[2]  =  clkoutphy_casc_out_0[2];
      assign  clkoutphy_casc_in_0[0]  =  clkoutphy_casc_out_0[2];
      assign  clkoutphy_casc_in_90[2] =  clkoutphy_casc_out_90[2];
      assign  clkoutphy_casc_in_90[0] =  clkoutphy_casc_out_90[2];      
    end else begin
      assign  dmc_clk_0  = 1'b0;
      assign  ub_clk_0   = 1'b0;
      assign  crypto_clk_0   = 1'b0;
    end
    if (CHB_EN == "TRUE") begin
      assign  dmc_clk_1  = clkout0[3];
      assign  ub_clk_1   = clkout1[5];
      assign  crypto_clk_1   = clkout2[5];
      assign  clkoutphy_casc_in_0[3]  =  clkoutphy_casc_out_0[3];
      assign  clkoutphy_casc_in_0[5]  =  clkoutphy_casc_out_0[3];
      assign  clkoutphy_casc_in_90[3] =  clkoutphy_casc_out_90[3];
      assign  clkoutphy_casc_in_90[5] =  clkoutphy_casc_out_90[3];   
    end else begin
      assign  dmc_clk_1  = 1'b0;
      assign  ub_clk_1   = 1'b0;
      assign  crypto_clk_1   = 1'b0;
    end
  end
  else if ((CONFIG_NUM == 0) || (CONFIG_NUM == 10) || (CONFIG_NUM == 12)) begin
    if (CHA_EN == "TRUE") begin
      assign  dmc_clk_0  = clkout0[2];
      assign  ub_clk_0   = clkout1[0];
      assign  crypto_clk_0   = clkout2[0];
      assign  clkoutphy_casc_in_0[2]  =  clkoutphy_casc_out_0[2];
      assign  clkoutphy_casc_in_0[0]  =  clkoutphy_casc_out_0[2];
      assign  clkoutphy_casc_in_90[2] =  clkoutphy_casc_out_90[2];
      assign  clkoutphy_casc_in_90[0] =  clkoutphy_casc_out_90[2];      
    end else begin
      assign  dmc_clk_0  = 1'b0;
      assign  ub_clk_0   = 1'b0;
      assign  crypto_clk_0   = 1'b0;
    end
    if (CHB_EN == "TRUE") begin
      assign  dmc_clk_1  = clkout0[3];
      assign  ub_clk_1   = clkout1[5];
      assign  crypto_clk_1   = clkout2[5];
      assign  clkoutphy_casc_in_0[3]  =  clkoutphy_casc_out_0[3];
      assign  clkoutphy_casc_in_0[5]  =  clkoutphy_casc_out_0[3];
      assign  clkoutphy_casc_in_90[3] =  clkoutphy_casc_out_90[3];
      assign  clkoutphy_casc_in_90[5] =  clkoutphy_casc_out_90[3];   
    end else begin
      assign  dmc_clk_1  = 1'b0;
      assign  ub_clk_1   = 1'b0;
      assign  crypto_clk_1   = 1'b0;
    end
  end
  else if ((CONFIG_NUM == 1) || (CONFIG_NUM == 11) || (CONFIG_NUM == 13)) begin
    if (CHA_EN == "TRUE") begin
      assign  dmc_clk_0  = clkout1[1];
      assign  ub_clk_0   = clkout1[0];      
      assign  crypto_clk_0   = clkout2[0];
    end else begin
      assign  dmc_clk_0  = 1'b0;
      assign  ub_clk_0   = 1'b0;
      assign  crypto_clk_0   = 1'b0;
    end
    if (CHB_EN == "TRUE") begin
      assign  dmc_clk_1  = clkout1[4];
      assign  ub_clk_1   = clkout1[5];   
      assign  crypto_clk_1   = clkout2[5];
    end else begin
      assign  dmc_clk_1  = 1'b0;
      assign  ub_clk_1   = 1'b0;
      assign  crypto_clk_1   = 1'b0;
    end
  end
  else if (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "TRUE")) begin
    assign  dmc_clk_0  = clkout0[3];
    assign  ub_clk_0   = clkout1[0];
    assign  crypto_clk_0   = clkout2[0];
    assign  dmc_clk_1  = clkout0[3];
    assign  ub_clk_1   = clkout1[5];
    assign  crypto_clk_1   = clkout2[5];
    assign  clkoutphy_casc_in_0[1]  =  clkoutphy_casc_out_0[3];
    assign  clkoutphy_casc_in_0[3]  =  clkoutphy_casc_out_0[3];
    assign  clkoutphy_casc_in_0[5]  =  clkoutphy_casc_out_0[3]; 
    assign  clkoutphy_casc_in_90[1] =  clkoutphy_casc_out_90[3];
    assign  clkoutphy_casc_in_90[3] =  clkoutphy_casc_out_90[3];
    assign  clkoutphy_casc_in_90[5] =  clkoutphy_casc_out_90[3];
  end
  else if (((CONFIG_NUM == 5) || (CONFIG_NUM == 6)) && (CH_FLIPINTF == "FALSE")) begin
    assign  dmc_clk_0  = clkout0[2];
    assign  ub_clk_0   = clkout1[0];
    assign  crypto_clk_0   = clkout2[0];
    assign  dmc_clk_1  = clkout0[2];
    assign  ub_clk_1   = clkout1[5];
    assign  crypto_clk_1   = clkout2[5];
    assign  clkoutphy_casc_in_0[0]  =  clkoutphy_casc_out_0[2];
    assign  clkoutphy_casc_in_0[2]  =  clkoutphy_casc_out_0[2];
    assign  clkoutphy_casc_in_0[4]  =  clkoutphy_casc_out_0[2]; 
    assign  clkoutphy_casc_in_90[0] =  clkoutphy_casc_out_90[2];
    assign  clkoutphy_casc_in_90[2] =  clkoutphy_casc_out_90[2];
    assign  clkoutphy_casc_in_90[4] =  clkoutphy_casc_out_90[2];
  end else begin
    assign  dmc_clk_0  = 1'b0;
    assign  ub_clk_0   = 1'b0;
    assign  crypto_clk_0   = 1'b0;
    assign  dmc_clk_1  = 1'b0;
    assign  ub_clk_1   = 1'b0;
    assign  crypto_clk_1   = 1'b0;
  end 
endgenerate

endmodule


