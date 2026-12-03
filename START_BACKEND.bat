@echo off
cd backend
call .venv\Scripts\activate
if not exist .env copy .env.example .env
python seed.py
uvicorn app.main:app --reload
