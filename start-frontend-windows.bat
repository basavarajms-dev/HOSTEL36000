@echo off
setlocal
set "ROOT=%~dp0"
if not exist "%ROOT%frontend\node_modules" (
  echo Frontend packages not found. Run setup-backend-windows.bat first.
  pause
  exit /b 1
)
cd /d "%ROOT%frontend"
echo Starting HOSTEL 360 frontend...
call npm run dev -- --host 127.0.0.1
pause
