@echo off
setlocal

cd "%~dp0"

set BISON_PKGDATADIR=../../../tools/mhmake/src/bisondata

win_bison.exe -d -o%1/winprefsyacc.c winprefsyacc.y
if errorlevel 1 exit /b 1

win_flex.exe -i -o%1/winprefslex.c winprefslex.l

if errorlevel 1 exit /b 1
endlocal

