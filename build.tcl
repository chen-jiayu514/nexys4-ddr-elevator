set src [file dirname [file normalize [info script]]]
set mode [lindex $argv 0]
if {$mode eq ""} {set mode rtl}
create_project -force $mode $src/$mode -part xc7a100tcsg324-1
add_files $src/lift.v
add_files -fileset constrs_1 $src/board.xdc
if {$mode eq "mb"} {
 source $src/ip.tcl
}
set_property top lift [current_fileset]
launch_runs impl_1 -to_step write_bitstream -jobs 3
wait_on_run impl_1
file copy -force $src/$mode/$mode.runs/impl_1/lift.bit $src/$mode.bit
open_run impl_1
report_timing_summary -file $src/${mode}_timing.rpt
report_utilization -file $src/${mode}_usage.rpt
