# ShotZombie: package the HDL in shotzombie/hw/hdl as a Vivado IP
#   -> final_project/ip_repo/shotzombie_1.0  (xilinx.com:user:shotzombie:1.0)
# Run: vivado -mode batch -source package_ip.tcl

set here [file dirname [file normalize [info script]]]
set hw   [file normalize $here/..]
set root [file normalize $hw/../..]
set ipdir $root/ip_repo/shotzombie_1.0
set tmp   $hw/vivado/_pkg_tmp

file delete -force $ipdir $tmp
file mkdir $ipdir/hdl

set srcs {btn_debounce.vhd lockout_timer.vhd event_fifo.vhd game_core.vhd
          shotzombie_v1_0_S00_AXI.vhd shotzombie_v1_0_M00_AXI.vhd shotzombie_v1_0.vhd}
foreach f $srcs { file copy -force $hw/hdl/$f $ipdir/hdl/$f }

create_project pkg $tmp -part xc7z020clg484-1 -force
set_property target_language VHDL [current_project]
foreach f $srcs { add_files -norecurse $ipdir/hdl/$f }
set_property top shotzombie_v1_0 [current_fileset]
update_compile_order -fileset sources_1

ipx::package_project -root_dir $ipdir -vendor xilinx.com -library user -taxonomy /UserIP
set core [ipx::current_core]
set_property name         shotzombie $core
set_property version      1.0 $core
set_property display_name {ShotZombie buttons (AXI-Lite slave + AXI4 master)} $core
set_property description  {3-button zombie shooter input IP: debounce, lockout, event FIFO, DMA ring} $core
set_property vendor_display_name {final_project} $core
set_property core_revision 1 $core
set_property supported_families {zynq Production} $core

# package_project infers the AXI ports as "s00_axi"/"m00_axi": use the usual upper-case names
foreach {lc uc} {s00_axi S00_AXI m00_axi M00_AXI} {
    set b [ipx::get_bus_interfaces -of_objects $core -filter "NAME == $lc"]
    if {[llength $b]} { set_property name $uc $b }
}
foreach m [ipx::get_memory_maps -of_objects $core]   { set_property name S00_AXI $m }
foreach a [ipx::get_address_spaces -of_objects $core] { set_property name M00_AXI $a }
foreach b [ipx::get_bus_interfaces -of_objects $core] {
    set n [get_property name $b]
    if {$n eq "S00_AXI" && [llength [ipx::get_memory_maps -of_objects $core]]} {
        set_property slave_memory_map_ref S00_AXI $b
    }
    if {$n eq "M00_AXI" && [llength [ipx::get_address_spaces -of_objects $core]]} {
        set_property master_address_space_ref M00_AXI $b
    }
}

# --- interrupt ---------------------------------------------------------------
if {[llength [ipx::get_bus_interfaces irq -of_objects $core]] == 0} {
    ipx::infer_bus_interface irq xilinx.com:signal:interrupt_rtl:1.0 $core
}
set irqif [ipx::get_bus_interfaces irq -of_objects $core]
if {[llength [ipx::get_bus_parameters SENSITIVITY -of_objects $irqif]] == 0} {
    ipx::add_bus_parameter SENSITIVITY $irqif
}
set_property value LEVEL_HIGH [ipx::get_bus_parameters SENSITIVITY -of_objects $irqif]

# --- clocks <-> bus interfaces ----------------------------------------------
foreach {clk bif rst} {s00_axi_aclk S00_AXI s00_axi_aresetn m00_axi_aclk M00_AXI m00_axi_aresetn} {
    set cif [ipx::get_bus_interfaces $clk -of_objects $core]
    if {[llength $cif] == 0} {
        ipx::infer_bus_interface $clk xilinx.com:signal:clock_rtl:1.0 $core
        set cif [ipx::get_bus_interfaces $clk -of_objects $core]
    }
    foreach {p v} [list ASSOCIATED_BUSIF $bif ASSOCIATED_RESET $rst] {
        if {[llength [ipx::get_bus_parameters $p -of_objects $cif]] == 0} { ipx::add_bus_parameter $p $cif }
        set_property value $v [ipx::get_bus_parameters $p -of_objects $cif]
    }
}

# --- slave memory map (64 KB window) ------------------------------------------
if {[llength [ipx::get_memory_maps S00_AXI -of_objects $core]] == 0} {
    ipx::add_memory_map S00_AXI $core
    set_property slave_memory_map_ref S00_AXI [ipx::get_bus_interfaces S00_AXI -of_objects $core]
}
set mm [ipx::get_memory_maps S00_AXI -of_objects $core]
if {[llength [ipx::get_address_blocks -of_objects $mm]] == 0} {
    ipx::add_address_block S00_AXI_reg $mm
}
set ab [lindex [ipx::get_address_blocks -of_objects $mm] 0]
set_property range 65536 $ab
set_property width 32    $ab
set_property usage register $ab

# --- master address space (full 4 GB) ----------------------------------------
if {[llength [ipx::get_address_spaces M00_AXI -of_objects $core]] == 0} {
    ipx::add_address_space M00_AXI $core
    set_property master_address_space_ref M00_AXI [ipx::get_bus_interfaces M00_AXI -of_objects $core]
}
set as [ipx::get_address_spaces M00_AXI -of_objects $core]
set_property range 4G $as
set_property width 32 $as

puts "=== bus interfaces ==="
foreach b [ipx::get_bus_interfaces -of_objects $core] {
    puts "  [get_property name $b]  [get_property abstraction_type_vlnv $b]  [get_property interface_mode $b]"
}

ipx::create_xgui_files $core
ipx::update_checksums $core
ipx::check_integrity $core
ipx::save_core $core
close_project
file delete -force $tmp
puts "=== IP packaged in $ipdir ==="
