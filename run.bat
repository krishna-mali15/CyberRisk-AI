@echo off
title CyberRisk AI Platform Launcher
cd /d "%~dp0"

echo ========================================================
echo         CyberRisk AI - Vulnerability Management
echo ========================================================
echo.
echo [1/2] Verifying and Initializing Database...
python -m database.init_db
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Database initialization failed.
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo [2/2] Launching Streamlit Frontend...
echo Access the UI at: http://localhost:8501
echo.
python -m streamlit run app.py
pause
