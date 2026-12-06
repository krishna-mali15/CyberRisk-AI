@echo off
title CyberRisk AI Backend Server
cd /d "%~dp0"

echo ========================================================
echo         CyberRisk AI - FastAPI Backend API
echo ========================================================
echo.
python scripts\run_backend.py
pause
