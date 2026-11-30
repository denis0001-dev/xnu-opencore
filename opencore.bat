@echo off
rem HakiOS OpenCore on Windows: double-click, or opencore.bat [command] from a terminal.
setlocal
cd /d "%~dp0"
set PYTHONUTF8=1
set PY=
for %%P in ("py -3" "python") do (
	if not defined PY %%~P -c "import sys; sys.exit(sys.version_info < (3, 9))" >nul 2>nul && set "PY=%%~P"
)
if not defined PY (
	echo Python 3.9 or newer is needed: https://www.python.org/downloads/ or "winget install Python.Python.3.12"
	pause
	exit /b 1
)
%PY% -m Platform.OpenCore %*
set CODE=%errorlevel%
if "%~1"=="" pause
exit /b %CODE%
