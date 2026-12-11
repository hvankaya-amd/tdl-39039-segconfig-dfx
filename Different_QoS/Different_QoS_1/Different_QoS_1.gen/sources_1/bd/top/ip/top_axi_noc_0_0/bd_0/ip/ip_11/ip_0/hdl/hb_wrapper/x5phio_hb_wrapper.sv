///////////////////////////////////////////////////////////////////////////////
//  Copyright (c) 1995/2021 Xilinx, Inc.
//  All Right Reserved.
///////////////////////////////////////////////////////////////////////////////
//   ____  ____
//  /   /\/   /
// /___/  \  /     Vendor      : Xilinx
// \   \   \/      Version     : 2021.2
//  \   \          Description : X5PHIO HALF BANK WRAPPER
// /___/   /\      Filename    : x5phio_hb_wrapper.sv
// \   \  /  \
//  \___\/\___\
//
///////////////////////////////////////////////////////////////////////////////
//  Revision:
//
//  End Revision:
///////////////////////////////////////////////////////////////////////////////

`timescale 1 ps / 1 ps

module x5phio_hb_wrapper #(
  
//octad, and xcvr enable parameters
  parameter string OCTAD_EN [3:0]                     = '{default:"FALSE"}, 
  parameter string XCVR_EN [15:0]                     = '{default:"FALSE"},
  parameter string STROBE_LOC [3:0]                   = '{default:"FALSE"},
  parameter [1:0]  CLOCK_MODE [3:0]                   = '{default:2'b00}, 
  parameter string IOB_EN [31:0]                      = '{default:"FALSE"},                              
//cmphy octad attributes 
  parameter string CAL_DQS_SRC [3:0]                  = '{default:"EXTERNAL"},
  parameter [1:0]  CAL_REFCLK_EN [3:0]                = '{default:2'b00},
  parameter [9:0] CAL_VT_OFST_C [3:0]                 = '{default:"10'b0000000000"},
  parameter string CAL_VT_OFST_EN [3:0]               = '{default:"DISABLE"},
  parameter [9:0]  CAL_VT_OFST_M0 [3:0]               = '{default:10'b0000000001},
  parameter [9:0]  CAL_VT_OFST_M1 [3:0]               = '{default:10'b0000000001},
  parameter string CAL_VT_SRC [3:0]                   = '{default:"OCTAD0"},
  parameter [2:0]  CLB_CLK_DBL_DCC [3:0]              = '{default:3'b000},
  parameter [15:0] CLOCK_FREQ [3:0]                   = '{default:200},
  parameter string CONTINUOUS_DQS [3:0]               = '{default:"FALSE"},  
  parameter string CPHY_ALP_RX_EN [3:0]               = '{default:"FALSE"}, 
  parameter string CPHY_RX_EN_0 [3:0]                 = '{default:"FALSE"},  
  parameter string CPHY_RX_EN_1 [3:0]                 = '{default:"FALSE"},  
  parameter string CPHY_TX_EN_0 [3:0]                 = '{default:"FALSE"},  
  parameter string CPHY_TX_EN_1 [3:0]                 = '{default:"FALSE"},    
  parameter string CTLE_OFST_CAL_0 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_1 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_2 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_3 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_4 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_5 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_6 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_CAL_7 [3:0]              = '{default:"CTLE_OFST_NONE"},
  parameter string DIS_IDLY_VT_TRACK [3:0]            = '{default:"FALSE"},   
  parameter string DIS_ODLY_VT_TRACK [3:0]            = '{default:"FALSE"}, 
  parameter string DIS_QDLY_VT_TRACK [3:0]            = '{default:"FALSE"}, 
  parameter string DMC_APB_SEL [3:0]                  = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_0 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_1 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_2 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_3 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_4 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_5 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_6 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_BIT_SEL_7 [3:0]                = '{default:"FALSE"}, 
  parameter string DMC_CTL_SEL [3:0]                  = '{default:"FALSE"},
  parameter string DPHY_RX_EN_0 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_RX_EN_1 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_RX_EN_2 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_RX_EN_3 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_TX_EN_0 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_TX_EN_1 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_TX_EN_2 [3:0]                 = '{default:"FALSE"},
  parameter string DPHY_TX_EN_3 [3:0]                 = '{default:"FALSE"},
  parameter string EN_CK90_CAL [3:0]                  = '{default:"FALSE"},
  parameter string EN_DCC_CAL [3:0]                   = '{default:"FALSE"}, 
  parameter string EN_DYN_DLY_MODE [3:0]              = '{default:"FALSE"}, 
  parameter string EN_FIX_DELAY_CAL [3:0]             = '{default:"FALSE"},
  parameter string EN_PRIMARY_DLL_CAL [3:0]           = '{default:"FALSE"},
  parameter string EN_SEQ_CAL [3:0]                   = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_0 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_1 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_2 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_3 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_4 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_5 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_6 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_EXT_SRC_7 [3:0]           = '{default:"FALSE"},
  parameter string IBUF_DIS_SRC_0 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_1 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_2 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_3 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_4 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_5 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_6 [3:0]               = '{default:"EXTERNAL"},
  parameter string IBUF_DIS_SRC_7 [3:0]               = '{default:"EXTERNAL"},
  parameter string MUX2RDP_CLK_SEL [3:0]              = '{default:"FALSE"},
  parameter string NPI2APB_CLK_SEL [3:0]              = '{default:"FALSE"},
  parameter [0:0] NPI_FD_NORD [3:0]                   = '{default:1'b0},
  parameter integer NQTR_DELAY_VALUE_0 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_1 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_2 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_3 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_4 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_5 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_6 [3:0]           = '{default:0},
  parameter integer NQTR_DELAY_VALUE_7 [3:0]           = '{default:0},
  parameter string ODT_SRC_0 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_1 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_2 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_3 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_4 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_5 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_6 [3:0]                    = '{default:"EXTERNAL"},
  parameter string ODT_SRC_7 [3:0]                    = '{default:"EXTERNAL"},
  parameter integer O_DELAY_VALUE_0 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_1 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_2 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_3 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_4 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_5 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_6 [3:0]              = '{default:0},
  parameter integer O_DELAY_VALUE_7 [3:0]              = '{default:0},
  parameter string PDL_CASCADE [3:0]                  = '{default:"FALSE"},
  parameter integer PQTR_DELAY_VALUE_0 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_1 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_2 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_3 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_4 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_5 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_6 [3:0]           = '{default:0},
  parameter integer PQTR_DELAY_VALUE_7 [3:0]           = '{default:0},
  parameter string PRIMARY_DLL_CONFIG [3:0]           = '{default:"MODEA"}, 
  parameter [7:0] RD_CTL_MUXSEL [3:0]                 = '{default:8'b00000000}, 
  parameter string RIUCLK_DBLR_BYPASS [3:0]           = '{default:"FALSE"},
  parameter string ROUTETHRU_0 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_1 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_2 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_3 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_4 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_5 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_6 [3:0]                  = '{default:"FALSE"},
  parameter string ROUTETHRU_7 [3:0]                  = '{default:"FALSE"},
  parameter string RXDQS_MODE [3:0]                   = '{default:"CLK_CENTER"},
  parameter string RXFIFO_MODE_0 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_1 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_2 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_3 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_4 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_5 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_6 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_MODE_7 [3:0]                = '{default:"ASYNC"},
  parameter string RXFIFO_WRCLK_SEL [3:0]             = '{default:"CLK0"},
  parameter string RX_CLK_PHASE_N [3:0]               = '{default:"SHIFT_0"},
  parameter string RX_CLK_PHASE_P [3:0]               = '{default:"SHIFT_0"},
  parameter string RX_CLOCK_ALIGN [3:0]               = '{default:"RX_CLOCK_ALIGN_NONE"}, 
  parameter [4:0] RX_DATA_WIDTH [3:0]                 = '{default:16},
  parameter string RX_GATE [3:0]                      = '{default:"DISABLE"},
  parameter string SA_OFST_CAL_0 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_1 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_2 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_3 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_4 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_5 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_6 [3:0]                = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_7 [3:0]                = '{default:"SA_OFST_NONE"}, 
  parameter string SELF_CALIBRATE [3:0]               = '{default:"ENABLE"},
  parameter [3:0] SEQ_DONE_MASK [3:0]                 = '{default:4'b1111},
  parameter string SHIFT_DQS_N [3:0]                  = '{default:"FALSE"},
  parameter string SHIFT_DQS_P [3:0]                  = '{default:"FALSE"},
  parameter string TBYTE_CTL_0 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_1 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_2 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_3 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_4 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_5 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_6 [3:0]                  = '{default:"T"},
  parameter string TBYTE_CTL_7 [3:0]                  = '{default:"T"},
  parameter [4:0] TX_DATA_WIDTH [3:0]                 = '{default:16},
  parameter integer TX_FIFO_PD_OFFSET [3:0]             = '{default:1},
  parameter string TX_FIFO_SYNC_BYPASS [3:0]          = '{default:"FALSE"},
  parameter string TX_INIT_0 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_1 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_2 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_3 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_4 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_5 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_6 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_7 [3:0]                    = '{default:"FALSE"},
  parameter string TX_INIT_T [3:0]                    = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_0 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_1 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_2 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_3 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_4 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_5 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_6 [3:0]           = '{default:"FALSE"},
  parameter string WREN_CS_OVERRIDE_7 [3:0]           = '{default:"FALSE"},
  parameter [7:0] WR_CTL_MUXSEL [3:0]                 = '{default:8'b00000000 },
  parameter [7:0] WR_DQ0_MUXSEL [3:0]                 = '{default:8'b00000000 },
  parameter [7:0] WR_DQ1_MUXSEL [3:0]                 = '{default:8'b00000000 },
  parameter [7:0] WR_EN0_MUXSEL [3:0]                 = '{default:8'b00000000 },
  parameter [7:0] WR_EN1_MUXSEL [3:0]                 = '{default:8'b00000000},
  parameter [0:0] FD_NORD [3:0]                       = '{default:1'b0},
  parameter string GT_VT_SRC [3:0]                    = '{default:"INTERNAL"},
  parameter [2:0] RIU_CLK_DBL_DCC [3:0]               = '{default:3'b000},
  parameter string GT_VT_SRC_OCTAD [3:0]              = '{default:"OCTAD0"},
  parameter [3:0] RXOFST_CAL_START [3:0]              = '{default:4'b0000},
  parameter [1:0] RXOFST_LIN_SRCH_STEPSIZE [3:0]      = '{default:2'b01},
  parameter string RXOFST_EXTEND_OFSC_RANGE [3:0]     = '{default:"TRUE"},
  parameter [7:0] RXOFST_THRESHOLD [3:0]              = '{default:8'b00000000},
  parameter [6:0] RXOFST_EXTRANGE_STEPSIZE [3:0]      = '{default:7'b0000000},
  parameter string ACC_FAST_LOCK [3:0]                = '{default:"DISABLE"},
  parameter string SEQ_DIS_0 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_1 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_2 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_3 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_4 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_5 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_6 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_DIS_7 [3:0]                    = '{default:"FALSE"},
  parameter string SEQ_HISTROGRAM_MODE [3:0]          = '{default:"DISABLE"},
  parameter string PDL_HISTOGRAM_MODE [3:0]           = '{default:"DISABLE"},
  parameter string LEG_F_HISTO_E [3:0]                = '{default:"FALSE"},
  parameter string HISTO_NO_RU [3:0]                  = '{default:"FALSE"},
  parameter [6:0] HISTO_NPI_NS [3:0]                  = '{default:7'h00},
  parameter [12:0] HISTO_DELTA_ADJ [3:0]              = '{default:13'h0000},
  parameter [9:0] HISTO_R0_TH [3:0]                   = '{default:10'h000},
  parameter [9:0] HISTO_R1_TH [3:0]                   = '{default:10'h000},
  parameter [9:0] HISTO_F0_TH [3:0]                   = '{default:10'h000},
  parameter [9:0] HISTO_F1_TH [3:0]                   = '{default:10'h000},


//cmu attributes
  parameter DMC_APB_SEL_CMU                           = "FALSE",
  parameter integer APBCLK_FREQ                       = 100,
  parameter [11:0] ATBMUX_SEL                         = 12'b000000000000,
  parameter ATB_PATH_SEL                              = "ATB_PATH_UNUSED",
  parameter CALTX_RCAL_EN                             = "FALSE",
  parameter [8:0] CALTX_RCAL_VAL                      = 9'h000,
  parameter [2:0] CMU_ADLY_BIAS                       = 3'b000,
  parameter string CMU_APB_CLK_SEL                    = "APB_CLK",
  parameter [4:0] CMU_CTLE_BIAS                       = 5'b00000,
  parameter [2:0] CMU_D2C_BIAS                        = 3'b000,
  parameter [10:0] CMU_DFE_BIAS                       = 11'b00000000000,
  parameter [4:0] CMU_LPRXBIAS_SEL                    = 5'b00000,
  parameter CMU_NPI_CLK_SEL                           = "NPI_DIV_4_CLK",
  parameter [7:0] CMU_RXBIAS_SPARE                    = 8'b00000000,
  parameter CMU_SRCH_ALGORITHM                        = "LINEAR",
  parameter [4:0] CMU_TXBIAS_SEL                      = 5'b00000,
  parameter [6:0] CMU_VREF_BIAS                       = 7'b0000000,
  parameter [6:0] DCI2LTCH_NCODE                      = 7'b0000000,
  parameter [6:0] DCI2LTCH_PCODE                      = 7'b0000000,
  parameter DCIUPDATEMODE                             = "QUIET",
  parameter [1:0] DCI_CASCADE_SEL                     = 2'b00,
  parameter DCI_CONFIG                                = "FUNCT",
  parameter [15:0] DCI_DEBUG_SEL                      = 16'b0000000000000000,
  parameter [3:0] DCI_FLTR_CTRL                       = 4'b0000,
  parameter DCI_ITER_SEL                              = "DCI_ITER_8",
  parameter DCI_LOCK_DIR                              = "FALSE",
  parameter [11:0] DCI_SCL_CTRL_N0                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N1                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N2                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N3                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_N4                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P0                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P1                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P2                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P3                    = 12'b000000000000,
  parameter [11:0] DCI_SCL_CTRL_P4                    = 12'b000000000000,
  parameter [5:0] DCI_TYPE                            = 6'b000000,
  parameter DEBUG_CALTX_RCAL_EN                       = "FALSE",
  parameter [8:0] DEBUG_CALTX_RCAL_VAL                = 9'h000,
  parameter DEBUG_DCI_LOCK_DIR                        = "FALSE",
  parameter DEBUG_RCAL_M_OVERRIDE                     = "FALSE",
  parameter DEBUG_VREF_APB_SEL                        = "FALSE",
  parameter DEBUG_VREF_MONITOR                        = "FALSE",
  parameter EN_DCI                                    = "FALSE",
  parameter EN_OUT_FLTR                               = "FALSE",
  parameter ISTANDARD                                 = "UNUSED",
  parameter OSTANDARD                                 = "UNUSED",
  parameter [8:0] RCAL_BUS                            = 9'h000,
  parameter RCAL_ITER_SEL                             = "RCAL_ITER_8",
  parameter RCAL_MODE                                 = "RCAL_QUIET",
  parameter RCAL_M_OVERRIDE                           = "FALSE",
  parameter [12:0] RCAL_SCALE                         = 13'h0000,
  parameter TST_EN                                    = "FALSE",
  parameter [9:0] VREF_0P3_CODE                       = 10'b0000000000,
  parameter [9:0] VREF_0P5_CODE                       = 10'b0000000000,
  parameter [9:0] VREF_0P75_CODE                      = 10'b0000000000,
  parameter [9:0] VREF_12P5_CODE                      = 10'b0000000000,
  parameter [9:0] VREF_16P7_CODE                      = 10'b0000000000,
  parameter VREF_MONITOR                              = "FALSE",
  parameter WAIT_BYPASS                               = "FALSE",
  parameter [3:0] ANATERM_NVAL                        = 4'b0000,
  parameter [3:0] ANATERM_PVAL                        = 4'b0000,
  parameter ANATERM_SEL                               = "FALSE",
               
//xcvr attributes                              
  parameter string IO_TYPE_M [15:0]                   = '{default:"OFF_TYPE"},         
  parameter string IO_TYPE_S [15:0]                   = '{default:"OFF_TYPE"},
  parameter string IOB_TYPE_M [15:0]                  = '{default:"MASTER"},
  parameter string IOB_TYPE_S [15:0]                  = '{default:"MASTER"},
  parameter string ISTANDARD_M [15:0]                 = '{default:"UNUSED"},
  parameter string ISTANDARD_S [15:0]                 = '{default:"UNUSED"},
  parameter string OSTANDARD_M [15:0]                 = '{default:"UNUSED"},
  parameter string OSTANDARD_S [15:0]                 = '{default:"UNUSED"},
  parameter [3:0] DRIVE_M [15:0]                      = '{default:12},
  parameter [3:0] DRIVE_S [15:0]                      = '{default:12},
  parameter string SLEW_M [15:0]                      = '{default:"FAST"},
  parameter string SLEW_S [15:0]                      = '{default:"FAST"},
  parameter string DQS_BIAS_M [15:0]                  = '{default:"FALSE"},
  parameter string DQS_BIAS_S [15:0]                  = '{default:"FALSE"},
  parameter string DC_BIAS_M [15:0]                   = '{default:"DC_BIAS_0"},
  parameter string DC_BIAS_S [15:0]                   = '{default:"DC_BIAS_0"},
  parameter string OFFSET_CNTRL_M [15:0]              = '{default:"CNTRL_NONE"},
  parameter string OFFSET_CNTRL_S [15:0]              = '{default:"CNTRL_NONE"},
  parameter string ODT_M [15:0]                       = '{default:"RTT_NONE"},
  parameter string ODT_S [15:0]                       = '{default:"RTT_NONE"},
  parameter string PULLTYPE_M [15:0]                  = '{default:"PULLDOWN"},
  parameter string PULLTYPE_S [15:0]                  = '{default:"PULLDOWN"},
  parameter string PRE_EMPHASIS_M [15:0]              = '{default:"RDRV_NONE"},
  parameter string PRE_EMPHASIS_S [15:0]              = '{default:"RDRV_NONE"},
  parameter string OUTPUT_IMPEDANCE_M [15:0]          = '{default:"RDRV_NONE_NONE"},
  parameter string OUTPUT_IMPEDANCE_S [15:0]          = '{default:"RDRV_NONE_NONE"},
  parameter string DIFF_TERM [15:0]                   = '{default:"FALSE"},
  parameter string DIFF_TERM_ADV [15:0]               = '{default:"TERM_NONE"},
  parameter string LVDS_PRE_EMPHASIS [15:0]           = '{default:"FALSE"},
  parameter string IBUF_DISABLE_0_USED [15:0]         = '{default:"FALSE_IBUFDIS"},
  parameter string IBUF_DISABLE_1_USED [15:0]         = '{default:"FALSE_IBUFDIS"},
  parameter string DYNAMIC_DCI_TS_0 [15:0]            = '{default:"FALSE"},
  parameter string DYNAMIC_DCI_TS_1 [15:0]            = '{default:"FALSE"},
  parameter string PHY2IOB_T_0_USED [15:0]            = '{default:"FALSE"},
  parameter string PHY2IOB_T_1_USED [15:0]            = '{default:"FALSE"},
  parameter [0:0] PR_CONST_DATA_M [15:0]              = '{default:1'b0},
  parameter [0:0] PR_CONST_DATA_S [15:0]              = '{default:1'b0},
  parameter [0:0] PR_CONST_TRI_M [15:0]               = '{default:1'b1},
  parameter [0:0] PR_CONST_TRI_S [15:0]               = '{default:1'b1},
  parameter string DIFF_SLAVE_RX_EN [15:0]            = '{default:"FALSE"},
  parameter string EN_OMUX [15:0]                     = '{default:"FALSE"},
  parameter string IBUF_LOW_PWR [15:0]                = '{default:"TRUE"},
  parameter [0:0] VREF_H1M_PER_OCTAD_M [15:0]         = '{default:1'b1},
  parameter [0:0] VREF_H1M_PER_OCTAD_S [15:0]         = '{default:1'b1},
  parameter [9:0] VREF_H1M_VALUE_M [15:0]             = '{default:10'b1000000000},
  parameter [9:0] VREF_H1M_VALUE_S [15:0]             = '{default:10'b1000000000},
  parameter [0:0] VREF_H1P_PER_OCTAD_M [15:0]         = '{default:1'b1},
  parameter [0:0] VREF_H1P_PER_OCTAD_S [15:0]         = '{default:1'b1},
  parameter [9:0] VREF_H1P_VALUE_M [15:0]             = '{default:10'b1000000000},
  parameter [9:0] VREF_H1P_VALUE_S [15:0]             = '{default:10'b1000000000},
  parameter string DFE_EQ [15:0]                      = '{default:"DFE_NONE"},
  parameter string DFE_INIT [15:0]                    = '{default:"RESET"}, 
  parameter string DQS_ANA_DETECTION_M [15:0]         = '{default:"FALSE"},
  parameter string DQS_ANA_DETECTION_S [15:0]         = '{default:"FALSE"}, 
  parameter string DIFF_IN_PIN_SWAP [15:0]            = '{default:"FALSE"},
  parameter string MIPI_CPHY_PAD [15:0]               = '{default:"MIPI_CPHY_PAD_A"},
  parameter string MIPI_ALPRX_EN_M [15:0]             = '{default:"FALSE"},
  parameter string MIPI_ALPRX_EN_S [15:0]             = '{default:"FALSE"},
  parameter [0:0] RX_IGNORE_KEEPER_M [15:0]           = '{default:1'b1},
  parameter [0:0] RX_IGNORE_KEEPER_S [15:0]           = '{default:1'b1},
  parameter string CCIO_EN_M [15:0]                   = '{default:"FALSE"},
  parameter string CCIO_EN_S [15:0]                   = '{default:"FALSE"},
  parameter string RX2TX_LOOPBACK_M [15:0]            = '{default:"FALSE"},
  parameter string RX2TX_LOOPBACK_S [15:0]            = '{default:"FALSE"},
  //parameter string RX_CLOCK_ALIGN [15:0]              = '{default:"RX_CLOCK_ALIGN_NONE"},
  parameter string CASCADE_IDL [15:0]                 = '{default:"CASCADE_IDL_DEFAULT_TBD"},
  parameter string TX2RX_PREDRV_LOOPBACK_M [15:0]     = '{default:"FALSE"},
  parameter string TX2RX_PREDRV_LOOPBACK_S [15:0]     = '{default:"FALSE"}, 
  parameter string SA_OFST_CAL [15:0]                 = '{default:"SA_OFST_NONE"},
  parameter [5:0] SA_H1ME_OFST_VAL_M [15:0]           = '{default:6'b000000},
  parameter [5:0] SA_H1ME_OFST_VAL_S [15:0]           = '{default:6'b000000},
  parameter [0:0] SA_H1ME_OFST_POL_M [15:0]           = '{default:1'b0},
  parameter [0:0] SA_H1ME_OFST_POL_S [15:0]           = '{default:1'b0},
  parameter [5:0] SA_H1MO_OFST_VAL_M [15:0]           = '{default:6'b000000},
  parameter [5:0] SA_H1MO_OFST_VAL_S [15:0]           = '{default:6'b000000},
  parameter [0:0] SA_H1MO_OFST_POL_M [15:0]           = '{default:1'b0},
  parameter [0:0] SA_H1MO_OFST_POL_S [15:0]           = '{default:1'b0},
  parameter [5:0] SA_H1PE_OFST_VAL_M [15:0]           = '{default:6'b000000},
  parameter [5:0] SA_H1PE_OFST_VAL_S [15:0]           = '{default:6'b000000},
  parameter [0:0] SA_H1PE_OFST_POL_M [15:0]           = '{default:1'b0},
  parameter [0:0] SA_H1PE_OFST_POL_S [15:0]           = '{default:1'b0},
  parameter [5:0] SA_H1PO_OFST_VAL_M [15:0]           = '{default:6'b000000},
  parameter [5:0] SA_H1PO_OFST_VAL_S [15:0]           = '{default:6'b000000},
  parameter [0:0] SA_H1PO_OFST_POL_M [15:0]           = '{default:1'b0},
  parameter [0:0] SA_H1PO_OFST_POL_S [15:0]           = '{default:1'b0},
  parameter string ADL_EN [15:0]                      = '{default:"ADL_NONE"},
  parameter string ADL_OFST_CAL [15:0]                = '{default:"ADL_OFST_NONE"}, 
  parameter [0:0] ADL_H1ME_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] ADL_H1ME_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [3:0] ADL_H1ME_OFST_VALUE_M [15:0]        = '{default:4'b0000},
  parameter [3:0] ADL_H1ME_OFST_VALUE_S [15:0]        = '{default:4'b0000},
  parameter [0:0] ADL_H1MO_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] ADL_H1MO_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [3:0] ADL_H1MO_OFST_VALUE_M [15:0]        = '{default:4'b0000},
  parameter [3:0] ADL_H1MO_OFST_VALUE_S [15:0]        = '{default:4'b0000},
  parameter [0:0] ADL_H1PE_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] ADL_H1PE_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [3:0] ADL_H1PE_OFST_VALUE_M [15:0]        = '{default:4'b0000},
  parameter [3:0] ADL_H1PE_OFST_VALUE_S [15:0]        = '{default:4'b0000},
  parameter [0:0] ADL_H1PO_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] ADL_H1PO_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [3:0] ADL_H1PO_OFST_VALUE_M [15:0]        = '{default:4'b0000},
  parameter [3:0] ADL_H1PO_OFST_VALUE_S [15:0]        = '{default:4'b0000},
  parameter [5:0] CTLE_H1P_OFST_VAL_M [15:0]          = '{default:6'b000000},
  parameter [5:0] CTLE_H1P_OFST_VAL_S [15:0]          = '{default:6'b000000},
  parameter [0:0] CTLE_H1P_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] CTLE_H1P_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [5:0] CTLE_H1M_OFST_VAL_M [15:0]          = '{default:6'b000000},
  parameter [5:0] CTLE_H1M_OFST_VAL_S [15:0]          = '{default:6'b000000},
  parameter [0:0] CTLE_H1M_OFST_POL_M [15:0]          = '{default:1'b0},
  parameter [0:0] CTLE_H1M_OFST_POL_S [15:0]          = '{default:1'b0},
  parameter [0:0] DFE_H2_NEG_POL_M [15:0]             = '{default:1'b0},
  parameter [0:0] DFE_H2_NEG_POL_S [15:0]             = '{default:1'b0},
  parameter [4:0] DFE_H2_TAP_WEIGHT_M [15:0]          = '{default:5'b00000},
  parameter [4:0] DFE_H2_TAP_WEIGHT_S [15:0]          = '{default:5'b00000},
  parameter [0:0] DFE_H3_NEG_POL_M [15:0]             = '{default:1'b0},
  parameter [0:0] DFE_H3_NEG_POL_S [15:0]             = '{default:1'b0},
  parameter [4:0] DFE_H3_TAP_WEIGHT_M [15:0]          = '{default:5'b00000},
  parameter [4:0] DFE_H3_TAP_WEIGHT_S [15:0]          = '{default:5'b00000},
  parameter [0:0] DFE_H4_NEG_POL_M [15:0]             = '{default:1'b0},
  parameter [0:0] DFE_H4_NEG_POL_S [15:0]             = '{default:1'b0},
  parameter [3:0] DFE_H4_TAP_WEIGHT_M [15:0]          = '{default:4'b0000},
  parameter [3:0] DFE_H4_TAP_WEIGHT_S [15:0]          = '{default:4'b0000},
  parameter string LL_2TO1_MODE_0 [15:0]              = '{default:"FALSE"},
  parameter string LL_2TO1_MODE_1 [15:0]              = '{default:"FALSE"},
  parameter string CTLE_EQ [15:0]                     = '{default:"CTLE_EQ_LEVEL0"},
  parameter string CTLE_OFST [15:0]                   = '{default:"CTLE_OFST_NONE"},
  parameter [31:0] VCCINT_V1 [15:0]                   = '{default:0},
  parameter [31:0] VCCINT_V2 [15:0]                   = '{default:0},
  parameter [31:0] VCCINT_V3 [15:0]                   = '{default:0},
  parameter [31:0] VCCINT_V4 [15:0]                   = '{default:0},
  parameter [4:0] PHY2XCV_LATENCY [15:0]              = '{default:8},
  parameter [1:0] RX_LOAD_DLY [15:0]                  = '{default:2'b00},
  parameter string CPHY_TERM_M [15:0]                 = '{default:"FALSE"},
  parameter string CPHY_TERM_S [15:0]                 = '{default:"FALSE"}, 
  parameter string CPHY_TERM_ADV [15:0]               = '{default:"CPHY_TERM_NONE"},
  parameter string MIPI_ALPTX_EN_M [15:0]             = '{default:"FALSE"},
  parameter string MIPI_ALPTX_EN_S [15:0]             = '{default:"FALSE"},
  parameter [31:0] VCCAUX_V1P2 [15:0]                 = '{default:0},
  parameter [31:0] VCCAUX_V1P35 [15:0]                = '{default:0},
  parameter [31:0] VCCAUX_V1P5 [15:0]                 = '{default:0},
  parameter string RIUCLK_DBLR_BYPASS_XCVR [15:0]     = '{default:"FALSE"},
  parameter string TX_INIT_0_XCVR [15:0]              = '{default:"FALSE"},        
  parameter string TX_INIT_1_XCVR [15:0]              = '{default:"FALSE"}, 
  parameter string TX_INIT_T_XCVR [15:0]              = '{default:"FALSE"},
  parameter string USE_IBUFDISABLE [15:0]             = '{default:"FALSE_IBUFDIS"},
  parameter string CONTINUOUS_DQS_XCVR [15:0]         = '{default:"FALSE"},
  parameter [7:0] WR_DQ0_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter [7:0] WR_EN0_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter [7:0] WR_DQ1_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter [7:0] WR_EN1_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter [7:0] WR_CTL_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter [7:0] RD_CTL_MUXSEL_XCVR [15:0]           = '{default:8'b00000000}, 
  parameter string ROUTETHRU_0_XCVR [15:0]            = '{default:"FALSE"},
  parameter string ROUTETHRU_1_XCVR [15:0]            = '{default:"FALSE"},
  parameter [3:0] RX_DATA_WIDTH_XCVR [15:0]           = '{default:8}, 
  parameter [3:0] TX_DATA_WIDTH_XCVR [15:0]           = '{default:8},
  parameter string IOB_TYPE [31:0]                    = '{default:"TX"},
  parameter string RX_CLOCK_ALIGN_M [15:0]            = '{default:"RX_CLOCK_ALIGN_NONE"},
  parameter string RX_CLOCK_ALIGN_S [15:0]            = '{default:"RX_CLOCK_ALIGN_NONE"},
  parameter string CTLE_EQ_M [15:0]                   = '{default:"CTLE_EQ_NONE"},
  parameter string CTLE_EQ_S [15:0]                   = '{default:"CTLE_EQ_NONE"},
  parameter string CTLE_OFST_M [15:0]                 = '{default:"CTLE_OFST_NONE"},
  parameter string CTLE_OFST_S [15:0]                 = '{default:"CTLE_OFST_NONE"},
  parameter string SA_OFST_CAL_M [15:0]               = '{default:"SA_OFST_NONE"},
  parameter string SA_OFST_CAL_S [15:0]               = '{default:"SA_OFST_NONE"},
  parameter string CASCADE_IDL_M [15:0]               = '{default:"UNUSED_CASC"},
  parameter string CASCADE_IDL_S [15:0]               = '{default:"UNUSED_CASC"},
  parameter string CASCADE_ODL_M [15:0]               = '{default:"UNUSED_CASC_O"},
  parameter string CASCADE_ODL_S [15:0]               = '{default:"UNUSED_CASC_O"},
  parameter string DFE_EQ_M [15:0]                    = '{default:"DFE_NONE"},
  parameter string DFE_EQ_S [15:0]                    = '{default:"DFE_NONE"},
  parameter string DFE_INIT_M [15:0]                  = '{default:"RESET"},
  parameter string DFE_INIT_S [15:0]                  = '{default:"RESET"},
  parameter string MIPI_CPHY_PAD_M [15:0]             = '{default:"MIPI_CPHY_PAD_A"},
  parameter string MIPI_CPHY_PAD_S [15:0]             = '{default:"MIPI_CPHY_PAD_A"},
  parameter string RX_GATING [15:0]                   = '{default:"DISABLE"},
  parameter string USE_IBUFDISABLE_M [15:0]           = '{default:"FALSE_IBUFDIS"},
  parameter string USE_IBUFDISABLE_S [15:0]           = '{default:"FALSE_IBUFDIS"},
  parameter string PHY_REGENERATE                     = "true"
) (
// CMPHY OCTAD ports
  output [3:0]  DLY_RDY,
  output [3:0] MUX2APB_PCLK,
  //output [7:0] MUX2RDP_CLK, 
  //output [3:0] MUX2WRP_CLK, 
  output [7:0]  PHY_FIFO_EMPTY,
  input [15:0] XCV2PHY_LP_I_0,
  input [15:0] XCV2PHY_LP_I_1,
  output [3:0]  PHY_PD,
  output [511:0] PHY_Q,
  output [3:0] PHY_RDY,
  output [3:0] PHY_STATUS,
  output [79:0] PRDATA,
  output [4:0] PREADY,
  output [4:0] PSLVERR, 
  output [7:0] RXFIFO_WR_CLK,

  input [31:0] DYN_DCI_IN,
  input [31:0] IBUFDISABLE,
  input [49:0] PADDR,
  input [4:0]PCLK,
  input [4:0]PENABLE,
  input [3:0]PHY_2TO1_CLK,
  input [3:0]PHY_CLK,
  input [511:0] PHY_D,
  input [7:0] PHY_FIFO_RDEN,
  input [31:0] PHY_KEEPER_EN,
  input [15:0] PHY_LP_RX_DIS_OR_TERM_EN,
  input [15:0] PHY_LP_TX_O_0,
  input [15:0] PHY_LP_TX_O_1,
  input [15:0] PHY_LP_TX_T,
  input [31:0] PHY_RDCS0,
  input [31:0] PHY_RDCS1,
  input [31:0] PHY_RDEN,
  input [3:0]PHY_RST,
  input [7:0] PHY_RXFIFO_RDCLK,
  input [31:0] PHY_WRCS0,
  input [31:0] PHY_WRCS1,
  input [31:0] PHY_WREN,
  //input [3:0] POR_B_VCCINT_SOC,
  input [4:0]PRESETN,
  input [4:0]PSEL,
  input [79:0] PWDATA,
  input [4:0]PWRITE,
  input [31:0] RX_RST,
  input [31:0] T,
  input [31:0] TX_RST,

//xcvr_x2 ports 
  output [15:0] DQS_DLY_OUT_R,
  output [15:0] XCV2CLK_DIV64_CLK,
  inout [31:0]IOB,
  input PLL_CLK0,
  input PLL_CLK90,
 // input [95:0] CTRLXCV_SCAN_DATA_IN_INT,
  
//cmu ports
  output [14:0] CMU2CMU_RCAL_OUT,
  output DCI_LOCK_DONE_DWN,
  output DCI_LOCK_DONE_UP, 
  output POR_B_VCCINT_SOC_CMU, 
  output MUX2APB_PCLK_CMU, 
  input [14:0] CMU2CMU_RCAL_IN,
  //input SCAN_EN,          
  //input SCAN_MODE,        
  //input SCAN_MODE_RST_B,  
  //input SCAN_RST_BYP,     
  //input DFX_SCAN_EN,      
  //input DFX_SCAN_MODE,    
  //input DFX_SCAN_MODE_RST_N, 
  //input DFX_SCAN_RST_BYP,

  //input CMU_SCAN_EN,         
  //input CMU_SCAN_MODE,       
  //input CMU_SCAN_MODE_RST_B, 
  //input CMU_SCAN_RST_BYP,    
  input DCI_LOCK_INIT_DWN,   
  input DCI_LOCK_INIT_UP,    
  input MASTER_EN_PIN,       
  input OCTAD_VREF_H1M,      
  input OCTAD_VREF_H1P,      
  input [2:0] SYS_RST_B  
);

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
 
wire [63:0] PHY_Q0; 
wire [63:0] PHY_Q1;
wire [63:0] PHY_Q2;
wire [63:0] PHY_Q3;
wire [63:0] PHY_Q4;
wire [63:0] PHY_Q5;
wire [63:0] PHY_Q6;
wire [63:0] PHY_Q7;
wire [63:0] PHY_D0;
wire [63:0] PHY_D1;
wire [63:0] PHY_D2;
wire [63:0] PHY_D3;
wire [63:0] PHY_D4;
wire [63:0] PHY_D5;
wire [63:0] PHY_D6;
wire [63:0] PHY_D7;

wire [15:0] XCV2PHYPLL_RX_OUT_M; 
wire [15:0] XCV2PHYPLL_RX_OUT_S;

wire [15:0] diff_p_int;
wire [15:0] diff_n_int;

//phy <-> xcvr write signals
wire [15:0]XCV2PHY_WR_CLK;
wire [159:0]PHY2XCV_WR_CTL;
wire [511:0]PHY2XCV_WR_DQ;
wire [3:0]XCV2PHY_WR_CLK0;
wire [3:0]XCV2PHY_WR_CLK1;
wire [3:0]XCV2PHY_WR_CLK2;
wire [3:0]XCV2PHY_WR_CLK3;
wire [39:0]PHY2XCV_WR_CTL0;
wire [39:0]PHY2XCV_WR_CTL1;
wire [39:0]PHY2XCV_WR_CTL2;
wire [39:0]PHY2XCV_WR_CTL3;
wire [127:0]PHY2XCV_WR_DQ0;
wire [127:0]PHY2XCV_WR_DQ1;
wire [127:0]PHY2XCV_WR_DQ2;
wire [127:0]PHY2XCV_WR_DQ3;
wire [31:0] PHY2XCV_DYNAMIC_DCI_TS;
wire [31:0] PHY2XCV_IBUF_DIS_OR_HS_RX_DIS;

//phy <-> xcvr read signals
wire [255:0]XCV2PHY_RD_DQ;
wire [31:0]XCV2PHY_RD_CLK;
wire [127:0]PHY2XCV_RD_CTL;
wire [31:0] PHY2XCV_RD_CTL0;
wire [31:0] PHY2XCV_RD_CTL1;
wire [31:0] PHY2XCV_RD_CTL2;
wire [31:0] PHY2XCV_RD_CTL3;
wire [7:0]XCV2PHY_RD_CLK0;
wire [7:0]XCV2PHY_RD_CLK1;
wire [7:0]XCV2PHY_RD_CLK2;
wire [7:0]XCV2PHY_RD_CLK3;
wire [63:0]XCV2PHY_RD_DQ0;
wire [63:0]XCV2PHY_RD_DQ1;
wire [63:0]XCV2PHY_RD_DQ2;
wire [63:0]XCV2PHY_RD_DQ3;

wire [3:0]PHY2XCV_2TO1_CLK;
wire [15:0]PHY_LP_I_0;
wire [15:0]PHY_LP_I_1;
  
//phy <-> xcvr riu signals
wire [15:0]XCV2RIU_CK;             
wire [63:0]XCV2RIU_RD;        
wire [15:0]RIU2XCV_CK;             
wire [15:0]RIU2XCV_RST;            
wire [15:0]RIU2XCV_CA;             
wire [15:0]RIU2XCV_WR;
wire [3:0]XCV2RIU_CK0;
wire [3:0]XCV2RIU_CK1;
wire [3:0]XCV2RIU_CK2;
wire [3:0]XCV2RIU_CK3;
wire [15:0]XCV2RIU_RD0;   
wire [15:0]XCV2RIU_RD1;   
wire [15:0]XCV2RIU_RD2;   
wire [15:0]XCV2RIU_RD3;   
wire [3:0]RIU2XCV_CK0; 
wire [3:0]RIU2XCV_CK1; 
wire [3:0]RIU2XCV_CK2; 
wire [3:0]RIU2XCV_CK3; 
wire [3:0]RIU2XCV_RST0;  
wire [3:0]RIU2XCV_RST1;  
wire [3:0]RIU2XCV_RST2;  
wire [3:0]RIU2XCV_RST3;  
wire [3:0]RIU2XCV_CA0; 
wire [3:0]RIU2XCV_CA1; 
wire [3:0]RIU2XCV_CA2; 
wire [3:0]RIU2XCV_CA3; 
wire [3:0]RIU2XCV_WR0;
wire [3:0]RIU2XCV_WR1;
wire [3:0]RIU2XCV_WR2;
wire [3:0]RIU2XCV_WR3;
wire [63:0] XCV2CLK_RIU_CLK0_DCD_ADJ;
wire [15:0] XCV2CLK_RIU_CLK0_DCD_ADJ_SEL; 
wire [63:0] XCV2CLK_RIU_CLK90_DCD_ADJ;
wire [15:0] XCV2CLK_RIU_CLK90_DCD_ADJ_SEL;

//cmu signals
wire  [271:0] CMU2XCVDCI;
wire  [16:0] CMU2XCV_DCI;

//dccinvbuf
wire [3:0] PLL_CLK0_BUF;
wire [3:0] PLL_CLK90_BUF; 

//TODO
wire [15:0] XCV2XCV_PAD_P;             
wire [15:0] XCV2XCV_PAD_N;
wire [31:0] XCV2XCV_RX2TX_DIN;     
wire [31:0] XCV2XCV_RX2TX_DOUT;
              
wire [15:0] XCV2XCV_PDQS_O;        
wire [15:0] XCV2XCV_NDQS_O;        
wire [15:0] XCV2XCV_PDQS_DLY_O;    
wire [15:0] XCV2XCV_NDQS_DLY_O;    
wire [15:0] XCV2XCV_PDQS_IN;       
wire [15:0] XCV2XCV_NDQS_IN;      
wire [15:0] XCV2XCV_CPHY_CLK_IN; 
wire [15:0] XCV2XCV_VREF_H1M_I;    
wire [15:0] XCV2XCV_VREF_H1P_I;    
wire [15:0] XCV2XCV_VREF_H1M_O;    
wire [15:0] XCV2XCV_VREF_H1P_O;    
wire [15:0] XCV2XCV_CPHY_CLK_OUT;  
wire [15:0] XCV2XCV_RX0_RDQS_OUT; 
wire [15:0] XCV2XCV_RX1_RDQS_OUT;  
wire [15:0] XCV2XCV_RX0_RDQS_IN;   
wire [15:0] XCV2XCV_RX1_RDQS_IN;   
wire [15:0] XCV2XCV_RX2_RDQS_IN;   
wire [271:0] DCI_BUS_BUF_OUT;

wire [31:0] UNUSED; //IOB unused 
wire [32*16-1:0] NC;   
wire [15:0] NC_DQS_IN_R;
wire [15:0] DQS_IN_R;
 
genvar i;
generate for (i=0; i<=3; i=i+1) begin: OCTAD
  if(OCTAD_EN[i] == "TRUE") begin: UNISIM
//PHY_DQ    
    assign PHY_D0[(i+1)*16-1 : i*16] = PHY_D[(i*128)+15  : i*128];   
    assign PHY_D1[(i+1)*16-1 : i*16] = PHY_D[(i*128)+31  : (i*128)+16];
    assign PHY_D2[(i+1)*16-1 : i*16] = PHY_D[(i*128)+47  : (i*128)+32];
    assign PHY_D3[(i+1)*16-1 : i*16] = PHY_D[(i*128)+63  : (i*128)+48];
    assign PHY_D4[(i+1)*16-1 : i*16] = PHY_D[(i*128)+79  : (i*128)+64];
    assign PHY_D5[(i+1)*16-1 : i*16] = PHY_D[(i*128)+95  : (i*128)+80];
    assign PHY_D6[(i+1)*16-1 : i*16] = PHY_D[(i*128)+111 : (i*128)+96];
    assign PHY_D7[(i+1)*16-1 : i*16] = PHY_D[(i*128)+127 : (i*128)+112];
    
    assign PHY_Q[(i*128)+15  : (i*128)]     = PHY_Q0[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+31  : (i*128)+16]  = PHY_Q1[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+47  : (i*128)+32]  = PHY_Q2[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+63  : (i*128)+48]  = PHY_Q3[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+79  : (i*128)+64]  = PHY_Q4[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+95  : (i*128)+80]  = PHY_Q5[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+111 : (i*128)+96]  = PHY_Q6[(i+1)*16-1 : i*16]; 
    assign PHY_Q[(i*128)+127 : (i*128)+112] = PHY_Q7[(i+1)*16-1 : i*16]; 

		CMPHY_OCTAD
			 #(
      .APBCLK_FREQ              (APBCLK_FREQ),
      .CAL_DQS_SRC              (CAL_DQS_SRC[i]),
      .CAL_REFCLK_EN            (CAL_REFCLK_EN[i]), 
      .CAL_VT_OFST_C            (CAL_VT_OFST_C[i]), 
      .CAL_VT_OFST_EN           (CAL_VT_OFST_EN[i]),
      .CAL_VT_OFST_M0           (CAL_VT_OFST_M0[i]),
      .CAL_VT_OFST_M1           (CAL_VT_OFST_M1[i]),
      .CAL_VT_SRC               (CAL_VT_SRC[i]),
      .GT_VT_SRC_OCTAD          (GT_VT_SRC_OCTAD[i]),
      .CLB_CLK_DBL_DCC          (CLB_CLK_DBL_DCC[i]),
      .CLOCK_FREQ               (CLOCK_FREQ[i]), 
      .CONTINUOUS_DQS           (CONTINUOUS_DQS[i]),
    //.CPHY_ALP_RX_EN           (CPHY_ALP_RX_EN[i]),    
      .CPHY_RX_EN_0             (CPHY_RX_EN_0[i]),
      .CPHY_RX_EN_1             (CPHY_RX_EN_1[i]),
      .CPHY_TX_EN_0             (CPHY_TX_EN_0[i]),
      .CPHY_TX_EN_1             (CPHY_TX_EN_1[i]),     
      .CTLE_OFST_CAL_0          (CTLE_OFST_CAL_0[i]),
      .CTLE_OFST_CAL_1          (CTLE_OFST_CAL_1[i]),
      .CTLE_OFST_CAL_2          (CTLE_OFST_CAL_2[i]),
      .CTLE_OFST_CAL_3          (CTLE_OFST_CAL_3[i]),
      .CTLE_OFST_CAL_4          (CTLE_OFST_CAL_4[i]),
      .CTLE_OFST_CAL_5          (CTLE_OFST_CAL_5[i]),
      .CTLE_OFST_CAL_6          (CTLE_OFST_CAL_6[i]),
      .CTLE_OFST_CAL_7          (CTLE_OFST_CAL_7[i]),
      .DMC_APB_SEL              (DMC_APB_SEL[i]),          
      .DMC_BIT_SEL_0            (DMC_BIT_SEL_0[i]),        
      .DMC_BIT_SEL_1            (DMC_BIT_SEL_1[i]),        
      .DMC_BIT_SEL_2            (DMC_BIT_SEL_2[i]),        
      .DMC_BIT_SEL_3            (DMC_BIT_SEL_3[i]),        
      .DMC_BIT_SEL_4            (DMC_BIT_SEL_4[i]),        
      .DMC_BIT_SEL_5            (DMC_BIT_SEL_5[i]),        
      .DMC_BIT_SEL_6            (DMC_BIT_SEL_6[i]),        
      .DMC_BIT_SEL_7            (DMC_BIT_SEL_7[i]),        
      .DMC_CTL_SEL              (DMC_CTL_SEL[i]),      
      .DPHY_RX_EN_0             (DPHY_RX_EN_0[i]),     
      .DPHY_RX_EN_1             (DPHY_RX_EN_1[i]),
      .DPHY_RX_EN_2             (DPHY_RX_EN_2[i]),
      .DPHY_RX_EN_3             (DPHY_RX_EN_3[i]),
      .DPHY_TX_EN_0             (DPHY_TX_EN_0[i]),
      .DPHY_TX_EN_1             (DPHY_TX_EN_1[i]),
      .DPHY_TX_EN_2             (DPHY_TX_EN_2[i]),
      .DPHY_TX_EN_3             (DPHY_TX_EN_3[i]),
      .EN_CK90_CAL              (EN_CK90_CAL[i]), 
      .EN_DCC_CAL               (EN_DCC_CAL[i]),
      .EN_FIX_DELAY_CAL         (EN_FIX_DELAY_CAL[i]), 
      .EN_PRIMARY_DLL_CAL       (EN_PRIMARY_DLL_CAL[i]),
      .EN_SEQ_CAL               (EN_SEQ_CAL[i]),  
      .IBUF_DIS_EXT_SRC_0       (IBUF_DIS_EXT_SRC_0[i]), 
      .IBUF_DIS_EXT_SRC_1       (IBUF_DIS_EXT_SRC_1[i]),
      .IBUF_DIS_EXT_SRC_2       (IBUF_DIS_EXT_SRC_2[i]),
      .IBUF_DIS_EXT_SRC_3       (IBUF_DIS_EXT_SRC_3[i]),
      .IBUF_DIS_EXT_SRC_4       (IBUF_DIS_EXT_SRC_4[i]),
      .IBUF_DIS_EXT_SRC_5       (IBUF_DIS_EXT_SRC_5[i]),
      .IBUF_DIS_EXT_SRC_6       (IBUF_DIS_EXT_SRC_6[i]),
      .IBUF_DIS_EXT_SRC_7       (IBUF_DIS_EXT_SRC_7[i]),
      .IBUF_DIS_SRC_0           (IBUF_DIS_SRC_0[i]),       
      .IBUF_DIS_SRC_1           (IBUF_DIS_SRC_1[i]),       
      .IBUF_DIS_SRC_2           (IBUF_DIS_SRC_2[i]),       
      .IBUF_DIS_SRC_3           (IBUF_DIS_SRC_3[i]),       
      .IBUF_DIS_SRC_4           (IBUF_DIS_SRC_4[i]),       
      .IBUF_DIS_SRC_5           (IBUF_DIS_SRC_5[i]),       
      .IBUF_DIS_SRC_6           (IBUF_DIS_SRC_6[i]),       
      .IBUF_DIS_SRC_7           (IBUF_DIS_SRC_7[i]),             
    // .MUX2RDP_CLK_SEL          (MUX2RDP_CLK_SEL[i]),  
    //.NPI2APB_CLK_SEL          (NPI2APB_CLK_SEL[i]),     
    //.NPI_FD_NORD              (NPI_FD_NORD[i]),   
      .NQTR_DELAY_VALUE_0       (NQTR_DELAY_VALUE_0[i]), 
      .NQTR_DELAY_VALUE_1       (NQTR_DELAY_VALUE_1[i]),
      .NQTR_DELAY_VALUE_2       (NQTR_DELAY_VALUE_2[i]),
      .NQTR_DELAY_VALUE_3       (NQTR_DELAY_VALUE_3[i]),
      .NQTR_DELAY_VALUE_4       (NQTR_DELAY_VALUE_4[i]),
      .NQTR_DELAY_VALUE_5       (NQTR_DELAY_VALUE_5[i]),
      .NQTR_DELAY_VALUE_6       (NQTR_DELAY_VALUE_6[i]),
      .NQTR_DELAY_VALUE_7       (NQTR_DELAY_VALUE_7[i]),
    //  .ODT_SRC_0                (ODT_SRC_0[i]),            
    //  .ODT_SRC_1                (ODT_SRC_1[i]),            
    //  .ODT_SRC_2                (ODT_SRC_2[i]),            
    //  .ODT_SRC_3                (ODT_SRC_3[i]),            
    //  .ODT_SRC_4                (ODT_SRC_4[i]),            
    //  .ODT_SRC_5                (ODT_SRC_5[i]),            
    //  .ODT_SRC_6                (ODT_SRC_6[i]),            
    //  .ODT_SRC_7                (ODT_SRC_7[i]),            
      .O_DELAY_VALUE_0          (O_DELAY_VALUE_0[i]),              
      .O_DELAY_VALUE_1          (O_DELAY_VALUE_1[i]),
      .O_DELAY_VALUE_2          (O_DELAY_VALUE_2[i]),
      .O_DELAY_VALUE_3          (O_DELAY_VALUE_3[i]),
      .O_DELAY_VALUE_4          (O_DELAY_VALUE_4[i]),
      .O_DELAY_VALUE_5          (O_DELAY_VALUE_5[i]),
      .O_DELAY_VALUE_6          (O_DELAY_VALUE_6[i]),
      .O_DELAY_VALUE_7          (O_DELAY_VALUE_7[i]),
      .PDL_CASCADE              (PDL_CASCADE[i]), 
      .PQTR_DELAY_VALUE_0       (PQTR_DELAY_VALUE_0[i]), 
      .PQTR_DELAY_VALUE_1       (PQTR_DELAY_VALUE_1[i]),
      .PQTR_DELAY_VALUE_2       (PQTR_DELAY_VALUE_2[i]),
      .PQTR_DELAY_VALUE_3       (PQTR_DELAY_VALUE_3[i]),
      .PQTR_DELAY_VALUE_4       (PQTR_DELAY_VALUE_4[i]),
      .PQTR_DELAY_VALUE_5       (PQTR_DELAY_VALUE_5[i]),
      .PQTR_DELAY_VALUE_6       (PQTR_DELAY_VALUE_6[i]),
      .PQTR_DELAY_VALUE_7       (PQTR_DELAY_VALUE_7[i]),
      .PRIMARY_DLL_CONFIG       (PRIMARY_DLL_CONFIG[i]),
      //.RD_CTL_MUXSEL            (RD_CTL_MUXSEL[i]),
      .RIUCLK_DBLR_BYPASS       (RIUCLK_DBLR_BYPASS[i]),            
      .ROUTETHRU_0              (ROUTETHRU_0[i]),          
      .ROUTETHRU_1              (ROUTETHRU_1[i]),          
      .ROUTETHRU_2              (ROUTETHRU_2[i]),          
      .ROUTETHRU_3              (ROUTETHRU_3[i]),          
      .ROUTETHRU_4              (ROUTETHRU_4[i]),          
      .ROUTETHRU_5              (ROUTETHRU_5[i]),          
      .ROUTETHRU_6              (ROUTETHRU_6[i]),          
      .ROUTETHRU_7              (ROUTETHRU_7[i]),                     
      .RXFIFO_MODE_0            (RXFIFO_MODE_0[i]),        
      .RXFIFO_MODE_1            (RXFIFO_MODE_1[i]),        
      .RXFIFO_MODE_2            (RXFIFO_MODE_2[i]),        
      .RXFIFO_MODE_3            (RXFIFO_MODE_3[i]),        
      .RXFIFO_MODE_4            (RXFIFO_MODE_4[i]),        
      .RXFIFO_MODE_5            (RXFIFO_MODE_5[i]),        
      .RXFIFO_MODE_6            (RXFIFO_MODE_6[i]),        
      .RXFIFO_MODE_7            (RXFIFO_MODE_7[i]),        
      .RXFIFO_WRCLK_SEL         (RXFIFO_WRCLK_SEL[i]),      
     // .RX_CLK_PHASE_N           (RX_CLK_PHASE_N[i]),       
     // .RX_CLK_PHASE_P           (RX_CLK_PHASE_P[i]),       
      .RX_CLOCK_ALIGN           (RX_CLOCK_ALIGN[i]), 
      .RX_DATA_WIDTH            (RX_DATA_WIDTH[i]),           
    //  .RX_GATE                  (RX_GATE[i]),                
      .SA_OFST_CAL_0            (SA_OFST_CAL_0[i]), 
      .SA_OFST_CAL_1            (SA_OFST_CAL_1[i]),
      .SA_OFST_CAL_2            (SA_OFST_CAL_2[i]),
      .SA_OFST_CAL_3            (SA_OFST_CAL_3[i]),
      .SA_OFST_CAL_4            (SA_OFST_CAL_4[i]),
      .SA_OFST_CAL_5            (SA_OFST_CAL_5[i]),
      .SA_OFST_CAL_6            (SA_OFST_CAL_6[i]),
      .SA_OFST_CAL_7            (SA_OFST_CAL_7[i]),
    //  .SELF_CALIBRATE           (SELF_CALIBRATE[i]),      
      .SEQ_DONE_MASK            (SEQ_DONE_MASK[i]), 
    //  .SHIFT_DQS_N              (SHIFT_DQS_N[i]), 
   //   .SHIFT_DQS_P              (SHIFT_DQS_P[i]), 
      .TBYTE_CTL_0              (TBYTE_CTL_0[i]),         
      .TBYTE_CTL_1              (TBYTE_CTL_1[i]),         
      .TBYTE_CTL_2              (TBYTE_CTL_2[i]),         
      .TBYTE_CTL_3              (TBYTE_CTL_3[i]),         
      .TBYTE_CTL_4              (TBYTE_CTL_4[i]),         
      .TBYTE_CTL_5              (TBYTE_CTL_5[i]),         
      .TBYTE_CTL_6              (TBYTE_CTL_6[i]),         
      .TBYTE_CTL_7              (TBYTE_CTL_7[i]),                    
      .TX_DATA_WIDTH            (TX_DATA_WIDTH[i]),
      .TX_FIFO_PD_OFFSET        (TX_FIFO_PD_OFFSET[i]),
      .TX_INIT_0                (TX_INIT_0[i]),            
      .TX_INIT_1                (TX_INIT_1[i]),            
      .TX_INIT_2                (TX_INIT_2[i]),            
      .TX_INIT_3                (TX_INIT_3[i]),            
      .TX_INIT_4                (TX_INIT_4[i]),            
      .TX_INIT_5                (TX_INIT_5[i]),            
      .TX_INIT_6                (TX_INIT_6[i]),            
      .TX_INIT_7                (TX_INIT_7[i]),            
      .TX_INIT_T                (TX_INIT_T[i]),            
      .WREN_CS_OVERRIDE_0       (WREN_CS_OVERRIDE_0[i]),
      .WREN_CS_OVERRIDE_1       (WREN_CS_OVERRIDE_1[i]),
      .WREN_CS_OVERRIDE_2       (WREN_CS_OVERRIDE_2[i]),
      .WREN_CS_OVERRIDE_3       (WREN_CS_OVERRIDE_3[i]),
      .WREN_CS_OVERRIDE_4       (WREN_CS_OVERRIDE_4[i]),
      .WREN_CS_OVERRIDE_5       (WREN_CS_OVERRIDE_5[i]),
      .WREN_CS_OVERRIDE_6       (WREN_CS_OVERRIDE_6[i]),
      .WREN_CS_OVERRIDE_7       (WREN_CS_OVERRIDE_7[i]),
      .WR_CTL_MUXSEL            (WR_CTL_MUXSEL[i]),          
      .WR_DQ0_MUXSEL            (WR_DQ0_MUXSEL[i]),          
      .WR_DQ1_MUXSEL            (WR_DQ1_MUXSEL[i]),          
      .WR_EN0_MUXSEL            (WR_EN0_MUXSEL[i]),       
      .WR_EN1_MUXSEL            (WR_EN1_MUXSEL[i]),
      .FD_NORD                  (FD_NORD[i]),                                          
      .GT_VT_SRC                (GT_VT_SRC[i]),                                          
      .RIU_CLK_DBL_DCC          (RIU_CLK_DBL_DCC[i]),
      .RXOFST_CAL_START         (RXOFST_CAL_START[i]),                                          
      .RXOFST_LIN_SRCH_STEPSIZE (RXOFST_LIN_SRCH_STEPSIZE[i]),                                          
      .RXOFST_EXTEND_OFSC_RANGE (RXOFST_EXTEND_OFSC_RANGE[i]),                                          
      .RXOFST_THRESHOLD         (RXOFST_THRESHOLD[i]),                                          
      .RXOFST_EXTRANGE_STEPSIZE (RXOFST_EXTRANGE_STEPSIZE[i]),                                          
      .ACC_FAST_LOCK            (ACC_FAST_LOCK[i]),
      .SEQ_DIS_0                (SEQ_DIS_0[i]),
      .SEQ_DIS_1                (SEQ_DIS_1[i]),
      .SEQ_DIS_2                (SEQ_DIS_2[i]),
      .SEQ_DIS_3                (SEQ_DIS_3[i]),
      .SEQ_DIS_4                (SEQ_DIS_4[i]),
      .SEQ_DIS_5                (SEQ_DIS_5[i]),
      .SEQ_DIS_6                (SEQ_DIS_6[i]),
      .SEQ_DIS_7                (SEQ_DIS_7[i]),
      .SEQ_HISTROGRAM_MODE      (SEQ_HISTROGRAM_MODE[i]),
      .PDL_HISTOGRAM_MODE       (PDL_HISTOGRAM_MODE[i]),
      .LEG_F_HISTO_E            (LEG_F_HISTO_E[i]),
      .HISTO_NO_RU              (HISTO_NO_RU[i]),
      .HISTO_NPI_NS             (HISTO_NPI_NS[i]),
      .HISTO_DELTA_ADJ          (HISTO_DELTA_ADJ[i]),
      .HISTO_R0_TH              (HISTO_R0_TH[i]),
      .HISTO_R1_TH              (HISTO_R1_TH[i]),
      .HISTO_F0_TH              (HISTO_F0_TH[i]),
      .HISTO_F1_TH              (HISTO_F1_TH[i])
          ) I_CMPHY_OCTAD (
      .DLY_RDY                   (DLY_RDY[i]),
    //.MUX2APB_PCLK              (MUX2APB_PCLK[i]), 
    //.MUX2RDP_CLK               (MUX2RDP_CLK[(i+1)*2-1 : i*2]),   
    //.MUX2WRP_CLK               (MUX2WRP_CLK[i]),     
      .PHY2XCV_2TO1_CLK          (PHY2XCV_2TO1_CLK[i]),
      .PHY2XCV_DYNAMIC_DCI_TS    (PHY2XCV_DYNAMIC_DCI_TS[(i+1)*8-1 : i*8]),        
      .PHY2XCV_IBUF_DIS_OR_HS_RX_DIS (PHY2XCV_IBUF_DIS_OR_HS_RX_DIS[(i+1)*8-1 : i*8]),
      .PHY2XCV_RD_CTL0           (PHY2XCV_RD_CTL0[(i+1)*8-1  : i*8]),
      .PHY2XCV_RD_CTL1           (PHY2XCV_RD_CTL1[(i+1)*8-1  : i*8]),
      .PHY2XCV_RD_CTL2           (PHY2XCV_RD_CTL2[(i+1)*8-1  : i*8]),
      .PHY2XCV_RD_CTL3           (PHY2XCV_RD_CTL3[(i+1)*8-1  : i*8]),
      .PHY2XCV_WR_CTL0           (PHY2XCV_WR_CTL0[(i+1)*10-1  : i*10]), 
      .PHY2XCV_WR_CTL1           (PHY2XCV_WR_CTL1[(i+1)*10-1  : i*10]),
      .PHY2XCV_WR_CTL2           (PHY2XCV_WR_CTL2[(i+1)*10-1  : i*10]),
      .PHY2XCV_WR_CTL3           (PHY2XCV_WR_CTL3[(i+1)*10-1  : i*10]),
      .PHY2XCV_WR_DQ0            (PHY2XCV_WR_DQ0[(i+1)*32-1  : i*32]), 
      .PHY2XCV_WR_DQ1            (PHY2XCV_WR_DQ1[(i+1)*32-1  : i*32]),
      .PHY2XCV_WR_DQ2            (PHY2XCV_WR_DQ2[(i+1)*32-1  : i*32]),
      .PHY2XCV_WR_DQ3            (PHY2XCV_WR_DQ3[(i+1)*32-1  : i*32]),
      .PHY_FIFO_EMPTY            (PHY_FIFO_EMPTY[(i+1)*2-1 : i*2]),
      .PHY_LP_I_0                (PHY_LP_I_0[(i+1)*4-1 : i*4]),
      .PHY_LP_I_1                (PHY_LP_I_1[(i+1)*4-1 : i*4]),
      .PHY_PD                    (PHY_PD[i]),
      .PHY_Q0                    (PHY_Q0[(i+1)*16-1 : i*16]),
      .PHY_Q1                    (PHY_Q1[(i+1)*16-1 : i*16]),
      .PHY_Q2                    (PHY_Q2[(i+1)*16-1 : i*16]),
      .PHY_Q3                    (PHY_Q3[(i+1)*16-1 : i*16]),
      .PHY_Q4                    (PHY_Q4[(i+1)*16-1 : i*16]),
      .PHY_Q5                    (PHY_Q5[(i+1)*16-1 : i*16]),
      .PHY_Q6                    (PHY_Q6[(i+1)*16-1 : i*16]),
      .PHY_Q7                    (PHY_Q7[(i+1)*16-1 : i*16]),
      .PHY_RDY                   (PHY_RDY[i]),
      .PHY_STATUS                (PHY_STATUS[i]),
      .PRDATA                    (PRDATA[(i+1)*16-1 : i*16]),
      .PREADY                    (PREADY[i]),
      .PSLVERR                   (PSLVERR[i]),
      .RIU2XCV_CA0               (RIU2XCV_CA0[i]),
      .RIU2XCV_CA1               (RIU2XCV_CA1[i]),
      .RIU2XCV_CA2               (RIU2XCV_CA2[i]),
      .RIU2XCV_CA3               (RIU2XCV_CA3[i]),
      .RIU2XCV_CK0               (RIU2XCV_CK0[i]), 
      .RIU2XCV_CK1               (RIU2XCV_CK1[i]),
      .RIU2XCV_CK2               (RIU2XCV_CK2[i]),
      .RIU2XCV_CK3               (RIU2XCV_CK3[i]),
      .RIU2XCV_RST0              (RIU2XCV_RST0[i]),
      .RIU2XCV_RST1              (RIU2XCV_RST1[i]),
      .RIU2XCV_RST2              (RIU2XCV_RST2[i]),
      .RIU2XCV_RST3              (RIU2XCV_RST3[i]),
      .RIU2XCV_WR0               (RIU2XCV_WR0[i]),
      .RIU2XCV_WR1               (RIU2XCV_WR1[i]),
      .RIU2XCV_WR2               (RIU2XCV_WR2[i]),
      .RIU2XCV_WR3               (RIU2XCV_WR3[i]),
      .RXFIFO_WR_CLK             (RXFIFO_WR_CLK[(i+1)*2-1 : i*2]),
      .DYN_DCI_IN                (DYN_DCI_IN[(i+1)*8-1 : i*8]),
      .IBUFDISABLE               (IBUFDISABLE[(i+1)*8-1 : i*8]),
      .PADDR                     (PADDR[(i+1)*10-1 : i*10]),
      .PCLK                      (PCLK[i]),
      .PENABLE                   (PENABLE[i]),
      .PHY_2TO1_CLK              (PHY_2TO1_CLK[i]),
      .PHY_CLK                   (PHY_CLK[i]),
      .PHY_D0                    (PHY_D0[(i+1)*16-1 : i*16]),
      .PHY_D1                    (PHY_D1[(i+1)*16-1 : i*16]),
      .PHY_D2                    (PHY_D2[(i+1)*16-1 : i*16]),
      .PHY_D3                    (PHY_D3[(i+1)*16-1 : i*16]),
      .PHY_D4                    (PHY_D4[(i+1)*16-1 : i*16]),
      .PHY_D5                    (PHY_D5[(i+1)*16-1 : i*16]),
      .PHY_D6                    (PHY_D6[(i+1)*16-1 : i*16]),
      .PHY_D7                    (PHY_D7[(i+1)*16-1 : i*16]),
      .PHY_FIFO_RDEN             (PHY_FIFO_RDEN[(i+1)*2-1 : i*2]),
      .PHY_KEEPER_EN             (PHY_KEEPER_EN[(i+1)*8-1 : i*8]),
      .PHY_LP_RX_DIS_OR_TERM_EN  (PHY_LP_RX_DIS_OR_TERM_EN[(i+1)*4-1 : i*4]),
      .PHY_LP_TX_O_0             (PHY_LP_TX_O_0[(i+1)*4-1 : i*4]),
      .PHY_LP_TX_O_1             (PHY_LP_TX_O_1[(i+1)*4-1 : i*4]),
      .PHY_LP_TX_T               (PHY_LP_TX_T[(i+1)*4-1 : i*4]),
      .PHY_RDCS0                 (PHY_RDCS0[(i+1)*8-1 : i*8]),
      .PHY_RDCS1                 (PHY_RDCS1[(i+1)*8-1 : i*8]),
      .PHY_RDEN                  (PHY_RDEN[(i+1)*8-1 : i*8]),
      .PHY_RST                   (PHY_RST[i]),
      .PHY_RXFIFO_RDCLK          (PHY_RXFIFO_RDCLK[(i+1)*2-1 : i*2]),
      .PHY_WRCS0                 (PHY_WRCS0[(i+1)*8-1 : i*8]),
      .PHY_WRCS1                 (PHY_WRCS1[(i+1)*8-1 : i*8]),
      .PHY_WREN                  (PHY_WREN[(i+1)*8-1 : i*8]),
    //.POR_B_VCCINT_SOC          ( ),   
      .PRESETN                   (PRESETN[i]),
      .PSEL                      (PSEL[i]),
      .PWDATA                    (PWDATA[(i+1)*16-1 : i*16]),
      .PWRITE                    (PWRITE[i]),
      .RX_RST                    (RX_RST[(i+1)*8-1 : i*8]),
    //.SCAN_EN                   ( ),    
    //.SCAN_MODE                 ( ),
    //.SCAN_MODE_RST_N           ( ),
    //.SCAN_RST_BYP              ( ),
      .T                         (T[(i+1)*8-1 : i*8]),
      .TX_RST                    (TX_RST[(i+1)*8-1 : i*8]),
      .XCV2PHY_LP_I_0            (XCV2PHY_LP_I_0[(i+1)*4-1 : i*4]),
      .XCV2PHY_LP_I_1            (XCV2PHY_LP_I_1[(i+1)*4-1 : i*4]),
      .XCV2PHY_RD_CLK0           (XCV2PHY_RD_CLK0[(i+1)*2-1 : i*2]), 
      .XCV2PHY_RD_CLK1           (XCV2PHY_RD_CLK1[(i+1)*2-1 : i*2]),
      .XCV2PHY_RD_CLK2           (XCV2PHY_RD_CLK2[(i+1)*2-1 : i*2]),
      .XCV2PHY_RD_CLK3           (XCV2PHY_RD_CLK3[(i+1)*2-1 : i*2]),
      .XCV2PHY_RD_DQ0            (XCV2PHY_RD_DQ0[(i+1)*16-1 : i*16]),
      .XCV2PHY_RD_DQ1            (XCV2PHY_RD_DQ1[(i+1)*16-1 : i*16]),
      .XCV2PHY_RD_DQ2            (XCV2PHY_RD_DQ2[(i+1)*16-1 : i*16]),
      .XCV2PHY_RD_DQ3            (XCV2PHY_RD_DQ3[(i+1)*16-1 : i*16]),
      .XCV2PHY_WR_CLK0           (XCV2PHY_WR_CLK0[i]),
      .XCV2PHY_WR_CLK1           (XCV2PHY_WR_CLK1[i]),
      .XCV2PHY_WR_CLK2           (XCV2PHY_WR_CLK2[i]),
      .XCV2PHY_WR_CLK3           (XCV2PHY_WR_CLK3[i]),
      .XCV2RIU_CK0               (XCV2RIU_CK0[i]),
      .XCV2RIU_CK1               (XCV2RIU_CK1[i]),
      .XCV2RIU_CK2               (XCV2RIU_CK2[i]),
      .XCV2RIU_CK3               (XCV2RIU_CK3[i]),
      .XCV2RIU_RD0               (XCV2RIU_RD0[(i+1)*4-1 : i*4]),
      .XCV2RIU_RD1               (XCV2RIU_RD1[(i+1)*4-1 : i*4]),
      .XCV2RIU_RD2               (XCV2RIU_RD2[(i+1)*4-1 : i*4]),
      .XCV2RIU_RD3               (XCV2RIU_RD3[(i+1)*4-1 : i*4])                          
      );

//DCCINVBUF: Only xcvr_x2 instance 1 will drive it.  
    X5PHIO_DCCINVBUF  I_DCCINVBUF_CK0(
     .ZN            (PLL_CLK0_BUF[i]),
     .A             (PLL_CLK0),
     .OVERRIDE_CODE (XCV2CLK_RIU_CLK0_DCD_ADJ[(16*i)+7 : (16*i)+4]),
     .OVERRIDE_SEL  (XCV2CLK_RIU_CLK0_DCD_ADJ_SEL[(4*i)+1])
    );
    
    X5PHIO_DCCINVBUF  I_DCCINVBUF_CK90(
      .ZN            (PLL_CLK90_BUF[i]),
      .A             (PLL_CLK90),
      .OVERRIDE_CODE (XCV2CLK_RIU_CLK90_DCD_ADJ[(16*i)+7 : (16*i)+4]),
      .OVERRIDE_SEL  (XCV2CLK_RIU_CLK90_DCD_ADJ_SEL[(4*i)+1])
    );

//PHY2XCVR,XCVR2PHY, and CMU2XCVR connections
  assign PHY2XCV_RD_CTL[(i*32)+7   : (i*32)]      = PHY2XCV_RD_CTL0[(i+1)*8-1 : i*8];
  assign PHY2XCV_RD_CTL[(i*32)+15  : (i*32)+8]    = PHY2XCV_RD_CTL1[(i+1)*8-1 : i*8];
  assign PHY2XCV_RD_CTL[(i*32)+23  : (i*32)+16]   = PHY2XCV_RD_CTL2[(i+1)*8-1 : i*8];
  assign PHY2XCV_RD_CTL[(i*32)+31  : (i*32)+24]   = PHY2XCV_RD_CTL3[(i+1)*8-1 : i*8];
  
  assign PHY2XCV_WR_CTL[(i*40)+9   : (i*40)]      = PHY2XCV_WR_CTL0[(i+1)*10-1 : i*10];   
  assign PHY2XCV_WR_CTL[(i*40)+19  : (i*40)+10]   = PHY2XCV_WR_CTL1[(i+1)*10-1 : i*10];   
  assign PHY2XCV_WR_CTL[(i*40)+29  : (i*40)+20]   = PHY2XCV_WR_CTL2[(i+1)*10-1 : i*10];   
  assign PHY2XCV_WR_CTL[(i*40)+39  : (i*40)+30]   = PHY2XCV_WR_CTL3[(i+1)*10-1 : i*10];   
  
  assign PHY2XCV_WR_DQ[(i*128)+31  : (i*128)]     = PHY2XCV_WR_DQ0[(i+1)*32-1 : i*32];       
  assign PHY2XCV_WR_DQ[(i*128)+63  : (i*128)+32]  = PHY2XCV_WR_DQ1[(i+1)*32-1 : i*32];    
  assign PHY2XCV_WR_DQ[(i*128)+95  : (i*128)+64]  = PHY2XCV_WR_DQ2[(i+1)*32-1 : i*32];    
  assign PHY2XCV_WR_DQ[(i*128)+127 : (i*128)+96]  = PHY2XCV_WR_DQ3[(i+1)*32-1 : i*32]; 
     
  assign XCV2PHY_RD_CLK0[(i+1)*2-1 : i*2]         = XCV2PHY_RD_CLK[(i*8)+1 : i*8]; 
  assign XCV2PHY_RD_CLK1[(i+1)*2-1 : i*2]         = XCV2PHY_RD_CLK[(i*8)+3 : (i*8)+2];
  assign XCV2PHY_RD_CLK2[(i+1)*2-1 : i*2]         = XCV2PHY_RD_CLK[(i*8)+5 : (i*8)+4];
  assign XCV2PHY_RD_CLK3[(i+1)*2-1 : i*2]         = XCV2PHY_RD_CLK[(i*8)+7 : (i*8)+6];
  
  assign XCV2PHY_RD_DQ0[(i+1)*16-1 : i*16]        = XCV2PHY_RD_DQ[(i*64)+15 : i*64];     
  assign XCV2PHY_RD_DQ1[(i+1)*16-1 : i*16]        = XCV2PHY_RD_DQ[(i*64)+31 : (i*64)+16];
  assign XCV2PHY_RD_DQ2[(i+1)*16-1 : i*16]        = XCV2PHY_RD_DQ[(i*64)+47 : (i*64)+32];
  assign XCV2PHY_RD_DQ3[(i+1)*16-1 : i*16]        = XCV2PHY_RD_DQ[(i*64)+63 : (i*64)+48];
  
  assign XCV2PHY_WR_CLK0[i]                       = XCV2PHY_WR_CLK[4*i];
  assign XCV2PHY_WR_CLK1[i]                       = XCV2PHY_WR_CLK[(4*i)+1];
  assign XCV2PHY_WR_CLK2[i]                       = XCV2PHY_WR_CLK[(4*i)+2];
  assign XCV2PHY_WR_CLK3[i]                       = XCV2PHY_WR_CLK[(4*i)+3];
     
  assign XCV2RIU_CK0[i]                           = XCV2RIU_CK[4*i];
  assign XCV2RIU_CK1[i]                           = XCV2RIU_CK[(4*i)+1];
  assign XCV2RIU_CK2[i]                           = XCV2RIU_CK[(4*i)+2];
  assign XCV2RIU_CK3[i]                           = XCV2RIU_CK[(4*i)+3];
  
  assign XCV2RIU_RD0[(i+1)*4-1 : i*4]             = XCV2RIU_RD[(i*16)+3  : i*16];   
  assign XCV2RIU_RD1[(i+1)*4-1 : i*4]             = XCV2RIU_RD[(i*16)+7  : (i*16)+4];   
  assign XCV2RIU_RD2[(i+1)*4-1 : i*4]             = XCV2RIU_RD[(i*16)+11 : (i*16)+8];   
  assign XCV2RIU_RD3[(i+1)*4-1 : i*4]             = XCV2RIU_RD[(i*16)+15 : (i*16)+12];   
  
  assign RIU2XCV_CK[4*i]                          = RIU2XCV_CK0[i]; 
  assign RIU2XCV_CK[(4*i)+1]                      = RIU2XCV_CK1[i]; 
  assign RIU2XCV_CK[(4*i)+2]                      = RIU2XCV_CK2[i]; 
  assign RIU2XCV_CK[(4*i)+3]                      = RIU2XCV_CK3[i]; 
  
  assign RIU2XCV_RST[4*i]                         = RIU2XCV_RST0[i];  
  assign RIU2XCV_RST[(4*i)+1]                     = RIU2XCV_RST1[i];  
  assign RIU2XCV_RST[(4*i)+2]                     = RIU2XCV_RST2[i];  
  assign RIU2XCV_RST[(4*i)+3]                     = RIU2XCV_RST3[i];  
  
  assign RIU2XCV_CA[4*i]                          = RIU2XCV_CA0[i]; 
  assign RIU2XCV_CA[(4*i)+1]                      = RIU2XCV_CA1[i]; 
  assign RIU2XCV_CA[(4*i)+2]                      = RIU2XCV_CA2[i]; 
  assign RIU2XCV_CA[(4*i)+3]                      = RIU2XCV_CA3[i]; 
  
  assign RIU2XCV_WR[4*i]                          = RIU2XCV_WR0[i];
  assign RIU2XCV_WR[(4*i)+1]                      = RIU2XCV_WR1[i];
  assign RIU2XCV_WR[(4*i)+2]                      = RIU2XCV_WR2[i];
  assign RIU2XCV_WR[(4*i)+3]                      = RIU2XCV_WR3[i];

 if (i == 0) begin
  assign CMU2XCVDCI[16:0]                         = CMU2XCV_DCI;
  assign CMU2XCVDCI[33:17]                        = CMU2XCV_DCI; 
  assign CMU2XCVDCI[50:34]                        = CMU2XCV_DCI; 
  assign CMU2XCVDCI[67:51]                        = CMU2XCV_DCI; 
 end else begin
  assign CMU2XCVDCI[(i*68)+16 : (i*68)]           = DCI_BUS_BUF_OUT[((i-1)*68)+16 : (i-1)*68];      
  assign CMU2XCVDCI[(i*68)+33 : (i*68)+17]        = DCI_BUS_BUF_OUT[((i-1)*68)+33 : (i-1)*68+17];   
  assign CMU2XCVDCI[(i*68)+50 : (i*68)+34]        = DCI_BUS_BUF_OUT[((i-1)*68)+50 : (i-1)*68+34];   
  assign CMU2XCVDCI[(i*68)+67 : (i*68)+51]        = DCI_BUS_BUF_OUT[((i-1)*68)+67 : (i-1)*68+51]; 
 end 

//cphy connections
  assign XCV2XCV_CPHY_CLK_IN[(i*4)+0]             =  XCV2XCV_CPHY_CLK_OUT[(i*4)+1];
  assign XCV2XCV_CPHY_CLK_IN[(i*4)+3]             =  XCV2XCV_CPHY_CLK_OUT[(i*4)+2];
//assign XCV2XCV_CPHY_CLK_IN[(i*4)+1]             =  1'b0;
//assign XCV2XCV_CPHY_CLK_IN[(i*4)+2]             =  1'b0; 

  assign XCV2XCV_RX0_RDQS_IN[(i*4)+1]             = XCV2XCV_RX0_RDQS_OUT[(i*4)];
  assign XCV2XCV_RX1_RDQS_IN[(i*4)+1]             = XCV2XCV_RX1_RDQS_OUT[(i*4)];
  assign XCV2XCV_RX2_RDQS_IN[(i*4)+1]             = XCV2XCV_RX0_RDQS_OUT[(i*4)+1];

  assign XCV2XCV_RX0_RDQS_IN[(i*4)+2]             = XCV2XCV_RX0_RDQS_OUT[(i*4)+3];
  assign XCV2XCV_RX1_RDQS_IN[(i*4)+2]             = XCV2XCV_RX1_RDQS_OUT[(i*4)+3];
  assign XCV2XCV_RX2_RDQS_IN[(i*4)+2]             = XCV2XCV_RX0_RDQS_OUT[(i*4)+2];

//assign XCV2XCV_RX0_RDQS_IN[(i*4)+0]             = 1'b0; 
//assign XCV2XCV_RX1_RDQS_IN[(i*4)+0]             = 1'b0; 
//assign XCV2XCV_RX2_RDQS_IN[(i*4)+0]             = 1'b0; 

//assign XCV2XCV_RX0_RDQS_IN[(i*4)+3]             = 1'b0; 
//assign XCV2XCV_RX1_RDQS_IN[(i*4)+3]             = 1'b0; 
//assign XCV2XCV_RX2_RDQS_IN[(i*4)+3]             = 1'b0;
 
//VREF
  assign XCV2XCV_VREF_H1M_I[(i*4)+0]              = XCV2XCV_VREF_H1M_O[(i*4)+2];
  assign XCV2XCV_VREF_H1P_I[(i*4)+0]              = XCV2XCV_VREF_H1P_O[(i*4)+2];
  
  assign XCV2XCV_VREF_H1M_I[(i*4)+1]              = XCV2XCV_VREF_H1M_O[(i*4)+2];
  assign XCV2XCV_VREF_H1P_I[(i*4)+1]              = XCV2XCV_VREF_H1P_O[(i*4)+2];
  
  assign XCV2XCV_VREF_H1M_I[(i*4)+3]              = XCV2XCV_VREF_H1M_O[(i*4)+2];
  assign XCV2XCV_VREF_H1P_I[(i*4)+3]              = XCV2XCV_VREF_H1P_O[(i*4)+2];

//assign XCV2XCV_VREF_H1M_I[(i*4)+2]              = 1'b0;
//assign XCV2XCV_VREF_H1P_I[(i*4)+2]              = 1'b0; 
 end
end 
endgenerate
 
// CLOCK_MODE = 2'b00 - x4 clocking mode
// CLOCK_MODE = 2'b01 - x8 clocking mode
// CLOCK_MODE = 2'b10 - x30 clocking mode
// CLOCK_MODE = 2'b11 - unused

genvar m;
generate for (m = 0; m<=15; m=m+1) begin: clock_connections
// x4
  if ((CLOCK_MODE[m/4] == 2'b00) && (OCTAD_EN[m/4] == "TRUE")) begin
    if (m <= 3) begin
      if (RXDQS_MODE[m/4] == "CLK_CENTER") begin  
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[1];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[1]; 
      end else begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[1];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[1];  
      end
    end else if (m <= 7) begin                                                                   
      if (RXDQS_MODE[m/4] == "CLK_CENTER") begin  
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[5];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[5]; 
      end else begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[5];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[5];  
      end
    end else if (m <= 11) begin
      if (RXDQS_MODE[m/4] == "CLK_CENTER") begin  
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[9];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[9]; 
      end else begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[9];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[9];  
      end
    end else begin
      if (RXDQS_MODE[m/4] == "CLK_CENTER") begin  
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[13];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[13]; 
      end else begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[13];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[13];  
      end
    end
  end
// x8 
  if (m <= 7) begin
    if ((CLOCK_MODE[0] == 2'b01) && (CLOCK_MODE[1] == 2'b01)) begin
      if ((STROBE_LOC[0] == "TRUE") && (STROBE_LOC[1] == "FALSE") && (RXDQS_MODE[0] == "CLK_CENTER")) begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[1];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[1]; 
      end else if ((STROBE_LOC[0] == "TRUE") && (STROBE_LOC[1] == "FALSE") && (RXDQS_MODE[0] != "CLK_CENTER")) begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[1];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[1];   
      end else if ((STROBE_LOC[0] == "FALSE") && (STROBE_LOC[1] == "TRUE") && (RXDQS_MODE[1] == "CLK_CENTER")) begin 
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[5];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[5]; 
      end else if ((STROBE_LOC[0] == "FALSE") && (STROBE_LOC[1] == "TRUE") && (RXDQS_MODE[1] != "CLK_CENTER")) begin 
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[5];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[5];
      end  
    end
  end else begin
    if ((CLOCK_MODE[2] == 2'b01) && (CLOCK_MODE[3] == 2'b01)) begin
      if ((STROBE_LOC[2] == "TRUE") && (STROBE_LOC[3] == "FALSE") && (RXDQS_MODE[2] == "CLK_CENTER")) begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[9];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[9]; 
      end else if ((STROBE_LOC[2] == "TRUE") && (STROBE_LOC[3] == "FALSE") && (RXDQS_MODE[2] != "CLK_CENTER")) begin
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[9];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[9];   
      end else if ((STROBE_LOC[2] == "FALSE") && (STROBE_LOC[3] == "TRUE") && (RXDQS_MODE[3] == "CLK_CENTER")) begin 
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[13];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[13]; 
      end else if ((STROBE_LOC[2] == "FALSE") && (STROBE_LOC[3] == "TRUE") && (RXDQS_MODE[3] != "CLK_CENTER")) begin 
        assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[13];
        assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[13];
      end  
    end
  end
//x30 
  if (CLOCK_MODE[1] == 2'b10 && CLOCK_MODE[1] == 2'b10 && CLOCK_MODE[2] == 2'b10 && CLOCK_MODE[3] == 2'b10) begin 
    if (STROBE_LOC[1] == "TRUE" && STROBE_LOC[0] == "FALSE" && STROBE_LOC[2] == "FALSE" && STROBE_LOC[3] == "FALSE" && RXDQS_MODE[1] == "CLK_CENTER") begin
      assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[5];
      assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[5];   
    end else if (STROBE_LOC[1] == "TRUE" && STROBE_LOC[0] == "FALSE" && STROBE_LOC[2] == "FALSE" && STROBE_LOC[3] == "FALSE" && RXDQS_MODE[1] != "CLK_CENTER") begin
      assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[5];
      assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[5]; 
    end else if (STROBE_LOC[2] == "TRUE" && STROBE_LOC[0] == "FALSE" && STROBE_LOC[1] == "FALSE" && STROBE_LOC[3] == "FALSE" && RXDQS_MODE[2] == "CLK_CENTER") begin
      assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_O[9];
      assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_O[9]; 
    end else if (STROBE_LOC[2] == "TRUE" && STROBE_LOC[0] == "FALSE" && STROBE_LOC[1] == "FALSE" && STROBE_LOC[3] == "FALSE" && RXDQS_MODE[2] != "CLK_CENTER") begin
      assign XCV2XCV_PDQS_IN[m] = XCV2XCV_PDQS_DLY_O[9];
      assign XCV2XCV_NDQS_IN[m] = XCV2XCV_NDQS_DLY_O[9];    
    end
  end
end
endgenerate


wire [31:0] buffer_map_hb;
wire [31:0] buffer_map_unused;
genvar k;
  generate for (k=0; k<=31; k=k+1)
     begin: IOB_BUFFER
       if ( PHY_REGENERATE == "false") begin
          if(IOB_TYPE[k] == "RX")
          begin
                  (* DONT_TOUCH = "yes" *) IBUF I_IBUF(
                  .O      (buffer_map_hb[k]),
                  .I      (IOB[k])
                  );
          end
          else if(IOB_TYPE[k] == "TX")
          begin
                  OBUF I_OBUF(
                  .I      (buffer_map_hb[k]),
                  .O      (IOB[k])
                  );
          end
          else if(IOB_TYPE[k] == "BIDIR")
          begin
  	              IOBUF I_IOBUF(
  	              		.O	(buffer_map_hb[k]),
  	              		.I	(buffer_map_hb[k]),
  	              		.T  (),
  	              		.IO (IOB[k])
  	              ); 
          end
          else if(IOB_TYPE[k] == "NONE")
          begin
              assign buffer_map_hb[k] = buffer_map_unused[k];
          end
      end
   end
 endgenerate

//`ifndef PHY_REGENERATE

//`endif

//xcvr
genvar j;
generate for (j=0; j<=15; j=j+1)
 begin: XCVR
  if(OCTAD_EN[j/4] == "TRUE")
	 begin: UNISIM
     if ( PHY_REGENERATE == "true") begin
          // choose IOB or UNUSED at elaboration time, then connect module to a simple net
          assign diff_p_int[j] = (IOB_EN[j*2] == "TRUE") ? IOB[j*2] : UNUSED[j*2];
          assign diff_n_int[j] = (IOB_EN[(j*2)+1] == "TRUE") ? IOB[(j*2)+1] : UNUSED[(j*2)+1];
		X5PHIO_XCVR_X2
      #(
      .ADL_H1ME_OFST_POL_M           (ADL_H1ME_OFST_POL_M[j]), 
      .ADL_H1ME_OFST_POL_S           (ADL_H1ME_OFST_POL_S[j]),   
      .ADL_H1ME_OFST_VALUE_M         (ADL_H1ME_OFST_VALUE_M[j]),
      .ADL_H1ME_OFST_VALUE_S         (ADL_H1ME_OFST_VALUE_S[j]),
      .ADL_H1MO_OFST_POL_M           (ADL_H1MO_OFST_POL_M[j]), 
      .ADL_H1MO_OFST_POL_S           (ADL_H1MO_OFST_POL_S[j]),   
      .ADL_H1MO_OFST_VALUE_M         (ADL_H1MO_OFST_VALUE_M[j]),
      .ADL_H1MO_OFST_VALUE_S         (ADL_H1MO_OFST_VALUE_S[j]),
      .ADL_H1PE_OFST_POL_M           (ADL_H1PE_OFST_POL_M[j]), 
      .ADL_H1PE_OFST_POL_S           (ADL_H1PE_OFST_POL_S[j]),   
      .ADL_H1PE_OFST_VALUE_M         (ADL_H1PE_OFST_VALUE_M[j]),
      .ADL_H1PE_OFST_VALUE_S         (ADL_H1PE_OFST_VALUE_S[j]),
      .ADL_H1PO_OFST_POL_M           (ADL_H1PO_OFST_POL_M[j]), 
      .ADL_H1PO_OFST_POL_S           (ADL_H1PO_OFST_POL_S[j]),   
      .ADL_H1PO_OFST_VALUE_M         (ADL_H1PO_OFST_VALUE_M[j]),
      .ADL_H1PO_OFST_VALUE_S         (ADL_H1PO_OFST_VALUE_S[j]),
      .APBCLK_FREQ                   (APBCLK_FREQ),
      .CCIO_EN_M                     (CCIO_EN_M[j]), 
      .CCIO_EN_S                     (CCIO_EN_S[j]), 
      .CPHY_TERM_M                   (CPHY_TERM_M[j]), 
      .CPHY_TERM_S                   (CPHY_TERM_S[j]), 
      .CTLE_H1M_OFST_POL_M           (CTLE_H1M_OFST_POL_M[j]),   
      .CTLE_H1M_OFST_POL_S           (CTLE_H1M_OFST_POL_S[j]),   
      .CTLE_H1M_OFST_VAL_M           (CTLE_H1M_OFST_VAL_M[j]),
      .CTLE_H1M_OFST_VAL_S           (CTLE_H1M_OFST_VAL_S[j]),
      .CTLE_H1P_OFST_POL_M           (CTLE_H1P_OFST_POL_M[j]),   
      .CTLE_H1P_OFST_POL_S           (CTLE_H1P_OFST_POL_S[j]),   
      .CTLE_H1P_OFST_VAL_M           (CTLE_H1P_OFST_VAL_M[j]),
      .CTLE_H1P_OFST_VAL_S           (CTLE_H1P_OFST_VAL_S[j]),
      .DFE_H2_NEG_POL_M              (DFE_H2_NEG_POL_M[j]),   
      .DFE_H2_NEG_POL_S              (DFE_H2_NEG_POL_S[j]),   
      .DFE_H2_TAP_WEIGHT_M           (DFE_H2_TAP_WEIGHT_M[j]),    
      .DFE_H2_TAP_WEIGHT_S           (DFE_H2_TAP_WEIGHT_S[j]),    
      .DFE_H3_NEG_POL_M              (DFE_H3_NEG_POL_M[j]),   
      .DFE_H3_NEG_POL_S              (DFE_H3_NEG_POL_S[j]),   
      .DFE_H3_TAP_WEIGHT_M           (DFE_H3_TAP_WEIGHT_M[j]),    
      .DFE_H3_TAP_WEIGHT_S           (DFE_H3_TAP_WEIGHT_S[j]),    
      .DFE_H4_NEG_POL_M              (DFE_H4_NEG_POL_M[j]),   
      .DFE_H4_NEG_POL_S              (DFE_H4_NEG_POL_S[j]),   
      .DFE_H4_TAP_WEIGHT_M           (DFE_H4_TAP_WEIGHT_M[j]),    
      .DFE_H4_TAP_WEIGHT_S           (DFE_H4_TAP_WEIGHT_S[j]),    
      .DIFF_PIN_SWAP                 (DIFF_IN_PIN_SWAP[j]),   
      .DIFF_TERM                     (DIFF_TERM[j]),  
      .DQS_ANA_DETECTION_M           (DQS_ANA_DETECTION_M[j]),    
      .DQS_ANA_DETECTION_S           (DQS_ANA_DETECTION_S[j]),     
      .DQS_BIAS_M                    (DQS_BIAS_M[j]),          
      .DQS_BIAS_S                    (DQS_BIAS_S[j]),   
      .DRIVE_M                       (DRIVE_M[j]),        
      .DRIVE_S                       (DRIVE_S[j]),   
      .EN_OMUX                       (EN_OMUX[j]),  
      .ISTANDARD_M                   (ISTANDARD_M[j]),               
      .ISTANDARD_S                   (ISTANDARD_S[j]),    
      .LL_2TO1_MODE_0                (LL_2TO1_MODE_0[j]),
      .LL_2TO1_MODE_1                (LL_2TO1_MODE_1[j]),
      .MIPI_ALPRX_EN_M               (MIPI_ALPRX_EN_M[j]),    
      .MIPI_ALPRX_EN_S               (MIPI_ALPRX_EN_S[j]),    
      .MIPI_ALPTX_EN_M               (MIPI_ALPTX_EN_M[j]),   
      .MIPI_ALPTX_EN_S               (MIPI_ALPTX_EN_S[j]),   
      .OSTANDARD_M                   (OSTANDARD_M[j]),               
      .OSTANDARD_S                   (OSTANDARD_S[j]),              
      .PHY2XCV_LATENCY               (PHY2XCV_LATENCY[j]),    
      .RX_LOAD_DLY                   (RX_LOAD_DLY[j]),    
      .RD_CTL_MUXSEL                 (RD_CTL_MUXSEL_XCVR[j]),
      .RIUCLK_DBLR_BYPASS            (RIUCLK_DBLR_BYPASS_XCVR[j]), 
      .ROUTETHRU_0                   (ROUTETHRU_0_XCVR[j]), 
      .ROUTETHRU_1                   (ROUTETHRU_1_XCVR[j]),
      .RX2TX_LOOPBACK_M              (RX2TX_LOOPBACK_M[j]),   
      .RX2TX_LOOPBACK_S              (RX2TX_LOOPBACK_S[j]),   
      .RX_DATA_WIDTH_M               (RX_DATA_WIDTH_XCVR[j]),  
      .RX_DATA_WIDTH_S               (RX_DATA_WIDTH_XCVR[j]),  
    //.RX_IGNORE_KEEPER_M            (RX_IGNORE_KEEPER_M[j]),  
    //.RX_IGNORE_KEEPER_S            (RX_IGNORE_KEEPER_S[j]),  
    //.IO_TYPE_M                     (IO_TYPE_M[j]),                  
    //.IO_TYPE_S                     (IO_TYPE_S[j]),                 
    //.IOB_TYPE_M                    (IOB_TYPE_M[j]),                
    //.IOB_TYPE_S                    (IOB_TYPE_S[j]),                 
    //.CONTINUOUS_DQS                (CONTINUOUS_DQS_XCVR[j]),  
    //.DFE_EQ                        (DFE_EQ[j]),   
    //.DFE_INIT                      (DFE_INIT[j]),         
    //.IBUF_LOW_PWR                  (IBUF_LOW_PWR[j]),    
      .SA_H1ME_OFST_POL_M            (SA_H1ME_OFST_POL_M[j]),
      .SA_H1ME_OFST_POL_S            (SA_H1ME_OFST_POL_S[j]),
      .SA_H1ME_OFST_VAL_M            (SA_H1ME_OFST_VAL_M[j]),
      .SA_H1ME_OFST_VAL_S            (SA_H1ME_OFST_VAL_S[j]),
      .SA_H1MO_OFST_POL_M            (SA_H1MO_OFST_POL_M[j]),
      .SA_H1MO_OFST_POL_S            (SA_H1MO_OFST_POL_S[j]),
      .SA_H1MO_OFST_VAL_M            (SA_H1MO_OFST_VAL_M[j]),
      .SA_H1MO_OFST_VAL_S            (SA_H1MO_OFST_VAL_S[j]),
      .SA_H1PE_OFST_POL_M            (SA_H1PE_OFST_POL_M[j]),
      .SA_H1PE_OFST_POL_S            (SA_H1PE_OFST_POL_S[j]),
      .SA_H1PE_OFST_VAL_M            (SA_H1PE_OFST_VAL_M[j]),
      .SA_H1PE_OFST_VAL_S            (SA_H1PE_OFST_VAL_S[j]),
      .SA_H1PO_OFST_POL_M            (SA_H1PO_OFST_POL_M[j]),
      .SA_H1PO_OFST_POL_S            (SA_H1PO_OFST_POL_S[j]),
      .SA_H1PO_OFST_VAL_M            (SA_H1PO_OFST_VAL_M[j]),
      .SA_H1PO_OFST_VAL_S            (SA_H1PO_OFST_VAL_S[j]),
      .TX2RX_PREDRV_LOOPBACK_M       (TX2RX_PREDRV_LOOPBACK_M[j]), 
      .TX2RX_PREDRV_LOOPBACK_S       (TX2RX_PREDRV_LOOPBACK_S[j]), 
      .TX_DATA_WIDTH                 (TX_DATA_WIDTH_XCVR[j]),
      .TX_INIT_0                     (TX_INIT_0_XCVR[j]), 
      .TX_INIT_1                     (TX_INIT_1_XCVR[j]),
      .TX_INIT_T                     (TX_INIT_T_XCVR[j]),
      .VREF_H1M_PER_OCTAD_M          (VREF_H1M_PER_OCTAD_M[j]),   
      .VREF_H1M_PER_OCTAD_S          (VREF_H1M_PER_OCTAD_S[j]),
      .VREF_H1M_VALUE_M              (VREF_H1M_VALUE_M[j]),      
      .VREF_H1M_VALUE_S              (VREF_H1M_VALUE_S[j]),  
      .VREF_H1P_PER_OCTAD_M          (VREF_H1P_PER_OCTAD_M[j]),   
      .VREF_H1P_PER_OCTAD_S          (VREF_H1P_PER_OCTAD_S[j]),
      .VREF_H1P_VALUE_M              (VREF_H1P_VALUE_M[j]),      
      .VREF_H1P_VALUE_S              (VREF_H1P_VALUE_S[j]),  
    //.USE_IBUFDISABLE               (USE_IBUFDISABLE[j]),      
    //.SLEW_M                        (SLEW_M[j]),     
    //.SLEW_S                        (SLEW_S[j]),            
    //.DC_BIAS_M                     (DC_BIAS_M[j]),        
    //.DC_BIAS_S                     (DC_BIAS_S[j]),        
    //.OFFSET_CNTRL_M                (OFFSET_CNTRL_M[j]),       
    //.OFFSET_CNTRL_S                (OFFSET_CNTRL_S[j]),       
    //.ODT_M                         (ODT_M[j]), 
    //.ODT_S                         (ODT_S[j]), 
    //.PULLTYPE_M                    (PULLTYPE_M[j]),         
    //.PULLTYPE_S                    (PULLTYPE_S[j]),         
    //.PRE_EMPHASIS_M                (PRE_EMPHASIS_M[j]),
    //.PRE_EMPHASIS_S                (PRE_EMPHASIS_S[j]),
    //.OUTPUT_IMPEDANCE_M            (OUTPUT_IMPEDANCE_M[j]),  
    //.OUTPUT_IMPEDANCE_S            (OUTPUT_IMPEDANCE_S[j]),   
    //.DIFF_TERM_ADV                 (DIFF_TERM_ADV[j]),   
    //.LVDS_PRE_EMPHASIS             (LVDS_PRE_EMPHASIS[j]),   
    //.IBUF_DISABLE_0_USED           (IBUF_DISABLE_0_USED[j]),   
    //.IBUF_DISABLE_1_USED           (IBUF_DISABLE_1_USED[j]),   
    .DYNAMIC_DCI_TS_0                (DYNAMIC_DCI_TS_0[j]),   
    .DYNAMIC_DCI_TS_1                (DYNAMIC_DCI_TS_1[j]),   
    //.PHY2IOB_T_0_USED              (PHY2IOB_T_0_USED[j]),   
    //.PHY2IOB_T_1_USED              (PHY2IOB_T_1_USED[j]),   
    //.PR_CONST_DATA_M               (PR_CONST_DATA_M[j]),   
    //.PR_CONST_DATA_S               (PR_CONST_DATA_S[j]),   
    //.PR_CONST_TRI_M                (PR_CONST_TRI_M[j]),  
    //.PR_CONST_TRI_S                (PR_CONST_TRI_S[j]),   
    //.DIFF_SLAVE_RX_EN              (DIFF_SLAVE_RX_EN[j]), 
    //.MIPI_CPHY_PAD                 (MIPI_CPHY_PAD[j]),      
    //.RX_CLOCK_ALIGN                (RX_CLOCK_ALIGN[j]),   
    //.CASCADE_IDL                   (CASCADE_IDL[j]),  
    //.SA_OFST_CAL                   (SA_OFST_CAL[j]),   
    //.ADL_EN                        (ADL_EN[j]),   
    //.ADL_OFST_CAL                  (ADL_OFST_CAL[j]), 
    //.CTLE_EQ                       (CTLE_EQ[j]),   
    //.CTLE_OFST                     (CTLE_OFST[j]),     
    //.VCCINT_V1                     (VCCINT_V1[j]),   
    //.VCCINT_V2                     (VCCINT_V2[j]),   
    //.VCCINT_V3                     (VCCINT_V3[j]),   
    //.VCCINT_V4                     (VCCINT_V4[j])   
    //.CPHY_TERM_ADV                 (CPHY_TERM_ADV[j]),       
    //.VCCAUX_V1P2                   (VCCAUX_V1P2[j]),  
    //.VCCAUX_V1P35                  (VCCAUX_V1P35[j]),   
    //.VCCAUX_V1P5                   (VCCAUX_V1P5[j]),
      .WR_CTL_MUXSEL                 (WR_CTL_MUXSEL_XCVR[j]), 
      .WR_DQ0_MUXSEL                 (WR_DQ0_MUXSEL_XCVR[j]),
      .WR_DQ1_MUXSEL                 (WR_DQ1_MUXSEL_XCVR[j]),
      .WR_EN0_MUXSEL                 (WR_EN0_MUXSEL_XCVR[j]),
      .WR_EN1_MUXSEL                 (WR_EN1_MUXSEL_XCVR[j]),
      .RX_CLOCK_ALIGN_M              (RX_CLOCK_ALIGN_M[j]),
      .RX_CLOCK_ALIGN_S              (RX_CLOCK_ALIGN_S[j]),
      .CTLE_EQ_M                     (CTLE_EQ_M[j]),
      .CTLE_EQ_S                     (CTLE_EQ_S[j]),
      .CTLE_OFST_M                   (CTLE_OFST_M[j]),
      .CTLE_OFST_S                   (CTLE_OFST_S[j]),
      .SA_OFST_CAL_M                 (SA_OFST_CAL_M[j]),
      .SA_OFST_CAL_S                 (SA_OFST_CAL_S[j]),
      .SLEW_M                        (SLEW_M[j]),
      .SLEW_S                        (SLEW_S[j]),
      .CASCADE_IDL_M                 (CASCADE_IDL_M[j]),
      .CASCADE_IDL_S                 (CASCADE_IDL_S[j]),
      .CASCADE_ODL_M                 (CASCADE_ODL_M[j]),
      .CASCADE_ODL_S                 (CASCADE_ODL_S[j]),
      .DFE_EQ_M                      (DFE_EQ_M[j]),
      .DFE_EQ_S                      (DFE_EQ_S[j]),
      .DFE_INIT_M                    (DFE_INIT_M[j]),
      .DFE_INIT_S                    (DFE_INIT_S[j]),
      .DIFF_SLAVE_RX_EN              (DIFF_SLAVE_RX_EN[j]),
      .IO_TYPE_M                     (IO_TYPE_M[j]),
      .IO_TYPE_S                     (IO_TYPE_S[j]),
      .MIPI_CPHY_PAD_M               (MIPI_CPHY_PAD_M[j]),
      .MIPI_CPHY_PAD_S               (MIPI_CPHY_PAD_S[j]),
      .RX_GATING                     (RX_GATING[j]),
      .USE_IBUFDISABLE_M             (USE_IBUFDISABLE_M[j]),
      .USE_IBUFDISABLE_S             (USE_IBUFDISABLE_S[j])
         ) I_X5PHIO_XCVR_X2 (
      .DIFF_P                        (diff_p_int[j]), 
      .DIFF_N                        (diff_n_int[j]),
      //.CFGXCV_SCAN_DATA_OUT_INT    ( ),  
      //.CFGXCV_SCAN_EN              ( ), 
      //.CFGXCV_SCAN_MODE            ( ),
      //.CFGXCV_SCAN_MODE_RST        ( ),
      //.CFGXCV_SCAN_RST_BYP         ( ),
      .CMU2XCV_DCI                   (CMU2XCVDCI[(j+1)*17 -1 : j*17]),  
    //.CTRLXCV_SCAN_DATA_IN_INT      (CTRLXCV_SCAN_DATA_IN_INT[(j+1)*6-1 : j*6]),
      .DQS_IN_R                      ( (j%4 == 1) ? DQS_IN_R[j] : NC_DQS_IN_R[j]),
      .PHY2XCV_2TO1_CLK              (PHY2XCV_2TO1_CLK[j/4]),    
      .PHY2XCV_RD_CTL                (PHY2XCV_RD_CTL[(j+1)*8-1 : j*8]), 
      .PHY2XCV_WR_CTL                (PHY2XCV_WR_CTL[(j+1)*10-1 : j*10]), 
      .PHY2XCV_WR_DQ                 (((IOB_EN[j*2] == "TRUE") && (IOB_EN[(j*2)+1] == "TRUE")) ? PHY2XCV_WR_DQ[(j+1)*32-1 : j*32] : ((IOB_EN[j*2] == "TRUE") ? {NC[(j+1)*16-1 : j*16] ,PHY2XCV_WR_DQ[(j+1)*32-17 : j*32]} :((IOB_EN[(j*2)+1] == "TRUE") ?  {PHY2XCV_WR_DQ[(j+1)*32-1 : (j*32)+16], NC[(j+1)*16-1 : j*16]} : NC[(j+1)*32-1 : j*32]) )), //temporary
      .PLL_CLK0                      (PLL_CLK0_BUF[j/4]), 
      .PLL_CLK90                     (PLL_CLK90_BUF[j/4]),
      .RIU2XCV_CA                    (RIU2XCV_CA[j]),  
      .RIU2XCV_CK                    (RIU2XCV_CK[j]),  
      .RIU2XCV_RST                   (RIU2XCV_RST[j]),
      .RIU2XCV_WR                    (RIU2XCV_WR[j]),      
      .XCV2XCV_CPHY_CLK_IN           (XCV2XCV_CPHY_CLK_IN[j]),   
      .XCV2XCV_NDQS_IN               (XCV2XCV_NDQS_IN[j]), 
      .XCV2XCV_PDQS_IN               (XCV2XCV_PDQS_IN[j]),  
      .XCV2XCV_PAD_P                 (XCV2XCV_PAD_P[j]),  
      .XCV2XCV_PAD_N                 (XCV2XCV_PAD_N[j]),
      .XCV2XCV_RX0_RDQS_IN           (XCV2XCV_RX0_RDQS_IN[j]),     
      .XCV2XCV_RX1_RDQS_IN           (XCV2XCV_RX1_RDQS_IN[j]),   
      .XCV2XCV_RX2_RDQS_IN           (XCV2XCV_RX2_RDQS_IN[j]),       
      .XCV2XCV_RX2TX_DIN             (XCV2XCV_RX2TX_DIN[(j+1)*2-1  : j*2]),
      .XCV2XCV_VREF_H1M_I            (XCV2XCV_VREF_H1M_I[j]),   
      .XCV2XCV_VREF_H1P_I            (XCV2XCV_VREF_H1P_I[j]), 
      .DCI_BUS_BUF_OUT               (DCI_BUS_BUF_OUT[(j+1)*17 -1 : j*17]),    
      .DQS_DLY_OUT_R                 (DQS_DLY_OUT_R[j]),
      .XCV2CLK_DIV64_CLK             (XCV2CLK_DIV64_CLK[j]),
      .XCV2CLK_RIU_CLK0_DCD_ADJ      (XCV2CLK_RIU_CLK0_DCD_ADJ[(j+1)*4 -1 : j*4]),       
      .XCV2CLK_RIU_CLK0_DCD_ADJ_SEL  (XCV2CLK_RIU_CLK0_DCD_ADJ_SEL[j]),   
      .XCV2CLK_RIU_CLK90_DCD_ADJ     (XCV2CLK_RIU_CLK90_DCD_ADJ[(j+1)*4 -1 : j*4]),    
      .XCV2CLK_RIU_CLK90_DCD_ADJ_SEL (XCV2CLK_RIU_CLK90_DCD_ADJ_SEL[j]),
      .XCV2PHYPLL_RX_OUT_M           (XCV2PHYPLL_RX_OUT_M[j]),  
      .XCV2PHYPLL_RX_OUT_S           (XCV2PHYPLL_RX_OUT_S[j]),
      .XCV2PHY_RD_CLK                (XCV2PHY_RD_CLK[(j+1)*2-1 : j*2]), 
      .XCV2PHY_RD_DQ                 (XCV2PHY_RD_DQ[(j+1)*16-1 : j*16]),   
      .XCV2PHY_WR_CLK                (XCV2PHY_WR_CLK[j]),  
      .XCV2RIU_CK                    (XCV2RIU_CK[j]),   
      .XCV2RIU_RD                    (XCV2RIU_RD[(j+1)*4-1 : j*4]),
      .XCV2XCV_CPHY_CLK_OUT          (XCV2XCV_CPHY_CLK_OUT[j]),  
      .XCV2XCV_PDQS_O                (XCV2XCV_PDQS_O[j]),    
      .XCV2XCV_NDQS_O                (XCV2XCV_NDQS_O[j]),
      .XCV2XCV_PDQS_DLY_O            (XCV2XCV_PDQS_DLY_O[j]), 
      .XCV2XCV_NDQS_DLY_O            (XCV2XCV_NDQS_DLY_O[j]),  
      .XCV2XCV_RX0_RDQS_OUT          (XCV2XCV_RX0_RDQS_OUT[j]),   
      .XCV2XCV_RX1_RDQS_OUT          (XCV2XCV_RX1_RDQS_OUT[j]), 
      .XCV2XCV_RX2TX_DOUT            (XCV2XCV_RX2TX_DOUT[(j+1)*2-1 : j*2]), 
      .XCV2XCV_VREF_H1M_O            (XCV2XCV_VREF_H1M_O[j]), 
      .XCV2XCV_VREF_H1P_O            (XCV2XCV_VREF_H1P_O[j]),
      .XCV2CGL_RX1_RDQS_P_OUT_CLK    (DQS_IN_R[j])
     );
    end
    else begin
         // when not regenerating PHY use buffer_map_hb as source
         assign diff_p_int[j] = (IOB_EN[j*2] == "TRUE") ? buffer_map_hb[j*2] : UNUSED[j*2];
         assign diff_n_int[j] = (IOB_EN[(j*2)+1] == "TRUE")? buffer_map_hb[(j*2)+1] : UNUSED[(j*2)+1];
    
     x5phio_xcvr_x2_wrapper
      #(
      .ADL_H1ME_OFST_POL_M           (ADL_H1ME_OFST_POL_M[j]), 
      .ADL_H1ME_OFST_POL_S           (ADL_H1ME_OFST_POL_S[j]),   
      .ADL_H1ME_OFST_VALUE_M         (ADL_H1ME_OFST_VALUE_M[j]),
      .ADL_H1ME_OFST_VALUE_S         (ADL_H1ME_OFST_VALUE_S[j]),
      .ADL_H1MO_OFST_POL_M           (ADL_H1MO_OFST_POL_M[j]), 
      .ADL_H1MO_OFST_POL_S           (ADL_H1MO_OFST_POL_S[j]),   
      .ADL_H1MO_OFST_VALUE_M         (ADL_H1MO_OFST_VALUE_M[j]),
      .ADL_H1MO_OFST_VALUE_S         (ADL_H1MO_OFST_VALUE_S[j]),
      .ADL_H1PE_OFST_POL_M           (ADL_H1PE_OFST_POL_M[j]), 
      .ADL_H1PE_OFST_POL_S           (ADL_H1PE_OFST_POL_S[j]),   
      .ADL_H1PE_OFST_VALUE_M         (ADL_H1PE_OFST_VALUE_M[j]),
      .ADL_H1PE_OFST_VALUE_S         (ADL_H1PE_OFST_VALUE_S[j]),
      .ADL_H1PO_OFST_POL_M           (ADL_H1PO_OFST_POL_M[j]), 
      .ADL_H1PO_OFST_POL_S           (ADL_H1PO_OFST_POL_S[j]),   
      .ADL_H1PO_OFST_VALUE_M         (ADL_H1PO_OFST_VALUE_M[j]),
      .ADL_H1PO_OFST_VALUE_S         (ADL_H1PO_OFST_VALUE_S[j]),
      .APBCLK_FREQ                   (APBCLK_FREQ),
      .CCIO_EN_M                     (CCIO_EN_M[j]), 
      .CCIO_EN_S                     (CCIO_EN_S[j]), 
      .CPHY_TERM_M                   (CPHY_TERM_M[j]), 
      .CPHY_TERM_S                   (CPHY_TERM_S[j]), 
      .CTLE_H1M_OFST_POL_M           (CTLE_H1M_OFST_POL_M[j]),   
      .CTLE_H1M_OFST_POL_S           (CTLE_H1M_OFST_POL_S[j]),   
      .CTLE_H1M_OFST_VAL_M           (CTLE_H1M_OFST_VAL_M[j]),
      .CTLE_H1M_OFST_VAL_S           (CTLE_H1M_OFST_VAL_S[j]),
      .CTLE_H1P_OFST_POL_M           (CTLE_H1P_OFST_POL_M[j]),   
      .CTLE_H1P_OFST_POL_S           (CTLE_H1P_OFST_POL_S[j]),   
      .CTLE_H1P_OFST_VAL_M           (CTLE_H1P_OFST_VAL_M[j]),
      .CTLE_H1P_OFST_VAL_S           (CTLE_H1P_OFST_VAL_S[j]),
      .DFE_H2_NEG_POL_M              (DFE_H2_NEG_POL_M[j]),   
      .DFE_H2_NEG_POL_S              (DFE_H2_NEG_POL_S[j]),   
      .DFE_H2_TAP_WEIGHT_M           (DFE_H2_TAP_WEIGHT_M[j]),    
      .DFE_H2_TAP_WEIGHT_S           (DFE_H2_TAP_WEIGHT_S[j]),    
      .DFE_H3_NEG_POL_M              (DFE_H3_NEG_POL_M[j]),   
      .DFE_H3_NEG_POL_S              (DFE_H3_NEG_POL_S[j]),   
      .DFE_H3_TAP_WEIGHT_M           (DFE_H3_TAP_WEIGHT_M[j]),    
      .DFE_H3_TAP_WEIGHT_S           (DFE_H3_TAP_WEIGHT_S[j]),    
      .DFE_H4_NEG_POL_M              (DFE_H4_NEG_POL_M[j]),   
      .DFE_H4_NEG_POL_S              (DFE_H4_NEG_POL_S[j]),   
      .DFE_H4_TAP_WEIGHT_M           (DFE_H4_TAP_WEIGHT_M[j]),    
      .DFE_H4_TAP_WEIGHT_S           (DFE_H4_TAP_WEIGHT_S[j]),    
      .DIFF_PIN_SWAP                 (DIFF_IN_PIN_SWAP[j]),   
      .DIFF_TERM                     (DIFF_TERM[j]),  
      .DQS_ANA_DETECTION_M           (DQS_ANA_DETECTION_M[j]),    
      .DQS_ANA_DETECTION_S           (DQS_ANA_DETECTION_S[j]),     
      .DQS_BIAS_M                    (DQS_BIAS_M[j]),          
      .DQS_BIAS_S                    (DQS_BIAS_S[j]),   
      .DRIVE_M                       (DRIVE_M[j]),        
      .DRIVE_S                       (DRIVE_S[j]),   
      .EN_OMUX                       (EN_OMUX[j]),  
      .ISTANDARD_M                   (ISTANDARD_M[j]),               
      .ISTANDARD_S                   (ISTANDARD_S[j]),    
      .LL_2TO1_MODE_0                (LL_2TO1_MODE_0[j]),
      .LL_2TO1_MODE_1                (LL_2TO1_MODE_1[j]),
      .MIPI_ALPRX_EN_M               (MIPI_ALPRX_EN_M[j]),    
      .MIPI_ALPRX_EN_S               (MIPI_ALPRX_EN_S[j]),    
      .MIPI_ALPTX_EN_M               (MIPI_ALPTX_EN_M[j]),   
      .MIPI_ALPTX_EN_S               (MIPI_ALPTX_EN_S[j]),   
      .OSTANDARD_M                   (OSTANDARD_M[j]),               
      .OSTANDARD_S                   (OSTANDARD_S[j]),              
      .PHY2XCV_LATENCY               (PHY2XCV_LATENCY[j]),    
      //.RX_LOAD_DLY                   (RX_LOAD_DLY[j]),    
      .RD_CTL_MUXSEL                 (RD_CTL_MUXSEL_XCVR[j]),
      .RIUCLK_DBLR_BYPASS            (RIUCLK_DBLR_BYPASS_XCVR[j]), 
      .ROUTETHRU_0                   (ROUTETHRU_0_XCVR[j]), 
      .ROUTETHRU_1                   (ROUTETHRU_1_XCVR[j]),
      .RX2TX_LOOPBACK_M              (RX2TX_LOOPBACK_M[j]),   
      .RX2TX_LOOPBACK_S              (RX2TX_LOOPBACK_S[j]),   
      .RX_DATA_WIDTH_M               (RX_DATA_WIDTH_XCVR[j]),  
      .RX_DATA_WIDTH_S               (RX_DATA_WIDTH_XCVR[j]),  
    //.RX_IGNORE_KEEPER_M            (RX_IGNORE_KEEPER_M[j]),  
    //.RX_IGNORE_KEEPER_S            (RX_IGNORE_KEEPER_S[j]),  
    //.IO_TYPE_M                     (IO_TYPE_M[j]),                  
    //.IO_TYPE_S                     (IO_TYPE_S[j]),                 
    //.IOB_TYPE_M                    (IOB_TYPE_M[j]),                
    //.IOB_TYPE_S                    (IOB_TYPE_S[j]),                 
    //.CONTINUOUS_DQS                (CONTINUOUS_DQS_XCVR[j]),  
    //.DFE_EQ                        (DFE_EQ[j]),   
    //.DFE_INIT                      (DFE_INIT[j]),         
    //.IBUF_LOW_PWR                  (IBUF_LOW_PWR[j]),    
      .SA_H1ME_OFST_POL_M            (SA_H1ME_OFST_POL_M[j]),
      .SA_H1ME_OFST_POL_S            (SA_H1ME_OFST_POL_S[j]),
      .SA_H1ME_OFST_VAL_M            (SA_H1ME_OFST_VAL_M[j]),
      .SA_H1ME_OFST_VAL_S            (SA_H1ME_OFST_VAL_S[j]),
      .SA_H1MO_OFST_POL_M            (SA_H1MO_OFST_POL_M[j]),
      .SA_H1MO_OFST_POL_S            (SA_H1MO_OFST_POL_S[j]),
      .SA_H1MO_OFST_VAL_M            (SA_H1MO_OFST_VAL_M[j]),
      .SA_H1MO_OFST_VAL_S            (SA_H1MO_OFST_VAL_S[j]),
      .SA_H1PE_OFST_POL_M            (SA_H1PE_OFST_POL_M[j]),
      .SA_H1PE_OFST_POL_S            (SA_H1PE_OFST_POL_S[j]),
      .SA_H1PE_OFST_VAL_M            (SA_H1PE_OFST_VAL_M[j]),
      .SA_H1PE_OFST_VAL_S            (SA_H1PE_OFST_VAL_S[j]),
      .SA_H1PO_OFST_POL_M            (SA_H1PO_OFST_POL_M[j]),
      .SA_H1PO_OFST_POL_S            (SA_H1PO_OFST_POL_S[j]),
      .SA_H1PO_OFST_VAL_M            (SA_H1PO_OFST_VAL_M[j]),
      .SA_H1PO_OFST_VAL_S            (SA_H1PO_OFST_VAL_S[j]),
      .TX2RX_PREDRV_LOOPBACK_M       (TX2RX_PREDRV_LOOPBACK_M[j]), 
      .TX2RX_PREDRV_LOOPBACK_S       (TX2RX_PREDRV_LOOPBACK_S[j]), 
      .TX_DATA_WIDTH                 (TX_DATA_WIDTH_XCVR[j]),
      .TX_INIT_0                     (TX_INIT_0_XCVR[j]), 
      .TX_INIT_1                     (TX_INIT_1_XCVR[j]),
      .TX_INIT_T                     (TX_INIT_T_XCVR[j]),
      .VREF_H1M_PER_OCTAD_M          (VREF_H1M_PER_OCTAD_M[j]),   
      .VREF_H1M_PER_OCTAD_S          (VREF_H1M_PER_OCTAD_S[j]),
      .VREF_H1M_VALUE_M              (VREF_H1M_VALUE_M[j]),      
      .VREF_H1M_VALUE_S              (VREF_H1M_VALUE_S[j]),  
      .VREF_H1P_PER_OCTAD_M          (VREF_H1P_PER_OCTAD_M[j]),   
      .VREF_H1P_PER_OCTAD_S          (VREF_H1P_PER_OCTAD_S[j]),
      .VREF_H1P_VALUE_M              (VREF_H1P_VALUE_M[j]),      
      .VREF_H1P_VALUE_S              (VREF_H1P_VALUE_S[j]),  
    //.USE_IBUFDISABLE               (USE_IBUFDISABLE[j]),      
    //.SLEW_M                        (SLEW_M[j]),     
    //.SLEW_S                        (SLEW_S[j]),            
    //.DC_BIAS_M                     (DC_BIAS_M[j]),        
    //.DC_BIAS_S                     (DC_BIAS_S[j]),        
    //.OFFSET_CNTRL_M                (OFFSET_CNTRL_M[j]),       
    //.OFFSET_CNTRL_S                (OFFSET_CNTRL_S[j]),       
    //.ODT_M                         (ODT_M[j]), 
    //.ODT_S                         (ODT_S[j]), 
    //.PULLTYPE_M                    (PULLTYPE_M[j]),         
    //.PULLTYPE_S                    (PULLTYPE_S[j]),         
    //.PRE_EMPHASIS_M                (PRE_EMPHASIS_M[j]),
    //.PRE_EMPHASIS_S                (PRE_EMPHASIS_S[j]),
    //.OUTPUT_IMPEDANCE_M            (OUTPUT_IMPEDANCE_M[j]),  
    //.OUTPUT_IMPEDANCE_S            (OUTPUT_IMPEDANCE_S[j]),   
    //.DIFF_TERM_ADV                 (DIFF_TERM_ADV[j]),   
    //.LVDS_PRE_EMPHASIS             (LVDS_PRE_EMPHASIS[j]),   
    //.IBUF_DISABLE_0_USED           (IBUF_DISABLE_0_USED[j]),   
    //.IBUF_DISABLE_1_USED           (IBUF_DISABLE_1_USED[j]),   
    //.DYNAMIC_DCI_TS_0              (DYNAMIC_DCI_TS_0[j]),   
    //.DYNAMIC_DCI_TS_1              (DYNAMIC_DCI_TS_1),   
    //.PHY2IOB_T_0_USED              (PHY2IOB_T_0_USED[j]),   
    //.PHY2IOB_T_1_USED              (PHY2IOB_T_1_USED[j]),   
    //.PR_CONST_DATA_M               (PR_CONST_DATA_M[j]),   
    //.PR_CONST_DATA_S               (PR_CONST_DATA_S[j]),   
    //.PR_CONST_TRI_M                (PR_CONST_TRI_M[j]),  
    //.PR_CONST_TRI_S                (PR_CONST_TRI_S[j]),   
    //.DIFF_SLAVE_RX_EN              (DIFF_SLAVE_RX_EN[j]), 
    //.MIPI_CPHY_PAD                 (MIPI_CPHY_PAD[j]),      
    //.RX_CLOCK_ALIGN                (RX_CLOCK_ALIGN[j]),   
    //.CASCADE_IDL                   (CASCADE_IDL[j]),  
    //.SA_OFST_CAL                   (SA_OFST_CAL[j]),   
    //.ADL_EN                        (ADL_EN[j]),   
    //.ADL_OFST_CAL                  (ADL_OFST_CAL[j]), 
    //.CTLE_EQ                       (CTLE_EQ[j]),   
    //.CTLE_OFST                     (CTLE_OFST[j]),     
    //.VCCINT_V1                     (VCCINT_V1[j]),   
    //.VCCINT_V2                     (VCCINT_V2[j]),   
    //.VCCINT_V3                     (VCCINT_V3[j]),   
    //.VCCINT_V4                     (VCCINT_V4[j])   
    //.CPHY_TERM_ADV                 (CPHY_TERM_ADV[j]),       
    //.VCCAUX_V1P2                   (VCCAUX_V1P2[j]),  
    //.VCCAUX_V1P35                  (VCCAUX_V1P35[j]),   
    //.VCCAUX_V1P5                   (VCCAUX_V1P5[j]),
      .WR_CTL_MUXSEL                 (WR_CTL_MUXSEL_XCVR[j]), 
      .WR_DQ0_MUXSEL                 (WR_DQ0_MUXSEL_XCVR[j]),
      .WR_DQ1_MUXSEL                 (WR_DQ1_MUXSEL_XCVR[j]),
      .WR_EN0_MUXSEL                 (WR_EN0_MUXSEL_XCVR[j]),
      .WR_EN1_MUXSEL                 (WR_EN1_MUXSEL_XCVR[j])
         ) I_x5phio_xcvr_x2_inst (
      .DIFF_P                        (diff_p_int[j]), 
      .DIFF_N                        (diff_n_int[j]),
      //.CFGXCV_SCAN_DATA_OUT_INT    ( ),  
      //.CFGXCV_SCAN_EN              ( ), 
      //.CFGXCV_SCAN_MODE            ( ),
      //.CFGXCV_SCAN_MODE_RST        ( ),
      //.CFGXCV_SCAN_RST_BYP         ( ),
 //EXP     .CMU2XCV_DCI                   (CMU2XCVDCI[(j+1)*17 -1 : j*17]),  
    //.CTRLXCV_SCAN_DATA_IN_INT      (CTRLXCV_SCAN_DATA_IN_INT[(j+1)*6-1 : j*6]),
      .PHY2XCV_2TO1_CLK              (PHY2XCV_2TO1_CLK[j/4]),    
      .PHY2XCV_RD_CTL                (PHY2XCV_RD_CTL[(j+1)*8-1 : j*8]), 
      .PHY2XCV_WR_CTL                (PHY2XCV_WR_CTL[(j+1)*10-1 : j*10]), 
      //.PHY2XCV_WR_DQ                 (((IOB_EN[j*2] == "TRUE") && (IOB_EN[(j*2)+1] == "TRUE")) ? PHY2XCV_WR_DQ[(j+1)*32-1 : j*32] : ((IOB_EN[j*2] == "TRUE") ? {NC[(j+1)*16-1 : j*16] ,PHY2XCV_WR_DQ[(j+1)*32-17 : j*32]} :((IOB_EN[(j*2)+1] == "TRUE") ?  {PHY2XCV_WR_DQ[(j+1)*32-1 : (j*32)+16], NC[(j+1)*16-1 : j*16]} : NC[(j+1)*32-1 : j*32]) )), //temporary
      .PHY2XCV_WR_DQ                 (((IOB_EN[j*2] == "TRUE") && (IOB_EN[(j*2)+1] == "TRUE")) ? PHY2XCV_WR_DQ[(j+1)*32-1 : j*32]: ((IOB_EN[j*2] == "TRUE") ? {{16{1'b1}} ,PHY2XCV_WR_DQ[(j+1)*32-17 : j*32]}:((IOB_EN[(j*2)+1] == "TRUE") ?  {PHY2XCV_WR_DQ[(j+1)*32-1 : (j*32)+16],{16{1'b1}}} : {32{1'b1}}  ) )), //temporary
      .PLL_CLK0                      (PLL_CLK0_BUF[j/4]), 
      .PLL_CLK90                     (PLL_CLK90_BUF[j/4]),
      .RIU2XCV_CA                    (RIU2XCV_CA[j]),  
      .RIU2XCV_CK                    (RIU2XCV_CK[j]),  
      .RIU2XCV_RST                   (RIU2XCV_RST[j]),
      .RIU2XCV_WR                    (RIU2XCV_WR[j]),      
   //EXP   .XCV2XCV_CPHY_CLK_IN           (XCV2XCV_CPHY_CLK_IN[j]),   
      .XCV2XCV_NDQS_IN               (XCV2XCV_NDQS_IN[j]), 
     //EXP2 .XCV2XCV_PDQS_IN               (XCV2XCV_PDQS_IN[j]),  
   //EXP   .XCV2XCV_PAD_P                 (XCV2XCV_PAD_P[j]),  
   //EXP   .XCV2XCV_PAD_N                 (XCV2XCV_PAD_N[j]),
   //EXP   .XCV2XCV_RX0_RDQS_IN           (XCV2XCV_RX0_RDQS_IN[j]),     
   //EXP   .XCV2XCV_RX1_RDQS_IN           (XCV2XCV_RX1_RDQS_IN[j]),   
   //EXP   .XCV2XCV_RX2_RDQS_IN           (XCV2XCV_RX2_RDQS_IN[j]),       
   //EXP   .XCV2XCV_RX2TX_DIN             (XCV2XCV_RX2TX_DIN[(j+1)*2-1  : j*2]),
   //EXP   .XCV2XCV_VREF_H1M_I            (XCV2XCV_VREF_H1M_I[j]),   
   //EXP   .XCV2XCV_VREF_H1P_I            (XCV2XCV_VREF_H1P_I[j]), 
      .DCI_BUS_BUF_OUT               (DCI_BUS_BUF_OUT[(j+1)*17 -1 : j*17]),    
      .DQS_DLY_OUT_R                 (DQS_DLY_OUT_R[j]),
      .XCV2CLK_DIV64_CLK             (XCV2CLK_DIV64_CLK[j]),
      .XCV2CLK_RIU_CLK0_DCD_ADJ      (XCV2CLK_RIU_CLK0_DCD_ADJ[(j+1)*4 -1 : j*4]),       
      .XCV2CLK_RIU_CLK0_DCD_ADJ_SEL  (XCV2CLK_RIU_CLK0_DCD_ADJ_SEL[j]),   
      .XCV2CLK_RIU_CLK90_DCD_ADJ     (XCV2CLK_RIU_CLK90_DCD_ADJ[(j+1)*4 -1 : j*4]),    
      .XCV2CLK_RIU_CLK90_DCD_ADJ_SEL (XCV2CLK_RIU_CLK90_DCD_ADJ_SEL[j]),
      .XCV2PHYPLL_RX_OUT_M           (XCV2PHYPLL_RX_OUT_M[j]),  
      .XCV2PHYPLL_RX_OUT_S           (XCV2PHYPLL_RX_OUT_S[j]),
      .XCV2PHY_RD_CLK                (XCV2PHY_RD_CLK[(j+1)*2-1 : j*2]), 
      .XCV2PHY_RD_DQ                 (XCV2PHY_RD_DQ[(j+1)*16-1 : j*16]),   
      .XCV2PHY_WR_CLK                (XCV2PHY_WR_CLK[j]),  
      .XCV2RIU_CK                    (XCV2RIU_CK[j]),   
      .XCV2RIU_RD                    (XCV2RIU_RD[(j+1)*4-1 : j*4]),
      .XCV2XCV_CPHY_CLK_OUT          (XCV2XCV_CPHY_CLK_OUT[j]),  
      .XCV2XCV_PDQS_O                (XCV2XCV_PDQS_O[j]),    
      .XCV2XCV_NDQS_O                (XCV2XCV_NDQS_O[j]),
      .XCV2XCV_PDQS_DLY_O            (XCV2XCV_PDQS_DLY_O[j]), 
      .XCV2XCV_NDQS_DLY_O            (XCV2XCV_NDQS_DLY_O[j]),  
      .XCV2XCV_RX0_RDQS_OUT          (XCV2XCV_RX0_RDQS_OUT[j]),   
      .XCV2XCV_RX1_RDQS_OUT          (XCV2XCV_RX1_RDQS_OUT[j]), 
      .XCV2XCV_RX2TX_DOUT            (XCV2XCV_RX2TX_DOUT[(j+1)*2-1 : j*2]), 
      .XCV2XCV_VREF_H1M_O            (XCV2XCV_VREF_H1M_O[j]), 
      .XCV2XCV_VREF_H1P_O            (XCV2XCV_VREF_H1P_O[j])                
     );                             
    end                             
   end
 end
endgenerate

//CMU WRAPPER instantiation
X5PHIO_CMU_WRAPPER #(
  .ANATERM_SEL          (ANATERM_SEL),
  .ANATERM_NVAL         (ANATERM_NVAL),
  .ANATERM_PVAL         (ANATERM_PVAL),
  .DMC_APB_SEL_CMU      (DMC_APB_SEL_CMU),           
  .APBCLK_FREQ          (APBCLK_FREQ),               
  .ATBMUX_SEL           (ATBMUX_SEL),                 
  .ATB_PATH_SEL         (ATB_PATH_SEL),                      
  .CALTX_RCAL_EN        (CALTX_RCAL_EN),                     
  .CALTX_RCAL_VAL       (CALTX_RCAL_VAL),              
  .CMU_ADLY_BIAS        (CMU_ADLY_BIAS),               
  .CMU_APB_CLK_SEL      (CMU_APB_CLK_SEL),             
  .CMU_CTLE_BIAS        (CMU_CTLE_BIAS),               
  .CMU_D2C_BIAS         (CMU_D2C_BIAS),                
  .CMU_DFE_BIAS         (CMU_DFE_BIAS),               
  .CMU_LPRXBIAS_SEL     (CMU_LPRXBIAS_SEL),            
  .CMU_NPI_CLK_SEL      (CMU_NPI_CLK_SEL),                   
  .CMU_RXBIAS_SPARE     (CMU_RXBIAS_SPARE),            
  .CMU_SRCH_ALGORITHM   (CMU_SRCH_ALGORITHM),                
  .CMU_TXBIAS_SEL       (CMU_TXBIAS_SEL),              
  .CMU_VREF_BIAS        (CMU_VREF_BIAS),               
  .DCI2LTCH_NCODE       (DCI2LTCH_NCODE),              
  .DCI2LTCH_PCODE       (DCI2LTCH_PCODE),              
  .DCIUPDATEMODE        (DCIUPDATEMODE),                     
  .DCI_CASCADE_SEL      (DCI_CASCADE_SEL),             
  .DCI_CONFIG           (DCI_CONFIG),                        
  .DCI_DEBUG_SEL        (DCI_DEBUG_SEL),              
  .DCI_FLTR_CTRL        (DCI_FLTR_CTRL),               
  .DCI_ITER_SEL         (DCI_ITER_SEL),                      
  .DCI_LOCK_DIR         (DCI_LOCK_DIR),                      
  .DCI_SCL_CTRL_N0      (DCI_SCL_CTRL_N0),            
  .DCI_SCL_CTRL_N1      (DCI_SCL_CTRL_N1),            
  .DCI_SCL_CTRL_N2      (DCI_SCL_CTRL_N2),            
  .DCI_SCL_CTRL_N3      (DCI_SCL_CTRL_N3),            
  .DCI_SCL_CTRL_N4      (DCI_SCL_CTRL_N4),            
  .DCI_SCL_CTRL_P0      (DCI_SCL_CTRL_P0),            
  .DCI_SCL_CTRL_P1      (DCI_SCL_CTRL_P1),            
  .DCI_SCL_CTRL_P2      (DCI_SCL_CTRL_P2),            
  .DCI_SCL_CTRL_P3      (DCI_SCL_CTRL_P3),            
  .DCI_SCL_CTRL_P4      (DCI_SCL_CTRL_P4),            
  .DCI_TYPE             (DCI_TYPE),                    
  .DEBUG_CALTX_RCAL_EN  (DEBUG_CALTX_RCAL_EN),               
  .DEBUG_CALTX_RCAL_VAL (DEBUG_CALTX_RCAL_VAL),        
  .DEBUG_DCI_LOCK_DIR   (DEBUG_DCI_LOCK_DIR),                
  .DEBUG_RCAL_M_OVERRIDE(DEBUG_RCAL_M_OVERRIDE),             
  .DEBUG_VREF_APB_SEL   (DEBUG_VREF_APB_SEL),                
  .DEBUG_VREF_MONITOR   (DEBUG_VREF_MONITOR),                
  .EN_DCI               (EN_DCI),                            
  .EN_OUT_FLTR          (EN_OUT_FLTR),                       
  .ISTANDARD            (ISTANDARD),                         
  .OSTANDARD            (OSTANDARD),                         
  .RCAL_BUS             (RCAL_BUS),                    
  .RCAL_ITER_SEL        (RCAL_ITER_SEL),                     
  .RCAL_MODE            (RCAL_MODE),                         
  .RCAL_M_OVERRIDE      (RCAL_M_OVERRIDE),                   
  .RCAL_SCALE           (RCAL_SCALE),                 
  .TST_EN               (TST_EN),                            
  .VREF_0P3_CODE        (VREF_0P3_CODE),               
  .VREF_0P5_CODE        (VREF_0P5_CODE),               
  .VREF_0P75_CODE       (VREF_0P75_CODE),              
  .VREF_12P5_CODE       (VREF_12P5_CODE),              
  .VREF_16P7_CODE       (VREF_16P7_CODE),              
  .VREF_MONITOR         (VREF_MONITOR),                      
  .WAIT_BYPASS          (WAIT_BYPASS)                
) I_X5PHIO_CMU_WRAPPER (
  .CMU2CMU_RCAL_OUT     (CMU2CMU_RCAL_OUT),
  .CMU2XCV_DCI          (CMU2XCV_DCI),
  .DCI_LOCK_DONE_DWN    (DCI_LOCK_DONE_DWN), 
  .DCI_LOCK_DONE_UP     (DCI_LOCK_DONE_UP), 
//.POR_B_VCCINT_SOC     (POR_B_VCCINT_SOC_CMU), 
  .MUX2APB_PCLK_CMU     (MUX2APB_PCLK_CMU),
  .CMU2CMU_RCAL_IN      (CMU2CMU_RCAL_IN),
  .PRDATA               (PRDATA[79:64]),
  .PREADY               (PREADY[4]),
  .PSLVERR              (PSLVERR[4]),
  .PADDR                (PADDR[49:40]),
  .PCLK                 (PCLK[4]),
  .PENABLE              (PENABLE[4]),
  .PRESETN              (PRESETN[4]),
  .PSEL                 (PSEL[4]),
  .PWDATA               (PWDATA[79:64]),
  .PWRITE               (PWRITE[4]),
  .SCAN_EN              ( ),                      
  .SCAN_MODE            ( ),        
  .SCAN_MODE_RST_B      ( ), 
  .SCAN_RST_BYP         ( ),     
//.DFX_SCAN_EN          (DFX_SCAN_EN),     
//.DFX_SCAN_MODE        (DFX_SCAN_MODE),   
//.DFX_SCAN_MODE_RST_N  (DFX_SCAN_MODE_RST_N), 
//.DFX_SCAN_RST_BYP     (DFX_SCAN_RST_BYP),                  
//.CMU_SCAN_EN          (CMU_SCAN_EN),       
//.CMU_SCAN_MODE        (CMU_SCAN_MODE),  
//.CMU_SCAN_MODE_RST_B  (CMU_SCAN_MODE_RST_B),
//.CMU_SCAN_RST_BYP     (CMU_SCAN_RST_BYP),    
  .DCI_LOCK_INIT_DWN    (DCI_LOCK_INIT_DWN),  
  .DCI_LOCK_INIT_UP     (DCI_LOCK_INIT_UP),    
  .MASTER_EN_PIN        (MASTER_EN_PIN),      
  .OCTAD_VREF_H1M       (OCTAD_VREF_H1M),       
  .OCTAD_VREF_H1P       (OCTAD_VREF_H1P),      
  .SYS_RST_B            (SYS_RST_B)                         
); 
 
endmodule
