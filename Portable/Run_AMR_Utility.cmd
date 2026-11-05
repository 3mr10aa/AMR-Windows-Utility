@echo off
setlocal
set "LAUNCHER=%~dp0Run_AMR_Utility.vbs"
if not exist "%LAUNCHER%" (
  echo AMR hidden launcher was not found.
  pause
  exit /b 2
)
start "" "%SystemRoot%\System32\wscript.exe" //B //NoLogo "%LAUNCHER%"
endlocal
