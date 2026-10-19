## Generated SDC file "RLH_SFP.sdc"

## Copyright (C) 2020  Intel Corporation. All rights reserved.
## Your use of Intel Corporation's design tools, logic functions 
## and other software and tools, and any partner logic 
## functions, and any output files from any of the foregoing 
## (including device programming or simulation files), and any 
## associated documentation or information are expressly subject 
## to the terms and conditions of the Intel Program License 
## Subscription Agreement, the Intel Quartus Prime License Agreement,
## the Intel FPGA IP License Agreement, or other applicable license
## agreement, including, without limitation, that your use is for
## the sole purpose of programming logic devices manufactured by
## Intel and sold by Intel or its authorized distributors.  Please
## refer to the applicable agreement for further details, at
## https://fpgasoftware.intel.com/eula.


## VENDOR  "Altera"
## PROGRAM "Quartus Prime"
## VERSION "Version 20.1.0 Build 711 06/05/2020 SJ Standard Edition"

## DATE    "Fri Oct 16 13:03:48 2026"

##
## DEVICE  "EP4CE6E22I7"
##


#**************************************************************
# Time Information
#**************************************************************

set_time_format -unit ns -decimal_places 3



#**************************************************************
# Create Clock
#**************************************************************

create_clock -name {clk_50} -period 20.000 -waveform { 0.000 10.000 } [get_ports {CLOCK}]


#**************************************************************
# Create Generated Clock
#**************************************************************

create_generated_clock -name {pll:inst101|altpll:altpll_component|pll_altpll1:auto_generated|wire_pll1_clk[0]} -source [get_pins {inst101|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 39 -divide_by 952 -master_clock {clk_50} [get_pins {inst101|altpll_component|auto_generated|pll1|clk[0]}] 
create_generated_clock -name {pll:inst101|altpll:altpll_component|pll_altpll1:auto_generated|wire_pll1_clk[1]} -source [get_pins {inst101|altpll_component|auto_generated|pll1|inclk[0]}] -duty_cycle 50/1 -multiply_by 78 -divide_by 119 -master_clock {clk_50} [get_pins {inst101|altpll_component|auto_generated|pll1|clk[1]}] 

derive_clock_uncertainty
#**************************************************************
# Set Clock Latency
#**************************************************************



#**************************************************************
# Set Clock Uncertainty
#**************************************************************



#**************************************************************
# Set Input Delay
#**************************************************************



#**************************************************************
# Set Output Delay
#**************************************************************



#**************************************************************
# Set Clock Groups
#**************************************************************



#**************************************************************
# Set False Path
#**************************************************************



#**************************************************************
# Set Multicycle Path
#**************************************************************



#**************************************************************
# Set Maximum Delay
#**************************************************************



#**************************************************************
# Set Minimum Delay
#**************************************************************



#**************************************************************
# Set Input Transition
#**************************************************************

