@echo off
setlocal
set "ROOT=%~dp0"
if not exist "%ROOT%.venv\Scripts\python.exe" (
  echo Backend environment not found. Run setup-backend-windows.bat first.
  pause
  exit /b 1
)
cd /d "%ROOT%backend"
echo Starting HOSTEL 360 API with MongoDB...
"%ROOT%.venv\Scripts\python.exe" -m uvicorn main:app --host 127.0.0.1 --port 8000 --reload
pause
