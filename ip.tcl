create_ip -name microblaze -vendor xilinx.com -library ip -module_name cpu
set_property -dict [list CONFIG.C_I_LMB {1} CONFIG.C_D_LMB {1} CONFIG.C_USE_BARREL {1} CONFIG.C_USE_HW_MUL {0} CONFIG.C_DEBUG_ENABLED {0}] [get_ips cpu]
generate_target all [get_ips cpu]
add_files [list $src/processor.v $src/code.mem]
set_property verilog_define MB [current_fileset]
set_property verilog_define MB [get_filesets sim_1]
