#------------------GLOBAL--------------------#
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name ENABLE_INIT_DONE_OUTPUT OFF

#时钟引脚
set_location_assignment	PIN_23	   -to CLOCK


                                   
#TX RX                             
set_location_assignment	PIN_66	   -to TX_FIBER
set_location_assignment	PIN_68     -to RX_FIBER

#TX RX                             
set_location_assignment	PIN_28     -to CHANNEL[0]
set_location_assignment	PIN_3      -to CHANNEL[1]
set_location_assignment	PIN_2      -to CHANNEL[2]
set_location_assignment	PIN_7	   -to CHANNEL[3]

set_location_assignment	PIN_83	   -to FRAME_VALID


#LED对应的引脚
set_location_assignment	PIN_100	   -to RX_CHANNEL[0]
set_location_assignment	PIN_86	   -to RX_CHANNEL[1]
set_location_assignment	PIN_87	   -to RX_CHANNEL[2]
set_location_assignment	PIN_85	   -to RX_CHANNEL[3]
                                   

#TEST
set_location_assignment	PIN_1	   -to TP1
set_location_assignment	PIN_104	   -to TP2
set_location_assignment	PIN_105	   -to TP3
set_location_assignment	PIN_106	   -to TP4




