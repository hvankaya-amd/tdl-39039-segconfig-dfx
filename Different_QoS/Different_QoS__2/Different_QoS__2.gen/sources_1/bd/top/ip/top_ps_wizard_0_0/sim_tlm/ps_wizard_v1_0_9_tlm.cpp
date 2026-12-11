 



// (c) Copyright 1995-2017 Xilinx, Inc. All rights reserved.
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
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.


#include "ps_wizard_v1_0_9_tlm.h"
#include "RdWrTCPSocket.h"
#include "rwd_tlmmodel.h"
#include "extensions/pmc_aie_extension.h"
#include<fstream>

xtlm::xtlm_aximm_target_socket* __attribute__((weak)) get_aie_npi_rd_socket();
xtlm::xtlm_aximm_target_socket* __attribute__((weak)) get_aie_npi_wr_socket();

/***************************************************************************************
*   Global method, get registered with tlm2xtlm bridge
*   This function is called when tlm2xtlm bridge convert tlm payload to xtlm payload.
*
*   caller:     tlm2xtlm bridge
*   purpose:    To get master id and other parameters out of genattr_extension
*               and use master id to AxUSER PIN of xtlm payload.
*
*
***************************************************************************************/
void get_extensions_from_tlm(xtlm::aximm_payload* xtlm_pay, const tlm::tlm_generic_payload* gp)
{
    if((xtlm_pay == NULL) || (gp == NULL))
        return;
    if((gp->get_command() == tlm::TLM_WRITE_COMMAND) && (xtlm_pay->get_awuser_size() > 0))
    {
  genattr_extension* ext = NULL;
  gp->get_extension(ext);
        if(ext == NULL)
            return;
  //Portion of master ID(master_id[5:0]) are transfered on AxUSER bits(refere Zynq UltraScale+ TRM page.no:414)
  uint32_t val = ext->get_master_id() && 0x3F;
    unsigned char* ptr = xtlm_pay->get_awuser_ptr();
    unsigned int size  = xtlm_pay->get_awuser_size();
    *ptr = (unsigned char)val;

    }
    else if((gp->get_command() == tlm::TLM_READ_COMMAND) && (xtlm_pay->get_aruser_size() > 0))
    {
        genattr_extension* ext = NULL;
        gp->get_extension(ext);
        if(ext == NULL)
            return;
        //Portion of master ID(master_id[5:0]) are transfered on AxUSER bits(refere Zynq UltraScale+ TRM page.no:414)
        uint32_t val = ext->get_master_id() && 0x3F;
    unsigned char* ptr = xtlm_pay->get_aruser_ptr();
    unsigned int size  = xtlm_pay->get_aruser_size();
    *ptr = (unsigned char)val;
  }
}
void get_extensions_from_tlm_pmc_noc(xtlm::aximm_payload* xtlm_pay, const tlm::tlm_generic_payload* gp)
{
    if((xtlm_pay == NULL) || (gp == NULL))
        return;
    if((gp->get_command() == tlm::TLM_WRITE_COMMAND) && (xtlm_pay->get_awuser_size() > 0))
    {
  genattr_extension* ext = NULL;
  gp->get_extension(ext);
        if(ext == NULL)
            return;
  //Portion of master ID(master_id[5:0]) are transfered on AxUSER bits(refere Zynq UltraScale+ TRM page.no:414)
  uint32_t val = ext->get_master_id() && 0x3F;
    unsigned char* ptr = xtlm_pay->get_awuser_ptr();
    unsigned int size  = xtlm_pay->get_awuser_size();
    *ptr = (unsigned char)val;

    }
    else if((gp->get_command() == tlm::TLM_READ_COMMAND) && (xtlm_pay->get_aruser_size() > 0))
    {
        genattr_extension* ext = NULL;
        gp->get_extension(ext);
        if(ext == NULL)
            return;
        //Portion of master ID(master_id[5:0]) are transfered on AxUSER bits(refere Zynq UltraScale+ TRM page.no:414)
        uint32_t val = ext->get_master_id() && 0x3F;
    unsigned char* ptr = xtlm_pay->get_aruser_ptr();
    unsigned int size  = xtlm_pay->get_aruser_size();
    *ptr = (unsigned char)val;
  }
  if((gp->get_address() >= 0x20000000000) && (gp->get_address() <= 0x200FFFFFFFF)) {
        xsc::extension::pmc_aie_extension *m_pmc_aie_extension = new xsc::extension::pmc_aie_extension;
        xtlm_pay->set_extension(m_pmc_aie_extension);
  }
}

/***************************************************************************************
*   Global method, get registered with xtlm2tlm bridge
*   This function is called when xtlm2tlm bridge convert xtlm payload to tlm payload.
*
*   caller:     xtlm2tlm bridge
*   purpose:    To create and add master id and other parameters to genattr_extension.
*               Master id red from AxID PIN of xtlm payload.
*
*
***************************************************************************************/
void add_extensions_to_tlm(const xtlm::aximm_payload* xtlm_pay, tlm::tlm_generic_payload* gp)
{
    if(gp == NULL)
        return;
  uint8_t val = 0;
    if((gp->get_command() != tlm::TLM_WRITE_COMMAND) && (gp->get_command() != tlm::TLM_READ_COMMAND))
        return;
  //portion of master ID bits(master_id[5:0]) are derived from the AXI ID(AWID/ARID). (refere Zynq UltraScale+ TRM page.no:414,415)
  val = ((uint8_t)(xtlm_pay->get_axi_id())) && 0x3F;
  genattr_extension* ext = new genattr_extension;
  ext->set_master_id(val);
  gp->set_extension(ext);
  gp->set_streaming_width(gp->get_data_length());
  if(gp->get_command() != tlm::TLM_WRITE_COMMAND)
  {
    gp->set_byte_enable_length(0);
    gp->set_byte_enable_ptr(0);
  }
}

/*
template<int INIT_WIDTH, int TARGET_WIDTH>
class tlm_width_conversion :public sc_module {
  public:
    tlm_utils::simple_initiator_socket<tlm_width_conversion<INIT_WIDTH,TARGET_WIDTH>, INIT_WIDTH> initsock;
    tlm_utils::simple_target_socket<tlm_width_conversion<INIT_WIDTH,TARGET_WIDTH>, TARGET_WIDTH> tarsock;
    tlm_width_conversion<INIT_WIDTH, TARGET_WIDTH>(sc_module_name name):sc_module(name){
        tarsock.register_b_transport(this, &tlm_width_conversion<INIT_WIDTH, TARGET_WIDTH>::b_transport);
        tarsock.register_get_direct_mem_ptr(this, &tlm_width_conversion<INIT_WIDTH, TARGET_WIDTH>::get_direct_mem_ptr);
        tarsock.register_transport_dbg(this, &tlm_width_conversion<INIT_WIDTH, TARGET_WIDTH>::transport_dbg);
    }
    private:
    void b_transport(tlm::tlm_generic_payload& trans, sc_core::sc_time& delay){
        initsock->b_transport(trans, delay);
    }
    unsigned int transport_dbg(tlm::tlm_generic_payload& trans){
        return initsock->transport_dbg(trans);
    }
    bool get_direct_mem_ptr(tlm::tlm_generic_payload& trans, tlm::tlm_dmi& dmi_data){
        return initsock->get_direct_mem_ptr(trans, dmi_data);
    }
};
*/

//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//                                                                                                              //
// File:            ps_wizard_v1_0_tlm.cpp                                                                         //
//                                                                                                              //
// Description:     ps_wizard_v1_0_9_tlm class is a sc_module, act as intermediate layer between                     //
//                  xilinx_zynqmp qemu wrapper and Vivado generated systemc simulation ip wrapper.              //
//                  it's basically created for supporting tlm based xilinx_zynqmp from xtlm based vivado        //
//                  generated systemc wrapper. this wrapper is live only when SELECTED_SIM_MODEL is set         //
//                  to tlm. it's also act as bridge between vivado wrapper and xilinx_zynqmp wrapper.           //
//                  it fill the the gap between input/output ports of vivado generated wrapper to               //
//                  xilinx_zynqmp wrapper signals. This wrapper is auto generated by ttcl scripts               //
//                  based on IP configuration in vivado.                                                        //
//                                                                                                              //
//                                                                                                              //
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////
namespace telluride_tlm {
    void export_simulation();
    void setup_for_mcpath() __attribute__ ((constructor));
}
void StartThreadedTCPServer(RdWrTCPSocket* m_rdwrtcpsock);
//TODO update clk with original freq from PARAM
//constructor having three paramters
// 1. module name in sc_module_name objec,
// 2. reference to map object of name and integer value pairs
// 3. reference to map object of name and string value pairs
// All the model parameters (integer and string) which are configuration parameters
// of ZynqUltraScale+ IP propogated from Vivado
ps_wizard_v1_0_9_tlm :: ps_wizard_v1_0_9_tlm (sc_core::sc_module_name name,
  xsc::common_cpp::properties model_param_props) : sc_module(name) //registering module name with parent
    ,pl0_ref_clk("pl0_ref_clk")
    ,pl0_resetn("pl0_resetn")
    ,fpd_axi_noc0_clk("fpd_axi_noc0_clk")
    ,fpd_axi_noc1_clk("fpd_axi_noc1_clk")
    ,fpd_axi_noc2_clk("fpd_axi_noc2_clk")
    ,fpd_axi_noc3_clk("fpd_axi_noc3_clk")
    ,fpd_axi_noc4_clk("fpd_axi_noc4_clk")
    ,fpd_axi_noc5_clk("fpd_axi_noc5_clk")
    ,fpd_axi_noc6_clk("fpd_axi_noc6_clk")
    ,fpd_axi_noc7_clk("fpd_axi_noc7_clk")
    ,lpd_axi_noc0_clk("lpd_axi_noc0_clk")
    ,pmc_axi_noc0_clk("pmc_axi_noc0_clk")
    ,pl0_ref_clk_clk("pl0_ref_clk_clk", sc_time(2.9940119760479043,sc_core::SC_NS))//clock period in NANO oseconds = 1000/freq(in MZ)
    ,fpd_axi_noc_clk_sig("fpd_axi_noc_clk_sig", sc_time(1.3793241628019233,sc_core::SC_NS))
    ,lpd_axi_noc_clk_sig("lpd_axi_noc_clk_sig", sc_time(1.6000159387187751,sc_core::SC_NS))
    ,pmc_axi_noc0_clk_sig("pmc_axi_noc0_clk_sig", sc_time(2.5,sc_core::SC_NS))
    ,fpdaxinoc0_rp_bridge("fpdaxinoc0_rp_bridge")  
    ,fpdaxinoc1_rp_bridge("fpdaxinoc1_rp_bridge")  
    ,fpdaxinoc2_rp_bridge("fpdaxinoc2_rp_bridge")  
    ,fpdaxinoc3_rp_bridge("fpdaxinoc3_rp_bridge")  
    ,fpdaxinoc4_rp_bridge("fpdaxinoc4_rp_bridge")  
    ,fpdaxinoc5_rp_bridge("fpdaxinoc5_rp_bridge")  
    ,fpdaxinoc6_rp_bridge("fpdaxinoc6_rp_bridge")  
    ,fpdaxinoc7_rp_bridge("fpdaxinoc7_rp_bridge")  
    ,lpdaxinoc_rp_bridge("lpdaxinoc_rp_bridge")  
    ,pmcaxinoc0_rp_bridge("pmcaxinoc0_rp_bridge") 
    ,dummy_usr_irq_req("dummy_usr_irq_req")
    ,dummy_usr_irq_ack("dummy_usr_irq_ack")
{
    telluride_tlm::export_simulation();

  // pmc_noc interface related initialization...
  m_rwd_tlmmodel = NULL;
  m_rdwrtcpsock = NULL;
  m_rwd_thread = NULL;
  rwd_tlm2xtlm_brdg = NULL;
  rwd_pmc_interconnect = NULL;
        FPD_AXI_NOC0_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC0_tlm_aximm_write_socket",128);
        FPD_AXI_NOC0_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC0_tlm_aximm_read_socket",128);
        FPD_AXI_NOC1_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC1_tlm_aximm_write_socket",128);
        FPD_AXI_NOC1_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC1_tlm_aximm_read_socket",128);
        FPD_AXI_NOC2_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC2_tlm_aximm_write_socket",128);
        FPD_AXI_NOC2_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC2_tlm_aximm_read_socket",128);
        FPD_AXI_NOC3_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC3_tlm_aximm_write_socket",128);
        FPD_AXI_NOC3_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC3_tlm_aximm_read_socket",128);
        FPD_AXI_NOC4_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC4_tlm_aximm_write_socket",128);
        FPD_AXI_NOC4_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC4_tlm_aximm_read_socket",128);
        FPD_AXI_NOC5_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC5_tlm_aximm_write_socket",128);
        FPD_AXI_NOC5_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC5_tlm_aximm_read_socket",128);
        FPD_AXI_NOC6_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC6_tlm_aximm_write_socket",128);
        FPD_AXI_NOC6_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC6_tlm_aximm_read_socket",128);
        FPD_AXI_NOC7_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC7_tlm_aximm_write_socket",128);
        FPD_AXI_NOC7_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("FPD_AXI_NOC7_tlm_aximm_read_socket",128);
        LPD_AXI_NOC0_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("LPD_AXI_NOC0_tlm_aximm_write_socket",128);
        LPD_AXI_NOC0_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("LPD_AXI_NOC0_tlm_aximm_read_socket",128);
        PMC_AXI_NOC0_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("PMC_AXI_NOC0_tlm_aximm_write_socket",128);
        PMC_AXI_NOC0_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("PMC_AXI_NOC0_tlm_aximm_read_socket",128);

    
  char* tcpip_addr = getenv("COSIM_MACHINE_TCPIP_ADDRESS");
  char* unix_addr = getenv("COSIM_MACHINE_PATH");
  char* skt_name;
  if (unix_addr != NULL){
      skt_name = strdup(unix_addr);
  } else if (tcpip_addr != NULL) {
      skt_name = strdup(tcpip_addr);
  } else {
      tcpip_addr = "NO_IP_ADDRESS";
      skt_name = strdup(tcpip_addr);
  }
  m_xilinx_obj = std::unique_ptr<xilinx_telluride>(new xilinx_telluride("xilinx_obj",skt_name));

  //quantumkeeper value update
  char* qk_value = getenv("TLM_QUANTUM_IN_PS");
  if(qk_value != NULL) {
      double value = atof(qk_value);
      m_xilinx_obj->m_qk.set_global_quantum(sc_core::sc_time(value,SC_PS));
  } else {
      m_xilinx_obj->m_qk.set_global_quantum(sc_core::sc_time(20,SC_NS));
  }
  m_xilinx_obj->m_qk.reset();
    
  //TODO check with Francisco for NOCCCIFPD0 interface from TLM wrapper

    fpdaxinoc0_rp_bridge.clk(fpd_axi_noc0_clk);
    fpdaxinoc0_rp_bridge.wr_socket.bind(*FPD_AXI_NOC0_tlm_aximm_write_socket);
    fpdaxinoc0_rp_bridge.rd_socket.bind(*FPD_AXI_NOC0_tlm_aximm_read_socket);
    fpdaxinoc0_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_0);
    fpdaxinoc1_rp_bridge.clk(fpd_axi_noc1_clk);
    fpdaxinoc1_rp_bridge.wr_socket.bind(*FPD_AXI_NOC1_tlm_aximm_write_socket);
    fpdaxinoc1_rp_bridge.rd_socket.bind(*FPD_AXI_NOC1_tlm_aximm_read_socket);
    fpdaxinoc1_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_1);
    fpdaxinoc2_rp_bridge.clk(fpd_axi_noc2_clk);
    fpdaxinoc2_rp_bridge.wr_socket.bind(*FPD_AXI_NOC2_tlm_aximm_write_socket);
    fpdaxinoc2_rp_bridge.rd_socket.bind(*FPD_AXI_NOC2_tlm_aximm_read_socket);
    fpdaxinoc2_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_2);
    fpdaxinoc3_rp_bridge.clk(fpd_axi_noc3_clk);
    fpdaxinoc3_rp_bridge.wr_socket.bind(*FPD_AXI_NOC3_tlm_aximm_write_socket);
    fpdaxinoc3_rp_bridge.rd_socket.bind(*FPD_AXI_NOC3_tlm_aximm_read_socket);
    fpdaxinoc3_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_3);
    fpdaxinoc4_rp_bridge.clk(fpd_axi_noc4_clk);
    fpdaxinoc4_rp_bridge.wr_socket.bind(*FPD_AXI_NOC4_tlm_aximm_write_socket);
    fpdaxinoc4_rp_bridge.rd_socket.bind(*FPD_AXI_NOC4_tlm_aximm_read_socket);
    fpdaxinoc4_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_4);
    fpdaxinoc5_rp_bridge.clk(fpd_axi_noc5_clk);
    fpdaxinoc5_rp_bridge.wr_socket.bind(*FPD_AXI_NOC5_tlm_aximm_write_socket);
    fpdaxinoc5_rp_bridge.rd_socket.bind(*FPD_AXI_NOC5_tlm_aximm_read_socket);
    fpdaxinoc5_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_5);
    fpdaxinoc6_rp_bridge.clk(fpd_axi_noc6_clk);
    fpdaxinoc6_rp_bridge.wr_socket.bind(*FPD_AXI_NOC6_tlm_aximm_write_socket);
    fpdaxinoc6_rp_bridge.rd_socket.bind(*FPD_AXI_NOC6_tlm_aximm_read_socket);
    fpdaxinoc6_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_6);
    fpdaxinoc7_rp_bridge.clk(fpd_axi_noc7_clk);
    fpdaxinoc7_rp_bridge.wr_socket.bind(*FPD_AXI_NOC7_tlm_aximm_write_socket);
    fpdaxinoc7_rp_bridge.rd_socket.bind(*FPD_AXI_NOC7_tlm_aximm_read_socket);
    fpdaxinoc7_rp_bridge.target_socket.bind(*m_xilinx_obj->fpd_cmn_noc_7);
    lpdaxinoc_rp_bridge.clk(lpd_axi_noc0_clk);
    lpdaxinoc_rp_bridge.wr_socket.bind(*LPD_AXI_NOC0_tlm_aximm_write_socket);
    lpdaxinoc_rp_bridge.rd_socket.bind(*LPD_AXI_NOC0_tlm_aximm_read_socket);
    lpdaxinoc_rp_bridge.target_socket.bind(*m_xilinx_obj->lpd_axi_noc_0);
    //pmcaxinoc0_rp_bridge.clk(pmc_axi_noc0_clk);
    //pmcaxinoc0_rp_bridge.wr_socket.bind(*PMC_AXI_NOC0_tlm_aximm_write_socket);
    //pmcaxinoc0_rp_bridge.rd_socket.bind(*PMC_AXI_NOC0_tlm_aximm_read_socket);
    //pmcaxinoc0_rp_bridge.target_socket.bind(*m_xilinx_obj->pmxc_axi_noc_0);
   
   rwd_tlmmodule_init();


   //TODO PL IRQ METHODS update here
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
  SC_METHOD(pl_lpd_irq_method);
  dont_initialize();


   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
   
  SC_METHOD(pl_fpd_irq_method);
  dont_initialize();

  SC_METHOD(trigger_pl0_ref_clk_pin);
  sensitive << pl0_ref_clk_clk;
  dont_initialize();
   
  SC_METHOD(trigger_fpd_axi_noc_clk);
  sensitive << fpd_axi_noc_clk_sig;
  dont_initialize();
  SC_METHOD(trigger_lpd_axi_noc_clk);
  sensitive << lpd_axi_noc_clk_sig;
  dont_initialize();
  SC_METHOD(trigger_pmc_axi_noc0_clk);
  sensitive << pmc_axi_noc0_clk_sig;
  dont_initialize();


    fpdaxinoc0_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc1_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc2_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc3_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc4_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc5_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc6_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    fpdaxinoc7_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    lpdaxinoc_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  
    pmcaxinoc0_rp_bridge.registerUserExtensionHandlerCallback(&get_extensions_from_tlm);  

  m_xilinx_obj->rst(qemu_rst);

  SC_METHOD(pl0_resetn_trigger);
  sensitive << m_xilinx_obj->pl_reset[0];
 
 stub_sockets(); 

}

void ps_wizard_v1_0_9_tlm :: rwd_tlmmodule_init() {
    // instantiating xtlm_interconnect with 2 slave and one master interface
    xsc::common_cpp::properties imp_prop;
    imp_prop.addLong("C_NUM_SI","2");
    imp_prop.addLong("C_NUM_MI","1");
    imp_prop.addLong("C_ADDR_RANGES","1");

    std::string width = std::to_string(128);
    std::string addr_width = std::to_string(128);
    imp_prop.addLong("C_M00_AXI_DATA_WIDTH",width.c_str());
    imp_prop.addLong("C_M00_AXI_ADDR_WIDTH",addr_width.c_str());
    imp_prop.addLong("C_M00_A00_BASE_ADDRESS","0x0");
    imp_prop.addLong("C_M00_A00_ADDR_RANGE","0xFFFFFFFFFFFFFFFF");

    imp_prop.addLong("C_S00_AXI_DATA_WIDTH",width.c_str());
    imp_prop.addLong("C_S00_AXI_ADDR_WIDTH",addr_width.c_str());
    imp_prop.addLong("C_S01_AXI_DATA_WIDTH",width.c_str());
    imp_prop.addLong("C_S01_AXI_ADDR_WIDTH",addr_width.c_str());

    imp_prop.addLong("C_M00_S00_CONNECTIVITY","1");
    imp_prop.addLong("C_M00_S01_CONNECTIVITY","1");
    rwd_pmc_interconnect = new xtlm_simple_interconnect_model("rwd_pmc_interconnect",imp_prop);
    rwd_pmc_interconnect->initiator_wr_sockets[0]->bind(*PMC_AXI_NOC0_tlm_aximm_write_socket);
    rwd_pmc_interconnect->initiator_rd_sockets[0]->bind(*PMC_AXI_NOC0_tlm_aximm_read_socket);

    //intantiating rwd_tcpserver and rwd_tlmmodel here
    m_rwd_tlmmodel = dynamic_cast<rwd_tlmmodel*>(&rwd_interface::getInstance());
    rwd_tlm2xtlm_brdg = new rptlm2xtlm_converter<32, 128>("rwd_tlm2xtlm_brdg");

    m_rwd_tlmmodel->init_sock(rwd_tlm2xtlm_brdg->target_socket);
    rwd_tlm2xtlm_brdg->rd_socket.bind(*rwd_pmc_interconnect->target_rd_sockets[1]);
    rwd_tlm2xtlm_brdg->wr_socket.bind(*rwd_pmc_interconnect->target_wr_sockets[1]);
    rwd_tlm2xtlm_brdg->clk(pmc_axi_noc0_clk);

    //Qemu to simple_interconnect
    pmcaxinoc0_rp_bridge.clk(pmc_axi_noc0_clk);
    pmcaxinoc0_rp_bridge.wr_socket.bind(*rwd_pmc_interconnect->target_wr_sockets[0]);
    pmcaxinoc0_rp_bridge.rd_socket.bind(*rwd_pmc_interconnect->target_rd_sockets[0]);
    pmcaxinoc0_rp_bridge.target_socket.bind(*m_xilinx_obj->pmxc_axi_noc_0);

}



void ps_wizard_v1_0_9_tlm :: pl_lpd_irq_method() {
}
void ps_wizard_v1_0_9_tlm :: pl_fpd_irq_method() {
    //Dummpy
}
//TODO same for fpd.... check with QEMU team for updated wrpper with lpd and fpd irqs for telluride

  void ps_wizard_v1_0_9_tlm :: trigger_pl0_ref_clk_pin() {
  pl0_ref_clk.write(pl0_ref_clk_clk.read());
  }
   
  void ps_wizard_v1_0_9_tlm :: trigger_fpd_axi_noc_clk() {
    fpd_axi_noc0_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc1_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc2_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc3_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc4_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc5_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc6_clk.write(fpd_axi_noc_clk_sig.read());
    fpd_axi_noc7_clk.write(fpd_axi_noc_clk_sig.read());
  }
  void ps_wizard_v1_0_9_tlm :: trigger_lpd_axi_noc_clk() {
    lpd_axi_noc0_clk.write(lpd_axi_noc_clk_sig.read());
  }
  void ps_wizard_v1_0_9_tlm :: trigger_pmc_axi_noc0_clk() {
    pmc_axi_noc0_clk.write(pmc_axi_noc0_clk_sig.read());
  }
    
//pl0_resetn output reset pin get toggle when emio bank 2's 31th signal gets toggled
//EMIO[2] bank 31th(GPIO[95] signal)acts as reset signal to the PL(refer Zynq UltraScale+ TRM, page no:761)
void ps_wizard_v1_0_9_tlm :: pl0_resetn_trigger() {
    pl0_resetn.write(m_xilinx_obj->pl_reset[0]);
}
  
void ps_wizard_v1_0_9_tlm :: start_of_simulation()
{
  qemu_rst.write(false);
  char* tcpip_addr = getenv("COSIM_MACHINE_TCPIP_ADDRESS");
  char* unix_addr = getenv("COSIM_MACHINE_PATH");
  if(tcpip_addr == NULL && unix_addr == NULL) {
      std::cerr << "\n\n############################################################## \n#\n"
                << " #  You have set SELECTED_SIM_MODLE=TLM for Versal CIPS block.\n" 
                << " #  Since this requires software content, the QEMU based simulation in Vivado will not generate any transactions on master interfaces and will also not respond to any transactions on slave interfaces.\n" 
                << " #  To use SW driven simulation, create use the Vitis flow\n" 
                << "\n#\n##############################################################\n\n";
      //exit(0);
  }
  char* rwd = getenv("ENABLE_RDWR_DEBUG");
  if((rwd != NULL) && (strcasecmp(rwd, "true") == 0)) {
    char* rdwr_port = getenv("RDWR_DEBUG_PORT");
    int rdwr_port_number = 10100;
    std::cout << "ENABLE_RDWR_DEBUG is set"<<std::endl;
    if(rdwr_port == NULL) {
      std::cout << "\nRDWR_DEBUG_PORT is not mentioned. Default port number is 10100" << std::endl;
    }
    else {
      char* skt_name = strdup(rdwr_port);
      rdwr_port_number = atoi(skt_name);
      std::cout << "\nRDWR_DEBUG_PORT is " << dec << rdwr_port_number << std::endl;
    }
    m_rdwrtcpsock = new RdWrTCPSocket(rdwr_port_number);
    m_rwd_thread = new std::thread(StartThreadedTCPServer,m_rdwrtcpsock);
  }
}

void StartThreadedTCPServer(RdWrTCPSocket* m_rdwrtcpsock) {
  m_rdwrtcpsock->StartTCPServer();
}
template <int IN_WIDTH, int OUT_WIDTH>
rptlm2xtlm_converter<IN_WIDTH, OUT_WIDTH>::rptlm2xtlm_converter(sc_module_name name):sc_module(name)
  ,target_socket("target_socket")
  ,wr_socket("init_wr_socket",OUT_WIDTH)
  ,rd_socket("init_rd_socket",OUT_WIDTH)
  ,m_btrans_conv("b_transport_converter")
  ,xtlm_bridge("tlm2xtlmbridge")
{
  target_socket.bind(m_btrans_conv.target_socket);
  m_btrans_conv.initiator_socket.bind(xtlm_bridge.target_socket);
  xtlm_bridge.rd_socket->bind(rd_socket);
  xtlm_bridge.wr_socket->bind(wr_socket);
}
template <int IN_WIDTH, int OUT_WIDTH>
void rptlm2xtlm_converter<IN_WIDTH, OUT_WIDTH>::registerUserExtensionHandlerCallback(
  void (*callback)(xtlm::aximm_payload*,
    const tlm::tlm_generic_payload*)) {
  xtlm_bridge.registerUserExtensionHandlerCallback(callback);
}
template <int IN_WIDTH, int OUT_WIDTH>
void rptlm2xtlm_converter<IN_WIDTH, OUT_WIDTH>::before_end_of_elaboration() {
  m_btrans_conv.clk(clk);
}

void ps_wizard_v1_0_9_tlm :: before_end_of_elaboration() {
    if(get_aie_npi_wr_socket && get_aie_npi_rd_socket) {
        xtlm::xtlm_aximm_target_socket* wr_intf = get_aie_npi_wr_socket();
        xtlm::xtlm_aximm_target_socket* rd_intf = get_aie_npi_rd_socket();
        if(rd_intf && wr_intf) {
            m_rp_bridge_pmc_npi_aie2 = std::unique_ptr<rptlm2xtlm_converter<32,32 >>(new rptlm2xtlm_converter<32,32 >("m_rp_bridge_pmc_npi_aie2"));
            m_rp_bridge_pmc_npi_aie2->clk(pmc_axi_noc0_clk);
            m_rp_bridge_pmc_npi_aie2->wr_socket.bind(*wr_intf);
            m_rp_bridge_pmc_npi_aie2->rd_socket.bind(*rd_intf);
            m_rp_bridge_pmc_npi_aie2->target_socket.bind(*m_xilinx_obj->pmxc_npi);
        } else {
            m_rp_bridge_pmc_npi_aie2 = nullptr;
        }
    } 
    else 
    {
        m_rp_bridge_pmc_npi_aie2 = nullptr;
    }
    m_xilinx_obj->tie_off();
}

void ps_wizard_v1_0_9_tlm :: end_of_elaboration() {
}
/*




*/
namespace telluride_tlm {
    void export_simulation() {
        static bool call = false;
        if(!call) {
            call = true;
            auto cosim_path = std::getenv("COSIM_MACHINE_PATH");
            if(cosim_path)  // return if env is already set
                return;
            const char* unix_sock = "unix:./qemu-rport-_pl@0";
            int ret = std::system("test -e qemu-rport-_pl@0");
            if(ret != 0){
                return;
            }
            setenv("COSIM_MACHINE_PATH",unix_sock,0);
    
            std::string noc_mem_file = "noc_memory_config.txt";
            std::ifstream fin(noc_mem_file.c_str(), std::ios::in);
            if(!fin.good()) {
                return;
            }
            setenv("NOCSIM_MULTI_DRAM_FILE",noc_mem_file.c_str(),0);
        }
    }
    void setup_for_mcpath() {
        auto mcpath_env = std::getenv("QEMU_MACHINE_PATH");
        if(mcpath_env == nullptr)
            return;
        std::string noc_org_file_path(mcpath_env);
        noc_org_file_path.append("/noc_memory_config.txt");
        std::ifstream noc_org_file(noc_org_file_path.c_str());
        if (!noc_org_file.is_open())
            return;
        std::string line;
        std::ofstream new_noc_file("noc_memory_config_reloc.txt");
        if(!new_noc_file.is_open())
            return;
        while (std::getline(noc_org_file, line))
        {
            new_noc_file<< mcpath_env<< "/" <<line<<std::endl ;
        }
        noc_org_file.close();
        new_noc_file.close();
        std::string noc_full_path("noc_memory_config_reloc.txt");
        setenv("NOCSIM_MULTI_DRAM_FILE",noc_full_path.c_str(),1);
    }
}

void ps_wizard_v1_0_9_tlm ::stub_sockets() {
#if 0
    PCIE_OUTBOUND_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("PCIE_OUTBOUND_tlm_aximm_read_socket",256);
    PCIE_OUTBOUND_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("PCIE_OUTBOUND_tlm_aximm_write_socket",256);
    PCIE_INBOUND_tlm_aximm_read_socket = new xtlm::xtlm_aximm_target_socket("PCIE_INBOUND_tlm_aximm_read_socket",256);
    PCIE_INBOUND_tlm_aximm_write_socket = new xtlm::xtlm_aximm_target_socket("PCIE_INBOUND_tlm_aximm_write_socket",256);
    USB_GEM_AXI_tlm_aximm_read_socket = new xtlm::xtlm_aximm_target_socket("USB_GEM_AXI_tlm_aximm_read_socket",128);
    USB_GEM_AXI_tlm_aximm_write_socket = new xtlm::xtlm_aximm_target_socket("USB_GEM_AXI_tlm_aximm_write_socket",128);
    DC_AXI_tlm_aximm_read_socket = new xtlm::xtlm_aximm_target_socket("DC_AXI_tlm_aximm_read_socket",128);
    DC_AXI_tlm_aximm_write_socket = new xtlm::xtlm_aximm_target_socket("DC_AXI_tlm_aximm_write_socket",128);
    CFG_AXI_tlm_aximm_read_socket = new xtlm::xtlm_aximm_initiator_socket("CFG_AXI_tlm_aximm_read_socket",32);
    CFG_AXI_tlm_aximm_write_socket = new xtlm::xtlm_aximm_initiator_socket("CFG_AXI_tlm_aximm_write_socket",32);    

    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("PCIE_INBOUND_tlm_aximm_read_socket_stub", 256));                
    PCIE_INBOUND_tlm_aximm_read_socket->bind(aximm_slave_stub.back()->target_socket);        
    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("PCIE_INBOUND_tlm_aximm_write_socket_stub", 256));                
    PCIE_INBOUND_tlm_aximm_write_socket->bind(aximm_slave_stub.back()->target_socket);        
    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("USB_GEM_AXI_tlm_aximm_read_socket_stub", 128));                
    USB_GEM_AXI_tlm_aximm_read_socket->bind(aximm_slave_stub.back()->target_socket);        
    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("USB_GEM_AXI_tlm_aximm_write_socket_stub", 128));                
    USB_GEM_AXI_tlm_aximm_write_socket->bind(aximm_slave_stub.back()->target_socket);        
    aximm_master_stub.push_back(new xtlm::xtlm_aximm_initiator_stub("PCIE_OUTBOUND_tlm_aximm_read_socket_stub", 256));                
    aximm_master_stub.back()->initiator_socket(*PCIE_OUTBOUND_tlm_aximm_read_socket); 
    aximm_master_stub.push_back(new xtlm::xtlm_aximm_initiator_stub("PCIE_OUTBOUND_tlm_aximm_write_socket_stub", 256));                
    aximm_master_stub.back()->initiator_socket(*PCIE_OUTBOUND_tlm_aximm_write_socket); 
    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("DC_AXI_tlm_aximm_read_socket_stub", 32));                
    DC_AXI_tlm_aximm_read_socket->bind(aximm_slave_stub.back()->target_socket);
    aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("DC_AXI_tlm_aximm_write_socket_stub", 32));                
    DC_AXI_tlm_aximm_write_socket->bind(aximm_slave_stub.back()->target_socket);
    aximm_master_stub.push_back(new xtlm::xtlm_aximm_initiator_stub("CFG_AXI_tlm_aximm_read_socket_socket_stub", 32));                
    aximm_master_stub.back()->initiator_socket(*CFG_AXI_tlm_aximm_read_socket); 
    aximm_master_stub.push_back(new xtlm::xtlm_aximm_initiator_stub("CFG_AXI_tlm_aximm_write_socket_stub", 32));                
    aximm_master_stub.back()->initiator_socket(*CFG_AXI_tlm_aximm_write_socket);
#endif 
}
ps_wizard_v1_0_9_tlm ::  ~ps_wizard_v1_0_9_tlm() {
    while(!aximm_master_stub.empty()) {
        delete aximm_master_stub.back();
        aximm_master_stub.pop_back();
    }
    while(!aximm_slave_stub.empty()) {
        delete aximm_slave_stub.back();
        aximm_slave_stub.pop_back();
    }

        delete         FPD_AXI_NOC0_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC0_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC1_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC1_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC2_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC2_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC3_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC3_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC4_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC4_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC5_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC5_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC6_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC6_tlm_aximm_read_socket;
        delete         FPD_AXI_NOC7_tlm_aximm_write_socket;
        delete         FPD_AXI_NOC7_tlm_aximm_read_socket;
        delete         LPD_AXI_NOC0_tlm_aximm_write_socket;
        delete         LPD_AXI_NOC0_tlm_aximm_read_socket;
        delete         PMC_AXI_NOC0_tlm_aximm_write_socket;
        delete         PMC_AXI_NOC0_tlm_aximm_read_socket;

#if 0
  delete PCIE_OUTBOUND_tlm_aximm_read_socket;
  delete PCIE_OUTBOUND_tlm_aximm_write_socket;
  delete PCIE_INBOUND_tlm_aximm_read_socket;
  delete PCIE_INBOUND_tlm_aximm_write_socket;
  delete USB_GEM_AXI_tlm_aximm_read_socket;
  delete USB_GEM_AXI_tlm_aximm_write_socket;
  delete DC_AXI_tlm_aximm_read_socket;
  delete DC_AXI_tlm_aximm_write_socket;
  delete CFG_AXI_tlm_aximm_read_socket;
  delete CFG_AXI_tlm_aximm_write_socket;
#endif
}
