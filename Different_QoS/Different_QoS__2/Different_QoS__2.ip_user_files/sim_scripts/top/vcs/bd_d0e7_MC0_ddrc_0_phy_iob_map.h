///////////////////////////////////////////////////////
#define   DIFF_BUF_EN 
#define RIU_REMAP 1

#define   CK_WIDTH   1
#define   PINOUT    14
#define DQ_IOB_MAP   DQ_RIU_MAP 
#define DQ_RIU_MAP { {0,0},{0,1},{0,4},{0,5},{1,0},{1,1},{1,4},{1,5},{2,0},{2,1},{2,4},{2,5},{3,0},{3,1},{3,4},{3,5},{7,0},{7,1},{7,4},{7,5},{6,0},{6,1},{6,4},{6,5},{5,0},{5,1},{5,4},{5,5},{4,0},{4,1},{4,4},{4,5} }
#define WDQS_RIU_MAP { {0,2},{2,2},{7,2},{5,2} }
#define RDQS_RIU_MAP { {1,2},{3,2},{6,2},{4,2} }
#define DBI_RIU_MAP { {0,6},{2,6},{6,6},{5,6} }
#define CA_RIU_MAP { {6,7},{3,7},{3,6},{2,7},{1,7},{1,6},{0,7} }
#define PAR_RIU_MAP {}
#define CS_RIU_MAP { {4,6},{4,7} }
#define CK_RIU_MAP { {7,6} }
#define OCTAD_EN { 1,1,1,1,1,1,1,1,0,0,0,0 }

#define   CLKOUTPHY_SRC  SIDE_BANK 
#define   UB_CLK_SRC NOC_CLK
#define   RIU_CLK_SRC NPI_CLK

#define   X5PLL_F0_REG_2  0x1600
#define   X5PLL_F0_REG_3  0x1414
#define   X5PLL_F0_REG_22  0x400 
#define   X5PLL_F0_REG_23  0x0101 
#define   X5PLL_F1_REG_2  0x1600
#define   X5PLL_F1_REG_3  0x1414 
#define   X5PLL_F1_REG_22  0x400 
#define   X5PLL_F1_REG_23  0x0101

 
