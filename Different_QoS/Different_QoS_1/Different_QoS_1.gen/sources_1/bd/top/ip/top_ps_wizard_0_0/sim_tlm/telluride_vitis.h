/*
 * Xilinx SystemC/TLM-2.0 Telluride Wrapper.
 *
 * Written by Francisco Iglesias <francisco.iglesias@amd.com>
 *
 * Copyright (c) 2023 Advanced Micro Devices Inc.
 * All rights reserved.
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
 * THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
 * THE SOFTWARE.
 *
 */
#ifndef __XILINX_TELLURIDE_H__
#define __XILINX_TELLURIDE_H__

#include "systemc.h"

#include "tlm_utils/simple_initiator_socket.h"
#include "tlm_utils/simple_target_socket.h"
#include "tlm_utils/tlm_quantumkeeper.h"

#include "remote-port-tlm.h"
#include "remote-port-tlm-memory-master.h"
#include "remote-port-tlm-memory-slave.h"
#include "remote-port-tlm-wires.h"

class xilinx_telluride
: public remoteport_tlm
{
private:
	// Bottom
	remoteport_tlm_memory_master rp_m_afi_fs0;
	remoteport_tlm_memory_master rp_m_afi_fs2;

	remoteport_tlm_memory_master rp_mmu_noc_0;

	remoteport_tlm_memory_master rp_fpd_cmn_noc_0;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_1;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_2;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_3;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_4;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_5;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_6;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_7;
	remoteport_tlm_memory_master rp_fpd_cmn_noc_iso;

	remoteport_tlm_memory_master rp_lpd_axi_noc_0;
	remoteport_tlm_memory_master rp_reserved_0;

	remoteport_tlm_memory_master rp_pmxc_axi_noc_0;  // needed?
	remoteport_tlm_memory_master rp_pmxc_npi;

	remoteport_tlm_memory_slave rp_s_afi_fm0;
	remoteport_tlm_memory_slave rp_s_afi_fm1;
	remoteport_tlm_memory_slave rp_s_afi_fm2;
	remoteport_tlm_memory_slave rp_s_afi_fm3;

	remoteport_tlm_memory_slave rp_noc_fpd_cmn_0;
	remoteport_tlm_memory_slave rp_noc_fpd_cmn_1;
	remoteport_tlm_memory_slave rp_noc_fpd_cmn_2;
	remoteport_tlm_memory_slave rp_noc_fpd_cmn_3;

	remoteport_tlm_memory_slave rp_s_acp_fpd;
	remoteport_tlm_memory_slave rp_s_chi_fpd;

	remoteport_tlm_memory_slave rp_s_afi_fm4;

	remoteport_tlm_memory_slave rp_noc_pmxc_axi_0;

	remoteport_tlm_wires rp_pl2ps_irq;
	remoteport_tlm_wires rp_wires_out;
	remoteport_tlm_wires rp_npi_irq;

public:
	/* FPD */
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *m_afi_fs0;

	/* LPD */
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *m_afi_fs2;

	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *mmu_noc_0;

	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_0;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_1;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_2;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_3;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_4;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_5;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_6;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_7;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *fpd_cmn_noc_iso;

	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *lpd_axi_noc_0;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *s_reserved_0;

	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *pmxc_axi_noc_0;
	tlm_utils::simple_initiator_socket<remoteport_tlm_memory_master> *pmxc_npi;

	/* FPD */
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_chi_fpd;

	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_afi_fm0;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_afi_fm1;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_afi_fm2;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_afi_fm3;

	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *noc_fpd_cmn_0;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *noc_fpd_cmn_1;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *noc_fpd_cmn_2;
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *noc_fpd_cmn_3;

	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_acp_fpd;

	/* LPD */
	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *s_afi_fm4;

	tlm_utils::simple_target_socket<remoteport_tlm_memory_slave> *noc_pmxc_axi_0;

	sc_vector<sc_signal<bool> > pl2ps_irq;
	sc_vector<sc_signal<bool> > npi_irq;
	sc_vector<sc_signal<bool> > pl_reset;

	xilinx_telluride(sc_core::sc_module_name name, const char *sk_descr,
				bool blocking_socket = true);
};

#endif
