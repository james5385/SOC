@echo off
REM Package IP + build bitstream/HDF with Vivado 2018.3 (batch mode)
setlocal
call C:\Xilinx\Vivado\2018.3\settings64.bat
cd /d %~dp0
call vivado -mode batch -nojournal -log package_ip.log -source package_ip.tcl || exit /b 1
call vivado -mode batch -nojournal -log build_hw.log -source build_hw.tcl || exit /b 1
echo BUILD OK
