@echo off
REM Luxury Racing Simulator — one-command update + deploy (Windows)
REM Usage:
REM   deploy.bat "Add a new car"
REM   deploy.bat
REM Vercel then auto-deploys — no manual deploy needed.
cd /d "%~dp0"
set "MSG=%~1"
if "%MSG%"=="" set "MSG=Update Luxury Racing Simulator"
git add .
git diff --cached --quiet
if %ERRORLEVEL%==0 (
  echo Nothing to commit — no changes found.
  pause
  exit /b 0
)
git commit -m "%MSG%"
git push
echo.
echo Pushed. Vercel will auto-deploy from main — check the Vercel dashboard for the live URL.
pause
