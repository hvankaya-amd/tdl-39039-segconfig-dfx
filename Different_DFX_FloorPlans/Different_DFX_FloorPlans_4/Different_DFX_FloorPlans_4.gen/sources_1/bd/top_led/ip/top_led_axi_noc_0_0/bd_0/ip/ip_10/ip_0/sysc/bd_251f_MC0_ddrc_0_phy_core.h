//**********************************************************************
// Copyright (c) 2016-2019 Xilinx Inc.  All Rights Reserved
//
//   TLM wrapper for NoC mc_ddr4.
//
//**********************************************************************
#ifndef bd_251f_MC0_ddrc_0_phy_core_h_
#define bd_251f_MC0_ddrc_0_phy_core_h_

#include "NOC2DdrMcXtlm.h"
#include "properties.h"

class bd_251f_MC0_ddrc_0_phy_core : public NOC2DdrMcXtlm
{
public:
  bd_251f_MC0_ddrc_0_phy_core( sc_core::sc_module_name nm, const xsc::common_cpp::properties& props )
  : NOC2DdrMcXtlm(nm, props)
  {
  }

  virtual ~bd_251f_MC0_ddrc_0_phy_core()
  {
  }

public:  // stub pin-to-pin RTL interface

  sc_core::sc_in< bool >sys_clk_i;
  sc_core::sc_out<sc_bv<32> >ch0_lpddr5_dq;
  sc_core::sc_in<sc_bv<4> >ch0_lpddr5_rdqs_t;
  sc_core::sc_in<sc_bv<4> >ch0_lpddr5_rdqs_c;
  sc_core::sc_out<sc_bv<7> >ch0_lpddr5_ca;
  sc_core::sc_out<sc_bv<4> >ch0_lpddr5_wck_t;
  sc_core::sc_out<sc_bv<4> >ch0_lpddr5_wck_c;
  sc_core::sc_out<sc_bv<1> >ch0_lpddr5_ck_t;
  sc_core::sc_out<sc_bv<1> >ch0_lpddr5_ck_c;
  sc_core::sc_out<sc_bv<2> >ch0_lpddr5_cs;
  sc_core::sc_out< bool >ch0_lpddr5_reset_n;
  sc_core::sc_out<sc_bv<4> >ch0_lpddr5_dmi;
  sc_core::sc_in<sc_bv<5> >noc2dmc_valid_in_0;
  sc_core::sc_in<sc_bv<182> >noc2dmc_data_in_0;
  sc_core::sc_out<sc_bv<5> >noc2dmc_credit_rtn_0;
  sc_core::sc_in< bool >noc2dmc_credit_rdy_0;
  sc_core::sc_in<sc_bv<2> >noc2dmc_pdest_id_in_0;
  sc_core::sc_out<sc_bv<5> >dmc2noc_valid_out_0;
  sc_core::sc_out<sc_bv<182> >dmc2noc_data_out_0;
  sc_core::sc_in<sc_bv<5> >dmc2noc_credit_rtn_0;
  sc_core::sc_out< bool >dmc2noc_credit_rdy_0;
  sc_core::sc_out<sc_bv<2> >dmc2noc_pdest_id_out_0;
  sc_core::sc_in<sc_bv<5> >noc2dmc_valid_in_1;
  sc_core::sc_in<sc_bv<182> >noc2dmc_data_in_1;
  sc_core::sc_out<sc_bv<5> >noc2dmc_credit_rtn_1;
  sc_core::sc_in< bool >noc2dmc_credit_rdy_1;
  sc_core::sc_in<sc_bv<2> >noc2dmc_pdest_id_in_1;
  sc_core::sc_out<sc_bv<5> >dmc2noc_valid_out_1;
  sc_core::sc_out<sc_bv<182> >dmc2noc_data_out_1;
  sc_core::sc_in<sc_bv<5> >dmc2noc_credit_rtn_1;
  sc_core::sc_out< bool >dmc2noc_credit_rdy_1;
  sc_core::sc_out<sc_bv<2> >dmc2noc_pdest_id_out_1;
  sc_core::sc_in< bool >from_noc_0;
  sc_core::sc_in< bool >from_noc_1;
};

#endif
