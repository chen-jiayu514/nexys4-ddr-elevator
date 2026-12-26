set src [file dirname [file normalize [info script]]]
set mode [lindex $argv 0]
create_project -force sim_$mode ./sim_$mode -part xc7a100tcsg324-1
add_files $src/lift.v
if {$mode eq "mb"} {source $src/ip.tcl}
add_files -fileset sim_1 $src/test.v
set_property top test [get_filesets sim_1]
set_property xsim.simulate.runtime all [get_filesets sim_1]
launch_simulation
close_sim
