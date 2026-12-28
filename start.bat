@echo off
echo ========================================
echo   AI Career Platform - Starting Up
echo ========================================
echo.

echo [1/2] Starting Backend (FastAPI)...
start "AI Career Platform - Backend" cmd /k "cd backend && pip install -r requirements.txt && python -m uvicorn app.main:app --reload --host 0.0.0.0 --port 8000"

timeout /t 4 /nobreak >nul

echo [2/2] Starting Frontend (React/Vite)...
start "AI Career Platform - Frontend" cmd /k "cd frontend && npm install && npm run dev"

echo.
echo ========================================
echo   Platform URLs:
echo   Backend API:  http://localhost:8000
echo   API Docs:     http://localhost:8000/api/docs
echo   Frontend App: http://localhost:3000
echo.
echo   Demo Accounts:
echo   Student: demo@student.com / Demo@123
echo   Admin:   admin@careerplatform.com / Admin@123
echo ========================================
echo.
pause
