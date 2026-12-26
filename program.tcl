set src [file dirname [file normalize [info script]]]
open_hw
connect_hw_server
if {[llength [get_hw_targets]] != 1} {error "Need one target"}
open_hw_target
set dev [get_hw_devices xc7a100t*]
if {[llength $dev]!=1} {error "Expected one XC7A100T"}
foreach variant $argv {
 if {$variant ni {rtl mb}} {error "Use rtl or mb"}
 set_property PROGRAM.FILE $src/$variant.bit $dev
 program_hw_devices $dev
 refresh_hw_device $dev
 puts "PROGRAMMED $dev $variant DONE=[get_property REGISTER.IR.BIT5_DONE $dev]"
}
close_hw_target
disconnect_hw_server
close_hw
