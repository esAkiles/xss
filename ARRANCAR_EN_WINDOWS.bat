@echo off
cd /d "%~dp0"
py -3 aplicacion\portal.py
if errorlevel 1 python aplicacion\portal.py
pause
