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


#include "bd_251f_MC0_ddrc_0_phy_sc.h"

#include "bd_251f_MC0_ddrc_0_phy.h"

#include "bd_251f_MC0_ddrc_0_phy_core.h"

#include <map>
#include <string>





#ifdef XILINX_SIMULATOR
bd_251f_MC0_ddrc_0_phy::bd_251f_MC0_ddrc_0_phy(const sc_core::sc_module_name& nm) : bd_251f_MC0_ddrc_0_phy_sc(nm), sys_clk_i("sys_clk_i"), ch0_lpddr5_dq("ch0_lpddr5_dq"), ch0_lpddr5_rdqs_t("ch0_lpddr5_rdqs_t"), ch0_lpddr5_rdqs_c("ch0_lpddr5_rdqs_c"), ch0_lpddr5_ca("ch0_lpddr5_ca"), ch0_lpddr5_wck_t("ch0_lpddr5_wck_t"), ch0_lpddr5_wck_c("ch0_lpddr5_wck_c"), ch0_lpddr5_ck_t("ch0_lpddr5_ck_t"), ch0_lpddr5_ck_c("ch0_lpddr5_ck_c"), ch0_lpddr5_cs("ch0_lpddr5_cs"), ch0_lpddr5_reset_n("ch0_lpddr5_reset_n"), ch0_lpddr5_dmi("ch0_lpddr5_dmi"), noc2dmc_valid_in_0("noc2dmc_valid_in_0"), noc2dmc_data_in_0("noc2dmc_data_in_0"), noc2dmc_credit_rtn_0("noc2dmc_credit_rtn_0"), noc2dmc_credit_rdy_0("noc2dmc_credit_rdy_0"), noc2dmc_pdest_id_in_0("noc2dmc_pdest_id_in_0"), dmc2noc_valid_out_0("dmc2noc_valid_out_0"), dmc2noc_data_out_0("dmc2noc_data_out_0"), dmc2noc_credit_rtn_0("dmc2noc_credit_rtn_0"), dmc2noc_credit_rdy_0("dmc2noc_credit_rdy_0"), dmc2noc_pdest_id_out_0("dmc2noc_pdest_id_out_0"), noc2dmc_valid_in_1("noc2dmc_valid_in_1"), noc2dmc_data_in_1("noc2dmc_data_in_1"), noc2dmc_credit_rtn_1("noc2dmc_credit_rtn_1"), noc2dmc_credit_rdy_1("noc2dmc_credit_rdy_1"), noc2dmc_pdest_id_in_1("noc2dmc_pdest_id_in_1"), dmc2noc_valid_out_1("dmc2noc_valid_out_1"), dmc2noc_data_out_1("dmc2noc_data_out_1"), dmc2noc_credit_rtn_1("dmc2noc_credit_rtn_1"), dmc2noc_credit_rdy_1("dmc2noc_credit_rdy_1"), dmc2noc_pdest_id_out_1("dmc2noc_pdest_id_out_1"), from_noc_0("from_noc_0"), from_noc_1("from_noc_1")
{

  // initialize pins
  mp_impl->sys_clk_i(sys_clk_i);
  mp_impl->ch0_lpddr5_dq(ch0_lpddr5_dq);
  mp_impl->ch0_lpddr5_rdqs_t(ch0_lpddr5_rdqs_t);
  mp_impl->ch0_lpddr5_rdqs_c(ch0_lpddr5_rdqs_c);
  mp_impl->ch0_lpddr5_ca(ch0_lpddr5_ca);
  mp_impl->ch0_lpddr5_wck_t(ch0_lpddr5_wck_t);
  mp_impl->ch0_lpddr5_wck_c(ch0_lpddr5_wck_c);
  mp_impl->ch0_lpddr5_ck_t(ch0_lpddr5_ck_t);
  mp_impl->ch0_lpddr5_ck_c(ch0_lpddr5_ck_c);
  mp_impl->ch0_lpddr5_cs(ch0_lpddr5_cs);
  mp_impl->ch0_lpddr5_reset_n(ch0_lpddr5_reset_n);
  mp_impl->ch0_lpddr5_dmi(ch0_lpddr5_dmi);
  mp_impl->noc2dmc_valid_in_0(noc2dmc_valid_in_0);
  mp_impl->noc2dmc_data_in_0(noc2dmc_data_in_0);
  mp_impl->noc2dmc_credit_rtn_0(noc2dmc_credit_rtn_0);
  mp_impl->noc2dmc_credit_rdy_0(noc2dmc_credit_rdy_0);
  mp_impl->noc2dmc_pdest_id_in_0(noc2dmc_pdest_id_in_0);
  mp_impl->dmc2noc_valid_out_0(dmc2noc_valid_out_0);
  mp_impl->dmc2noc_data_out_0(dmc2noc_data_out_0);
  mp_impl->dmc2noc_credit_rtn_0(dmc2noc_credit_rtn_0);
  mp_impl->dmc2noc_credit_rdy_0(dmc2noc_credit_rdy_0);
  mp_impl->dmc2noc_pdest_id_out_0(dmc2noc_pdest_id_out_0);
  mp_impl->noc2dmc_valid_in_1(noc2dmc_valid_in_1);
  mp_impl->noc2dmc_data_in_1(noc2dmc_data_in_1);
  mp_impl->noc2dmc_credit_rtn_1(noc2dmc_credit_rtn_1);
  mp_impl->noc2dmc_credit_rdy_1(noc2dmc_credit_rdy_1);
  mp_impl->noc2dmc_pdest_id_in_1(noc2dmc_pdest_id_in_1);
  mp_impl->dmc2noc_valid_out_1(dmc2noc_valid_out_1);
  mp_impl->dmc2noc_data_out_1(dmc2noc_data_out_1);
  mp_impl->dmc2noc_credit_rtn_1(dmc2noc_credit_rtn_1);
  mp_impl->dmc2noc_credit_rdy_1(dmc2noc_credit_rdy_1);
  mp_impl->dmc2noc_pdest_id_out_1(dmc2noc_pdest_id_out_1);
  mp_impl->from_noc_0(from_noc_0);
  mp_impl->from_noc_1(from_noc_1);

}

void bd_251f_MC0_ddrc_0_phy::before_end_of_elaboration()
{
}

#endif // XILINX_SIMULATOR




#ifdef XM_SYSTEMC
bd_251f_MC0_ddrc_0_phy::bd_251f_MC0_ddrc_0_phy(const sc_core::sc_module_name& nm) : bd_251f_MC0_ddrc_0_phy_sc(nm), sys_clk_i("sys_clk_i"), ch0_lpddr5_dq("ch0_lpddr5_dq"), ch0_lpddr5_rdqs_t("ch0_lpddr5_rdqs_t"), ch0_lpddr5_rdqs_c("ch0_lpddr5_rdqs_c"), ch0_lpddr5_ca("ch0_lpddr5_ca"), ch0_lpddr5_wck_t("ch0_lpddr5_wck_t"), ch0_lpddr5_wck_c("ch0_lpddr5_wck_c"), ch0_lpddr5_ck_t("ch0_lpddr5_ck_t"), ch0_lpddr5_ck_c("ch0_lpddr5_ck_c"), ch0_lpddr5_cs("ch0_lpddr5_cs"), ch0_lpddr5_reset_n("ch0_lpddr5_reset_n"), ch0_lpddr5_dmi("ch0_lpddr5_dmi"), noc2dmc_valid_in_0("noc2dmc_valid_in_0"), noc2dmc_data_in_0("noc2dmc_data_in_0"), noc2dmc_credit_rtn_0("noc2dmc_credit_rtn_0"), noc2dmc_credit_rdy_0("noc2dmc_credit_rdy_0"), noc2dmc_pdest_id_in_0("noc2dmc_pdest_id_in_0"), dmc2noc_valid_out_0("dmc2noc_valid_out_0"), dmc2noc_data_out_0("dmc2noc_data_out_0"), dmc2noc_credit_rtn_0("dmc2noc_credit_rtn_0"), dmc2noc_credit_rdy_0("dmc2noc_credit_rdy_0"), dmc2noc_pdest_id_out_0("dmc2noc_pdest_id_out_0"), noc2dmc_valid_in_1("noc2dmc_valid_in_1"), noc2dmc_data_in_1("noc2dmc_data_in_1"), noc2dmc_credit_rtn_1("noc2dmc_credit_rtn_1"), noc2dmc_credit_rdy_1("noc2dmc_credit_rdy_1"), noc2dmc_pdest_id_in_1("noc2dmc_pdest_id_in_1"), dmc2noc_valid_out_1("dmc2noc_valid_out_1"), dmc2noc_data_out_1("dmc2noc_data_out_1"), dmc2noc_credit_rtn_1("dmc2noc_credit_rtn_1"), dmc2noc_credit_rdy_1("dmc2noc_credit_rdy_1"), dmc2noc_pdest_id_out_1("dmc2noc_pdest_id_out_1"), from_noc_0("from_noc_0"), from_noc_1("from_noc_1")
{

  // initialize pins
  mp_impl->sys_clk_i(sys_clk_i);
  mp_impl->ch0_lpddr5_dq(ch0_lpddr5_dq);
  mp_impl->ch0_lpddr5_rdqs_t(ch0_lpddr5_rdqs_t);
  mp_impl->ch0_lpddr5_rdqs_c(ch0_lpddr5_rdqs_c);
  mp_impl->ch0_lpddr5_ca(ch0_lpddr5_ca);
  mp_impl->ch0_lpddr5_wck_t(ch0_lpddr5_wck_t);
  mp_impl->ch0_lpddr5_wck_c(ch0_lpddr5_wck_c);
  mp_impl->ch0_lpddr5_ck_t(ch0_lpddr5_ck_t);
  mp_impl->ch0_lpddr5_ck_c(ch0_lpddr5_ck_c);
  mp_impl->ch0_lpddr5_cs(ch0_lpddr5_cs);
  mp_impl->ch0_lpddr5_reset_n(ch0_lpddr5_reset_n);
  mp_impl->ch0_lpddr5_dmi(ch0_lpddr5_dmi);
  mp_impl->noc2dmc_valid_in_0(noc2dmc_valid_in_0);
  mp_impl->noc2dmc_data_in_0(noc2dmc_data_in_0);
  mp_impl->noc2dmc_credit_rtn_0(noc2dmc_credit_rtn_0);
  mp_impl->noc2dmc_credit_rdy_0(noc2dmc_credit_rdy_0);
  mp_impl->noc2dmc_pdest_id_in_0(noc2dmc_pdest_id_in_0);
  mp_impl->dmc2noc_valid_out_0(dmc2noc_valid_out_0);
  mp_impl->dmc2noc_data_out_0(dmc2noc_data_out_0);
  mp_impl->dmc2noc_credit_rtn_0(dmc2noc_credit_rtn_0);
  mp_impl->dmc2noc_credit_rdy_0(dmc2noc_credit_rdy_0);
  mp_impl->dmc2noc_pdest_id_out_0(dmc2noc_pdest_id_out_0);
  mp_impl->noc2dmc_valid_in_1(noc2dmc_valid_in_1);
  mp_impl->noc2dmc_data_in_1(noc2dmc_data_in_1);
  mp_impl->noc2dmc_credit_rtn_1(noc2dmc_credit_rtn_1);
  mp_impl->noc2dmc_credit_rdy_1(noc2dmc_credit_rdy_1);
  mp_impl->noc2dmc_pdest_id_in_1(noc2dmc_pdest_id_in_1);
  mp_impl->dmc2noc_valid_out_1(dmc2noc_valid_out_1);
  mp_impl->dmc2noc_data_out_1(dmc2noc_data_out_1);
  mp_impl->dmc2noc_credit_rtn_1(dmc2noc_credit_rtn_1);
  mp_impl->dmc2noc_credit_rdy_1(dmc2noc_credit_rdy_1);
  mp_impl->dmc2noc_pdest_id_out_1(dmc2noc_pdest_id_out_1);
  mp_impl->from_noc_0(from_noc_0);
  mp_impl->from_noc_1(from_noc_1);

}

void bd_251f_MC0_ddrc_0_phy::before_end_of_elaboration()
{
}

#endif // XM_SYSTEMC




#ifdef RIVIERA
bd_251f_MC0_ddrc_0_phy::bd_251f_MC0_ddrc_0_phy(const sc_core::sc_module_name& nm) : bd_251f_MC0_ddrc_0_phy_sc(nm), sys_clk_i("sys_clk_i"), ch0_lpddr5_dq("ch0_lpddr5_dq"), ch0_lpddr5_rdqs_t("ch0_lpddr5_rdqs_t"), ch0_lpddr5_rdqs_c("ch0_lpddr5_rdqs_c"), ch0_lpddr5_ca("ch0_lpddr5_ca"), ch0_lpddr5_wck_t("ch0_lpddr5_wck_t"), ch0_lpddr5_wck_c("ch0_lpddr5_wck_c"), ch0_lpddr5_ck_t("ch0_lpddr5_ck_t"), ch0_lpddr5_ck_c("ch0_lpddr5_ck_c"), ch0_lpddr5_cs("ch0_lpddr5_cs"), ch0_lpddr5_reset_n("ch0_lpddr5_reset_n"), ch0_lpddr5_dmi("ch0_lpddr5_dmi"), noc2dmc_valid_in_0("noc2dmc_valid_in_0"), noc2dmc_data_in_0("noc2dmc_data_in_0"), noc2dmc_credit_rtn_0("noc2dmc_credit_rtn_0"), noc2dmc_credit_rdy_0("noc2dmc_credit_rdy_0"), noc2dmc_pdest_id_in_0("noc2dmc_pdest_id_in_0"), dmc2noc_valid_out_0("dmc2noc_valid_out_0"), dmc2noc_data_out_0("dmc2noc_data_out_0"), dmc2noc_credit_rtn_0("dmc2noc_credit_rtn_0"), dmc2noc_credit_rdy_0("dmc2noc_credit_rdy_0"), dmc2noc_pdest_id_out_0("dmc2noc_pdest_id_out_0"), noc2dmc_valid_in_1("noc2dmc_valid_in_1"), noc2dmc_data_in_1("noc2dmc_data_in_1"), noc2dmc_credit_rtn_1("noc2dmc_credit_rtn_1"), noc2dmc_credit_rdy_1("noc2dmc_credit_rdy_1"), noc2dmc_pdest_id_in_1("noc2dmc_pdest_id_in_1"), dmc2noc_valid_out_1("dmc2noc_valid_out_1"), dmc2noc_data_out_1("dmc2noc_data_out_1"), dmc2noc_credit_rtn_1("dmc2noc_credit_rtn_1"), dmc2noc_credit_rdy_1("dmc2noc_credit_rdy_1"), dmc2noc_pdest_id_out_1("dmc2noc_pdest_id_out_1"), from_noc_0("from_noc_0"), from_noc_1("from_noc_1")
{

  // initialize pins
  mp_impl->sys_clk_i(sys_clk_i);
  mp_impl->ch0_lpddr5_dq(ch0_lpddr5_dq);
  mp_impl->ch0_lpddr5_rdqs_t(ch0_lpddr5_rdqs_t);
  mp_impl->ch0_lpddr5_rdqs_c(ch0_lpddr5_rdqs_c);
  mp_impl->ch0_lpddr5_ca(ch0_lpddr5_ca);
  mp_impl->ch0_lpddr5_wck_t(ch0_lpddr5_wck_t);
  mp_impl->ch0_lpddr5_wck_c(ch0_lpddr5_wck_c);
  mp_impl->ch0_lpddr5_ck_t(ch0_lpddr5_ck_t);
  mp_impl->ch0_lpddr5_ck_c(ch0_lpddr5_ck_c);
  mp_impl->ch0_lpddr5_cs(ch0_lpddr5_cs);
  mp_impl->ch0_lpddr5_reset_n(ch0_lpddr5_reset_n);
  mp_impl->ch0_lpddr5_dmi(ch0_lpddr5_dmi);
  mp_impl->noc2dmc_valid_in_0(noc2dmc_valid_in_0);
  mp_impl->noc2dmc_data_in_0(noc2dmc_data_in_0);
  mp_impl->noc2dmc_credit_rtn_0(noc2dmc_credit_rtn_0);
  mp_impl->noc2dmc_credit_rdy_0(noc2dmc_credit_rdy_0);
  mp_impl->noc2dmc_pdest_id_in_0(noc2dmc_pdest_id_in_0);
  mp_impl->dmc2noc_valid_out_0(dmc2noc_valid_out_0);
  mp_impl->dmc2noc_data_out_0(dmc2noc_data_out_0);
  mp_impl->dmc2noc_credit_rtn_0(dmc2noc_credit_rtn_0);
  mp_impl->dmc2noc_credit_rdy_0(dmc2noc_credit_rdy_0);
  mp_impl->dmc2noc_pdest_id_out_0(dmc2noc_pdest_id_out_0);
  mp_impl->noc2dmc_valid_in_1(noc2dmc_valid_in_1);
  mp_impl->noc2dmc_data_in_1(noc2dmc_data_in_1);
  mp_impl->noc2dmc_credit_rtn_1(noc2dmc_credit_rtn_1);
  mp_impl->noc2dmc_credit_rdy_1(noc2dmc_credit_rdy_1);
  mp_impl->noc2dmc_pdest_id_in_1(noc2dmc_pdest_id_in_1);
  mp_impl->dmc2noc_valid_out_1(dmc2noc_valid_out_1);
  mp_impl->dmc2noc_data_out_1(dmc2noc_data_out_1);
  mp_impl->dmc2noc_credit_rtn_1(dmc2noc_credit_rtn_1);
  mp_impl->dmc2noc_credit_rdy_1(dmc2noc_credit_rdy_1);
  mp_impl->dmc2noc_pdest_id_out_1(dmc2noc_pdest_id_out_1);
  mp_impl->from_noc_0(from_noc_0);
  mp_impl->from_noc_1(from_noc_1);

}

void bd_251f_MC0_ddrc_0_phy::before_end_of_elaboration()
{
}

#endif // RIVIERA




#ifdef VCSSYSTEMC
bd_251f_MC0_ddrc_0_phy::bd_251f_MC0_ddrc_0_phy(const sc_core::sc_module_name& nm) : bd_251f_MC0_ddrc_0_phy_sc(nm),  sys_clk_i("sys_clk_i"), ch0_lpddr5_dq("ch0_lpddr5_dq"), ch0_lpddr5_rdqs_t("ch0_lpddr5_rdqs_t"), ch0_lpddr5_rdqs_c("ch0_lpddr5_rdqs_c"), ch0_lpddr5_ca("ch0_lpddr5_ca"), ch0_lpddr5_wck_t("ch0_lpddr5_wck_t"), ch0_lpddr5_wck_c("ch0_lpddr5_wck_c"), ch0_lpddr5_ck_t("ch0_lpddr5_ck_t"), ch0_lpddr5_ck_c("ch0_lpddr5_ck_c"), ch0_lpddr5_cs("ch0_lpddr5_cs"), ch0_lpddr5_reset_n("ch0_lpddr5_reset_n"), ch0_lpddr5_dmi("ch0_lpddr5_dmi"), noc2dmc_valid_in_0("noc2dmc_valid_in_0"), noc2dmc_data_in_0("noc2dmc_data_in_0"), noc2dmc_credit_rtn_0("noc2dmc_credit_rtn_0"), noc2dmc_credit_rdy_0("noc2dmc_credit_rdy_0"), noc2dmc_pdest_id_in_0("noc2dmc_pdest_id_in_0"), dmc2noc_valid_out_0("dmc2noc_valid_out_0"), dmc2noc_data_out_0("dmc2noc_data_out_0"), dmc2noc_credit_rtn_0("dmc2noc_credit_rtn_0"), dmc2noc_credit_rdy_0("dmc2noc_credit_rdy_0"), dmc2noc_pdest_id_out_0("dmc2noc_pdest_id_out_0"), noc2dmc_valid_in_1("noc2dmc_valid_in_1"), noc2dmc_data_in_1("noc2dmc_data_in_1"), noc2dmc_credit_rtn_1("noc2dmc_credit_rtn_1"), noc2dmc_credit_rdy_1("noc2dmc_credit_rdy_1"), noc2dmc_pdest_id_in_1("noc2dmc_pdest_id_in_1"), dmc2noc_valid_out_1("dmc2noc_valid_out_1"), dmc2noc_data_out_1("dmc2noc_data_out_1"), dmc2noc_credit_rtn_1("dmc2noc_credit_rtn_1"), dmc2noc_credit_rdy_1("dmc2noc_credit_rdy_1"), dmc2noc_pdest_id_out_1("dmc2noc_pdest_id_out_1"), from_noc_0("from_noc_0"), from_noc_1("from_noc_1")
{
  // initialize pins
  mp_impl->sys_clk_i(sys_clk_i);
  mp_impl->ch0_lpddr5_dq(ch0_lpddr5_dq);
  mp_impl->ch0_lpddr5_rdqs_t(ch0_lpddr5_rdqs_t);
  mp_impl->ch0_lpddr5_rdqs_c(ch0_lpddr5_rdqs_c);
  mp_impl->ch0_lpddr5_ca(ch0_lpddr5_ca);
  mp_impl->ch0_lpddr5_wck_t(ch0_lpddr5_wck_t);
  mp_impl->ch0_lpddr5_wck_c(ch0_lpddr5_wck_c);
  mp_impl->ch0_lpddr5_ck_t(ch0_lpddr5_ck_t);
  mp_impl->ch0_lpddr5_ck_c(ch0_lpddr5_ck_c);
  mp_impl->ch0_lpddr5_cs(ch0_lpddr5_cs);
  mp_impl->ch0_lpddr5_reset_n(ch0_lpddr5_reset_n);
  mp_impl->ch0_lpddr5_dmi(ch0_lpddr5_dmi);
  mp_impl->noc2dmc_valid_in_0(noc2dmc_valid_in_0);
  mp_impl->noc2dmc_data_in_0(noc2dmc_data_in_0);
  mp_impl->noc2dmc_credit_rtn_0(noc2dmc_credit_rtn_0);
  mp_impl->noc2dmc_credit_rdy_0(noc2dmc_credit_rdy_0);
  mp_impl->noc2dmc_pdest_id_in_0(noc2dmc_pdest_id_in_0);
  mp_impl->dmc2noc_valid_out_0(dmc2noc_valid_out_0);
  mp_impl->dmc2noc_data_out_0(dmc2noc_data_out_0);
  mp_impl->dmc2noc_credit_rtn_0(dmc2noc_credit_rtn_0);
  mp_impl->dmc2noc_credit_rdy_0(dmc2noc_credit_rdy_0);
  mp_impl->dmc2noc_pdest_id_out_0(dmc2noc_pdest_id_out_0);
  mp_impl->noc2dmc_valid_in_1(noc2dmc_valid_in_1);
  mp_impl->noc2dmc_data_in_1(noc2dmc_data_in_1);
  mp_impl->noc2dmc_credit_rtn_1(noc2dmc_credit_rtn_1);
  mp_impl->noc2dmc_credit_rdy_1(noc2dmc_credit_rdy_1);
  mp_impl->noc2dmc_pdest_id_in_1(noc2dmc_pdest_id_in_1);
  mp_impl->dmc2noc_valid_out_1(dmc2noc_valid_out_1);
  mp_impl->dmc2noc_data_out_1(dmc2noc_data_out_1);
  mp_impl->dmc2noc_credit_rtn_1(dmc2noc_credit_rtn_1);
  mp_impl->dmc2noc_credit_rdy_1(dmc2noc_credit_rdy_1);
  mp_impl->dmc2noc_pdest_id_out_1(dmc2noc_pdest_id_out_1);
  mp_impl->from_noc_0(from_noc_0);
  mp_impl->from_noc_1(from_noc_1);

  // Instantiate Socket Stubs


}

void bd_251f_MC0_ddrc_0_phy::before_end_of_elaboration()
{
}

#endif // VCSSYSTEMC




#ifdef MTI_SYSTEMC
bd_251f_MC0_ddrc_0_phy::bd_251f_MC0_ddrc_0_phy(const sc_core::sc_module_name& nm) : bd_251f_MC0_ddrc_0_phy_sc(nm),  sys_clk_i("sys_clk_i"), ch0_lpddr5_dq("ch0_lpddr5_dq"), ch0_lpddr5_rdqs_t("ch0_lpddr5_rdqs_t"), ch0_lpddr5_rdqs_c("ch0_lpddr5_rdqs_c"), ch0_lpddr5_ca("ch0_lpddr5_ca"), ch0_lpddr5_wck_t("ch0_lpddr5_wck_t"), ch0_lpddr5_wck_c("ch0_lpddr5_wck_c"), ch0_lpddr5_ck_t("ch0_lpddr5_ck_t"), ch0_lpddr5_ck_c("ch0_lpddr5_ck_c"), ch0_lpddr5_cs("ch0_lpddr5_cs"), ch0_lpddr5_reset_n("ch0_lpddr5_reset_n"), ch0_lpddr5_dmi("ch0_lpddr5_dmi"), noc2dmc_valid_in_0("noc2dmc_valid_in_0"), noc2dmc_data_in_0("noc2dmc_data_in_0"), noc2dmc_credit_rtn_0("noc2dmc_credit_rtn_0"), noc2dmc_credit_rdy_0("noc2dmc_credit_rdy_0"), noc2dmc_pdest_id_in_0("noc2dmc_pdest_id_in_0"), dmc2noc_valid_out_0("dmc2noc_valid_out_0"), dmc2noc_data_out_0("dmc2noc_data_out_0"), dmc2noc_credit_rtn_0("dmc2noc_credit_rtn_0"), dmc2noc_credit_rdy_0("dmc2noc_credit_rdy_0"), dmc2noc_pdest_id_out_0("dmc2noc_pdest_id_out_0"), noc2dmc_valid_in_1("noc2dmc_valid_in_1"), noc2dmc_data_in_1("noc2dmc_data_in_1"), noc2dmc_credit_rtn_1("noc2dmc_credit_rtn_1"), noc2dmc_credit_rdy_1("noc2dmc_credit_rdy_1"), noc2dmc_pdest_id_in_1("noc2dmc_pdest_id_in_1"), dmc2noc_valid_out_1("dmc2noc_valid_out_1"), dmc2noc_data_out_1("dmc2noc_data_out_1"), dmc2noc_credit_rtn_1("dmc2noc_credit_rtn_1"), dmc2noc_credit_rdy_1("dmc2noc_credit_rdy_1"), dmc2noc_pdest_id_out_1("dmc2noc_pdest_id_out_1"), from_noc_0("from_noc_0"), from_noc_1("from_noc_1")
{
  // initialize pins
  mp_impl->sys_clk_i(sys_clk_i);
  mp_impl->ch0_lpddr5_dq(ch0_lpddr5_dq);
  mp_impl->ch0_lpddr5_rdqs_t(ch0_lpddr5_rdqs_t);
  mp_impl->ch0_lpddr5_rdqs_c(ch0_lpddr5_rdqs_c);
  mp_impl->ch0_lpddr5_ca(ch0_lpddr5_ca);
  mp_impl->ch0_lpddr5_wck_t(ch0_lpddr5_wck_t);
  mp_impl->ch0_lpddr5_wck_c(ch0_lpddr5_wck_c);
  mp_impl->ch0_lpddr5_ck_t(ch0_lpddr5_ck_t);
  mp_impl->ch0_lpddr5_ck_c(ch0_lpddr5_ck_c);
  mp_impl->ch0_lpddr5_cs(ch0_lpddr5_cs);
  mp_impl->ch0_lpddr5_reset_n(ch0_lpddr5_reset_n);
  mp_impl->ch0_lpddr5_dmi(ch0_lpddr5_dmi);
  mp_impl->noc2dmc_valid_in_0(noc2dmc_valid_in_0);
  mp_impl->noc2dmc_data_in_0(noc2dmc_data_in_0);
  mp_impl->noc2dmc_credit_rtn_0(noc2dmc_credit_rtn_0);
  mp_impl->noc2dmc_credit_rdy_0(noc2dmc_credit_rdy_0);
  mp_impl->noc2dmc_pdest_id_in_0(noc2dmc_pdest_id_in_0);
  mp_impl->dmc2noc_valid_out_0(dmc2noc_valid_out_0);
  mp_impl->dmc2noc_data_out_0(dmc2noc_data_out_0);
  mp_impl->dmc2noc_credit_rtn_0(dmc2noc_credit_rtn_0);
  mp_impl->dmc2noc_credit_rdy_0(dmc2noc_credit_rdy_0);
  mp_impl->dmc2noc_pdest_id_out_0(dmc2noc_pdest_id_out_0);
  mp_impl->noc2dmc_valid_in_1(noc2dmc_valid_in_1);
  mp_impl->noc2dmc_data_in_1(noc2dmc_data_in_1);
  mp_impl->noc2dmc_credit_rtn_1(noc2dmc_credit_rtn_1);
  mp_impl->noc2dmc_credit_rdy_1(noc2dmc_credit_rdy_1);
  mp_impl->noc2dmc_pdest_id_in_1(noc2dmc_pdest_id_in_1);
  mp_impl->dmc2noc_valid_out_1(dmc2noc_valid_out_1);
  mp_impl->dmc2noc_data_out_1(dmc2noc_data_out_1);
  mp_impl->dmc2noc_credit_rtn_1(dmc2noc_credit_rtn_1);
  mp_impl->dmc2noc_credit_rdy_1(dmc2noc_credit_rdy_1);
  mp_impl->dmc2noc_pdest_id_out_1(dmc2noc_pdest_id_out_1);
  mp_impl->from_noc_0(from_noc_0);
  mp_impl->from_noc_1(from_noc_1);

  // Instantiate Socket Stubs


}

void bd_251f_MC0_ddrc_0_phy::before_end_of_elaboration()
{
}

#endif // MTI_SYSTEMC




bd_251f_MC0_ddrc_0_phy::~bd_251f_MC0_ddrc_0_phy()
{
}

#ifdef MTI_SYSTEMC
SC_MODULE_EXPORT(bd_251f_MC0_ddrc_0_phy);
#endif

#ifdef XM_SYSTEMC
XMSC_MODULE_EXPORT(bd_251f_MC0_ddrc_0_phy);
#endif

#ifdef RIVIERA
SC_MODULE_EXPORT(bd_251f_MC0_ddrc_0_phy);
SC_REGISTER_BV(182);
#endif

