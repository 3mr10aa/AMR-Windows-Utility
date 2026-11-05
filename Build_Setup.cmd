@echo off
setlocal EnableExtensions
set "ROOT=%~dp0"
set "ISS=%ROOT%Installer\AMR_Windows_Utility.iss"
set "ISCC="
set "PF86=%ProgramFiles(x86)%"

if defined INNO_SETUP_HOME if exist "%INNO_SETUP_HOME%\ISCC.exe" set "ISCC=%INNO_SETUP_HOME%\ISCC.exe"
if not defined ISCC if defined PF86 if exist "%PF86%\Inno Setup 6\ISCC.exe" set "ISCC=%PF86%\Inno Setup 6\ISCC.exe"
if not defined ISCC if exist "%ProgramFiles%\Inno Setup 6\ISCC.exe" set "ISCC=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if not defined ISCC if defined PF86 if exist "%PF86%\Inno Setup 7\ISCC.exe" set "ISCC=%PF86%\Inno Setup 7\ISCC.exe"
if not defined ISCC if exist "%ProgramFiles%\Inno Setup 7\ISCC.exe" set "ISCC=%ProgramFiles%\Inno Setup 7\ISCC.exe"

if not defined ISCC goto NO_COMPILER
if not exist "%ISS%" goto NO_SOURCE

pushd "%ROOT%Installer"
if errorlevel 1 goto PUSH_FAILED
"%ISCC%" "%ISS%"
set "RESULT=%ERRORLEVEL%"
popd
if not "%RESULT%"=="0" goto BUILD_FAILED

if not exist "%ROOT%Installer\Output\AMR_Windows_Utility_Setup_v1.0.0.exe" goto NO_OUTPUT

echo.
echo SUCCESS: Setup compiled successfully.
echo Output: "%ROOT%Installer\Output\AMR_Windows_Utility_Setup_v1.0.0.exe"
pause
exit /b 0

:NO_COMPILER
echo ERROR: Inno Setup compiler ISCC.exe was not found.
echo Check that Inno Setup 6 is installed.
echo You can set INNO_SETUP_HOME to the folder containing ISCC.exe.
pause
exit /b 10

:NO_SOURCE
echo ERROR: Installer source was not found: "%ISS%"
pause
exit /b 11

:PUSH_FAILED
echo ERROR: Could not open the Installer folder.
pause
exit /b 12

:BUILD_FAILED
echo ERROR: Setup compilation failed with code %RESULT%.
pause
exit /b %RESULT%

:NO_OUTPUT
echo ERROR: Compiler finished but the expected Setup file was not found.
pause
exit /b 13
