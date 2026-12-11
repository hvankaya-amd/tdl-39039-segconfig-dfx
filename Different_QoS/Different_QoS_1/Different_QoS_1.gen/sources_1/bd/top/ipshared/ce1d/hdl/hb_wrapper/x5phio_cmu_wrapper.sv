///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2021 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2021.2
//  \   \          Description : X5PHIO CMU WRAPPER
// /___/   /\      Filename    : x5phio_cmu_wrapper.sv
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

module X5PHIO_CMU_WRAPPER #(
  parameter ANATERM_SEL                        = "FALSE",
  parameter [3:0] ANATERM_NVAL                 = 4'b0000,
  parameter [3:0] ANATERM_PVAL                 = 4'b0000,
  parameter DMC_APB_SEL_CMU                    = "FALSE",
  parameter integer APBCLK_FREQ                = 100,
  parameter [11:0] ATBMUX_SEL                  = 12'b000000000000,
  parameter ATB_PATH_SEL                       = "ATB_PATH_UNUSED",
  parameter CALTX_RCAL_EN                      = "FALSE",
  parameter [8:0] CALTX_RCAL_VAL               = 9'h000,
  parameter [2:0] CMU_ADLY_BIAS                = 3'b000,
  parameter  CMU_APB_CLK_SEL                   = "APB_CLK",
  parameter [4:0] CMU_CTLE_BIAS                = 5'b00000,
  parameter [2:0] CMU_D2C_BIAS                 = 3'b000,
  parameter [10:0] CMU_DFE_BIAS                = 11'b00000000000,
  parameter [4:0] CMU_LPRXBIAS_SEL             = 5'b00000,
  parameter CMU_NPI_CLK_SEL                    = "NPI_DIV_4_CLK",
  parameter [7:0] CMU_RXBIAS_SPARE             = 8'b00000000,
  parameter CMU_SRCH_ALGORITHM                 = "LINEAR",
  parameter [4:0] CMU_TXBIAS_SEL               = 5'b00000,
  parameter [6:0] CMU_VREF_BIAS                = 7'b0000000,
  parameter [6:0] DCI2LTCH_NCODE               = 7'b0000000,
  parameter [6:0] DCI2LTCH_PCODE               = 7'b0000000,
  parameter DCIUPDATEMODE                      = "QUIET",
  parameter [1:0] DCI_CASCADE_SEL              = 2'b00,
  parameter DCI_CONFIG                         = "FUNCT",
  parameter [15:0] DCI_DEBUG_SEL               = 16'b0000000000000000,
  parameter [3:0] DCI_FLTR_CTRL                = 4'b0000,
  parameter DCI_ITER_SEL                       = "DCI_ITER_8",
  parameter DCI_LOCK_DIR                       = "FALSE",
  parameter [11:0] DCI_SCL_CTRL_N0             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N1             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N2             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N3             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N4             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P0             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P1             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P2             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P3             = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P4             = 12'b000000000000,
  parameter [5:0] DCI_TYPE                     = 6'b000000,
  parameter DEBUG_CALTX_RCAL_EN                = "FALSE",
  parameter [8:0] DEBUG_CALTX_RCAL_VAL         = 9'h000,
  parameter DEBUG_DCI_LOCK_DIR                 = "FALSE",
  parameter DEBUG_RCAL_M_OVERRIDE              = "FALSE",
  parameter DEBUG_VREF_APB_SEL                 = "FALSE",
  parameter DEBUG_VREF_MONITOR                 = "FALSE",
  parameter EN_DCI                             = "FALSE",
  parameter EN_OUT_FLTR                        = "FALSE",
  parameter ISTANDARD                          = "UNUSED",
  parameter OSTANDARD                          = "UNUSED",
  parameter [8:0] RCAL_BUS                     = 9'h000,
  parameter RCAL_ITER_SEL                      = "RCAL_ITER_8",
  parameter RCAL_MODE                          = "RCAL_QUIET",
  parameter RCAL_M_OVERRIDE                    = "FALSE",
  parameter [12:0] RCAL_SCALE                  = 13'h0000,
  parameter TST_EN                             = "FALSE",
  parameter [9:0] VREF_0P3_CODE                = 10'b0000000000,
  parameter [9:0] VREF_0P5_CODE                = 10'b0000000000,
  parameter [9:0] VREF_0P75_CODE               = 10'b0000000000,
  parameter [9:0] VREF_12P5_CODE               = 10'b0000000000,
  parameter [9:0] VREF_16P7_CODE               = 10'b0000000000,
  parameter VREF_MONITOR                       = "FALSE",
  parameter WAIT_BYPASS                        = "FALSE"
) (
  output [14:0] CMU2CMU_RCAL_OUT,
  output [16:0] CMU2XCV_DCI,
  output DCI_LOCK_DONE_DWN, 
  output DCI_LOCK_DONE_UP,  
  output POR_B_VCCINT_SOC, 
  output MUX2APB_PCLK_CMU,
  input [14:0] CMU2CMU_RCAL_IN,

//APB interface
  output [15:0] PRDATA,
  output PREADY,
  output PSLVERR,
  input [9:0] PADDR,
  input PCLK,
  input PENABLE,
  input PRESETN,
  input PSEL,
  input [15:0] PWDATA,
  input PWRITE,

  input SCAN_EN,          
  input SCAN_MODE,        
  input SCAN_MODE_RST_B,  
  input SCAN_RST_BYP,     
  input DFX_SCAN_EN,      
  input DFX_SCAN_MODE,    
  input DFX_SCAN_MODE_RST_N, 
  input DFX_SCAN_RST_BYP,

  input CMU_SCAN_EN,         
  input CMU_SCAN_MODE,       
  input CMU_SCAN_MODE_RST_B, 
  input CMU_SCAN_RST_BYP,    
  input DCI_LOCK_INIT_DWN,   
  input DCI_LOCK_INIT_UP,    
  input MASTER_EN_PIN,       
  input OCTAD_VREF_H1M,      
  input OCTAD_VREF_H1P,      
  input [2:0] SYS_RST_B      
); 

wire CMU2APB_CK;
wire [3:0]CMU2APB_RD;
wire APB2CMU_CA;
wire APB2CMU_CK;
wire APB2CMU_RST;
wire APB2CMU_WR;

X5PHIO_CMUIF #(
  .DMC_APB_SEL_CMU(DMC_APB_SEL_CMU),
  .APBCLK_FREQ(APBCLK_FREQ)
) I_X5PHIO_CMUIF ( 
  .PRDATA           (PRDATA),     
  .PREADY           (PREADY), 
  .PSLVERR          (PSLVERR),   
  .PADDR            (PADDR),    
  .PCLK             (PCLK),   
  .PENABLE          (PENABLE),     
  .PRESETN          (PRESETN),       
  .PSEL             (PSEL),        
  .PWDATA           (PWDATA),     
  .PWRITE           (PWRITE),     
  .CMU2APB_CK       (CMU2APB_CK),        
  .CMU2APB_RD       (CMU2APB_RD),         
  .APB2CMU_CA       (APB2CMU_CA),      
  .APB2CMU_CK       (APB2CMU_CK),          
  .APB2CMU_RST      (APB2CMU_RST),    
  .APB2CMU_WR       (APB2CMU_WR)
//.MUX2APB_PCLK_CMU (MUX2APB_PCLK_CMU),
//.SCAN_EN          (SCAN_EN),
//.SCAN_MODE        (SCAN_MODE),
//.SCAN_MODE_RST_B  (SCAN_MODE_RST_B),
//.SCAN_RST_BYP     (SCAN_RST_BYP),
//.DFX_SCAN_EN      (DFX_SCAN_EN),       
//.DFX_SCAN_MODE    (DFX_SCAN_MODE),
//.DFX_SCAN_MODE_RST_N  (DFX_SCAN_MODE_RST_N),
//.DFX_SCAN_RST_BYP (DFX_SCAN_RST_BYP)
);


X5PHIO_CMU_X32 #(
    .ANATERM_SEL          (ANATERM_SEL),
    .ANATERM_NVAL         (ANATERM_NVAL),
    .ANATERM_PVAL         (ANATERM_PVAL),
  //.ATBMUX_SEL            (ATBMUX_SEL),                
  //.ATB_PATH_SEL          (ATB_PATH_SEL),              
  //.CALTX_RCAL_EN         (CALTX_RCAL_EN),             
  //.CALTX_RCAL_VAL        (CALTX_RCAL_VAL),            
   .CMU_ADLY_BIAS         (CMU_ADLY_BIAS),             
   .CMU_APB_CLK_SEL       (CMU_APB_CLK_SEL),           
   .CMU_CTLE_BIAS         (CMU_CTLE_BIAS),             
   .CMU_D2C_BIAS          (CMU_D2C_BIAS), 
   .CMU_DFE_BIAS          (CMU_DFE_BIAS), 
   .CMU_LPRXBIAS_SEL      (CMU_LPRXBIAS_SEL), 
  //.CMU_NPI_CLK_SEL       (CMU_NPI_CLK_SEL),  
  //.CMU_RXBIAS_SPARE      (CMU_RXBIAS_SPARE),     
  //.CMU_SRCH_ALGORITHM    (CMU_SRCH_ALGORITHM),   
   .CMU_TXBIAS_SEL        (CMU_TXBIAS_SEL), 
   .CMU_VREF_BIAS         (CMU_VREF_BIAS),  
  //.DCI2LTCH_NCODE        (DCI2LTCH_NCODE), 
  //.DCI2LTCH_PCODE        (DCI2LTCH_PCODE), 
  .DCIUPDATEMODE          (DCIUPDATEMODE),
  //.DCI_CASCADE_SEL       (DCI_CASCADE_SEL), 
  //.DCI_CONFIG            (DCI_CONFIG), 
  .DCI_DEBUG_SEL          (DCI_DEBUG_SEL), 
  //.DCI_FLTR_CTRL         (DCI_FLTR_CTRL), 
  //.DCI_ITER_SEL          (DCI_ITER_SEL),   
  //.DCI_LOCK_DIR          (DCI_LOCK_DIR),   
  //.DCI_SCL_CTRL_N0       (DCI_SCL_CTRL_N0), 
  //.DCI_SCL_CTRL_N1       (DCI_SCL_CTRL_N1), 
  //.DCI_SCL_CTRL_N2       (DCI_SCL_CTRL_N2), 
  //.DCI_SCL_CTRL_N3       (DCI_SCL_CTRL_N3), 
  .DCI_SCL_CTRL_N4         (DCI_SCL_CTRL_N4), 
  //.DCI_SCL_CTRL_P0       (DCI_SCL_CTRL_P0), 
  //.DCI_SCL_CTRL_P1       (DCI_SCL_CTRL_P1), 
  //.DCI_SCL_CTRL_P2       (DCI_SCL_CTRL_P2), 
  //.DCI_SCL_CTRL_P3       (DCI_SCL_CTRL_P3), 
  .DCI_SCL_CTRL_P4         (DCI_SCL_CTRL_P4), 
  //.DCI_TYPE              (DCI_TYPE),
  //.DEBUG_CALTX_RCAL_EN   (DEBUG_CALTX_RCAL_EN),   
  //.DEBUG_CALTX_RCAL_VAL  (DEBUG_CALTX_RCAL_VAL),  
  //.DEBUG_DCI_LOCK_DIR    (DEBUG_DCI_LOCK_DIR),    
  //.DEBUG_RCAL_M_OVERRIDE (DEBUG_RCAL_M_OVERRIDE), 
  //.DEBUG_VREF_APB_SEL    (DEBUG_VREF_APB_SEL),    
  //.DEBUG_VREF_MONITOR    (DEBUG_VREF_MONITOR),   
  .EN_DCI                (EN_DCI),                
  .EN_OUT_FLTR           (EN_OUT_FLTR), 
  //.ISTANDARD             (ISTANDARD),  
  //.OSTANDARD             (OSTANDARD),  
   .RCAL_BUS              (RCAL_BUS),       
  //.RCAL_ITER_SEL         (RCAL_ITER_SEL),  
   .RCAL_MODE             (RCAL_MODE),   
  //.RCAL_M_OVERRIDE       (RCAL_M_OVERRIDE), 
   .RCAL_SCALE            (RCAL_SCALE),       
  //.TST_EN                (TST_EN), 
  .VREF_0P3_CODE         (VREF_0P3_CODE),  
  .VREF_0P5_CODE         (VREF_0P5_CODE),  
  .VREF_0P75_CODE        (VREF_0P75_CODE), 
  .VREF_12P5_CODE        (VREF_12P5_CODE), 
  .VREF_16P7_CODE        (VREF_16P7_CODE),
  //.VREF_MONITOR          (VREF_MONITOR), 
  .WAIT_BYPASS           (WAIT_BYPASS)                       
) I_X5PHIO_CMU_32 (
  .CMU2APB_CK            (CMU2APB_CK),
  .CMU2APB_RD            (CMU2APB_RD),
  .CMU2CMU_RCAL_OUT      (CMU2CMU_RCAL_OUT),
  .CMU2XCV_DCI           (CMU2XCV_DCI),
  .DCI_LOCK_DONE_DWN     (DCI_LOCK_DONE_DWN), 
  .DCI_LOCK_DONE_UP      (DCI_LOCK_DONE_UP),
  //.POR_B_VCCINT_SOC      (POR_B_VCCINT_SOC),
  .APB2CMU_CA            (APB2CMU_CA),
  .APB2CMU_CK            (APB2CMU_CK),
  .APB2CMU_RST           (APB2CMU_RST),
  .APB2CMU_WR            (APB2CMU_WR),
  .CMU2CMU_RCAL_IN       (CMU2CMU_RCAL_IN),
  .CMU_SCAN_EN           (CMU_SCAN_EN),
  .CMU_SCAN_MODE         (CMU_SCAN_MODE),
  .CMU_SCAN_MODE_RST_B   (CMU_SCAN_MODE_RST_B),
  .CMU_SCAN_RST_BYP      (CMU_SCAN_RST_BYP),
  .DCI_LOCK_INIT_DWN     (DCI_LOCK_INIT_DWN),
  .DCI_LOCK_INIT_UP      (DCI_LOCK_INIT_UP),
  .MASTER_EN_PIN         (MASTER_EN_PIN),
  .OCTAD_VREF_H1M        (OCTAD_VREF_H1M),
  .OCTAD_VREF_H1P        (OCTAD_VREF_H1P)
  //.SYS_RST_B             (SYS_RST_B)                   
);

endmodule
