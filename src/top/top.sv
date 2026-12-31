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

`include "vivado_interfaces.svh"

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
  inout logic [3:0] WL_SDIO_DAT,
  
  // camera interface (ov7670)
  input logic  pclk, 
  output logic xclk,
  input logic  vsync,
  input logic  href, 
  input logic [7:0] cam_data, 
  output logic cam_reset, 
  output logic pwdn,  
  inout logic  siod,  
  output logic sioc,
  
  // to motor controler
  output logic for_a, 
  output logic rev_a,
  output logic for_b,
  output logic rev_b,
  
  // mic
  output logic audio_clk, 
  input  logic audio_do,

  // leds
  output logic green_led, 
  output logic red_led     
 );
 
logic SDIO_0_cmd_o, SDIO_0_cmd_i, SDIO_0_cmd_t;
logic [3:0] SDIO_0_data_o;
logic [3:0] SDIO_0_data_i;
logic [3:0] SDIO_0_data_t;

logic [15:0] gpio_o;
logic sdio_clk;

vivado_aximm_v1_0 S_AXI_HP0();
vivado_aximm_v1_0 S_AXI_HP1();

vivado_axi4_lite_v1_0 M00_AXI();
vivado_axi4_lite_v1_0 M01_AXI();
vivado_axi4_lite_v1_0 M02_AXI();

// clocks adn resets
logic CLK0;
logic aresetn;
logic cam_clk;
logic mic_clk;
logic cam_int;
logic mic_int;
    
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
  .GPIO_0_tri_t(),
  .S_AXI_HP0(S_AXI_HP0),
  .S_AXI_HP1(S_AXI_HP1),
  .M00_AXI(M00_AXI),
  .M01_AXI(M01_AXI),
  .M02_AXI(M02_AXI),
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
  .CLK0(CLK0),
  .aresetn(aresetn),
  .cam_clk(cam_clk),
  .mic_clk(mic_clk),
  .cam_int(cam_int),
  .mic_int(mic_int)    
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

// axi cam
 axi_cam #(
    .G_DIAG(1'b1) // boolean -- diagnostig logic added
 ) i_axi_cam(
   // clocks and resets
   .clk_100(CLK0),  // IN std_logic;
   .rstn_100(aresetn), // IN std_logic;
  
   .clk_25(cam_clk),   // IN std_logic;
  
  // AXI lite
  .AXI_L_ACLK(CLK0), // IN std_logic;
  // write adress channel
  .AXI_L_AWVALID(M00_AXI.AWVALID),  //IN std_logic;
  .AXI_L_AWREADY(M00_AXI.AWREADY),  //OUT std_logic;
  .AXI_L_AWADDR(M00_AXI.AWADDR),   //IN std_logic_vector(31 downto 0);
  .AXI_L_AWPROT(M00_AXI.AWPROT),   //IN std_logic_vector(2 downto 0);
  // write data channel
  .AXI_L_WVALID(M00_AXI.WVALID),   //IN std_logic;
  .AXI_L_WREADY(M00_AXI.WREADY),   //OUT std_logic;
  .AXI_L_WDATA(M00_AXI.WDATA),    //IN std_logic_vector(31 downto 0);
  .AXI_L_WSTRB(M00_AXI.WSTRB),    //IN std_logic_vector(3 downto 0); -- C_S_AXI_DATA_WIDTH/8)-1 : 0
  // write response channel
  .AXI_L_BVALID(M00_AXI.BVALID),   //OUT std_logic;
  .AXI_L_BREADY(M00_AXI.BREADY),   //IN std_logic;
  .AXI_L_BRESP(M00_AXI.BRESP),    //OUT std_logic_vector(1 downto 0);
  // read address channel
  .AXI_L_ARVALID(M00_AXI.ARVALID),  //IN  std_logic;
  .AXI_L_ARREADY(M00_AXI.ARREADY),  //OUT std_logic;
  .AXI_L_ARADDR(M00_AXI.ARADDR),   //IN std_logic_vector(31 downto 0);
  .AXI_L_ARPROT(M00_AXI.ARPROT),   //IN std_logic_vector(2 downto 0);
  // read data channel
  .AXI_L_RVALID(M00_AXI.RVALID),   // OUT std_logic;
  .AXI_L_RREADY(M00_AXI.RREADY),   // IN std_logic;
  .AXI_L_RDATA(M00_AXI.RDATA),    // OUT std_logic_vector(31 downto 0);
  .AXI_L_RRESP(M00_AXI.RRESP),    // OUT std_logic_vector(1 downto 0);
    
  // AXI HP
  .AXI_HP_ACLK(CLK0), // IN std_logic;
  // write adress channel
  .AXI_HP_AWADDR(S_AXI_HP0.AWADDR),    // OUT std_logic_vector(31 downto 0);
  .AXI_HP_AWVALID(S_AXI_HP0.AWVALID),   // OUT std_logic;
  .AXI_HP_AWREADY(S_AXI_HP0.AWREADY),   // IN  std_logic;
  .AXI_HP_AWID(S_AXI_HP0.AWID),      // OUT std_logic_vector(5 downto 0);
  .AXI_HP_AWLOCK(S_AXI_HP0.AWLOCK),    // OUT std_logic_vector(1 downto 0);
  .AXI_HP_AWCACHE(S_AXI_HP0.AWCACHE),   // OUT std_logic_vector(3 downto 0);
  .AXI_HP_AWPROT(S_AXI_HP0.AWPROT),    // OUT std_logic_vector(2 downto 0);
  .AXI_HP_AWLEN(S_AXI_HP0.AWLEN),     // OUT std_logic_vector(3 downto 0);
  .AXI_HP_AWSIZE(S_AXI_HP0.AWSIZE),    // OUT std_logic_vector(2 downto 0);
  .AXI_HP_AWBURST(S_AXI_HP0.AWBURST),   // OUT std_logic_vector(1 downto 0);
  .AXI_HP_AWQOS(S_AXI_HP0.AWQOS),     // OUT std_logic_vector(3 downto 0);
  // write data channel
  .AXI_HP_WDATA(S_AXI_HP0.WDATA),   // OUT std_logic_vector(63 downto 0);
  .AXI_HP_WVALID(S_AXI_HP0.WVALID), // OUT std_logic;
  .AXI_HP_WREADY(S_AXI_HP0.WREADY), // IN  std_logic;
  .AXI_HP_WID(S_AXI_HP0.WID),       // OUT std_logic_vector(5 downto 0);
  .AXI_HP_WLAST(S_AXI_HP0.WLAST),   // OUT std_logic;
  .AXI_HP_WSTRB(S_AXI_HP0.WSTRB),   // OUT std_logic_vector(7 downto 0);
  .AXI_HP_WCOUNT('0),        // IN  std_logic_vector(7 downto 0);
  .AXI_HP_WACOUNT('0),       // IN  std_logic_vector(5 downto 0);
  .AXI_HP_WRISSUECAP1EN(),  // OUT std_logic;
  // write response channel
  .AXI_HP_BVALID(S_AXI_HP0.BVALID),   // IN  std_logic;
  .AXI_HP_BREADY(S_AXI_HP0.BREADY),   // OUT std_logic;
  .AXI_HP_BID(S_AXI_HP0.BID),      // IN  std_logic_vector(5 downto 0);
  .AXI_HP_BRESP(S_AXI_HP0.BRESP),    // IN  std_logic_vector(1 downto 0);
  // read address channel
  .AXI_HP_ARADDR(S_AXI_HP0.ARADDR),   // OUT std_logic_vector(31 downto 0);
  .AXI_HP_ARVALID(S_AXI_HP0.ARVALID),  // OUT std_logic;
  .AXI_HP_ARREADY(S_AXI_HP0.ARREADY),  // IN  std_logic;
  .AXI_HP_ARID(S_AXI_HP0.ARID),     // OUT std_logic_vector(5 downto 0);
  .AXI_HP_ARLOCK(S_AXI_HP0.ARLOCK),   // OUT std_logic_vector(1 downto 0);
  .AXI_HP_ARCACHE(S_AXI_HP0.ARCACHE),  // OUT std_logic_vector(3 downto 0);
  .AXI_HP_ARPROT(S_AXI_HP0.ARPROT),   // OUT std_logic_vector(2 downto 0);
  .AXI_HP_ARLEN(S_AXI_HP0.ARLEN),    // OUT std_logic_vector(3 downto 0);
  .AXI_HP_ARSIZE(S_AXI_HP0.ARSIZE),   // OUT std_logic_vector(2 downto 0);
  .AXI_HP_ARBURST(S_AXI_HP0.ARBURST),  // OUT std_logic_vector(1 downto 0);
  .AXI_HP_ARQOS(S_AXI_HP0.ARQOS),    // OUT std_logic_vector(3 downto 0);
  // read data channel
  .AXI_HP_RDATA(S_AXI_HP0.RDATA),         // IN  std_logic_vector(63 downto 0);
  .AXI_HP_RVALID(S_AXI_HP0.RVALID),        // IN  std_logic;
  .AXI_HP_RREADY(S_AXI_HP0.RREADY),        // OUT std_logic;
  .AXI_HP_RID(S_AXI_HP0.RID),           // IN  std_logic_vector(5 downto 0);
  .AXI_HP_RLAST(S_AXI_HP0.RLAST),         // IN  std_logic;
  .AXI_HP_RRESP(S_AXI_HP0.RRESP),         // IN  std_logic_vector(1 downto 0);
  .AXI_HP_RCOUNT('0),        // IN  std_logic_vector(7 downto 0);
  .AXI_HP_RACOUNT('0),       // IN  std_logic_vector(2 downto 0);
  .AXI_HP_RDISSUECAP1EN(), // OUT std_logic;
    
  // ov7670 signals
  .pclk(pclk),  // IN   std_logic;
  .xclk(xclk),  // OUT  std_logic;
  .vsync(vsync), // IN   std_logic;
  .href(href),  // IN   std_logic;
  .data(cam_data),  // IN   std_logic_vector(7 downto 0);
  .reset(cam_reset), // OUT  std_logic;
  .pwdn(pwdn),  // OUT  std_logic;
  .siod(siod),  // INOUT std_logic;
  .sioc(sioc),  // OUT  std_logic;
  
  .cam_int(cam_int) // OUT std_logic
  ); 

// motor ctrl
motor_ctrl_top i_motor_ctrl(
  // Global signals
  .ACLK(CLK0),    // IN std_logic;
  .ARESETn(aresetn), // IN std_logic;
  // write adress channel
  .AWVALID(M01_AXI.AWVALID),  //IN std_logic;
  .AWREADY(M01_AXI.AWREADY),  //OUT std_logic;
  .AWADDR(M01_AXI.AWADDR),   //IN std_logic_vector(31 downto 0);
  .AWPROT(M01_AXI.AWPROT),   //IN std_logic_vector(2 downto 0);
  // write data channel
  .WVALID(M01_AXI.WVALID),   //IN std_logic;
  .WREADY(M01_AXI.WREADY),   //OUT std_logic;
  .WDATA(M01_AXI.WDATA),    //IN std_logic_vector(31 downto 0);
  .WSTRB(M01_AXI.WSTRB),    //IN std_logic_vector(3 downto 0); -- C_S_AXI_DATA_WIDTH/8)-1 : 0
  // write response channel
  .BVALID(M01_AXI.BVALID),   //OUT std_logic;
  .BREADY(M01_AXI.BREADY),   //IN std_logic;
  .BRESP(M01_AXI.BRESP),    //OUT std_logic_vector(1 downto 0);
  // read address channel
  .ARVALID(M01_AXI.ARVALID),  //IN  std_logic;
  .ARREADY(M01_AXI.ARREADY),  //OUT std_logic;
  .ARADDR(M01_AXI.ARADDR),   //IN std_logic_vector(31 downto 0);
  .ARPROT(M01_AXI.ARPROT),   //IN std_logic_vector(2 downto 0);
  // read data channel
  .RVALID(M01_AXI.RVALID),   // OUT std_logic;
  .RREADY(M01_AXI.RREADY),   // IN std_logic;
  .RDATA(M01_AXI.RDATA),    // OUT std_logic_vector(31 downto 0);
  .RRESP(M01_AXI.RRESP),    // OUT std_logic_vector(1 downto 0);

  // to motor controler
  .for_a(for_a), // OUT std_logic;
  .rev_a(rev_a), // OUT std_logic;
  .for_b(for_b), // OUT std_logic;
  .rev_b(rev_b), // OUT std_logic;

  // leds
  .green_led(green_led),  // OUT std_logic;
  .red_led(red_led)     // OUT std_logic
  );

  // axi mic
 axi_mic #(
    .G_DIAG(1'b1) // boolean -- diagnostig logic added
 ) i_axi_mic(
  // clocks and resets
  .clk_f(CLK0), // IN std_logic; -- fast clock expecte at 100 Mhz
  .rst_n(aresetn), // IN std_logic;

  .clk_s(mic_clk), // IN std_logic; -- slow clock at 2.5Mhz

  // AXI lite
  .AXI_L_ACLK(CLK0), // IN std_logic;
  // write adress channel
  .AXI_L_AWVALID(M02_AXI.AWVALID),  //IN std_logic;
  .AXI_L_AWREADY(M02_AXI.AWREADY),  //OUT std_logic;
  .AXI_L_AWADDR(M02_AXI.AWADDR),   //IN std_logic_vector(31 downto 0);
  .AXI_L_AWPROT(M02_AXI.AWPROT),   //IN std_logic_vector(2 downto 0);
  // write data channel
  .AXI_L_WVALID(M02_AXI.WVALID),   //IN std_logic;
  .AXI_L_WREADY(M02_AXI.WREADY),   //OUT std_logic;
  .AXI_L_WDATA(M02_AXI.WDATA),    //IN std_logic_vector(31 downto 0);
  .AXI_L_WSTRB(M02_AXI.WSTRB),    //IN std_logic_vector(3 downto 0); -- C_S_AXI_DATA_WIDTH/8)-1 : 0
  // write response channel
  .AXI_L_BVALID(M02_AXI.BVALID),   //OUT std_logic;
  .AXI_L_BREADY(M02_AXI.BREADY),   //IN std_logic;
  .AXI_L_BRESP(M02_AXI.BRESP),    //OUT std_logic_vector(1 downto 0);
  // read address channel
  .AXI_L_ARVALID(M02_AXI.ARVALID),  //IN  std_logic;
  .AXI_L_ARREADY(M02_AXI.ARREADY),  //OUT std_logic;
  .AXI_L_ARADDR(M02_AXI.ARADDR),   //IN std_logic_vector(31 downto 0);
  .AXI_L_ARPROT(M02_AXI.ARPROT),   //IN std_logic_vector(2 downto 0);
  // read data channel
  .AXI_L_RVALID(M02_AXI.RVALID),   // OUT std_logic;
  .AXI_L_RREADY(M02_AXI.RREADY),   // IN std_logic;
  .AXI_L_RDATA(M02_AXI.RDATA),    // OUT std_logic_vector(31 downto 0);
  .AXI_L_RRESP(M02_AXI.RRESP),    // OUT std_logic_vector(1 downto 0);

  // AXI HP
  .AXI_HP_ACLK(CLK0), // IN std_logic;
  // write adress channel
  .AXI_HP_AWADDR(S_AXI_HP1.AWADDR),    // OUT std_logic_vector(31 downto 0);
  .AXI_HP_AWVALID(S_AXI_HP1.AWVALID),   // OUT std_logic;
  .AXI_HP_AWREADY(S_AXI_HP1.AWREADY),   // IN  std_logic;
  .AXI_HP_AWID(S_AXI_HP1.AWID),      // OUT std_logic_vector(5 downto 0);
  .AXI_HP_AWLOCK(S_AXI_HP1.AWLOCK),    // OUT std_logic_vector(1 downto 0);
  .AXI_HP_AWCACHE(S_AXI_HP1.AWCACHE),   // OUT std_logic_vector(3 downto 0);
  .AXI_HP_AWPROT(S_AXI_HP1.AWPROT),    // OUT std_logic_vector(2 downto 0);
  .AXI_HP_AWLEN(S_AXI_HP1.AWLEN),     // OUT std_logic_vector(3 downto 0);
  .AXI_HP_AWSIZE(S_AXI_HP1.AWSIZE),    // OUT std_logic_vector(2 downto 0);
  .AXI_HP_AWBURST(S_AXI_HP1.AWBURST),   // OUT std_logic_vector(1 downto 0);
  .AXI_HP_AWQOS(S_AXI_HP1.AWQOS),     // OUT std_logic_vector(3 downto 0);
  // write data channel
  .AXI_HP_WDATA(S_AXI_HP1.WDATA),   // OUT std_logic_vector(63 downto 0);
  .AXI_HP_WVALID(S_AXI_HP1.WVALID), // OUT std_logic;
  .AXI_HP_WREADY(S_AXI_HP1.WREADY), // IN  std_logic;
  .AXI_HP_WID(S_AXI_HP1.WID),       // OUT std_logic_vector(5 downto 0);
  .AXI_HP_WLAST(S_AXI_HP1.WLAST),   // OUT std_logic;
  .AXI_HP_WSTRB(S_AXI_HP1.WSTRB),   // OUT std_logic_vector(7 downto 0);
  .AXI_HP_WCOUNT('0),        // IN  std_logic_vector(7 downto 0);
  .AXI_HP_WACOUNT('0),       // IN  std_logic_vector(5 downto 0);
  .AXI_HP_WRISSUECAP1EN(),  // OUT std_logic;
  // write response channel
  .AXI_HP_BVALID(S_AXI_HP1.BVALID),   // IN  std_logic;
  .AXI_HP_BREADY(S_AXI_HP1.BREADY),   // OUT std_logic;
  .AXI_HP_BID(S_AXI_HP1.BID),      // IN  std_logic_vector(5 downto 0);
  .AXI_HP_BRESP(S_AXI_HP1.BRESP),    // IN  std_logic_vector(1 downto 0);
  // read address channel
  .AXI_HP_ARADDR(S_AXI_HP1.ARADDR),   // OUT std_logic_vector(31 downto 0);
  .AXI_HP_ARVALID(S_AXI_HP1.ARVALID),  // OUT std_logic;
  .AXI_HP_ARREADY(S_AXI_HP1.ARREADY),  // IN  std_logic;
  .AXI_HP_ARID(S_AXI_HP1.ARID),     // OUT std_logic_vector(5 downto 0);
  .AXI_HP_ARLOCK(S_AXI_HP1.ARLOCK),   // OUT std_logic_vector(1 downto 0);
  .AXI_HP_ARCACHE(S_AXI_HP1.ARCACHE),  // OUT std_logic_vector(3 downto 0);
  .AXI_HP_ARPROT(S_AXI_HP1.ARPROT),   // OUT std_logic_vector(2 downto 0);
  .AXI_HP_ARLEN(S_AXI_HP1.ARLEN),    // OUT std_logic_vector(3 downto 0);
  .AXI_HP_ARSIZE(S_AXI_HP1.ARSIZE),   // OUT std_logic_vector(2 downto 0);
  .AXI_HP_ARBURST(S_AXI_HP1.ARBURST),  // OUT std_logic_vector(1 downto 0);
  .AXI_HP_ARQOS(S_AXI_HP1.ARQOS),    // OUT std_logic_vector(3 downto 0);
  // read data channel
  .AXI_HP_RDATA(S_AXI_HP1.RDATA),         // IN  std_logic_vector(63 downto 0);
  .AXI_HP_RVALID(S_AXI_HP1.RVALID),        // IN  std_logic;
  .AXI_HP_RREADY(S_AXI_HP1.RREADY),        // OUT std_logic;
  .AXI_HP_RID(S_AXI_HP1.RID),           // IN  std_logic_vector(5 downto 0);
  .AXI_HP_RLAST(S_AXI_HP1.RLAST),         // IN  std_logic;
  .AXI_HP_RRESP(S_AXI_HP1.RRESP),         // IN  std_logic_vector(1 downto 0);
  .AXI_HP_RCOUNT('0),        // IN  std_logic_vector(7 downto 0);
  .AXI_HP_RACOUNT('0),       // IN  std_logic_vector(2 downto 0);
  .AXI_HP_RDISSUECAP1EN(), // OUT std_logic;

  // mic
  .audio_clk(audio_clk), // OUT std_logic;
  .audio_do(audio_do),  // IN std_logic;

  // mic int
  .mic_int(mic_int) // out std_logic
  );

endmodule
