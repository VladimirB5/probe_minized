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