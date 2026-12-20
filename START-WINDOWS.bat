@echo off
setlocal
cd /d "%~dp0"
if not exist package.json (
 echo Extract the entire ZIP first and keep this file next to package.json.
 pause
 exit /b 1
)
where npm.cmd >nul 2>nul
if errorlevel 1 (
 echo Install Node.js 24 from https://nodejs.org and reopen this file.
 pause
 exit /b 1
)
if not exist ".env.local" copy ".env.example" ".env.local" >nul
if not exist "node_modules\next\package.json" (
 call npm.cmd ci
 if errorlevel 1 goto fail
)
echo Open the Local link printed below. Keep this window open.
call npm.cmd run dev
if errorlevel 1 goto fail
exit /b 0
:fail
echo Check the FIRST error above. Do not share keys or connection strings.
pause
exit /b 1
