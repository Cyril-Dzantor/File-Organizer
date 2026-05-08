@echo off

REM Kill any existing instances of auto.py to avoid conflicts
wmic process where "name='pythonw.exe' and commandline like '%auto.py%'" call terminate >nul 2>&1
wmic process where "name='python.exe' and commandline like '%auto.py%'" call terminate >nul 2>&1

REM change directory to Project folder (with quotes for spaces)
cd /d "D:\Projects\File Organizer"

REM Activate virtual Environment
call venv\Scripts\activate.bat

REM Run the python script in the background using pythonw
pythonw auto.py


