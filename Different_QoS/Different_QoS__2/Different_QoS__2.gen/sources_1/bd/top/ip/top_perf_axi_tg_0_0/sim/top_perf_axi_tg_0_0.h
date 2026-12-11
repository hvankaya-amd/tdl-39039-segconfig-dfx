#ifndef IP_TOP_PERF_AXI_TG_0_0_H_
#define IP_TOP_PERF_AXI_TG_0_0_H_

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


#ifndef XTLM
#include "xtlm.h"
#endif
#ifndef SYSTEMC_INCLUDED
#include <systemc>
#endif

#if defined(_MSC_VER)
#define DllExport __declspec(dllexport)
#elif defined(__GNUC__)
#define DllExport __attribute__ ((visibility("default")))
#else
#define DllExport
#endif

#include "top_perf_axi_tg_0_0_sc.h"




#ifdef XILINX_SIMULATOR
class DllExport top_perf_axi_tg_0_0 : public top_perf_axi_tg_0_0_sc
{
public:

  top_perf_axi_tg_0_0(const sc_core::sc_module_name& nm);
  virtual ~top_perf_axi_tg_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< bool > clk;
  sc_core::sc_in< bool > tg_rst_n;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_awaddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_awlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_awburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_awuser;
  sc_core::sc_out< bool > axi_awvalid;
  sc_core::sc_in< bool > axi_awready;
  sc_core::sc_out< sc_dt::sc_bv<512> > axi_wdata;
  sc_core::sc_out< sc_dt::sc_bv<64> > axi_wstrb;
  sc_core::sc_out< bool > axi_wlast;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_wuser;
  sc_core::sc_out< bool > axi_wvalid;
  sc_core::sc_in< bool > axi_wready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_bid;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_bresp;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_buser;
  sc_core::sc_in< bool > axi_bvalid;
  sc_core::sc_out< bool > axi_bready;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_araddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_arlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_arburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_aruser;
  sc_core::sc_out< bool > axi_arvalid;
  sc_core::sc_in< bool > axi_arready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_rid;
  sc_core::sc_in< sc_dt::sc_bv<512> > axi_rdata;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_rresp;
  sc_core::sc_in< bool > axi_rlast;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_ruser;
  sc_core::sc_in< bool > axi_rvalid;
  sc_core::sc_out< bool > axi_rready;
  sc_core::sc_in< bool > axi_tg_start;
  sc_core::sc_out< bool > axi_tg_done;
  sc_core::sc_out< bool > axi_tg_error;
  sc_core::sc_in< bool > pclk;
  sc_core::sc_out< bool > s_ready;
  sc_core::sc_in< bool > s_addr_strobe;
  sc_core::sc_out< sc_dt::sc_bv<32> > s_read_data;
  sc_core::sc_in< bool > s_write_strobe;
  sc_core::sc_in< bool > s_read_strobe;
  sc_core::sc_in< sc_dt::sc_bv<30> > s_address;
  sc_core::sc_in< sc_dt::sc_bv<32> > s_write_data;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_xtlm2pin_t<512,48,1,16,16,16,16,16>* mp_M_AXI_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_arlock_converter;
  sc_signal< bool > m_axi_arlock_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_awlock_converter;
  sc_signal< bool > m_axi_awlock_converter_signal;

};
#endif // XILINX_SIMULATOR




#ifdef XM_SYSTEMC
class DllExport top_perf_axi_tg_0_0 : public top_perf_axi_tg_0_0_sc
{
public:

  top_perf_axi_tg_0_0(const sc_core::sc_module_name& nm);
  virtual ~top_perf_axi_tg_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< bool > clk;
  sc_core::sc_in< bool > tg_rst_n;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_awaddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_awlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_awburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_awuser;
  sc_core::sc_out< bool > axi_awvalid;
  sc_core::sc_in< bool > axi_awready;
  sc_core::sc_out< sc_dt::sc_bv<512> > axi_wdata;
  sc_core::sc_out< sc_dt::sc_bv<64> > axi_wstrb;
  sc_core::sc_out< bool > axi_wlast;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_wuser;
  sc_core::sc_out< bool > axi_wvalid;
  sc_core::sc_in< bool > axi_wready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_bid;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_bresp;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_buser;
  sc_core::sc_in< bool > axi_bvalid;
  sc_core::sc_out< bool > axi_bready;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_araddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_arlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_arburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_aruser;
  sc_core::sc_out< bool > axi_arvalid;
  sc_core::sc_in< bool > axi_arready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_rid;
  sc_core::sc_in< sc_dt::sc_bv<512> > axi_rdata;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_rresp;
  sc_core::sc_in< bool > axi_rlast;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_ruser;
  sc_core::sc_in< bool > axi_rvalid;
  sc_core::sc_out< bool > axi_rready;
  sc_core::sc_in< bool > axi_tg_start;
  sc_core::sc_out< bool > axi_tg_done;
  sc_core::sc_out< bool > axi_tg_error;
  sc_core::sc_in< bool > pclk;
  sc_core::sc_out< bool > s_ready;
  sc_core::sc_in< bool > s_addr_strobe;
  sc_core::sc_out< sc_dt::sc_bv<32> > s_read_data;
  sc_core::sc_in< bool > s_write_strobe;
  sc_core::sc_in< bool > s_read_strobe;
  sc_core::sc_in< sc_dt::sc_bv<30> > s_address;
  sc_core::sc_in< sc_dt::sc_bv<32> > s_write_data;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_xtlm2pin_t<512,48,1,16,16,16,16,16>* mp_M_AXI_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_arlock_converter;
  sc_signal< bool > m_axi_arlock_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_awlock_converter;
  sc_signal< bool > m_axi_awlock_converter_signal;

};
#endif // XM_SYSTEMC




#ifdef RIVIERA
class DllExport top_perf_axi_tg_0_0 : public top_perf_axi_tg_0_0_sc
{
public:

  top_perf_axi_tg_0_0(const sc_core::sc_module_name& nm);
  virtual ~top_perf_axi_tg_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< bool > clk;
  sc_core::sc_in< bool > tg_rst_n;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_awaddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_awlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_awburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_awuser;
  sc_core::sc_out< bool > axi_awvalid;
  sc_core::sc_in< bool > axi_awready;
  sc_core::sc_out< sc_dt::sc_bv<512> > axi_wdata;
  sc_core::sc_out< sc_dt::sc_bv<64> > axi_wstrb;
  sc_core::sc_out< bool > axi_wlast;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_wuser;
  sc_core::sc_out< bool > axi_wvalid;
  sc_core::sc_in< bool > axi_wready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_bid;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_bresp;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_buser;
  sc_core::sc_in< bool > axi_bvalid;
  sc_core::sc_out< bool > axi_bready;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_araddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_arlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_arburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_aruser;
  sc_core::sc_out< bool > axi_arvalid;
  sc_core::sc_in< bool > axi_arready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_rid;
  sc_core::sc_in< sc_dt::sc_bv<512> > axi_rdata;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_rresp;
  sc_core::sc_in< bool > axi_rlast;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_ruser;
  sc_core::sc_in< bool > axi_rvalid;
  sc_core::sc_out< bool > axi_rready;
  sc_core::sc_in< bool > axi_tg_start;
  sc_core::sc_out< bool > axi_tg_done;
  sc_core::sc_out< bool > axi_tg_error;
  sc_core::sc_in< bool > pclk;
  sc_core::sc_out< bool > s_ready;
  sc_core::sc_in< bool > s_addr_strobe;
  sc_core::sc_out< sc_dt::sc_bv<32> > s_read_data;
  sc_core::sc_in< bool > s_write_strobe;
  sc_core::sc_in< bool > s_read_strobe;
  sc_core::sc_in< sc_dt::sc_bv<30> > s_address;
  sc_core::sc_in< sc_dt::sc_bv<32> > s_write_data;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_xtlm2pin_t<512,48,1,16,16,16,16,16>* mp_M_AXI_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_arlock_converter;
  sc_signal< bool > m_axi_arlock_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_awlock_converter;
  sc_signal< bool > m_axi_awlock_converter_signal;

};
#endif // RIVIERA




#ifdef VCSSYSTEMC
#include "utils/xtlm_aximm_initiator_stub.h"

class DllExport top_perf_axi_tg_0_0 : public top_perf_axi_tg_0_0_sc
{
public:

  top_perf_axi_tg_0_0(const sc_core::sc_module_name& nm);
  virtual ~top_perf_axi_tg_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< bool > clk;
  sc_core::sc_in< bool > tg_rst_n;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_awaddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_awlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_awburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_awuser;
  sc_core::sc_out< bool > axi_awvalid;
  sc_core::sc_in< bool > axi_awready;
  sc_core::sc_out< sc_dt::sc_bv<512> > axi_wdata;
  sc_core::sc_out< sc_dt::sc_bv<64> > axi_wstrb;
  sc_core::sc_out< bool > axi_wlast;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_wuser;
  sc_core::sc_out< bool > axi_wvalid;
  sc_core::sc_in< bool > axi_wready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_bid;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_bresp;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_buser;
  sc_core::sc_in< bool > axi_bvalid;
  sc_core::sc_out< bool > axi_bready;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_araddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_arlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_arburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_aruser;
  sc_core::sc_out< bool > axi_arvalid;
  sc_core::sc_in< bool > axi_arready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_rid;
  sc_core::sc_in< sc_dt::sc_bv<512> > axi_rdata;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_rresp;
  sc_core::sc_in< bool > axi_rlast;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_ruser;
  sc_core::sc_in< bool > axi_rvalid;
  sc_core::sc_out< bool > axi_rready;
  sc_core::sc_in< bool > axi_tg_start;
  sc_core::sc_out< bool > axi_tg_done;
  sc_core::sc_out< bool > axi_tg_error;
  sc_core::sc_in< bool > pclk;
  sc_core::sc_out< bool > s_ready;
  sc_core::sc_in< bool > s_addr_strobe;
  sc_core::sc_out< sc_dt::sc_bv<32> > s_read_data;
  sc_core::sc_in< bool > s_write_strobe;
  sc_core::sc_in< bool > s_read_strobe;
  sc_core::sc_in< sc_dt::sc_bv<30> > s_address;
  sc_core::sc_in< sc_dt::sc_bv<32> > s_write_data;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_xtlm2pin_t<512,48,1,16,16,16,16,16>* mp_M_AXI_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_arlock_converter;
  sc_signal< bool > m_axi_arlock_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_awlock_converter;
  sc_signal< bool > m_axi_awlock_converter_signal;

  // Transactor stubs
  xtlm::xtlm_aximm_initiator_stub * M_AXI_transactor_initiator_rd_socket_stub;
  xtlm::xtlm_aximm_initiator_stub * M_AXI_transactor_initiator_wr_socket_stub;

  // Socket stubs

};
#endif // VCSSYSTEMC




#ifdef MTI_SYSTEMC
#include "utils/xtlm_aximm_initiator_stub.h"

class DllExport top_perf_axi_tg_0_0 : public top_perf_axi_tg_0_0_sc
{
public:

  top_perf_axi_tg_0_0(const sc_core::sc_module_name& nm);
  virtual ~top_perf_axi_tg_0_0();

  // module pin-to-pin RTL interface

  sc_core::sc_in< bool > clk;
  sc_core::sc_in< bool > tg_rst_n;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_awaddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_awlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_awburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_awlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_awprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_awqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_awuser;
  sc_core::sc_out< bool > axi_awvalid;
  sc_core::sc_in< bool > axi_awready;
  sc_core::sc_out< sc_dt::sc_bv<512> > axi_wdata;
  sc_core::sc_out< sc_dt::sc_bv<64> > axi_wstrb;
  sc_core::sc_out< bool > axi_wlast;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_wuser;
  sc_core::sc_out< bool > axi_wvalid;
  sc_core::sc_in< bool > axi_wready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_bid;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_bresp;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_buser;
  sc_core::sc_in< bool > axi_bvalid;
  sc_core::sc_out< bool > axi_bready;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arid;
  sc_core::sc_out< sc_dt::sc_bv<48> > axi_araddr;
  sc_core::sc_out< sc_dt::sc_bv<8> > axi_arlen;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arsize;
  sc_core::sc_out< sc_dt::sc_bv<2> > axi_arburst;
  sc_core::sc_out< sc_dt::sc_bv<1> > axi_arlock;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arcache;
  sc_core::sc_out< sc_dt::sc_bv<3> > axi_arprot;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arregion;
  sc_core::sc_out< sc_dt::sc_bv<4> > axi_arqos;
  sc_core::sc_out< sc_dt::sc_bv<16> > axi_aruser;
  sc_core::sc_out< bool > axi_arvalid;
  sc_core::sc_in< bool > axi_arready;
  sc_core::sc_in< sc_dt::sc_bv<1> > axi_rid;
  sc_core::sc_in< sc_dt::sc_bv<512> > axi_rdata;
  sc_core::sc_in< sc_dt::sc_bv<2> > axi_rresp;
  sc_core::sc_in< bool > axi_rlast;
  sc_core::sc_in< sc_dt::sc_bv<16> > axi_ruser;
  sc_core::sc_in< bool > axi_rvalid;
  sc_core::sc_out< bool > axi_rready;
  sc_core::sc_in< bool > axi_tg_start;
  sc_core::sc_out< bool > axi_tg_done;
  sc_core::sc_out< bool > axi_tg_error;
  sc_core::sc_in< bool > pclk;
  sc_core::sc_out< bool > s_ready;
  sc_core::sc_in< bool > s_addr_strobe;
  sc_core::sc_out< sc_dt::sc_bv<32> > s_read_data;
  sc_core::sc_in< bool > s_write_strobe;
  sc_core::sc_in< bool > s_read_strobe;
  sc_core::sc_in< sc_dt::sc_bv<30> > s_address;
  sc_core::sc_in< sc_dt::sc_bv<32> > s_write_data;

  // Dummy Signals for IP Ports


protected:

  virtual void before_end_of_elaboration();

private:

  xtlm::xaximm_xtlm2pin_t<512,48,1,16,16,16,16,16>* mp_M_AXI_transactor;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_arlock_converter;
  sc_signal< bool > m_axi_arlock_converter_signal;
  xsc::common::scalar2vectorN_converter<1>* mp_axi_awlock_converter;
  sc_signal< bool > m_axi_awlock_converter_signal;

  // Transactor stubs
  xtlm::xtlm_aximm_initiator_stub * M_AXI_transactor_initiator_rd_socket_stub;
  xtlm::xtlm_aximm_initiator_stub * M_AXI_transactor_initiator_wr_socket_stub;

  // Socket stubs

};
#endif // MTI_SYSTEMC
#endif // IP_TOP_PERF_AXI_TG_0_0_H_
