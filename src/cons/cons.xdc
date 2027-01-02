#######################################################################
# Wireless Module
#######################################################################
set_property PACKAGE_PIN J15 [get_ports WL_SDIO_CLK]
set_property IOSTANDARD LVCMOS33 [get_ports WL_SDIO_CLK]

set_property PACKAGE_PIN J11 [get_ports WL_SDIO_CMD]
set_property IOSTANDARD LVCMOS33 [get_ports WL_SDIO_CMD]

set_property PACKAGE_PIN J13 [get_ports {WL_SDIO_DAT[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {WL_SDIO_DAT[0]}]

set_property PACKAGE_PIN H11 [get_ports {WL_SDIO_DAT[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {WL_SDIO_DAT[1]}]

set_property PACKAGE_PIN K15 [get_ports {WL_SDIO_DAT[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {WL_SDIO_DAT[2]}]

set_property PACKAGE_PIN J14 [get_ports {WL_SDIO_DAT[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {WL_SDIO_DAT[3]}]

set_property PACKAGE_PIN K11 [get_ports WL_REG_ON]
set_property IOSTANDARD LVCMOS33 [get_ports WL_REG_ON]

set_property PACKAGE_PIN K12 [get_ports WL_HOST_WAKE]
set_property IOSTANDARD LVCMOS33 [get_ports WL_HOST_WAKE]

set_property PACKAGE_PIN G14 [get_ports BT_TXD_OUT]
set_property IOSTANDARD LVCMOS33 [get_ports BT_TXD_OUT]

set_property PACKAGE_PIN G11 [get_ports BT_RXD_IN]
set_property IOSTANDARD LVCMOS33 [get_ports BT_RXD_IN]

set_property PACKAGE_PIN H12 [get_ports BT_RTS_OUT_N]
set_property IOSTANDARD LVCMOS33 [get_ports BT_RTS_OUT_N]

set_property PACKAGE_PIN G12 [get_ports BT_CTS_IN_N]
set_property IOSTANDARD LVCMOS33 [get_ports BT_CTS_IN_N]

set_property PACKAGE_PIN H13 [get_ports BT_REG_ON]
set_property IOSTANDARD LVCMOS33 [get_ports BT_REG_ON]

set_property PACKAGE_PIN H14 [get_ports BT_HOST_WAKE]
set_property IOSTANDARD LVCMOS33 [get_ports BT_HOST_WAKE]

create_clock -name sdio_clk -period 40.000 [get_pins {block_1/inst/processing_system7_0/inst/PS7_i/EMIOSDIO0CLK}]

#######################################################################
# camera
#######################################################################

#pin1-PMOD1
set_property PACKAGE_PIN L15 [get_ports {pwdn}]
set_property IOSTANDARD LVCMOS33 [get_ports {pwdn}]

#pin2-PMOD1
set_property PACKAGE_PIN M15 [get_ports {cam_data[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[0]}]

#pin3-PMOD1
set_property PACKAGE_PIN L14 [get_ports {cam_data[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[2]}]

#pin4-PMOD1
set_property PACKAGE_PIN M14 [get_ports {cam_data[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[4]}]

#pin7-PMOD1
set_property PACKAGE_PIN K13 [get_ports {cam_reset}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_reset}]

#pin8-PMOD1
set_property PACKAGE_PIN L13 [get_ports {cam_data[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[1]}]

#pin9-PMOD1
set_property PACKAGE_PIN N13 [get_ports {cam_data[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[3]}]

#pin10-PMOD1
set_property PACKAGE_PIN N14 [get_ports {cam_data[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[5]}]

#pin1-PMOD2
set_property PACKAGE_PIN P13 [get_ports {cam_data[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[6]}]

#pin2-PMOD2
set_property PACKAGE_PIN P14 [get_ports {xclk}]
set_property IOSTANDARD LVCMOS33 [get_ports {xclk}]

#pin3-PMOD2
set_property PACKAGE_PIN N11 [get_ports {href}]
set_property IOSTANDARD LVCMOS33 [get_ports {href}]

#pin4-PMOD2
set_property PACKAGE_PIN N12 [get_ports {siod}]
set_property IOSTANDARD LVCMOS33 [get_ports {siod}]

#pin7-PMOD2
set_property PACKAGE_PIN P15 [get_ports {cam_data[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {cam_data[7]}]

#pin8-PMOD2
set_property PACKAGE_PIN R15 [get_ports {pclk}]
set_property IOSTANDARD LVCMOS33 [get_ports {pclk}]

#pin9-PMOD2
set_property PACKAGE_PIN R12 [get_ports {vsync}]
set_property IOSTANDARD LVCMOS33 [get_ports {vsync}]

#pin10-PMOD2
set_property PACKAGE_PIN R13 [get_ports {sioc}]
set_property IOSTANDARD LVCMOS33 [get_ports {sioc}]

# set pull up on i2c bus
set_property PULLUP TRUE [get_ports {siod}]
set_property PULLUP TRUE [get_ports {sioc}]

#######################################################################
# Microphone
#######################################################################
set_property PACKAGE_PIN L12 [get_ports {audio_clk}]
set_property IOSTANDARD LVCMOS33 [get_ports {audio_clk}]

set_property PACKAGE_PIN M12 [get_ports {audio_do}]
set_property IOSTANDARD LVCMOS33 [get_ports {audio_do}]


#######################################################################
# Leds
#######################################################################
set_property PACKAGE_PIN E13 [get_ports {green_led}]
set_property IOSTANDARD LVCMOS33 [get_ports {green_led}]

set_property PACKAGE_PIN E12 [get_ports {red_led}]
set_property IOSTANDARD LVCMOS33 [get_ports {red_led}]

#######################################################################
# Motor ctrl
#######################################################################
set_property PACKAGE_PIN R8 [get_ports {for_a}]
set_property IOSTANDARD LVCMOS33 [get_ports {for_a}]

set_property PACKAGE_PIN P8 [get_ports {rev_a}]
set_property IOSTANDARD LVCMOS33 [get_ports {rev_a}]

set_property PACKAGE_PIN P9 [get_ports {for_b}]
set_property IOSTANDARD LVCMOS33 [get_ports {for_b}]

set_property PACKAGE_PIN R7 [get_ports {rev_b}]
set_property IOSTANDARD LVCMOS33 [get_ports {rev_b}]

# clock and path

create_clock -period 40.000 -name pclk -waveform {0.000 20.000} [get_ports pclk]
set_input_delay -clock [get_clocks pclk] 20 [get_ports cam_data]
set_input_delay -clock [get_clocks pclk] 20 [get_ports vsync]
set_input_delay -clock [get_clocks pclk] 20 [get_ports href]


create_clock -period 400.000 -name audio_clk -waveform {0.000 200.000} [get_ports audio_clk]
set_input_delay -clock [get_clocks audio_clk] 200 [get_ports AUDIO_DO]

set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets block_1/inst/processing_system7_0/inst/FCLK_CLK1]
set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {pclk_IBUF}]

set_clock_groups -group [get_clocks {pclk}] -group [get_clocks clk_fpga_1] -logically_exclusive
set_max_delay -datapath_only 10.000 -from [get_clocks clk_fpga_0] -to [get_clocks clk_fpga_1]
set_max_delay -datapath_only 10.000 -from [get_clocks clk_fpga_1] -to [get_clocks clk_fpga_0]
set_max_delay -datapath_only 10.000 -from [get_clocks clk_fpga_0] -to [get_clocks clk_fpga_2]
set_max_delay -datapath_only 10.000 -from [get_clocks clk_fpga_2] -to [get_clocks clk_fpga_0]
set_max_delay -datapath_only 10.000 -from [get_clocks clk_fpga_0] -to [get_clocks pclk]
set_max_delay -datapath_only 10.000 -from [get_clocks pclk] -to [get_clocks clk_fpga_0]