@echo off
setlocal

cd "%~dp0"

set BISON_PKGDATADIR=../tools/mhmake/src/bisondata

win_bison.exe %1 %2 %3

if errorlevel 1 exit /b 1
endlocal

