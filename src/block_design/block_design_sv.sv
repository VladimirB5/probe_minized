// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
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

// MODULE VLNV: amd.com:blockdesign:block_design:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module block_design_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP0" *)
  (* X_INTERFACE_MODE = "slave S_AXI_HP0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_HP0, DATA_WIDTH 64, PROTOCOL AXI3, FREQ_HZ 100000000, ID_WIDTH 6, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 16, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_aximm_v1_0.slave S_AXI_HP0,
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 S_AXI_HP1" *)
  (* X_INTERFACE_MODE = "slave S_AXI_HP1" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXI_HP1, DATA_WIDTH 64, PROTOCOL AXI3, FREQ_HZ 100000000, ID_WIDTH 6, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 16, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_aximm_v1_0.slave S_AXI_HP1,
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M00_AXI" *)
  (* X_INTERFACE_MODE = "master M00_AXI" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M00_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.master M00_AXI,
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M01_AXI" *)
  (* X_INTERFACE_MODE = "master M01_AXI" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.master M01_AXI,
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M02_AXI" *)
  (* X_INTERFACE_MODE = "master M02_AXI" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M02_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.master M02_AXI,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cas_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cke,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ck_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ck_p,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_cs_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_odt,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_ras_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire DDR_we_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [2:0] DDR_ba,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [14:0] DDR_addr,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] DDR_dm,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] DDR_dq,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] DDR_dqs_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] DDR_dqs_p,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [31:0] FIXED_IO_mio,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ddr_vrn,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ddr_vrp,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_srstb,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire FIXED_IO_ps_porb,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [15:0] GPIO_0_tri_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [15:0] GPIO_0_tri_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [15:0] GPIO_0_tri_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire SDIO_0_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire SDIO_0_clk_fb,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire SDIO_0_cmd_o,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire SDIO_0_cmd_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire SDIO_0_cmd_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] SDIO_0_data_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] SDIO_0_data_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] SDIO_0_data_t,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire SDIO_0_led,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire SDIO_0_cdn,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire SDIO_0_wp,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire SDIO_0_buspow,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [2:0] SDIO_0_busvolt,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_AXI_HP0_FIFO_CTRL_rcount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_AXI_HP0_FIFO_CTRL_wcount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [2:0] S_AXI_HP0_FIFO_CTRL_racount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] S_AXI_HP0_FIFO_CTRL_wacount,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_AXI_HP0_FIFO_CTRL_rdissuecapen,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_AXI_HP0_FIFO_CTRL_wrissuecapen,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_AXI_HP1_FIFO_CTRL_rcount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [7:0] S_AXI_HP1_FIFO_CTRL_wcount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [2:0] S_AXI_HP1_FIFO_CTRL_racount,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] S_AXI_HP1_FIFO_CTRL_wacount,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_AXI_HP1_FIFO_CTRL_rdissuecapen,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire S_AXI_HP1_FIFO_CTRL_wrissuecapen,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire CLK0,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] aresetn,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire cam_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire mic_clk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire cam_int,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire mic_int
);

  // interface wire assignments
  assign S_AXI_HP0.BUSER = 0;
  assign S_AXI_HP0.RUSER = 0;
  assign S_AXI_HP1.BUSER = 0;
  assign S_AXI_HP1.RUSER = 0;

  block_design inst (
    .DDR_cas_n(DDR_cas_n),
    .DDR_cke(DDR_cke),
    .DDR_ck_n(DDR_ck_n),
    .DDR_ck_p(DDR_ck_p),
    .DDR_cs_n(DDR_cs_n),
    .DDR_reset_n(DDR_reset_n),
    .DDR_odt(DDR_odt),
    .DDR_ras_n(DDR_ras_n),
    .DDR_we_n(DDR_we_n),
    .DDR_ba(DDR_ba),
    .DDR_addr(DDR_addr),
    .DDR_dm(DDR_dm),
    .DDR_dq(DDR_dq),
    .DDR_dqs_n(DDR_dqs_n),
    .DDR_dqs_p(DDR_dqs_p),
    .FIXED_IO_mio(FIXED_IO_mio),
    .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
    .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
    .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
    .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
    .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
    .GPIO_0_tri_i(GPIO_0_tri_i),
    .GPIO_0_tri_o(GPIO_0_tri_o),
    .GPIO_0_tri_t(GPIO_0_tri_t),
    .SDIO_0_clk(SDIO_0_clk),
    .SDIO_0_clk_fb(SDIO_0_clk_fb),
    .SDIO_0_cmd_o(SDIO_0_cmd_o),
    .SDIO_0_cmd_i(SDIO_0_cmd_i),
    .SDIO_0_cmd_t(SDIO_0_cmd_t),
    .SDIO_0_data_i(SDIO_0_data_i),
    .SDIO_0_data_o(SDIO_0_data_o),
    .SDIO_0_data_t(SDIO_0_data_t),
    .SDIO_0_led(SDIO_0_led),
    .SDIO_0_cdn(SDIO_0_cdn),
    .SDIO_0_wp(SDIO_0_wp),
    .SDIO_0_buspow(SDIO_0_buspow),
    .SDIO_0_busvolt(SDIO_0_busvolt),
    .S_AXI_HP0_arready(S_AXI_HP0.ARREADY),
    .S_AXI_HP0_awready(S_AXI_HP0.AWREADY),
    .S_AXI_HP0_bvalid(S_AXI_HP0.BVALID),
    .S_AXI_HP0_rlast(S_AXI_HP0.RLAST),
    .S_AXI_HP0_rvalid(S_AXI_HP0.RVALID),
    .S_AXI_HP0_wready(S_AXI_HP0.WREADY),
    .S_AXI_HP0_bresp(S_AXI_HP0.BRESP),
    .S_AXI_HP0_rresp(S_AXI_HP0.RRESP),
    .S_AXI_HP0_bid(S_AXI_HP0.BID),
    .S_AXI_HP0_rid(S_AXI_HP0.RID),
    .S_AXI_HP0_rdata(S_AXI_HP0.RDATA),
    .S_AXI_HP0_arvalid(S_AXI_HP0.ARVALID),
    .S_AXI_HP0_awvalid(S_AXI_HP0.AWVALID),
    .S_AXI_HP0_bready(S_AXI_HP0.BREADY),
    .S_AXI_HP0_rready(S_AXI_HP0.RREADY),
    .S_AXI_HP0_wlast(S_AXI_HP0.WLAST),
    .S_AXI_HP0_wvalid(S_AXI_HP0.WVALID),
    .S_AXI_HP0_arburst(S_AXI_HP0.ARBURST),
    .S_AXI_HP0_arlock(S_AXI_HP0.ARLOCK),
    .S_AXI_HP0_arsize(S_AXI_HP0.ARSIZE),
    .S_AXI_HP0_awburst(S_AXI_HP0.AWBURST),
    .S_AXI_HP0_awlock(S_AXI_HP0.AWLOCK),
    .S_AXI_HP0_awsize(S_AXI_HP0.AWSIZE),
    .S_AXI_HP0_arprot(S_AXI_HP0.ARPROT),
    .S_AXI_HP0_awprot(S_AXI_HP0.AWPROT),
    .S_AXI_HP0_araddr(S_AXI_HP0.ARADDR),
    .S_AXI_HP0_awaddr(S_AXI_HP0.AWADDR),
    .S_AXI_HP0_arcache(S_AXI_HP0.ARCACHE),
    .S_AXI_HP0_arlen(S_AXI_HP0.ARLEN),
    .S_AXI_HP0_arqos(S_AXI_HP0.ARQOS),
    .S_AXI_HP0_awcache(S_AXI_HP0.AWCACHE),
    .S_AXI_HP0_awlen(S_AXI_HP0.AWLEN),
    .S_AXI_HP0_awqos(S_AXI_HP0.AWQOS),
    .S_AXI_HP0_arid(S_AXI_HP0.ARID),
    .S_AXI_HP0_awid(S_AXI_HP0.AWID),
    .S_AXI_HP0_wid(S_AXI_HP0.WID),
    .S_AXI_HP0_wdata(S_AXI_HP0.WDATA),
    .S_AXI_HP0_wstrb(S_AXI_HP0.WSTRB),
    .S_AXI_HP1_arready(S_AXI_HP1.ARREADY),
    .S_AXI_HP1_awready(S_AXI_HP1.AWREADY),
    .S_AXI_HP1_bvalid(S_AXI_HP1.BVALID),
    .S_AXI_HP1_rlast(S_AXI_HP1.RLAST),
    .S_AXI_HP1_rvalid(S_AXI_HP1.RVALID),
    .S_AXI_HP1_wready(S_AXI_HP1.WREADY),
    .S_AXI_HP1_bresp(S_AXI_HP1.BRESP),
    .S_AXI_HP1_rresp(S_AXI_HP1.RRESP),
    .S_AXI_HP1_bid(S_AXI_HP1.BID),
    .S_AXI_HP1_rid(S_AXI_HP1.RID),
    .S_AXI_HP1_rdata(S_AXI_HP1.RDATA),
    .S_AXI_HP1_arvalid(S_AXI_HP1.ARVALID),
    .S_AXI_HP1_awvalid(S_AXI_HP1.AWVALID),
    .S_AXI_HP1_bready(S_AXI_HP1.BREADY),
    .S_AXI_HP1_rready(S_AXI_HP1.RREADY),
    .S_AXI_HP1_wlast(S_AXI_HP1.WLAST),
    .S_AXI_HP1_wvalid(S_AXI_HP1.WVALID),
    .S_AXI_HP1_arburst(S_AXI_HP1.ARBURST),
    .S_AXI_HP1_arlock(S_AXI_HP1.ARLOCK),
    .S_AXI_HP1_arsize(S_AXI_HP1.ARSIZE),
    .S_AXI_HP1_awburst(S_AXI_HP1.AWBURST),
    .S_AXI_HP1_awlock(S_AXI_HP1.AWLOCK),
    .S_AXI_HP1_awsize(S_AXI_HP1.AWSIZE),
    .S_AXI_HP1_arprot(S_AXI_HP1.ARPROT),
    .S_AXI_HP1_awprot(S_AXI_HP1.AWPROT),
    .S_AXI_HP1_araddr(S_AXI_HP1.ARADDR),
    .S_AXI_HP1_awaddr(S_AXI_HP1.AWADDR),
    .S_AXI_HP1_arcache(S_AXI_HP1.ARCACHE),
    .S_AXI_HP1_arlen(S_AXI_HP1.ARLEN),
    .S_AXI_HP1_arqos(S_AXI_HP1.ARQOS),
    .S_AXI_HP1_awcache(S_AXI_HP1.AWCACHE),
    .S_AXI_HP1_awlen(S_AXI_HP1.AWLEN),
    .S_AXI_HP1_awqos(S_AXI_HP1.AWQOS),
    .S_AXI_HP1_arid(S_AXI_HP1.ARID),
    .S_AXI_HP1_awid(S_AXI_HP1.AWID),
    .S_AXI_HP1_wid(S_AXI_HP1.WID),
    .S_AXI_HP1_wdata(S_AXI_HP1.WDATA),
    .S_AXI_HP1_wstrb(S_AXI_HP1.WSTRB),
    .S_AXI_HP0_FIFO_CTRL_rcount(S_AXI_HP0_FIFO_CTRL_rcount),
    .S_AXI_HP0_FIFO_CTRL_wcount(S_AXI_HP0_FIFO_CTRL_wcount),
    .S_AXI_HP0_FIFO_CTRL_racount(S_AXI_HP0_FIFO_CTRL_racount),
    .S_AXI_HP0_FIFO_CTRL_wacount(S_AXI_HP0_FIFO_CTRL_wacount),
    .S_AXI_HP0_FIFO_CTRL_rdissuecapen(S_AXI_HP0_FIFO_CTRL_rdissuecapen),
    .S_AXI_HP0_FIFO_CTRL_wrissuecapen(S_AXI_HP0_FIFO_CTRL_wrissuecapen),
    .S_AXI_HP1_FIFO_CTRL_rcount(S_AXI_HP1_FIFO_CTRL_rcount),
    .S_AXI_HP1_FIFO_CTRL_wcount(S_AXI_HP1_FIFO_CTRL_wcount),
    .S_AXI_HP1_FIFO_CTRL_racount(S_AXI_HP1_FIFO_CTRL_racount),
    .S_AXI_HP1_FIFO_CTRL_wacount(S_AXI_HP1_FIFO_CTRL_wacount),
    .S_AXI_HP1_FIFO_CTRL_rdissuecapen(S_AXI_HP1_FIFO_CTRL_rdissuecapen),
    .S_AXI_HP1_FIFO_CTRL_wrissuecapen(S_AXI_HP1_FIFO_CTRL_wrissuecapen),
    .M00_AXI_awaddr(M00_AXI.AWADDR),
    .M00_AXI_awprot(M00_AXI.AWPROT),
    .M00_AXI_awvalid(M00_AXI.AWVALID),
    .M00_AXI_awready(M00_AXI.AWREADY),
    .M00_AXI_wdata(M00_AXI.WDATA),
    .M00_AXI_wstrb(M00_AXI.WSTRB),
    .M00_AXI_wvalid(M00_AXI.WVALID),
    .M00_AXI_wready(M00_AXI.WREADY),
    .M00_AXI_bresp(M00_AXI.BRESP),
    .M00_AXI_bvalid(M00_AXI.BVALID),
    .M00_AXI_bready(M00_AXI.BREADY),
    .M00_AXI_araddr(M00_AXI.ARADDR),
    .M00_AXI_arprot(M00_AXI.ARPROT),
    .M00_AXI_arvalid(M00_AXI.ARVALID),
    .M00_AXI_arready(M00_AXI.ARREADY),
    .M00_AXI_rdata(M00_AXI.RDATA),
    .M00_AXI_rresp(M00_AXI.RRESP),
    .M00_AXI_rvalid(M00_AXI.RVALID),
    .M00_AXI_rready(M00_AXI.RREADY),
    .M01_AXI_awaddr(M01_AXI.AWADDR),
    .M01_AXI_awprot(M01_AXI.AWPROT),
    .M01_AXI_awvalid(M01_AXI.AWVALID),
    .M01_AXI_awready(M01_AXI.AWREADY),
    .M01_AXI_wdata(M01_AXI.WDATA),
    .M01_AXI_wstrb(M01_AXI.WSTRB),
    .M01_AXI_wvalid(M01_AXI.WVALID),
    .M01_AXI_wready(M01_AXI.WREADY),
    .M01_AXI_bresp(M01_AXI.BRESP),
    .M01_AXI_bvalid(M01_AXI.BVALID),
    .M01_AXI_bready(M01_AXI.BREADY),
    .M01_AXI_araddr(M01_AXI.ARADDR),
    .M01_AXI_arprot(M01_AXI.ARPROT),
    .M01_AXI_arvalid(M01_AXI.ARVALID),
    .M01_AXI_arready(M01_AXI.ARREADY),
    .M01_AXI_rdata(M01_AXI.RDATA),
    .M01_AXI_rresp(M01_AXI.RRESP),
    .M01_AXI_rvalid(M01_AXI.RVALID),
    .M01_AXI_rready(M01_AXI.RREADY),
    .M02_AXI_awaddr(M02_AXI.AWADDR),
    .M02_AXI_awprot(M02_AXI.AWPROT),
    .M02_AXI_awvalid(M02_AXI.AWVALID),
    .M02_AXI_awready(M02_AXI.AWREADY),
    .M02_AXI_wdata(M02_AXI.WDATA),
    .M02_AXI_wstrb(M02_AXI.WSTRB),
    .M02_AXI_wvalid(M02_AXI.WVALID),
    .M02_AXI_wready(M02_AXI.WREADY),
    .M02_AXI_bresp(M02_AXI.BRESP),
    .M02_AXI_bvalid(M02_AXI.BVALID),
    .M02_AXI_bready(M02_AXI.BREADY),
    .M02_AXI_araddr(M02_AXI.ARADDR),
    .M02_AXI_arprot(M02_AXI.ARPROT),
    .M02_AXI_arvalid(M02_AXI.ARVALID),
    .M02_AXI_arready(M02_AXI.ARREADY),
    .M02_AXI_rdata(M02_AXI.RDATA),
    .M02_AXI_rresp(M02_AXI.RRESP),
    .M02_AXI_rvalid(M02_AXI.RVALID),
    .M02_AXI_rready(M02_AXI.RREADY),
    .CLK0(CLK0),
    .aresetn(aresetn),
    .cam_clk(cam_clk),
    .mic_clk(mic_clk),
    .cam_int(cam_int),
    .mic_int(mic_int)
  );

endmodule
