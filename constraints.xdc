## Clock signal
set_property PACKAGE_PIN [YOUR_CLOCK_PIN] [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]

## Reset (Button)
set_property PACKAGE_PIN [YOUR_BTN_PIN] [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## Emergency Switch (Slide Switch)
set_property PACKAGE_PIN [YOUR_SWITCH_PIN] [get_ports emergency]
set_property IOSTANDARD LVCMOS33 [get_ports emergency]

## LEDs - North South
set_property PACKAGE_PIN [PIN_LED1] [get_ports {light_NS[0]}] 
set_property PACKAGE_PIN [PIN_LED2] [get_ports {light_NS[1]}] 
set_property PACKAGE_PIN [PIN_LED3] [get_ports {light_NS[2]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {light_NS[*]}]

## LEDs - East West
set_property PACKAGE_PIN [PIN_LED4] [get_ports {light_EW[0]}] 
set_property PACKAGE_PIN [PIN_LED5] [get_ports {light_EW[1]}] 
set_property PACKAGE_PIN [PIN_LED6] [get_ports {light_EW[2]}] 
set_property IOSTANDARD LVCMOS33 [get_ports {light_EW[*]}]