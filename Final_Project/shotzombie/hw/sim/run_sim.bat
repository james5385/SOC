@echo off
REM ShotZombie RTL simulation with Vivado 2018.3 xsim
setlocal
call C:\Xilinx\Vivado\2018.3\settings64.bat
cd /d %~dp0
if exist xsim.dir rmdir /s /q xsim.dir
call xvhdl --2008 ..\hdl\btn_debounce.vhd ..\hdl\lockout_timer.vhd ..\hdl\event_fifo.vhd ..\hdl\game_core.vhd ..\hdl\shotzombie_v1_0_S00_AXI.vhd ..\hdl\shotzombie_v1_0_M00_AXI.vhd ..\hdl\shotzombie_v1_0.vhd tb_shotzombie.vhd || exit /b 1
call xelab --debug typical tb_shotzombie -s tb_sim || exit /b 1
call xsim tb_sim -runall
