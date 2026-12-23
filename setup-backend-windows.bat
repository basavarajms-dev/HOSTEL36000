@echo off
setlocal
set "ROOT=%~dp0"
cd /d "%ROOT%"
echo ==========================================
echo       HOSTEL 360 - FIRST TIME SETUP
echo          FastAPI + MongoDB

echo ==========================================
python --version >nul 2>&1
if errorlevel 1 (
  echo ERROR: Python is not installed or not on PATH.
  echo Install Python 3.11 or newer, then run this file again.
  pause
  exit /b 1
)
if not exist "%ROOT%.venv\Scripts\python.exe" (
  echo Creating Python virtual environment...
  python -m venv "%ROOT%.venv"
  if errorlevel 1 goto :fail
)
echo Installing backend packages...
"%ROOT%.venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto :fail
"%ROOT%.venv\Scripts\python.exe" -m pip install -r "%ROOT%backend\requirements.txt"
if errorlevel 1 goto :fail
if not exist "%ROOT%.env" (
  copy "%ROOT%.env.example" "%ROOT%.env" >nul
  echo Created root .env file.
)
if not exist "%ROOT%frontend\.env" (
  copy "%ROOT%frontend\.env.example" "%ROOT%frontend\.env" >nul
  echo Created frontend .env file.
)
where npm >nul 2>&1
if errorlevel 1 (
  echo ERROR: Node.js and npm are required for the React frontend.
  echo Install the current Node.js LTS release, then run setup again.
  pause
  exit /b 1
)
echo Installing frontend packages...
cd /d "%ROOT%frontend"
call npm install
if errorlevel 1 goto :fail
cd /d "%ROOT%"
echo.
echo ==========================================
echo Setup finished successfully.
echo Next: configure MONGODB_URI in the root .env file,
echo then double-click START-HOSTEL360.bat.
echo ==========================================
pause
exit /b 0
:fail
echo.
echo SETUP FAILED. Read the error above and correct it before starting HOSTEL 360.
pause
exit /b 1
