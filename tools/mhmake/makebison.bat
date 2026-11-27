@echo off
setlocal

if not defined PYTHON3 set PYTHON3=python.exe

set BISON_PKGDATADIR=src/bisondata

win_bison.exe -d -Ssrc/bisondata/skeletons/lalr1.cc -o%1/mhmakeparser.cpp src\mhmakeParser.y
if errorlevel 1 exit /b 1
"%PYTHON3%" addstdafxh.py %1\mhmakeparser.cpp

if errorlevel 1 exit /b 1
endlocal
