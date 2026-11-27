@echo off
setlocal

if not defined PYTHON3 set PYTHON3=python.exe

win_flex.exe --nounistd -Ssrc/flex.skl -o%1/mhmakelexer.cpp src/mhmakelexer.l

if errorlevel 1 exit /b 1
"%PYTHON3%" addstdafxh.py %1\mhmakelexer.cpp

if errorlevel 1 exit /b 1
endlocal

