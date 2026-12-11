// Driving parity on PSXL o/p's

  assign IFAFIFS0PLAXIMAXIGP0ARADDRCHK 			= !par_gen_en ? 0 : parity_gen_64(IFAFIFS0PLAXIMAXIGP0ARADDR,1);
  assign IFAFIFS0PLAXIMAXIGP0ARCTLCHK0 			= !par_gen_en ? 0 : parity_gen_16({IFAFIFS0PLAXIMAXIGP0ARSIZE,IFAFIFS0PLAXIMAXIGP0ARBURST,IFAFIFS0PLAXIMAXIGP0ARLOCK,IFAFIFS0PLAXIMAXIGP0ARPROT},1);
  assign IFAFIFS0PLAXIMAXIGP0ARCTLCHK1 			= !par_gen_en ? 0 : 1; // As all the corresponding signals are tied to 0 (REGION, CACHE, QOS)
  assign IFAFIFS0PLAXIMAXIGP0ARIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0ARID,1);
  assign IFAFIFS0PLAXIMAXIGP0ARLENCHK 			= !par_gen_en ? 0 : parity_gen_8(IFAFIFS0PLAXIMAXIGP0ARLEN,1);
  assign IFAFIFS0PLAXIMAXIGP0ARUSERCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0ARUSER,1);
  assign IFAFIFS0PLAXIMAXIGP0ARVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0ARVALID,1);
  assign IFAFIFS0PLAXIMAXIGP0AWADDRCHK 			= !par_gen_en ? 0 : parity_gen_64(IFAFIFS0PLAXIMAXIGP0AWADDR,1);
  assign IFAFIFS0PLAXIMAXIGP0AWCTLCHK0 			= !par_gen_en ? 0 : parity_gen_16({IFAFIFS0PLAXIMAXIGP0AWSIZE,IFAFIFS0PLAXIMAXIGP0AWBURST,IFAFIFS0PLAXIMAXIGP0AWLOCK,IFAFIFS0PLAXIMAXIGP0AWPROT},1);
  assign IFAFIFS0PLAXIMAXIGP0AWCTLCHK1 			= !par_gen_en ? 0 : 1; // As all the corresponding signals are tied to 0 (REGION, CACHE, QOS)
  assign IFAFIFS0PLAXIMAXIGP0AWIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0AWID,1);
  assign IFAFIFS0PLAXIMAXIGP0AWLENCHK	 		= !par_gen_en ? 0 : parity_gen_8(IFAFIFS0PLAXIMAXIGP0AWLEN,1);
  assign IFAFIFS0PLAXIMAXIGP0AWUSERCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0AWUSER,1);
  assign IFAFIFS0PLAXIMAXIGP0AWVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0AWVALID,1);
  assign IFAFIFS0PLAXIMAXIGP0BREADYCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0BREADY,1);
  assign IFAFIFS0PLAXIMAXIGP0RREADYCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0RREADY,1);
  assign IFAFIFS0PLAXIMAXIGP0WDATACHK 			= !par_gen_en ? 0 : parity_gen_128(IFAFIFS0PLAXIMAXIGP0WDATA,1);
  assign IFAFIFS0PLAXIMAXIGP0WIDCHK			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0WID,1);
  assign IFAFIFS0PLAXIMAXIGP0WLASTCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0WLAST,1);
  assign IFAFIFS0PLAXIMAXIGP0WSTRBCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAFIFS0PLAXIMAXIGP0WSTRB,1);
  assign IFAFIFS0PLAXIMAXIGP0WUSERCHK 			= !par_gen_en ? 0 : parity_gen_24(IFAFIFS0PLAXIMAXIGP0WUSER,1);
  assign IFAFIFS0PLAXIMAXIGP0WVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAFIFS0PLAXIMAXIGP0WVALID,1);
  assign IFAXIPLPORT2MAXIGP2ARADDRCHK 			= !par_gen_en ? 0 : parity_gen_64(IFAXIPLPORT2MAXIGP2ARADDR,1);
  assign IFAXIPLPORT2MAXIGP2ARCTLCHK1 			= !par_gen_en ? 0 : parity_gen_16({IFAXIPLPORT2MAXIGP2ARSIZE,IFAXIPLPORT2MAXIGP2ARBURST,IFAXIPLPORT2MAXIGP2ARLOCK,IFAXIPLPORT2MAXIGP2ARPROT},1);
  assign IFAXIPLPORT2MAXIGP2ARCTLCHK2 			= !par_gen_en ? 0 : 1;
  assign IFAXIPLPORT2MAXIGP2ARIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2ARID,1);
  assign IFAXIPLPORT2MAXIGP2ARLENCHK 			= !par_gen_en ? 0 : parity_gen_8(IFAXIPLPORT2MAXIGP2ARLEN,1);
  assign IFAXIPLPORT2MAXIGP2ARUSERCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2ARUSER,1);
  assign IFAXIPLPORT2MAXIGP2ARVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2ARVALID,1);
  assign IFAXIPLPORT2MAXIGP2AWADDRCHK 			= !par_gen_en ? 0 : parity_gen_64(IFAXIPLPORT2MAXIGP2AWADDR,1);
  assign IFAXIPLPORT2MAXIGP2AWCTLCHK1 			= !par_gen_en ? 0 : parity_gen_16({IFAXIPLPORT2MAXIGP2AWSIZE,IFAXIPLPORT2MAXIGP2AWBURST,IFAXIPLPORT2MAXIGP2AWLOCK,IFAXIPLPORT2MAXIGP2AWPROT},1);
  assign IFAXIPLPORT2MAXIGP2AWCTLCHK2	 		= !par_gen_en ? 0 : 1;
  assign IFAXIPLPORT2MAXIGP2AWIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2AWID,1);
  assign IFAXIPLPORT2MAXIGP2AWLENCHK 			= !par_gen_en ? 0 : parity_gen_8(IFAXIPLPORT2MAXIGP2AWLEN,1);
  assign IFAXIPLPORT2MAXIGP2AWUSERCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2AWUSER,1);
  assign IFAXIPLPORT2MAXIGP2AWVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2AWVALID,1);
  assign IFAXIPLPORT2MAXIGP2BREADYCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2BREADY,1);
  assign IFAXIPLPORT2MAXIGP2RREADYCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2RREADY,1);
  assign IFAXIPLPORT2MAXIGP2WDATACHK 			= !par_gen_en ? 0 : parity_gen_128(IFAXIPLPORT2MAXIGP2WDATA,1);
  assign IFAXIPLPORT2MAXIGP2WIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2WID,1);
  assign IFAXIPLPORT2MAXIGP2WLASTCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2WLAST,1);
  assign IFAXIPLPORT2MAXIGP2WSTRBCHK 			= !par_gen_en ? 0 : parity_gen_16(IFAXIPLPORT2MAXIGP2WSTRB,1);
  assign IFAXIPLPORT2MAXIGP2WUSERCHK 			= !par_gen_en ? 0 : parity_gen_24(IFAXIPLPORT2MAXIGP2WUSER,1);
  assign IFAXIPLPORT2MAXIGP2WVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFAXIPLPORT2MAXIGP2WVALID,1);
//  assign IFCMNCML256CXSRXACTIVEACKCHK 		= !par_gen_en ? 0 : parity_gen_1(IFCMNCML256CXSRXACTIVEACK,1);
//  assign IFCMNCML256CXSRXCRDGNTCHK 			= !par_gen_en ? 0 : parity_gen_1(IFCMNCML256CXSRXCRDGNT,1);
//  assign IFCMNCML256CXSTXACTIVEREQCHK 		= !par_gen_en ? 0 : parity_gen_1(IFCMNCML256CXSTXACTIVEREQ,1);
//  assign IFCMNCML256CXSTXCNTRLCHK 			= !par_gen_en ? 0 : parity_gen_1to8(IFCMNCML256CXSTXCNTRL,1);
//  assign IFCMNCML256CXSTXCRDRTNCHK 			= !par_gen_en ? 0 : parity_gen_1(IFCMNCML256CXSTXCRDRTN,1);
//  assign IFCMNCML256CXSTXDATACHK 			= !par_gen_en ? 0 : parity_gen_32(IFCMNCML256CXSTXDATA,1);
//  assign IFCMNCML256CXSTXVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFCMNCML256CXSTXVALID,1);
  assign IFPLAFIFM0ACE5LITERPOISONCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITERPOISON,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0ARREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0ARREADY,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0AWREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0AWREADY,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0BIDCHK		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM0ACE5LITESACE5LGP0BID,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0BRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM0ACE5LITESACE5LGP0BRESP,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0BVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0BVALID,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0RDATACHK 		= !par_gen_en ? 0 : parity_gen_256(IFPLAFIFM0ACE5LITESACE5LGP0RDATA,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0RIDCHK		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM0ACE5LITESACE5LGP0RID,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0RLASTCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0RLAST,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0RRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM0ACE5LITESACE5LGP0RRESP,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0RVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0RVALID,1);
  assign IFPLAFIFM0ACE5LITESACE5LGP0WREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM0ACE5LITESACE5LGP0WREADY,1);
  assign IFPLAFIFM1ACE5LITERPOISONCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITERPOISON,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1ARREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1ARREADY,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1AWREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1AWREADY,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1BIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM1ACE5LITESACE5LGP1BID,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1BRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM1ACE5LITESACE5LGP1BRESP,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1BVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1BVALID,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1RDATACHK 		= !par_gen_en ? 0 : parity_gen_256(IFPLAFIFM1ACE5LITESACE5LGP1RDATA,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1RIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM1ACE5LITESACE5LGP1RID,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1RLASTCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1RLAST,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1RRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM1ACE5LITESACE5LGP1RRESP,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1RVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1RVALID,1);
  assign IFPLAFIFM1ACE5LITESACE5LGP1WREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM1ACE5LITESACE5LGP1WREADY,1);
  assign IFPLAFIFM2ACE5LITERPOISONCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITERPOISON,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2ARREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2ARREADY,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2AWREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2AWREADY,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2BIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM2ACE5LITESACE5LGP2BID,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2BRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM2ACE5LITESACE5LGP2BRESP,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2BVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2BVALID,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2RDATACHK 		= !par_gen_en ? 0 : parity_gen_256(IFPLAFIFM2ACE5LITESACE5LGP2RDATA,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2RIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM2ACE5LITESACE5LGP2RID,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2RLASTCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2RLAST,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2RRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM2ACE5LITESACE5LGP2RRESP,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2RVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2RVALID,1);
  assign IFPLAFIFM2ACE5LITESACE5LGP2WREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM2ACE5LITESACE5LGP2WREADY,1);
  assign IFPLAFIFM3ACE5LITERPOISONCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITERPOISON,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3ARREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3ARREADY,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3AWREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3AWREADY,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3BIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM3ACE5LITESACE5LGP3BID,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3BRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM3ACE5LITESACE5LGP3BRESP,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3BVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3BVALID,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3RDATACHK 		= !par_gen_en ? 0 : parity_gen_256(IFPLAFIFM3ACE5LITESACE5LGP3RDATA,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3RIDCHK 		= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM3ACE5LITESACE5LGP3RID,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3RLASTCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3RLAST,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3RRESPCHK 		= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM3ACE5LITESACE5LGP3RRESP,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3RVALIDCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3RVALID,1);
  assign IFPLAFIFM3ACE5LITESACE5LGP3WREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM3ACE5LITESACE5LGP3WREADY,1);
  assign IFPLAFIFM4AXISAXIGP4ARREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4ARREADY,1);
  assign IFPLAFIFM4AXISAXIGP4AWREADYCHK 		= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4AWREADY,1);
  assign IFPLAFIFM4AXISAXIGP4BIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM4AXISAXIGP4BID,1);
  assign IFPLAFIFM4AXISAXIGP4BRESPCHK 			= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM4AXISAXIGP4BRESP,1);
  assign IFPLAFIFM4AXISAXIGP4BUSERCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4BUSER,1);
  assign IFPLAFIFM4AXISAXIGP4BVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4BVALID,1);
  assign IFPLAFIFM4AXISAXIGP4RDATACHK 			= !par_gen_en ? 0 : parity_gen_256(IFPLAFIFM4AXISAXIGP4RDATA,1);
  assign IFPLAFIFM4AXISAXIGP4RIDCHK 			= !par_gen_en ? 0 : parity_gen_16(IFPLAFIFM4AXISAXIGP4RID,1);
  assign IFPLAFIFM4AXISAXIGP4RLASTCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4RLAST,1);
  assign IFPLAFIFM4AXISAXIGP4RRESPCHK 			= !par_gen_en ? 0 : parity_gen_1to8(IFPLAFIFM4AXISAXIGP4RRESP,1);
  assign IFPLAFIFM4AXISAXIGP4RUSERCHK 			= !par_gen_en ? 0 : parity_gen_24(IFPLAFIFM4AXISAXIGP4RUSER,1);
  assign IFPLAFIFM4AXISAXIGP4RVALIDCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4RVALID,1);
  assign IFPLAFIFM4AXISAXIGP4WREADYCHK 			= !par_gen_en ? 0 : parity_gen_1(IFPLAFIFM4AXISAXIGP4WREADY,1);
//  assign IFPLPSDTIDN0TREADYCHK 			= parity_gen_1(IFPLPSDTIDN0TREADY,1);
//  assign IFPLPSDTIDN1TREADYCHK 			= parity_gen_1(IFPLPSDTIDN1TREADY,1);
//  assign IFPLPSXCHICRSPFLITCHK 			= parity_gen_8(IFPLPSXCHICRSPFLIT,1);
//  assign IFPLPSXCHICRSPFLITPENDCHK 			= parity_gen_1(IFPLPSXCHICRSPFLITPEND,1);
//  assign IFPLPSXCHICRSPFLITVCHK 			= parity_gen_1(IFPLPSXCHICRSPFLITV,1);
//  assign IFPLPSXCHIMLINKACTIVEACKCHK 			= parity_gen_1(IFPLPSXCHIMLINKACTIVEACK,1);
//  assign IFPLPSXCHIRDATFLITCHK 			= parity_gen_8(IFPLPSXCHIRDATFLIT,1);
//  assign IFPLPSXCHIRDATFLITPENDCHK 			= parity_gen_8(IFPLPSXCHIRDATFLITPEND,1);
//  assign IFPLPSXCHIRDATFLITVCHK 			= parity_gen_8(IFPLPSXCHIRDATFLITV,1);
//  assign IFPLPSXCHIREQLCRDVCHK 			= parity_gen_8(IFPLPSXCHIREQLCRDV,1);
//  assign IFPLPSXCHISLINKACTIVEREQCHK 			= parity_gen_8(IFPLPSXCHISLINKACTIVEREQ,1);
//  assign IFPLPSXCHISNPFLITCHK 			= parity_gen_8(IFPLPSXCHISNPFLIT,1);
//  assign IFPLPSXCHISNPFLITPENDCHK 			= parity_gen_8(IFPLPSXCHISNPFLITPEND,1);
//  assign IFPLPSXCHISNPFLITVCHK 			= parity_gen_8(IFPLPSXCHISNPFLITV,1);
//  assign IFPLPSXCHISRSPLCRDVCHK 			= parity_gen_8(IFPLPSXCHISRSPLCRDV,1);
//  assign IFPLPSXCHISSACTIVECHK 			= parity_gen_8(IFPLPSXCHISSACTIVE,1);
//  assign IFPLPSXCHISYSCOACKCHK 			= parity_gen_8(IFPLPSXCHISYSCOACK,1);
//  assign IFPLPSXCHIWDATLCRDVCHK 			= parity_gen_8(IFPLPSXCHIWDATLCRDV,1);
//  assign IFPSPLDTIUP0TDATACHK 			= parity_gen_8(IFPSPLDTIUP0TDATA,1);
//  assign IFPSPLDTIUP0TDESTCHK 			= parity_gen_8(IFPSPLDTIUP0TDEST,1);
//  assign IFPSPLDTIUP0TKEEPCHK 			= parity_gen_8(IFPSPLDTIUP0TKEEP,1);
//  assign IFPSPLDTIUP0TLASTCHK 			= parity_gen_8(IFPSPLDTIUP0TLAST,1);
//  assign IFPSPLDTIUP0TVALIDCHK			= parity_gen_8(IFPSPLDTIUP0TVALID,1);
//  assign IFPSPLDTIUP0TWAKEUPCHK 			= parity_gen_8(IFPSPLDTIUP0TWAKEUP,1);
//  assign IFPSPLDTIUP1TDATACHK 			= parity_gen_8(IFPSPLDTIUP1TDATA,1);
//  assign IFPSPLDTIUP1TDESTCHK 			= parity_gen_8(IFPSPLDTIUP1TDEST,1);
//  assign IFPSPLDTIUP1TKEEPCHK 			= parity_gen_8(IFPSPLDTIUP1TKEEP,1);
//  assign IFPSPLDTIUP1TLASTCHK 			= parity_gen_8(IFPSPLDTIUP1TLAST,1);
//  assign IFPSPLDTIUP1TVALIDCHK 			= parity_gen_8(IFPSPLDTIUP1TVALID,1);
//  assign IFPSPLDTIUP1TWAKEUPCHK 			= parity_gen_8(IFPSPLDTIUP1TWAKEUP,1);
  assign PSPLEVENTIACKCHK 				= !par_gen_en ? 0 : parity_gen_8(PSPLEVENTIACK,1);
//  assign SACE5LGP0RACOUNTCHK 				= parity_gen_8(SACE5LGP0RACOUNT,1);
//  assign SACE5LGP0RCOUNTCHK 				= parity_gen_8(SACE5LGP0RCOUNT,1);
//  assign SACE5LGP0WACOUNTCHK 				= parity_gen_8(SACE5LGP0WACOUNT,1);
//  assign SACE5LGP0WCOUNTCHK 				= parity_gen_8(SACE5LGP0WCOUNT,1);
//  assign SACE5LGP1RACOUNTCHK 				= parity_gen_8(SACE5LGP1RACOUNT,1);
//  assign SACE5LGP1RCOUNTCHK 				= parity_gen_8(SACE5LGP1RCOUNT,1);
//  assign SACE5LGP1WACOUNTCHK 				= parity_gen_8(SACE5LGP1WACOUNT,1);
//  assign SACE5LGP1WCOUNTCHK 				= parity_gen_8(SACE5LGP1WCOUNT,1);
//  assign SACE5LGP2RACOUNTCHK 				= parity_gen_8(SACE5LGP2RACOUNT,1);
//  assign SACE5LGP2RCOUNTCHK 				= parity_gen_8(SACE5LGP2RCOUNT,1);
//  assign SACE5LGP2WACOUNTCHK 				= parity_gen_8(SACE5LGP2WACOUNT,1);
//  assign SACE5LGP2WCOUNTCHK 				= parity_gen_8(SACE5LGP2WCOUNT,1);
//  assign SACE5LGP3RACOUNTCHK 				= parity_gen_8(SACE5LGP3RACOUNT,1);
//  assign SACE5LGP3RCOUNTCHK 				= parity_gen_8(SACE5LGP3RCOUNT,1);
//  assign SACE5LGP3WACOUNTCHK 				= parity_gen_8(SACE5LGP3WACOUNT,1);
//  assign SACE5LGP3WCOUNTCHK 				= parity_gen_8(SACE5LGP3WCOUNT,1);
  assign SAXIACPARREADYCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPARREADY,1);
  assign SAXIACPAWREADYCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPAWREADY,1);
  assign SAXIACPBIDCHK 					= !par_gen_en ? 0 : parity_gen_1to8(SAXIACPBID,1);
  assign SAXIACPBRESPCHK 				= !par_gen_en ? 0 : parity_gen_1to8(SAXIACPBRESP,1);
  assign SAXIACPBVALIDCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPBVALID,1);
  assign SAXIACPRDATACHK 				= !par_gen_en ? 0 : parity_gen_16(SAXIACPRDATA,1);
  assign SAXIACPRIDCHK 					= !par_gen_en ? 0 : parity_gen_1to8(SAXIACPRID,1);
  assign SAXIACPRLASTCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPRLAST,1);
  assign SAXIACPRRESPCHK 				= !par_gen_en ? 0 : parity_gen_1to8(SAXIACPRRESP,1);
  assign SAXIACPRVALIDCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPRVALID,1);
  assign SAXIACPWREADYCHK 				= !par_gen_en ? 0 : parity_gen_1(SAXIACPWREADY,1);
//  assign SAXIGP4RACOUNTCHK 				= !par_gen_en ? 0 : parity_gen_8(SAXIGP4RACOUNT,1);
//  assign SAXIGP4RCOUNTCHK 				= !par_gen_en ? 0 : parity_gen_8(SAXIGP4RCOUNT,1);
//  assign SAXIGP4WACOUNTCHK 				= !par_gen_en ? 0 : parity_gen_8(SAXIGP4WACOUNT,1);
//  assign SAXIGP4WCOUNTCHK 				= !par_gen_en ? 0 : parity_gen_8(SAXIGP4WCOUNT,1);

//  assign IFNOCPMXAXI0RDATAPAR 				= !par_gen_en ? 0 : parity_gen_128(IFNOCPMXAXI0RDATA,0);
  assign IFNOCPSXLCCIAXI0RDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFNOCPSXLCCIAXI0RDATA,0);
  assign IFNOCPSXLCCIAXI1RDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFNOCPSXLCCIAXI0RDATA,0);
  assign IFNOCPSXLCCIAXI2RDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFNOCPSXLCCIAXI0RDATA,0);
  assign IFNOCPSXLCCIAXI3RDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFNOCPSXLCCIAXI0RDATA,0);
//  assign IFNOCPSXLPCIAXI0RDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFNOCPSXLPCIAXI0RDATA,0);
  assign IFPMXNOCAXI0ARADDRPAR 				= !par_gen_en ? 0 : parity_gen_64(IFPMXNOCAXI0ARADDR,0);
  assign IFPMXNOCAXI0AWADDRPAR 				= !par_gen_en ? 0 : parity_gen_64(IFPMXNOCAXI0AWADDR,0);
  assign IFPMXNOCAXI0WDATAPAR 				= !par_gen_en ? 0 : parity_gen_128(IFPMXNOCAXI0WDATA,0);
//  assign IFPSCPMCDXAXIWUSER 				= !par_gen_en ? 0 : parity_gen_256(IFPSCPMCDXAXIWDATA,0);
  assign IFPSXLNOCCCIAXI0ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI0ARADDR,0);
  assign IFPSXLNOCCCIAXI0AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI0AWADDR,0);
  assign IFPSXLNOCCCIAXI0WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI0WDATA,0);
  assign IFPSXLNOCCCIAXI1ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI1ARADDR,0);
  assign IFPSXLNOCCCIAXI1AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI1AWADDR,0);
  assign IFPSXLNOCCCIAXI1WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI1WDATA,0);
  assign IFPSXLNOCCCIAXI2ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI2ARADDR,0);
  assign IFPSXLNOCCCIAXI2AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI2AWADDR,0);
  assign IFPSXLNOCCCIAXI2WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI2WDATA,0);
  assign IFPSXLNOCCCIAXI3ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI3ARADDR,0);
  assign IFPSXLNOCCCIAXI3AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI3AWADDR,0);
  assign IFPSXLNOCCCIAXI3WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI3WDATA,0);
  assign IFPSXLNOCCCIAXI4ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI4ARADDR,0);
  assign IFPSXLNOCCCIAXI4AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI4AWADDR,0);
  assign IFPSXLNOCCCIAXI4WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI4WDATA,0);
  assign IFPSXLNOCCCIAXI5ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI5ARADDR,0);
  assign IFPSXLNOCCCIAXI5AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI5AWADDR,0);
  assign IFPSXLNOCCCIAXI5WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI5WDATA,0);
  assign IFPSXLNOCCCIAXI6ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI6ARADDR,0);
  assign IFPSXLNOCCCIAXI6AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI6AWADDR,0);
  assign IFPSXLNOCCCIAXI6WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI6WDATA,0);
  assign IFPSXLNOCCCIAXI7ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI7ARADDR,0);
  assign IFPSXLNOCCCIAXI7AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCCCIAXI7AWADDR,0);
  assign IFPSXLNOCCCIAXI7WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCCCIAXI7WDATA,0);
  assign IFPSXLNOCISOCAXIARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCISOCAXIARADDR,0);
  assign IFPSXLNOCISOCAXIAWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCISOCAXIAWADDR,0);
  assign IFPSXLNOCISOCAXIWDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCISOCAXIWDATA,0);
//  assign IFPSXLNOCPCIAXI0ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI0ARADDR,0);
//  assign IFPSXLNOCPCIAXI0AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI0AWADDR,0);
//  assign IFPSXLNOCPCIAXI0WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCPCIAXI0WDATA,0);
//  assign IFPSXLNOCPCIAXI1ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI1ARADDR,0);
//  assign IFPSXLNOCPCIAXI1AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI1AWADDR,0);
//  assign IFPSXLNOCPCIAXI1WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCPCIAXI1WDATA,0);
//  assign IFPSXLNOCPCIAXI2ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI2ARADDR,0);
//  assign IFPSXLNOCPCIAXI2AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI2AWADDR,0);
//  assign IFPSXLNOCPCIAXI2WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCPCIAXI2WDATA,0);
//  assign IFPSXLNOCPCIAXI3ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI3ARADDR,0);
//  assign IFPSXLNOCPCIAXI3AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCPCIAXI3AWADDR,0);
//  assign IFPSXLNOCPCIAXI3WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCPCIAXI3WDATA,0);
  assign IFPSXLNOCRPUAXI0ARADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCRPUAXI0ARADDR,0);
  assign IFPSXLNOCRPUAXI0AWADDRPAR 			= !par_gen_en ? 0 : parity_gen_64(IFPSXLNOCRPUAXI0AWADDR,0);
  assign IFPSXLNOCRPUAXI0WDATAPAR 			= !par_gen_en ? 0 : parity_gen_128(IFPSXLNOCRPUAXI0WDATA,0);

   function  logic [63:0] parity_gen_512(input logic [511:0] sig_i=0,input logic odd);
	logic [63:0] out_par;

	for(int i=0;i<64;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_512

   function  logic [31:0] parity_gen_256(input logic [255:0] sig_i=0,input logic odd);
	logic [31:0] out_par;

	for(int i=0;i<32;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_256

   function  logic [15:0] parity_gen_128(input logic [127:0] sig_i=0,input logic odd);
	logic [15:0] out_par;

	for(int i=0;i<16;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_128

   function  logic [7:0] parity_gen_64(input logic [63:0] sig_i=0,input logic odd);
	logic [7:0] out_par;

	for(int i=0;i<8;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_64

   function  logic [3:0] parity_gen_32(input logic [31:0] sig_i=0,input logic odd);
	logic [3:0] out_par;

	for(int i=0;i<4;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_32

   function  logic [2:0] parity_gen_24(input logic [23:0] sig_i=0,input logic odd);
	logic [2:0] out_par;

	for(int i=0;i<24;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_24

   function  logic [1:0] parity_gen_16(input logic [15:0] sig_i=0,input logic odd);
	logic [1:0] out_par;

	for(int i=0;i<2;i++) begin
	    out_par[i]  =  odd ? !(^(sig_i[(i*8) +:8] )) : ^(sig_i[(i*8) +:8] );
	end

	return out_par;
   endfunction:parity_gen_16

   function  logic parity_gen_8(input logic [7:0] sig_i=0,input logic odd);
	logic [0:0] out_par;
	
	out_par  =  odd ? !(^(sig_i)) : ^(sig_i);
	
	return out_par;
   endfunction:parity_gen_8
   
   function  logic parity_gen_1(input logic [0:0] sig_i,input logic odd);
	logic [0:0] out_par;
	
	out_par  =  odd ? !(^(sig_i)) : ^(sig_i);
	
	return out_par;
   endfunction:parity_gen_1
   
   function  logic parity_gen_1to8(input logic [7:0] sig_i= 'h0,input logic odd);
	logic [0:0] out_par;
	
	out_par  =  odd ? !(^(sig_i)) : ^(sig_i);
	
	return out_par;
   endfunction:parity_gen_1to8


