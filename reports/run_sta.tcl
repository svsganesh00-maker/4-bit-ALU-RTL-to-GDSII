read_liberty /home/mathi/VLSI_Tools/skywater-pdk-libs-sky130_fd_sc_hd/timing/sky130_fd_sc_hd__tt_025C_1v80.lib

set_operating_conditions -analysis_type single tt_025C_1v80

read_verilog alu_4bit_sky130.v

link_design alu_4bit

read_sdc alu_4bit.sdc

report_checks -path_delay max -format full_clock_expanded

report_tns

exit