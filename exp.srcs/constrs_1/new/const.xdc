## Clock
set_property PACKAGE_PIN F14 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 [get_ports clk]

## Reset Button
set_property PACKAGE_PIN J2 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

## Start Button / Switch
set_property PACKAGE_PIN M2 [get_ports start]
set_property IOSTANDARD LVCMOS33 [get_ports start]

## Done LED
set_property PACKAGE_PIN A2 [get_ports done]
set_property IOSTANDARD LVCMOS33 [get_ports done]

## Class LEDs
set_property PACKAGE_PIN A4 [get_ports {class_out[3]}]
set_property PACKAGE_PIN B4 [get_ports {class_out[2]}]
set_property PACKAGE_PIN A3 [get_ports {class_out[1]}]
set_property PACKAGE_PIN B3 [get_ports {class_out[0]}]

set_property IOSTANDARD LVCMOS33 [get_ports class_out[*]]