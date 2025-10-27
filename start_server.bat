@echo off
setlocal


where python >nul 2>nul
if errorlevel 1 (
echo [ERROR] Python is not installed. Please install Python 3.8+ from https://www.python.org/downloads/ and try again.
pause
exit /b
)


cd /d "%~dp0"

echo [INFO] Current directory: %CD%


if not exist "venv" (
echo [INFO] Creating virtual environment...
python -m venv venv
)


call venv\Scripts\activate
if errorlevel 1 (
echo [ERROR] Failed to activate virtual environment.
pause
exit /b
)


if not exist "venv_installed.lock" (
echo [INFO] Installing dependencies from requirements.txt...
pip install -r requirements.txt
echo [INFO] Dependencies installed. > venv_installed.lock
)

echo [INFO] Starting FastAPI server on http://localhost:8000 ...
uvicorn main:app --reload

pause