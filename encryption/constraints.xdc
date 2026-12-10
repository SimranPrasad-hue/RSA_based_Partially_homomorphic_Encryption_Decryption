
## Basys3 constraints for the 'encrypt' module (clk, rst, start, base, result, done)
## Inputs:  switches for base + start, button for reset
## Outputs: LEDs for result + done

## Clock - 100MHz onboard oscillator
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Reset button
set_property PACKAGE_PIN T18 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## base[7:0] -> SW0-SW7
set_property PACKAGE_PIN V17 [get_ports {base[0]}]
set_property PACKAGE_PIN V16 [get_ports {base[1]}]
set_property PACKAGE_PIN W16 [get_ports {base[2]}]
set_property PACKAGE_PIN W17 [get_ports {base[3]}]
set_property PACKAGE_PIN W15 [get_ports {base[4]}]
set_property PACKAGE_PIN V15 [get_ports {base[5]}]
set_property PACKAGE_PIN W14 [get_ports {base[6]}]
set_property PACKAGE_PIN W13 [get_ports {base[7]}]
set_property IOSTANDARD LVCMOS33 [get_ports {base[*]}]

## start -> SW8
set_property PACKAGE_PIN V2 [get_ports start]
set_property IOSTANDARD LVCMOS33 [get_ports start]

## result[14:0] -> LD0-LD14
set_property PACKAGE_PIN U16 [get_ports {result[0]}]
set_property PACKAGE_PIN E19 [get_ports {result[1]}]
set_property PACKAGE_PIN U19 [get_ports {result[2]}]
set_property PACKAGE_PIN V19 [get_ports {result[3]}]
set_property PACKAGE_PIN W18 [get_ports {result[4]}]
set_property PACKAGE_PIN U15 [get_ports {result[5]}]
set_property PACKAGE_PIN U14 [get_ports {result[6]}]
set_property PACKAGE_PIN V14 [get_ports {result[7]}]
set_property PACKAGE_PIN V13 [get_ports {result[8]}]
set_property PACKAGE_PIN V3  [get_ports {result[9]}]
set_property PACKAGE_PIN W3  [get_ports {result[10]}]
set_property PACKAGE_PIN U3  [get_ports {result[11]}]
set_property PACKAGE_PIN P3  [get_ports {result[12]}]
set_property PACKAGE_PIN N3  [get_ports {result[13]}]
set_property PACKAGE_PIN P1  [get_ports {result[14]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[*]}]

## done -> LD15
set_property PACKAGE_PIN L1 [get_ports done]
set_property IOSTANDARD LVCMOS33 [get_ports done]
