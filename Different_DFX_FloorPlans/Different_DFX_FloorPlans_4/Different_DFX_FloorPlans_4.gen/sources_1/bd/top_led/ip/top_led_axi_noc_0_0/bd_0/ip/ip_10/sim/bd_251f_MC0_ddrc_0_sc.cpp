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


#include "bd_251f_MC0_ddrc_0_sc.h"

#include "bd_251f_MC0_ddrc_0_core.h"

#include <map>
#include <string>

bd_251f_MC0_ddrc_0_sc::bd_251f_MC0_ddrc_0_sc(const sc_core::sc_module_name& nm) : sc_core::sc_module(nm), mp_impl(NULL)
{
  // configure connectivity manager
  xsc::utils::xsc_sim_manager::addInstance("bd_251f_MC0_ddrc_0", this);

  // initialize module
    xsc::common_cpp::properties model_param_props;
    model_param_props.addLong("DDRMC5_F0_TDQS", "235");
    model_param_props.addLong("DDRMC5_F1_TDQS", "235");
    model_param_props.addLong("DDRMC5_PERIODIC_ITVL", "20");
    model_param_props.addLong("DDRMC5_SCRUB_ITVL", "20");
    model_param_props.addLong("DDRMC5_TOSCI_CMD_ITVL", "10000");
    model_param_props.addLong("DDRMC5_DDR5_DQS_ITVL", "63");
    model_param_props.addLong("DDRMC5_DDR5_TMRD_RCD", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRD_L", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRD_L2", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRC", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRD2N", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRD2N_L", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRD2N_L2", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMRC2N", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCPDED2SRX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TSRX2SRX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCPDED2SRX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TSRX2SRX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TRINIT1", "0");
    model_param_props.addLong("DDRMC5_DDR5_TRINIT2", "0");
    model_param_props.addLong("DDRMC5_DDR5_TRINIT3", "0");
    model_param_props.addLong("DDRMC5_DDR5_TSTAB01", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCKACT", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCSSR", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCSSR", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_ALERT_PULSE_WIDTH", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_ALERT_PULSE_WIDTH", "0");
    model_param_props.addLong("DDRMC5_F0_TCPDED", "0");
    model_param_props.addLong("DDRMC5_F0_TCSL", "4000");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCSL_SREXIT_MIN", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCSL_SREXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCSH_SREXIT_MIN", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCSH_SREXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCKSRX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCASRX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TXS", "0");
    model_param_props.addLong("DDRMC5_F1_TCPDED", "0");
    model_param_props.addLong("DDRMC5_F1_TCSL", "4000");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCSL_SREXIT_MIN", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCSL_SREXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCSH_SREXIT_MIN", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCSH_SREXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCKSRX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCASRX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TXS", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPGMA", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPGMB", "0");
    model_param_props.addLong("DDRMC5_TPGMPST", "500000000");
    model_param_props.addLong("DDRMC5_F0_TPGM_EXIT", "15000");
    model_param_props.addLong("DDRMC5_F1_TPGM_EXIT", "15000");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_ENTRY", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_EXIT", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_EXIT_DELAY", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_VALID", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_ENTRY", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_EXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_VALID_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_EXIT_DELAY", "0");
    model_param_props.addLong("DDRMC5_DDR5_TWLPEN_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TWLO_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TWLOE_MAX", "0");
    model_param_props.addLong("DDRMC5_TINIT0", "20000000000");
    model_param_props.addLong("DDRMC5_TINIT1", "200000000");
    model_param_props.addLong("DDRMC5_TINIT2", "10000");
    model_param_props.addLong("DDRMC5_TINIT3", "2000000000");
    model_param_props.addLong("DDRMC5_TINIT4", "5");
    model_param_props.addLong("DDRMC5_TINIT5", "2000000");
    model_param_props.addLong("DDRMC5_F0_DDR5_TXPR", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TXS_3DS", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TXPR", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TXS_3DS", "0");
    model_param_props.addLong("DDRMC5_TMRR_P", "0");
    model_param_props.addLong("DDRMC5_F0_TPPD", "2");
    model_param_props.addLong("DDRMC5_F0_DDR5_TCKLCS", "0");
    model_param_props.addLong("DDRMC5_F1_TPPD", "2");
    model_param_props.addLong("DDRMC5_F1_DDR5_TCKLCS", "0");
    model_param_props.addLong("DDRMC5_DDR5_TDLLK", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TACTPDEN", "2");
    model_param_props.addLong("DDRMC5_F0_DDR5_TPRPDEN", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TREFPDEN", "2");
    model_param_props.addLong("DDRMC5_F0_DDR5_TSDON_MAX", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TSDOFF_MAX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TACTPDEN", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TPRPDEN", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TREFPDEN", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TSDON_MAX", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_TSDOFF_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_DQ_WINDOW", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_CS_EXIT_MIN", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCATM_CS_EXIT_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_MIN_TO_MPC_EXIT", "0");
    model_param_props.addLong("DDRMC5_DDR5_TCSTM_DQ_WINDOW", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMC_MPC_SETUP", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMC_MPC_HOLD", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMPC_CS_MIN", "0");
    model_param_props.addLong("DDRMC5_DDR5_TMPC_CS_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TWL_PULSE_WIDTH", "0");
    model_param_props.addLong("DDRMC5_F0_RL_SET0", "23");
    model_param_props.addLong("DDRMC5_F0_RL_SET1", "25");
    model_param_props.addLong("DDRMC5_F0_RL_SET2", "26");
    model_param_props.addLong("DDRMC5_F1_RL_SET0", "23");
    model_param_props.addLong("DDRMC5_F1_RL_SET1", "25");
    model_param_props.addLong("DDRMC5_F1_RL_SET2", "26");
    model_param_props.addLong("DDRMC5_F0_DDR5_MR_TCCD_L", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_MR_TCCD_L", "0");
    model_param_props.addLong("DDRMC5_F0_LP5_TPDN", "10938");
    model_param_props.addLong("DDRMC5_F1_LP5_TPDN", "10938");
    model_param_props.addLong("DDRMC5_F0_LP5_TPDECSODTOFF", "10938");
    model_param_props.addLong("DDRMC5_F1_LP5_TPDECSODTOFF", "10938");
    model_param_props.addLong("DDRMC5_LP5_TPDN_DSM", "4000000000");
    model_param_props.addLong("DDRMC5_LP5_TXSR_DSM", "200000000");
    model_param_props.addLong("DDRMC5_LP5_TXDSM_XP", "190000000");
    model_param_props.addLong("DDRMC5_LP5_TPDXCSODTON", "20000");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_HF_MIN", "300");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_HF_MAX", "700");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_LF_MIN", "300");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_LF_MAX", "900");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_HF_MIN", "650");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_HF_MAX", "1600");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_LF_MIN", "650");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_LF_MAX", "1900");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_HF_MAX_DERATE", "715");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_LF_MAX_DERATE", "920");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_HF_MAX_DERATE", "1635");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_LF_MAX_DERATE", "1940");
    model_param_props.addLong("DDRMC5_F0_LP5_TZQCAL4", "1500000");
    model_param_props.addLong("DDRMC5_F0_LP5_TZQCAL8", "3000000");
    model_param_props.addLong("DDRMC5_F0_LP5_TZQCAL16", "6000000");
    model_param_props.addLong("DDRMC5_F0_LP5_TZQRESET", "50000");
    model_param_props.addLong("DDRMC5_F0_LP5_TZQSTOP", "30000");
    model_param_props.addLong("DDRMC5_F0_LP5_TSR", "15000");
    model_param_props.addLong("DDRMC5_F1_LP5_TZQCAL4", "1500000");
    model_param_props.addLong("DDRMC5_F1_LP5_TZQCAL8", "3000000");
    model_param_props.addLong("DDRMC5_F1_LP5_TZQCAL16", "6000000");
    model_param_props.addLong("DDRMC5_F1_LP5_TZQRESET", "50000");
    model_param_props.addLong("DDRMC5_F1_LP5_TZQSTOP", "30000");
    model_param_props.addLong("DDRMC5_F1_LP5_TSR", "15000");
    model_param_props.addLong("DDRMC5_F0_LP5_TCSLCK", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TCSLCK", "5000");
    model_param_props.addLong("DDRMC5_LP5_TCSCAL", "1750");
    model_param_props.addLong("DDRMC5_F0_LP5_TMRWPD", "14000");
    model_param_props.addLong("DDRMC5_F0_LP5_TOSCPD", "40000");
    model_param_props.addLong("DDRMC5_F1_LP5_TMRWPD", "14000");
    model_param_props.addLong("DDRMC5_F1_LP5_TOSCPD", "40000");
    model_param_props.addLong("DDRMC5_LP5_TODTON_MIN", "1500");
    model_param_props.addLong("DDRMC5_LP5_TODTON_MAX", "3500");
    model_param_props.addLong("DDRMC5_LP5_TODTOFF_MIN", "1500");
    model_param_props.addLong("DDRMC5_LP5_TODTOFF_MAX", "3500");
    model_param_props.addLong("DDRMC5_F0_LP5_ODTLON", "11");
    model_param_props.addLong("DDRMC5_F1_LP5_ODTLON", "11");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCKENL_WR", "5");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCKENL_WR", "5");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCKPRE_STATIC", "6");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCKPRE_STATIC", "6");
    model_param_props.addLong("DDRMC5_LP5_TWCKPRE_TOGGLE_WR", "2");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCKPRE_TOGGLE_RD", "10");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCKPRE_TOGGLE_RD", "10");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCKENL_FS", "3");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCKENL_FS", "3");
    model_param_props.addLong("DDRMC5_F0_LP5_TOSCO_DQI", "40000");
    model_param_props.addLong("DDRMC5_F1_LP5_TOSCO_DQI", "40000");
    model_param_props.addLong("DDRMC5_F0_LP5_TOSCO_DQO", "40000");
    model_param_props.addLong("DDRMC5_F1_LP5_TOSCO_DQO", "40000");
    model_param_props.addLong("DDRMC5_LP5_TPGM", "2000000000000");
    model_param_props.addLong("DDRMC5_LP5_TCKPGM_MIN", "1250");
    model_param_props.addLong("DDRMC5_LP5_TCKPGM_MAX", "200000");
    model_param_props.addLong("DDRMC5_F0_LP5_TCBTWCKPRE_STATIC", "20000");
    model_param_props.addLong("DDRMC5_F0_LP5_TDQ7HCK", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TCBTWCKPRE_STATIC", "20000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDQ7HCK", "5000");
    model_param_props.addLong("DDRMC5_LP5_TDQ7FSP", "20000");
    model_param_props.addLong("DDRMC5_LP5_TDQ72DQ", "250000");
    model_param_props.addLong("DDRMC5_F0_LP5_TCKPSTCS", "7500");
    model_param_props.addLong("DDRMC5_F1_LP5_TCKPSTCS", "7500");
    model_param_props.addLong("DDRMC5_LP5_TVREFCA_LONG", "250000");
    model_param_props.addLong("DDRMC5_LP5_TVREFCA_SHORT", "200000");
    model_param_props.addLong("DDRMC5_F0_LP5_TDSTRAIN", "5000");
    model_param_props.addLong("DDRMC5_F0_LP5_TDHTRAIN", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDSTRAIN", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDHTRAIN", "5000");
    model_param_props.addLong("DDRMC5_LP5_TCAENT", "250000");
    model_param_props.addLong("DDRMC5_LP5_TADR", "20000");
    model_param_props.addLong("DDRMC5_F0_LP5_TDQ7LCK", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDQ7LCK", "5000");
    model_param_props.addLong("DDRMC5_LP5_TCA2DMIL", "30000");
    model_param_props.addLong("DDRMC5_LP5_TMRZ", "1500");
    model_param_props.addLong("DDRMC5_F0_LP5_TDQ7LWCK", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDQ7LWCK", "5000");
    model_param_props.addLong("DDRMC5_LP5_TCBTWCKODTFIX", "20000");
    model_param_props.addLong("DDRMC5_LP5_TCBTODTOFF", "20000");
    model_param_props.addLong("DDRMC5_LP5_TCBTNTODTOFF", "20000");
    model_param_props.addLong("DDRMC5_F0_LP5_TXCBT", "250000");
    model_param_props.addLong("DDRMC5_F0_LP5_TRBTP", "5624");
    model_param_props.addLong("DDRMC5_F0_LP5_TWLMRD", "14000");
    model_param_props.addLong("DDRMC5_F1_LP5_TXCBT", "250000");
    model_param_props.addLong("DDRMC5_F1_LP5_TRBTP", "5624");
    model_param_props.addLong("DDRMC5_F1_LP5_TWLMRD", "14000");
    model_param_props.addLong("DDRMC5_LP5_TWLO_MIN", "0");
    model_param_props.addLong("DDRMC5_F0_LP5_TWLO_MAX", "20000");
    model_param_props.addLong("DDRMC5_F0_LP5_TWLWCKOFF", "14000");
    model_param_props.addLong("DDRMC5_F0_LP5_TWLDQOFF", "14000");
    model_param_props.addLong("DDRMC5_F0_LP5_TRDQSTFE", "35000");
    model_param_props.addLong("DDRMC5_F0_LP5_TRDQSTFX", "35000");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCK2DQ7H", "5000");
    model_param_props.addLong("DDRMC5_F0_LP5_TDQ7HWCK", "5000");
    model_param_props.addLong("DDRMC5_F0_LP5_TCBTRTW", "20000");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCK_INT", "25000");
    model_param_props.addLong("DDRMC5_F1_LP5_TWLO_MAX", "20000");
    model_param_props.addLong("DDRMC5_F1_LP5_TWLWCKOFF", "14000");
    model_param_props.addLong("DDRMC5_F1_LP5_TWLDQOFF", "14000");
    model_param_props.addLong("DDRMC5_F1_LP5_TRDQSTFE", "35000");
    model_param_props.addLong("DDRMC5_F1_LP5_TRDQSTFX", "35000");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCK2DQ7H", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TDQ7HWCK", "5000");
    model_param_props.addLong("DDRMC5_F1_LP5_TCBTRTW", "20000");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCK_INT", "25000");
    model_param_props.addLong("DDRMC5_F0_LP5_TCKPRECS", "8876");
    model_param_props.addLong("DDRMC5_F0_LP5_TWCK2CK", "118");
    model_param_props.addLong("DDRMC5_F1_LP5_TCKPRECS", "8876");
    model_param_props.addLong("DDRMC5_F1_LP5_TWCK2CK", "118");
    model_param_props.addLong("DDRMC5_LP5_TESPD", "2");
    model_param_props.addLong("DDRMC5_LP5_TCMDPD", "3");
    model_param_props.addLong("DDRMC5_LP5_TCKCSH", "2");
    model_param_props.addLong("DDRMC5_LP5_TZQPD", "3");
    model_param_props.addLong("DDRMC5_LP5_TWLWCKON", "2");
    model_param_props.addLong("DDRMC5_LP5_TWCKTGGL", "8");
    model_param_props.addLong("DDRMC5_F0_nRBTP", "6");
    model_param_props.addLong("DDRMC5_F0_nWR", "37");
    model_param_props.addLong("DDRMC5_F0_LP5_TMRRI", "19876");
    model_param_props.addLong("DDRMC5_F0_LP5_TXSR", "287500");
    model_param_props.addLong("DDRMC5_F1_nRBTP", "6");
    model_param_props.addLong("DDRMC5_F1_nWR", "37");
    model_param_props.addLong("DDRMC5_F1_LP5_TMRRI", "19876");
    model_param_props.addLong("DDRMC5_F1_LP5_TXSR", "287500");
    model_param_props.addLong("DDRMC5_LP5_TREFW", "32000000000");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQO_ITVL_TIMER", "63");
    model_param_props.addLong("DDRMC5_LP5_TWCK2DQI_ITVL_TIMER", "63");
    model_param_props.addLong("DDRMC5_TZQ_START_ITVL", "1000");
    model_param_props.addLong("DDRMC5_DDR5_TPDA_DQS_DELAY_MIN", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPDA_DQS_DELAY_MAX", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPDA_S", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPDA_H", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_TPDA_DELAY", "26504");
    model_param_props.addLong("DDRMC5_F1_DDR5_TPDA_DELAY", "26504");
    model_param_props.addLong("DDRMC5_F0_TRAS_DERATE", "43875");
    model_param_props.addLong("DDRMC5_F1_TRAS_DERATE", "43875");
    model_param_props.addLong("DDRMC5_F0_TRCD_DERATE", "19875");
    model_param_props.addLong("DDRMC5_F1_TRCD_DERATE", "19875");
    model_param_props.addLong("DDRMC5_F0_TRCD_WR", "8000");
    model_param_props.addLong("DDRMC5_F1_TRCD_WR", "8000");
    model_param_props.addLong("DDRMC5_F0_TRCD_WR_DERATE", "9875");
    model_param_props.addLong("DDRMC5_F1_TRCD_WR_DERATE", "9875");
    model_param_props.addLong("DDRMC5_F0_LP5_TRPAB_DERATE", "22875");
    model_param_props.addLong("DDRMC5_F1_LP5_TRPAB_DERATE", "22875");
    model_param_props.addLong("DDRMC5_F0_LP5_TRPPB_DERATE", "19875");
    model_param_props.addLong("DDRMC5_F1_LP5_TRPPB_DERATE", "19875");
    model_param_props.addLong("DDRMC5_F0_LP5_TRRD_DERATE", "5625");
    model_param_props.addLong("DDRMC5_F1_LP5_TRRD_DERATE", "5625");
    model_param_props.addLong("DDRMC5_DDR5_TDFE", "0");
    model_param_props.addLong("DDRMC5_F0_LP5_TMRRI_DERATE", "21751");
    model_param_props.addLong("DDRMC5_F1_LP5_TMRRI_DERATE", "21751");
    model_param_props.addLong("DDRMC5_F0_LP5_TCCDMW", "16");
    model_param_props.addLong("DDRMC5_F1_LP5_TCCDMW", "16");
    model_param_props.addLong("DDRMC5_F0_DDR5_MR_TRTP", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_MR_TRTP", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_MR_TWR", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_MR_TWR", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_MR_TCCD_L_WR", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_MR_TCCD_L_WR", "0");
    model_param_props.addLong("DDRMC5_F0_DDR5_MR_TCCD_L_WR2", "0");
    model_param_props.addLong("DDRMC5_F1_DDR5_MR_TCCD_L_WR2", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPBA_DQS_DELAY_MIN", "0");
    model_param_props.addLong("DDRMC5_DDR5_TPBA_DQS_DELAY_MAX", "0");
    model_param_props.addLong("DDRMC5_F0_CLKFBOUT_MULT", "40");
    model_param_props.addLong("DDRMC5_F0_DIVCLK_DIVIDE", "3");
    model_param_props.addLong("DDRMC5_F0_CLKOUT0_DIVIDE", "1");
    model_param_props.addLong("DDRMC5_F0_CLKOUT1_DIVIDE", "4");
    model_param_props.addLong("DDRMC5_F0_CLKOUT2_DIVIDE", "5");
    model_param_props.addLong("DDRMC5_F0_CLKOUT3_DIVIDE", "1");
    model_param_props.addFloat("DDRMC5_INPUTCLK0_PERIOD_NS", "2.5");
    model_param_props.addFloat("DDRMC5_F0_PLL0_CLKOUT0_NS", "1.25");
    model_param_props.addString("DDRMC5_F0_CLKOUTPHY_DIVIDE", "DIV1");
    model_param_props.addString("HDL_ATTR_FILE", "nocattrs.dat");
    model_param_props.addString("HDL_COMPONENT_NAME", "bd_251f_MC0_ddrc_0");
    model_param_props.addString("DDRMC5_DEVICE_TYPE", "Components");
    model_param_props.addString("DDRMC5_CONTROLLERTYPE", "LPDDR5_SDRAM");
    model_param_props.addString("DDRMC5_FPGA_DEVICE_TYPE", "NON_KSB");
    model_param_props.addString("DDRMC5_DDR_NAME", "DDRMC5E");
    model_param_props.addString("COMPONENT_NAME", "bd_251f_MC0_ddrc_0");

  mp_impl = new bd_251f_MC0_ddrc_0_core("inst", model_param_props);
}

bd_251f_MC0_ddrc_0_sc::~bd_251f_MC0_ddrc_0_sc()
{
  xsc::utils::xsc_sim_manager::clean();

  delete mp_impl;
}

