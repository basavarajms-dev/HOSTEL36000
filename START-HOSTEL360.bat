@echo off
setlocal
set "ROOT=%~dp0"
cd /d "%ROOT%"

if not exist "%ROOT%.venv\Scripts\python.exe" goto setup
if not exist "%ROOT%frontend\node_modules" goto setup
if not exist "%ROOT%.env" goto setup
if not exist "%ROOT%frontend\.env" goto setup
goto launch

:setup
echo.
echo HOSTEL 360 first-time setup is required.
echo Python, Node.js and npm must be installed.
echo.
call "%ROOT%setup-backend-windows.bat"
if errorlevel 1 (
  echo Setup did not complete. Read the error above and try again.
  exit /b 1
)

:launch
if not exist "%ROOT%.venv\Scripts\python.exe" (
  echo ERROR: Python environment is missing. Run setup-backend-windows.bat.
  pause
  exit /b 1
)
if not exist "%ROOT%frontend\node_modules" (
  echo ERROR: Frontend packages are missing. Run setup-backend-windows.bat.
  pause
  exit /b 1
)
echo.
echo ==========================================
echo HOSTEL 360 - ADVANCED UI
echo Frontend: http://127.0.0.1:5190
echo Backend:  http://127.0.0.1:8000
echo Health:   http://127.0.0.1:8000/api/health/
echo ==========================================
echo Keep both terminal windows open while using the website.
start "HOSTEL 360 API - MongoDB" cmd /k ""%ROOT%start-backend-windows.bat""
start "HOSTEL 360 Frontend - Port 5190" cmd /k ""%ROOT%start-frontend-windows.bat""
