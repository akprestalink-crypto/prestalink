@echo off
setlocal EnableExtensions
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo [PrestaLink] Node.js not found in PATH.
  echo Install LTS from https://nodejs.org then close and reopen Command Prompt ^(or Cursor^).
  pause
  exit /b 1
)

echo [PrestaLink] Using: 
where node
node -v
npm -v
echo.

if not exist "backend\.env" (
  echo [PrestaLink] Creating backend\.env from .env.example ...
  copy /Y "backend\.env.example" "backend\.env" >nul
)

if not exist "frontend\.env.local" (
  echo [PrestaLink] Creating frontend\.env.local ...
  > "frontend\.env.local" echo NEXT_PUBLIC_API_URL=http://localhost:5000/api
)

if not exist "backend\node_modules\" (
  echo [PrestaLink] npm install in backend ^(first run^)...
  pushd backend
  call npm install
  if errorlevel 1 popd & pause & exit /b 1
  popd
)

if not exist "frontend\node_modules\" (
  echo [PrestaLink] npm install in frontend ^(first run^)...
  pushd frontend
  call npm install
  if errorlevel 1 popd & pause & exit /b 1
  popd
)

echo [PrestaLink] Starting API on port 5000 ...
start "PrestaLink API" /D "%~dp0backend" cmd /k npm run dev

timeout /t 2 /nobreak >nul

echo [PrestaLink] Starting web on port 3000 ...
start "PrestaLink Web" /D "%~dp0frontend" cmd /k npm run dev

echo.
echo [PrestaLink] Open in browser: http://localhost:3000
echo [PrestaLink] API health:     http://localhost:5000/api/health
echo.
echo Two extra windows were opened. Close them to stop the servers.
pause
