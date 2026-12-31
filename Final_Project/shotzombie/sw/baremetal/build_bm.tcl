# Build the bare-metal bridge with Xilinx SDK 2018.3 (xsct -nodisp build_bm.tcl)
set here [file dirname [file normalize [info script]]]
set hdf  [file normalize $here/../../hw/out/shotzombie.hdf]
set ws   $here/ws
file delete -force $ws
setws $ws
createhw  -name hw0  -hwspec $hdf
createbsp -name bsp0 -hwproject hw0 -proc ps7_cortexa9_0 -os standalone
createapp -name zombie_bridge_bm -hwproject hw0 -bsp bsp0 -proc ps7_cortexa9_0 -os standalone -lang C -app {Empty Application}
importsources -name zombie_bridge_bm -path $here/src
projects -build
puts "ELF: $ws/zombie_bridge_bm/Debug/zombie_bridge_bm.elf"
