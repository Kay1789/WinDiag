@echo off
setlocal
cd /d "%~dp0"

echo ====================================
echo           WinDiag Launcher
echo ====================================

where py >nul 2>nul
if errorlevel 1 (
    echo ERROR: Python Launcher was not found.
    echo Install Python 3 and enable the Python Launcher.
    pause
    exit /b 1
)

where swipl >nul 2>nul
if errorlevel 1 (
    echo ERROR: SWI-Prolog was not found in PATH.
    echo Install SWI-Prolog, then reopen this terminal.
    pause
    exit /b 1
)

if not exist ".venv\Scripts\python.exe" (
    echo Creating Python virtual environment...
    py -3 -m venv .venv
    if errorlevel 1 (
        echo ERROR: Could not create the virtual environment.
        pause
        exit /b 1
    )
)

echo Installing/checking Python dependencies...
".venv\Scripts\python.exe" -m pip install --upgrade pip
if errorlevel 1 goto :failed
".venv\Scripts\python.exe" -m pip install -r requirements.txt
if errorlevel 1 goto :failed

if not exist ".env" (
    echo.
    echo No .env file found.
    copy ".env.example" ".env" >nul
    echo Created .env from .env.example.
    echo Open .env, add your GEMINI_API_KEY, then run this launcher again.
    pause
    exit /b 1
)

echo.
echo Starting WinDiag...
".venv\Scripts\python.exe" -m streamlit run app.py
goto :eof

:failed
echo.
echo ERROR: Dependency installation failed.
pause
exit /b 1
