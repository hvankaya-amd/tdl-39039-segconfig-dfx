///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2021 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2021.2
//  \   \          Description : X5PLL WRAPPER
// /___/   /\      Filename    : x5pll_wrapper.sv
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

`ifdef MODEL_TECH
  `define SIMULATION_MODE
`elsif INCA
  `define SIMULATION_MODE
`elsif VCS
  `define SIMULATION_MODE
`elsif XILINX_SIMULATOR
  `define SIMULATION_MODE
`elsif _VCP
  `define SIMULATION_MODE
`endif

module x5pll_wrapper #(

// X5PLL_INTF attributes
  parameter DESKEW_SEL                      = "FALSE",
  parameter DMC_APB_SEL_XPLL                = "FALSE",
  parameter DMC_PD_SEL                      = "FALSE",
  parameter integer APBCLK_FREQ             = 100,

// XPLL attributes
  parameter integer CLKFBOUT_MULT           = 42,
  parameter real CLKFBOUT_PHASE             = 0.000,
  parameter real CLKIN_PERIOD               = 0.000,
  parameter integer CLKOUT0_DIVIDE          = 2,
  parameter real CLKOUT0_DUTY_CYCLE         = 0.500,
  parameter real CLKOUT0_PHASE              = 0.000,
  parameter [1:0] CLKOUT0_PHASE_CTRL        = 2'b00,
  parameter integer CLKOUT1_DIVIDE          = 2,
  parameter real CLKOUT1_DUTY_CYCLE         = 0.500,
  parameter real CLKOUT1_PHASE              = 0.000,
  parameter [1:0] CLKOUT1_PHASE_CTRL        = 2'b00,
  parameter integer CLKOUT2_DIVIDE          = 2,
  parameter real CLKOUT2_DUTY_CYCLE         = 0.500,
  parameter real CLKOUT2_PHASE              = 0.000,
  parameter [1:0] CLKOUT2_PHASE_CTRL        = 2'b00,
  parameter integer CLKOUT3_DIVIDE          = 2,
  parameter real CLKOUT3_DUTY_CYCLE         = 0.500,
  parameter real CLKOUT3_PHASE              = 0.000,
  parameter [1:0] CLKOUT3_PHASE_CTRL        = 2'b00,
  parameter [0:0] CLKOUTPHY_CASCIN_EN       = 1'b0,
  parameter [0:0] CLKOUTPHY_CASCOUT_EN      = 1'b0,
  parameter CLKOUTPHY_DIVIDE                = "DIV8",
  parameter [0:0] DESKEW2_MUXIN_SEL         = 1'b0,
  parameter integer DESKEW_DELAY1           = 0,
  parameter integer DESKEW_DELAY2           = 0,
  parameter DESKEW_DELAY_EN1                = "FALSE",
  parameter DESKEW_DELAY_EN2                = "FALSE",
  parameter DESKEW_DELAY_PATH1              = "FALSE",
  parameter DESKEW_DELAY_PATH2              = "FALSE",
  parameter [0:0] DESKEW_MUXIN_SEL          = 1'b0,
  parameter [0:0] DIV4_CLKOUT012            = 1'b0,
  parameter [0:0] DIV4_CLKOUT3              = 1'b0,
  parameter integer DIVCLK_DIVIDE           = 1,
  parameter [0:0] IS_CLKFB1_DESKEW_INVERTED = 1'b0,
  parameter [0:0] IS_CLKFB2_DESKEW_INVERTED = 1'b0,
  parameter [0:0] IS_CLKIN1_DESKEW_INVERTED = 1'b0,
  parameter [0:0] IS_CLKIN2_DESKEW_INVERTED = 1'b0,
  parameter [0:0] IS_CLKIN_INVERTED         = 1'b0,
  parameter [0:0] IS_PSEN_INVERTED          = 1'b0,
  parameter [0:0] IS_PSINCDEC_INVERTED      = 1'b0,
  parameter [0:0] IS_PWRDWN_INVERTED        = 1'b0,
  parameter [0:0] IS_RST_INVERTED           = 1'b0,
  parameter LOCK_WAIT                       = "FALSE",
  parameter real REF_JITTER                 = 0.010,
  parameter XPLL_CONNECT_TO_NOCMC           = "NONE"

) (

//APB3 ports
  output [15:0]PRDATA,
  output PREADY,
  output PSLVERR,

//phase shift port
  output PSDONE,

//X5PLL ports 
  output CLKOUT0,
  output CLKOUT1,
  output CLKOUT2,
  output CLKOUT3,
  output CLKOUTPHY_0,
  output CLKOUTPHY_90,
  output CLKOUTPHY_CASC_OUT_0,
  output CLKOUTPHY_CASC_OUT_90,
  output LOCKED,
  output LOCKED1_DESKEW,
  output LOCKED2_DESKEW,
  output LOCKED_FB,  
  output [15:0]DO,
  output DRDY,

//APB3 ports
  input  PCLK,
  input  PRESETN,
  input  [9:0]PADDR,
  input  [15:0]PWDATA,
  input  PWRITE,
  input  PSEL,
  input  PENABLE,

//phase shift ports
  input  PSCLK,
  input  PSEN,
  input  PSINCDEC,
  
  input  BYPASS_SRLCK_FRQ_DBLR,

//X5PLL ports 
  input CLKFB1_DESKEW,
  input CLKFB2_DESKEW,
  input CLKIN1_DESKEW,
  input CLKIN2_DESKEW,
  input RST,
  input CLKIN,
  input CLKOUTPHYEN,
  input CLKOUTPHY_CASC_IN_0,
  input CLKOUTPHY_CASC_IN_90,
  input PWRDWN,
  input [6:0]DADDR,
  input DCLK,
  input DEN,
  input [15:0]DI,
  input DWE         
);


wire RIU2XCV_CA;
wire RIU2XCV_CK; 
wire RIU_RST;
wire RIU2XCV_WR;
wire [3:0]PLL2APB_RD;
wire PLL2APB_CK;

wire [7:0]RIU_ADDR; 
wire RIU_CLK;
wire RIU_NIBBLE_SEL;
wire RIU_WREN;
wire [15:0]RIU_WR_DATA;  
wire [15:0]RIU_RD_DATA;  
wire RIU_VALID;

wire APB2PLL_PSCLK;
wire APB2PLL_PSEN;
wire APB2PLL_PSINCDEC;
wire PLL2APB_PSDONE;

`ifndef SIMULATION_MODE 

  X5PLL_INTF #(
   .DESKEW_SEL       (DESKEW_SEL),
   .DMC_APB_SEL_XPLL (DMC_APB_SEL_XPLL),
   .DMC_PD_SEL       (DMC_PD_SEL),
   .APBCLK_FREQ      (APBCLK_FREQ) 
  ) I_X5PLL_INTF(
   .APB2PLL_CA         (RIU2XCV_CA), 
   .APB2PLL_CK         (RIU2XCV_CK),
   .APB2PLL_PSCLK      (APB2PLL_PSCLK),
   .APB2PLL_PSEN       (APB2PLL_PSEN),
   .APB2PLL_PSINCDEC   (APB2PLL_PSINCDEC),
   .APB2PLL_RST        (RIU_RST),
   .APB2PLL_WR         (RIU2XCV_WR),
   .PRDATA             (PRDATA),
   .PREADY             (PREADY),
   .PSDONE             (PSDONE), 
   .PSLVERR            (PSLVERR),     
   .PADDR              (PADDR),
   .PCLK               (PCLK),
   .PENABLE            (PENABLE),
   .PLL2APB_CK         (PLL2APB_CK),
   .PLL2APB_PSDONE     (PLL2APB_PSDONE),
   .PLL2APB_RD         (PLL2APB_RD),
   .PRESETN            (PRESETN),
   .PSCLK              (PSCLK),
   .PSEL               (PSEL),
   .PSEN               (PSEN),
   .PSINCDEC           (PSINCDEC),
   .PWDATA             (PWDATA),
   .PWRITE             (PWRITE)
  );

 X5PLL_S2P I_X5PLL_S2P (
   .RIU_ADDR               (RIU_ADDR), 
   .RIU_CLK                (RIU_CLK),
   .RIU_NIBBLE_SEL         (RIU_NIBBLE_SEL),
   .RIU_WREN               (RIU_WREN),
   .RIU_WR_DATA            (RIU_WR_DATA),
   .XCV2RIU_CK             (PLL2APB_CK),
   .XCV2RIU_RD             (PLL2APB_RD),
 //.BYPASS_SRLCK_FRQ_DBLR  (BYPASS_SRLCK_FRQ_DBLR),
   .RIU2XCV_CA             (RIU2XCV_CA),
   .RIU2XCV_CK             (RIU2XCV_CK),
   .RIU2XCV_WR             (RIU2XCV_WR),
   .RIU_RDATA              (RIU_RD_DATA),
   .RIU_RST                (RIU_RST)   
 );
 
`endif
 
 X5PLL #(
  .CLKFBOUT_MULT                 (CLKFBOUT_MULT),                              
  .CLKFBOUT_PHASE                (CLKFBOUT_PHASE),
  .CLKIN_PERIOD                  (CLKIN_PERIOD), 
  .CLKOUT0_DIVIDE                (CLKOUT0_DIVIDE),
  .CLKOUT0_DUTY_CYCLE            (CLKOUT0_DUTY_CYCLE), 
  .CLKOUT0_PHASE                 (CLKOUT0_PHASE), 
  .CLKOUT0_PHASE_CTRL            (CLKOUT0_PHASE_CTRL), 
  .CLKOUT1_DIVIDE                (CLKOUT1_DIVIDE), 
  .CLKOUT1_DUTY_CYCLE            (CLKOUT1_DUTY_CYCLE),
  .CLKOUT1_PHASE                 (CLKOUT1_PHASE),
  .CLKOUT1_PHASE_CTRL            (CLKOUT1_PHASE_CTRL), 
  .CLKOUT2_DIVIDE                (CLKOUT2_DIVIDE), 
  .CLKOUT2_DUTY_CYCLE            (CLKOUT2_DUTY_CYCLE), 
  .CLKOUT2_PHASE                 (CLKOUT2_PHASE), 
  .CLKOUT2_PHASE_CTRL            (CLKOUT2_PHASE_CTRL), 
  .CLKOUT3_DIVIDE                (CLKOUT3_DIVIDE), 
  .CLKOUT3_DUTY_CYCLE            (CLKOUT3_DUTY_CYCLE), 
  .CLKOUT3_PHASE                 (CLKOUT3_PHASE),
  .CLKOUT3_PHASE_CTRL            (CLKOUT3_PHASE_CTRL), 
  .CLKOUTPHY_CASCIN_EN           (CLKOUTPHY_CASCIN_EN), 
  .CLKOUTPHY_CASCOUT_EN          (CLKOUTPHY_CASCOUT_EN), 
  .CLKOUTPHY_DIVIDE              (CLKOUTPHY_DIVIDE), 
  .DESKEW2_MUXIN_SEL             (DESKEW2_MUXIN_SEL),
  .DESKEW_DELAY1                 (DESKEW_DELAY1), 
  .DESKEW_DELAY2                 (DESKEW_DELAY2),
  .DESKEW_DELAY_EN1              (DESKEW_DELAY_EN1),
  .DESKEW_DELAY_EN2              (DESKEW_DELAY_EN2), 
  .DESKEW_DELAY_PATH1            (DESKEW_DELAY_PATH1),
  .DESKEW_DELAY_PATH2            (DESKEW_DELAY_PATH2),
  .DESKEW_MUXIN_SEL              (DESKEW_MUXIN_SEL),
  .DIV4_CLKOUT012                (DIV4_CLKOUT012),
  .DIV4_CLKOUT3                  (DIV4_CLKOUT3),
  .DIVCLK_DIVIDE                 (DIVCLK_DIVIDE), 
  .IS_CLKFB1_DESKEW_INVERTED     (IS_CLKFB1_DESKEW_INVERTED), 
  .IS_CLKFB2_DESKEW_INVERTED     (IS_CLKFB2_DESKEW_INVERTED), 
  .IS_CLKIN1_DESKEW_INVERTED     (IS_CLKIN1_DESKEW_INVERTED),
  .IS_CLKIN2_DESKEW_INVERTED     (IS_CLKIN2_DESKEW_INVERTED), 
  .IS_CLKIN_INVERTED             (IS_CLKIN_INVERTED), 
  .IS_PSEN_INVERTED              (IS_PSEN_INVERTED), 
  .IS_PSINCDEC_INVERTED          (IS_PSINCDEC_INVERTED), 
  .IS_PWRDWN_INVERTED            (IS_PWRDWN_INVERTED), 
  .IS_RST_INVERTED               (IS_RST_INVERTED), 
  .LOCK_WAIT                     (LOCK_WAIT), 
  .REF_JITTER                    (REF_JITTER), 
  .XPLL_CONNECT_TO_NOCMC         (XPLL_CONNECT_TO_NOCMC)                           
  ) I_X5PLL (
  .CLKOUT0                       (CLKOUT0),
  .CLKOUT1                       (CLKOUT1),
  .CLKOUT2                       (CLKOUT2),
  .CLKOUT3                       (CLKOUT3),
  .CLKOUTPHY_0                   (CLKOUTPHY_0),
  .CLKOUTPHY_90                  (CLKOUTPHY_90),
  .CLKOUTPHY_CASC_OUT_0          (CLKOUTPHY_CASC_OUT_0),
  .CLKOUTPHY_CASC_OUT_90         (CLKOUTPHY_CASC_OUT_90),
  .CLKFB1_DESKEW                 (CLKFB1_DESKEW),
  .CLKFB2_DESKEW                 (CLKFB2_DESKEW),
  .RST                           (RST),
  .CLKIN                         (CLKIN),
  .CLKIN1_DESKEW                 (CLKIN1_DESKEW),
  .CLKIN2_DESKEW                 (CLKIN2_DESKEW),
  .CLKOUTPHYEN                   (CLKOUTPHYEN),
  .CLKOUTPHY_CASC_IN_0           (CLKOUTPHY_CASC_IN_0),
  .CLKOUTPHY_CASC_IN_90          (CLKOUTPHY_CASC_IN_90),
  .LOCKED                        (LOCKED),
  .LOCKED1_DESKEW                (LOCKED1_DESKEW),
  .LOCKED2_DESKEW                (LOCKED2_DESKEW),
  .LOCKED_FB                     (LOCKED_FB),                 
  .RIU_ADDR                      (RIU_ADDR),
  .RIU_CLK                       (RIU_CLK),
  .RIU_NIBBLE_SEL                (RIU_NIBBLE_SEL),
  .RIU_WR_DATA                   (RIU_WR_DATA),
  .RIU_WR_EN                     (RIU_WREN),
  .RIU_RD_DATA                   (RIU_RD_DATA),
  .RIU_VALID                     (RIU_VALID),
  .PSDONE                        (PLL2APB_PSDONE),
  .PSCLK                         (APB2PLL_PSCLK),
  .PSEN                          (APB2PLL_PSEN),
  .PSINCDEC                      (APB2PLL_PSINCDEC),
  .PWRDWN                        (PWRDWN),
  .DO                            (DO),
  .DRDY                          (DRDY),
  .DADDR                         (DADDR),
  .DCLK                          (DCLK),
  .DEN                           (DEN),
  .DI                            (DI),
  .DWE                           (DWE)                          
 ); 


endmodule

