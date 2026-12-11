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

#define SC_INCLUDE_DYNAMIC_PROCESSES

#include <inttypes.h>

#include "tlm_utils/simple_initiator_socket.h"
#include "tlm_utils/simple_target_socket.h"

using namespace sc_core;
using namespace std;

#include "telluride_vitis.h"
#include <sys/types.h>

#define TELLURIDE_NUM_PL2PS_IRQ 16
#define TELLURIDE_NUM_CPM_IRQ 4
#define VERSAL_NUM_NPI_IRQ   12

#define TELLURIDE_NUM_PL_RESET 4
#define TELLURIDE_NUM_PS2PL_WIRES TELLURIDE_NUM_PL_RESET

xilinx_telluride::xilinx_telluride(sc_module_name name, const char *sk_descr,
				bool blocking_socket)
	: remoteport_tlm(name, -1, sk_descr),

	  rp_m_afi_fs0("rp_m_afi_fs0"),
	  rp_m_afi_fs2("rp_m_afi_fs2"),

	  rp_mmu_noc_0("rp_mmu_noc_0"),

	  rp_fpd_cmn_noc_0("rp_fpd_cmn_noc_0"),
	  rp_fpd_cmn_noc_1("rp_fpd_cmn_noc_1"),
	  rp_fpd_cmn_noc_2("rp_fpd_cmn_noc_2"),
	  rp_fpd_cmn_noc_3("rp_fpd_cmn_noc_3"),
	  rp_fpd_cmn_noc_4("rp_fpd_cmn_noc_4"),
	  rp_fpd_cmn_noc_5("rp_fpd_cmn_noc_5"),
	  rp_fpd_cmn_noc_6("rp_fpd_cmn_noc_6"),
	  rp_fpd_cmn_noc_7("rp_fpd_cmn_noc_7"),
	  rp_fpd_cmn_noc_iso("rp_fpd_cmn_noc_iso"),

	  rp_lpd_axi_noc_0("rp_lpd_axi_noc_0"),
	  rp_reserved_0("rp_reserved_0"),

	  rp_pmxc_axi_noc_0("rp_pmxc_axi_noc_0"),
	  rp_pmxc_npi("rp_pmxc_npi"),

	  rp_s_afi_fm0("rp_s_afi_fm0"),
	  rp_s_afi_fm1("rp_s_afi_fm1"),
	  rp_s_afi_fm2("rp_s_afi_fm2"),
	  rp_s_afi_fm3("rp_s_afi_fm3"),

	  rp_noc_fpd_cmn_0("rp_noc_fpd_cmn_0"),
	  rp_noc_fpd_cmn_1("rp_noc_fpd_cmn_1"),
	  rp_noc_fpd_cmn_2("rp_noc_fpd_cmn_2"),
	  rp_noc_fpd_cmn_3("rp_noc_fpd_cmn_3"),

	  rp_s_acp_fpd("rp_s_acp_fpd"),
	  rp_s_chi_fpd("rp_s_chi_fpd"),

	  rp_s_afi_fm4("rp_s_afi_fm4"),
	  rp_noc_pmxc_axi_0("rp_noc_pmxc_axi_0"),

	  rp_pl2ps_irq("rp_pl2ps_irq", TELLURIDE_NUM_PL2PS_IRQ, 0),
	  rp_wires_out("rp_wires_out", 0, TELLURIDE_NUM_PS2PL_WIRES),
	  rp_npi_irq("rp_npi_irq", VERSAL_NUM_NPI_IRQ, 0),
	  pl2ps_irq("pl2ps_irq", TELLURIDE_NUM_PL2PS_IRQ),
	  npi_irq("npi_irq", VERSAL_NUM_NPI_IRQ),
	  pl_reset("pl_reset", TELLURIDE_NUM_PL_RESET)
{
	unsigned int i;

	m_afi_fs0 = &rp_m_afi_fs0.sk;
	m_afi_fs2 = &rp_m_afi_fs2.sk;

	mmu_noc_0 = &rp_mmu_noc_0.sk;

	fpd_cmn_noc_0 = &rp_fpd_cmn_noc_0.sk;
	fpd_cmn_noc_1 = &rp_fpd_cmn_noc_1.sk;
	fpd_cmn_noc_2 = &rp_fpd_cmn_noc_2.sk;
	fpd_cmn_noc_3 = &rp_fpd_cmn_noc_3.sk;
	fpd_cmn_noc_4 = &rp_fpd_cmn_noc_4.sk;
	fpd_cmn_noc_5 = &rp_fpd_cmn_noc_5.sk;
	fpd_cmn_noc_6 = &rp_fpd_cmn_noc_6.sk;
	fpd_cmn_noc_7 = &rp_fpd_cmn_noc_7.sk;
	fpd_cmn_noc_iso = &rp_fpd_cmn_noc_iso.sk;

	lpd_axi_noc_0 = &rp_lpd_axi_noc_0.sk;
	s_reserved_0 = &rp_reserved_0.sk;

	pmxc_axi_noc_0 = &rp_pmxc_axi_noc_0.sk;
	pmxc_npi = &rp_pmxc_npi.sk;

	s_afi_fm0 = &rp_s_afi_fm0.sk;
	s_afi_fm1 = &rp_s_afi_fm1.sk;
	s_afi_fm2 = &rp_s_afi_fm2.sk;
	s_afi_fm3 = &rp_s_afi_fm3.sk;

	noc_fpd_cmn_0 = &rp_noc_fpd_cmn_0.sk;
	noc_fpd_cmn_1 = &rp_noc_fpd_cmn_1.sk;
	noc_fpd_cmn_2 = &rp_noc_fpd_cmn_2.sk;
	noc_fpd_cmn_3 = &rp_noc_fpd_cmn_3.sk;

	s_acp_fpd = &rp_s_acp_fpd.sk;
	s_chi_fpd = &rp_s_chi_fpd.sk;

	s_afi_fm4 = &rp_s_afi_fm4.sk;
	noc_pmxc_axi_0 = &rp_noc_pmxc_axi_0.sk;

	for (i = 0; i < pl2ps_irq.size(); i++) {
		rp_pl2ps_irq.wires_in[i](pl2ps_irq[i]);
	}
	for (i = 0; i < pl_reset.size(); i++) {
		rp_wires_out.wires_out[i](pl_reset[i]);
	}
	for (i = 0; i < npi_irq.size(); i++) {
		rp_npi_irq.wires_in[i](npi_irq[i]);
	}

	register_dev(2, &rp_reserved_0);

	register_dev(10, &rp_s_afi_fm0);
	register_dev(12, &rp_s_afi_fm1);
	register_dev(14, &rp_s_afi_fm2);

	register_dev(15, &rp_s_acp_fpd);
	register_dev(16, &rp_s_chi_fpd);

	register_dev(17, &rp_noc_fpd_cmn_0);
	register_dev(18, &rp_noc_fpd_cmn_1);
	register_dev(19, &rp_noc_fpd_cmn_2);
	register_dev(20, &rp_noc_fpd_cmn_3);

	// Reserved Device IDs
	// 21, 22

	register_dev(23, &rp_noc_pmxc_axi_0);
	register_dev(24, &rp_s_afi_fm4);

	register_dev(40, &rp_m_afi_fs0);
	register_dev(42, &rp_m_afi_fs2);

	register_dev(50, &rp_fpd_cmn_noc_0);
	register_dev(51, &rp_fpd_cmn_noc_1);
	register_dev(52, &rp_fpd_cmn_noc_2);
	register_dev(53, &rp_fpd_cmn_noc_3);
	register_dev(54, &rp_fpd_cmn_noc_4);
	register_dev(55, &rp_fpd_cmn_noc_5);

	// Reserved Device IDs
	// 56, 57

	register_dev(58, &rp_lpd_axi_noc_0);
	register_dev(59, &rp_pmxc_axi_noc_0);
	register_dev(60, &rp_pmxc_npi);

	register_dev(80, &rp_pl2ps_irq);
	register_dev(83, &rp_wires_out);

	register_dev(84, &rp_s_afi_fm3);

	register_dev(85, &rp_fpd_cmn_noc_6);
	register_dev(86, &rp_fpd_cmn_noc_7);
	register_dev(87, &rp_fpd_cmn_noc_iso);

	// Reserved Device IDs
	// 88, 89, 90, 91, 92, 93

	register_dev(94, &rp_mmu_noc_0);
	register_dev(98, &rp_npi_irq);
}
