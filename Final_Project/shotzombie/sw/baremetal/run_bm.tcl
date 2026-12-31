# Program the EGO-XZ7 over JTAG and start the bare-metal bridge
#   xsct run_bm.tcl            (board in JTAG boot mode, USB-JTAG connected)
set here [file dirname [file normalize [info script]]]
set ws   $here/ws
connect
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 1000
targets -set -nocase -filter {name =~ "xc7z020*"}
fpga -file $here/../../hw/out/shotzombie.bit
targets -set -nocase -filter {name =~ "APU*"}
source $ws/hw0/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow $ws/zombie_bridge_bm/Debug/zombie_bridge_bm.elf
con
puts "bridge running - start the game:  python shotzombie.py --serial COMx"
