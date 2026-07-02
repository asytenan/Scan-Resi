@echo off
title ResiScan
cd /d "%~dp0"

if not exist "node_modules" (
  echo Menyiapkan ResiScan untuk pertama kali...
  call npm install
)

start "" "http://localhost:5173"
echo.
echo ResiScan aktif di http://localhost:5173
echo Jangan tutup jendela ini selama aplikasi digunakan.
echo.
call npm run dev -- --host 0.0.0.0
