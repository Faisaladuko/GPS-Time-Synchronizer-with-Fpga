
# set clock wiz external input clocks from the board
set_property IOSTANDARD LVCMOS33 [get_ports clk_in1]
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} [get_ports clk_in1]

# Reset pin 
set_property PACKAGE_PIN U18 [get_ports reset]  
set_property IOSTANDARD LVCMOS33 [get_ports reset]

# GPS PPS input pin
set_property PACKAGE_PIN V17 [get_ports pps_in]
set_property IOSTANDARD LVCMOS33 [get_ports pps_in]

# 1 microsecond pps output 
set_property PACKAGE_PIN V16 [get_ports ppus_out]
set_property IOSTANDARD LVCMOS33 [get_ports ppus_out]

# Uart connection pins to connect to a computer
set_property PACKAGE_PIN U16 [get_ports uart_tx]
set_property IOSTANDARD LVCMOS33 [get_ports uart_tx]

# Uart connection to receive inputs from GPS module
set_property PACKAGE_PIN R2 [get_ports uart_rx]  
set_property IOSTANDARD LVCMOS33 [get_ports uart_rx]
