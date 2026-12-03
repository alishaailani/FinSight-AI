@echo off
echo ==========================================
echo FinSight AI - Windows Setup
echo ==========================================
cd backend
py -3.11 -m venv .venv
call .venv\Scripts\activate
pip install -r requirements.txt
if not exist .env copy .env.example .env
python seed.py
deactivate
cd ..\frontend
npm install
echo.
echo Setup complete. Open two terminals and run:
echo START_BACKEND.bat
echo START_FRONTEND.bat
echo.
pause
