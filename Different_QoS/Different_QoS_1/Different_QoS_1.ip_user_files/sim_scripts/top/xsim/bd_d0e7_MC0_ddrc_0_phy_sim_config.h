 
 
#ifndef _SIM_CONFIG_H_
#define _SIM_CONFIG_H_

#ifndef VIVADO
#define X5PHY
#endif
#define HW_RUN			1
#define ADDRESS_MAP		"NA,NA,NA,NA,NA,NA,NA,NA,RA15,RA14,RA13,RA12,RA11,RA10,RA9,RA8,RA7,RA6,RA5,RA4,RA3,RA2,RA1,RA0,BA1,BA0,BG1,BG0,CA9,CA8,CA7,CA6,CA5,CA4,NC,NC,NC,NC,NA,NA"
#define NOC_FREQ		1000
#define MODULE_NO		0		//Please ignore	
#define INTERLEAVE		1
#define INTERLEAVE_SIZE		0
 
#define F0_MODE_READ_VREF                  CAL_EN
#define F0_MODE_WRITE_VREF                 CAL_EN
#define F0_MODE_READ_DQ_DBI_CAL_COMPLEX    CAL_EN
#define F0_MODE_WRITE_DQ_DBI_CAL_COMPLEX   CAL_EN
#define F0_MODE_PRBS_WRITE       	   CAL_SKIP
 
#define F0_MODE_WDCA_CAL                   CAL_EN 
#define F0_MODE_DRAM_CA_CAL       	   CAL_EN 
#define MODE_PHY_BISC         	           CAL_EN
#define MODE_WR_OSC_TRACK		CAL_EN
#define MODE_RD_DQS_TRACK		CAL_EN
#define MODE_EN_VT_TRACK		CAL_EN
#define HISTO_UPDATE			1
#define F0_MODE_READ_DQ_EYE_SCAN       	   CAL_SKIP
#define F0_MODE_READ_VREF_PRBS             CAL_SKIP
  
#define F0_MODE_READ_DBI_CAL               CAL_EN
#define F0_MODE_READ_VREF_CPLX             CAL_EN 
#define F0_MODE_WRITE_VREF_CPLX            CAL_EN		
#define F0_MODE_PRBS_READ                  CAL_EN 
#define F0_MODE_RDCA_CAL                   CAL_EN 
#define FULL_CAL
#define ICVAR_DELAY_EN
#define FWD_CAL
#define FROM_BOTTOM
#define TOTAL_MRs 75
#define PDL_EN
#endif // _SIM_CONFIG_H_

