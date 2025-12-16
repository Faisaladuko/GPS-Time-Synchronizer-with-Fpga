# =============================================================================
# Basys 3 Constraints File - CORRECTED
# =============================================================================

# Clock Input (100 MHz Oscillator)
set_property PACKAGE_PIN W5 [get_ports sys_clk]
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk]

# Reset Button (Center Button - Active-High)
set_property PACKAGE_PIN R2 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]

# GPS 1PPS Input (CORRECTED - was pps_valid, should be pps_in)
set_property PACKAGE_PIN L17 [get_ports pps_in]
set_property IOSTANDARD LVCMOS33 [get_ports pps_in]

set_property PACKAGE_PIN K17 [get_ports ppus_out]
set_property IOSTANDARD LVCMOS33 [get_ports ppus_out]
