@echo off
REM ShotZombie one-click start (after the board was powered on / rebooted)
REM  1. burn shotzombie.bit into the FPGA over JTAG (Linux keeps running)
REM  2. start the bridge on the board's Linux console (COM5)
REM  3. start the PC game; when the game window closes, the bridge is stopped
REM Before: board booted, console logged in as root, PuTTY closed.
setlocal
set ROOT=%~dp0
set PY=%LOCALAPPDATA%\Programs\Python\Python312\python.exe
set PORT=COM5
if not "%1"=="" set PORT=%1

echo [1/3] Programming FPGA (shotzombie.bit) over JTAG ...
call C:\Xilinx\SDK\2018.3\settings64.bat >nul
call xsct "%ROOT%shotzombie\tools\program_pl.tcl"
if errorlevel 1 goto fail

echo [2/3] Starting bridge on the board (%PORT%) ...
"%PY%" "%ROOT%shotzombie\tools\start_bridge.py" --port %PORT%
if errorlevel 1 goto fail

echo [3/3] Starting game ...
"%PY%" "%ROOT%python\shotzombie.py" --serial %PORT%

"%PY%" "%ROOT%shotzombie\tools\start_bridge.py" --port %PORT% --stop
echo Done.
pause
exit /b 0

:fail
echo.
echo FAILED - see the message above.
pause
exit /b 1
