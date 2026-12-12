@echo off
echo JAWAHIR - one-command publish
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Get it from https://nodejs.org (LTS^), then run this again.
  pause
  exit /b 1
)
echo Node found:
node -v
echo.
echo Opening Vercel login in your browser. Approve it, then come back here.
call npx --yes vercel@latest login
echo.
echo Deploying to production...
call npx --yes vercel@latest deploy --prod --yes
echo.
echo Done. The https link above is your live site.
pause
