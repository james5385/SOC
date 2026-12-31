# ShotZombie: create the Vivado project, block design, bitstream and HDF.
# Run: vivado -mode batch -source build_hw.tcl      (after package_ip.tcl)
#
# Block design:
#   PS7 M_AXI_GP0 --> AXI interconnect --> shotzombie_0/S00_AXI  (0x43C0_0000)
#   shotzombie_0/M00_AXI --> AXI interconnect --> PS7 S_AXI_HP0 (DDR)
#   shotzombie_0/irq --> PS7 IRQ_F2P[0]   (GIC SPI 29 -> Linux "interrupts = <0 29 4>")
#   btn[2:0] / led[7:0] external

set here [file dirname [file normalize [info script]]]
set hw   [file normalize $here/..]
set root [file normalize $hw/../..]
set proj_dir $hw/vivado/zombie_hw
set out_dir  $hw/out
set jobs 4

source $here/ps7_config.tcl

create_project zombie_hw $proj_dir -part xc7z020clg484-1 -force
set_property target_language VHDL [current_project]
set_property ip_repo_paths [list $root/ip_repo/shotzombie_1.0] [current_project]
update_ip_catalog -rebuild
add_files -fileset constrs_1 -norecurse $hw/constraints/shotzombie.xdc

create_bd_design design_1

set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 processing_system7_0]
sz_ps7_config $ps
apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
    -config {make_external "FIXED_IO, DDR" apply_board_preset "0" Master "Disable" Slave "Disable"} $ps

set sz [create_bd_cell -type ip -vlnv xilinx.com:user:shotzombie:1.0 shotzombie_0]

# AXI-Lite slave on GP0
apply_bd_automation -rule xilinx.com:bd_rule:axi4 \
    -config {Clk_master {Auto} Clk_slave {Auto} Clk_xbar {Auto} Master {/processing_system7_0/M_AXI_GP0} Slave {/shotzombie_0/S00_AXI} intc_ip {New AXI Interconnect} master_apm {0}} \
    [get_bd_intf_pins shotzombie_0/S00_AXI]

# AXI4 master into DDR through HP0
apply_bd_automation -rule xilinx.com:bd_rule:axi4 \
    -config {Clk_master {Auto} Clk_slave {Auto} Clk_xbar {Auto} Master {/shotzombie_0/M00_AXI} Slave {/processing_system7_0/S_AXI_HP0} intc_ip {Auto} master_apm {0}} \
    [get_bd_intf_pins processing_system7_0/S_AXI_HP0]

# board I/O + interrupt
create_bd_port -dir I -from 2 -to 0 btn
create_bd_port -dir O -from 7 -to 0 led
connect_bd_net [get_bd_ports btn] [get_bd_pins shotzombie_0/btn]
connect_bd_net [get_bd_ports led] [get_bd_pins shotzombie_0/led]
connect_bd_net [get_bd_pins shotzombie_0/irq] [get_bd_pins processing_system7_0/IRQ_F2P]

# make sure every clock pin of the IP is on FCLK_CLK0 (single clock domain)
foreach p {s00_axi_aclk m00_axi_aclk} {
    if {[llength [get_bd_nets -of_objects [get_bd_pins shotzombie_0/$p]]] == 0} {
        connect_bd_net [get_bd_pins processing_system7_0/FCLK_CLK0] [get_bd_pins shotzombie_0/$p]
    }
}

assign_bd_address
foreach seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces processing_system7_0/Data]] {
    if {[string match *shotzombie* $seg]} {
        set_property range  64K        $seg
        set_property offset 0x43C00000 $seg
    }
}
puts "=== address map ==="
foreach seg [get_bd_addr_segs] { catch { puts "  $seg  [get_property offset $seg]  [get_property range $seg]" } }

regenerate_bd_layout
validate_bd_design
save_bd_design

set bd_file [get_files design_1.bd]
generate_target all $bd_file
set wrapper [make_wrapper -files $bd_file -top]
add_files -norecurse $wrapper
set_property top design_1_wrapper [current_fileset]
update_compile_order -fileset sources_1

launch_runs synth_1 -jobs $jobs
wait_on_run synth_1
if {[get_property PROGRESS [get_runs synth_1]] != "100%"} { error "synthesis failed" }

launch_runs impl_1 -to_step write_bitstream -jobs $jobs
wait_on_run impl_1
if {[get_property PROGRESS [get_runs impl_1]] != "100%"} { error "implementation failed" }

open_run impl_1
report_timing_summary -file $proj_dir/timing_summary.rpt
report_utilization    -file $proj_dir/utilization.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -setup]]
puts "=== WNS = $wns ns ==="

# export: bitstream + HDF (for SDK / PetaLinux)
file mkdir $out_dir
set impl_dir [get_property DIRECTORY [get_runs impl_1]]
file copy -force $impl_dir/design_1_wrapper.bit    $out_dir/shotzombie.bit
file copy -force $impl_dir/design_1_wrapper.sysdef $out_dir/shotzombie.hdf
puts "=== outputs in $out_dir ==="
