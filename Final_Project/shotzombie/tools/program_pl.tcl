# Program only the PL (FPGA fabric) over JTAG; the PS / Linux keeps running.
#   xsct program_pl.tcl
set here [file dirname [file normalize [info script]]]
connect
after 1000
targets -set -nocase -filter {name =~ "xc7z020*"}
fpga -file $here/../hw/out/shotzombie.bit
puts "PL programmed: [fpga -state]"
