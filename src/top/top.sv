`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11/21/2026 08:17:03 PM
// Design Name: 
// Module Name: top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module top(
  inout logic DDR_cas_n,
  inout logic DDR_cke,
  inout logic DDR_ck_n,
  inout logic DDR_ck_p,
  inout logic DDR_cs_n,
  inout logic DDR_reset_n,
  inout logic DDR_odt,
  inout logic DDR_ras_n,
  inout logic DDR_we_n,
  inout logic [2:0] DDR_ba,
  inout logic [14:0] DDR_addr,
  inout logic [1:0] DDR_dm,
  inout logic [15:0] DDR_dq,
  inout logic [1:0] DDR_dqs_n,
  inout logic [1:0] DDR_dqs_p,
  inout logic [31:0] FIXED_IO_mio,
  inout logic FIXED_IO_ddr_vrn,
  inout logic FIXED_IO_ddr_vrp,
  inout logic FIXED_IO_ps_srstb,
  inout logic FIXED_IO_ps_clk,
  inout logic FIXED_IO_ps_porb,
  // murata bluetooth, wi-fi
  output logic BT_REG_ON,
  input  logic BT_HOST_WAKE,
  input  logic BT_TXD_OUT,
  output logic BT_RXD_IN,
  input  logic BT_RTS_OUT_N,
  output logic BT_CTS_IN_N,
  // 
  output logic WL_REG_ON,
  input  logic WL_HOST_WAKE,
  output logic WL_SDIO_CLK,
  inout logic  WL_SDIO_CMD,
  inout logic [3:0] WL_SDIO_DAT
 );
 
logic SDIO_0_cmd_o, SDIO_0_cmd_i, SDIO_0_cmd_t;
logic [3:0] SDIO_0_data_o;
logic [3:0] SDIO_0_data_i;
logic [3:0] SDIO_0_data_t;

logic [15:0] gpio_o;
logic sdio_clk;
    
block_design_sv block_1(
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
  .SDIO_0_clk(sdio_clk),
  .SDIO_0_clk_fb(sdio_clk), // clock feedback, should be connected back
  .SDIO_0_cmd_o(SDIO_0_cmd_o),
  .SDIO_0_cmd_i(SDIO_0_cmd_i),
  .SDIO_0_cmd_t(SDIO_0_cmd_t),
  .SDIO_0_data_i(SDIO_0_data_i),
  .SDIO_0_data_o(SDIO_0_data_o),
  .SDIO_0_data_t(SDIO_0_data_t),
  .SDIO_0_led(), //open
  .SDIO_0_cdn(1'b0),
  .SDIO_0_wp(1'b0),
  .SDIO_0_buspow(), //open 
  .SDIO_0_busvolt(), //open
  .GPIO_0_tri_i('0),
  .GPIO_0_tri_o(gpio_o),
  .GPIO_0_tri_t()
);    

// wifi 
IOBUF #(
  .DRIVE(12), // Specify the output drive strength
  .IBUF_LOW_PWR("TRUE"),  // Low Power - "TRUE", High Performance = "FALSE"
  .IOSTANDARD("DEFAULT"), // Specify the I/O standard
  .SLEW("SLOW") // Specify the output slew rate
) IOBUF_cmd (
  .O(SDIO_0_cmd_i),     // Buffer output
  .IO(WL_SDIO_CMD),   // Buffer inout port (connect directly to top-level port)
  .I(SDIO_0_cmd_o),     // Buffer input
  .T(SDIO_0_cmd_t)      // 3-state enable input, high=input, low=output
);
// End of IOBUF_inst instantiation

genvar i;
generate
  for (i=0; i<4; i=i+1) begin
    IOBUF #(
      .DRIVE(12), // Specify the output drive strength
      .IBUF_LOW_PWR("TRUE"),  // Low Power - "TRUE", High Performance = "FALSE"
      .IOSTANDARD("DEFAULT"), // Specify the I/O standard
      .SLEW("SLOW") // Specify the output slew rate
    ) IOBUF_data (
      .O(SDIO_0_data_i[i]),     // Buffer output
      .IO(WL_SDIO_DAT[i]),   // Buffer inout port (connect directly to top-level port)
      .I(SDIO_0_data_o[i]),     // Buffer input
      .T(SDIO_0_data_t[i])      // 3-state enable input, high=input, low=output
    );
    end
endgenerate

// bluetooth signals (not used)
assign BT_REG_ON = 1'b0; 
assign BT_RXD_IN = 1'b1;
assign BT_CTS_IN_N = 1'b1;

// wifi
assign WL_REG_ON = gpio_o[2];
assign WL_SDIO_CLK = sdio_clk;
endmodule
