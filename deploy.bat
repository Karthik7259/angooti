@echo off
REM Angooti Booking System - Deployment Helper (Windows)

title Angooti Booking System - Deployment
cls

echo.
echo ========================================
echo Angooti Booking System - Deployment
echo ========================================
echo.

:menu
cls
echo.
echo Choose deployment option:
echo.
echo 1. Check Node.js installation
echo 2. Install dependencies (npm install)
echo 3. Create .env configuration file
echo 4. Test local setup
echo 5. Run locally (frontend + backend)
echo 6. Deploy to Vercel
echo 7. Deploy to Netlify
echo 8. View documentation
echo 9. Exit
echo.

set /p choice="Enter your choice (1-9): "

if "%choice%"=="1" goto check_node
if "%choice%"=="2" goto install_deps
if "%choice%"=="3" goto create_env
if "%choice%"=="4" goto test_local
if "%choice%"=="5" goto run_local
if "%choice%"=="6" goto deploy_vercel
if "%choice%"=="7" goto deploy_netlify
if "%choice%"=="8" goto view_docs
if "%choice%"=="9" goto exit_script
goto invalid

:check_node
cls
echo.
echo Checking Node.js installation...
where node >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] Node.js is installed
    node --version
    npm --version
) else (
    echo [ERROR] Node.js not found
    echo Download from: https://nodejs.org/
    pause
)
goto menu

:install_deps
cls
echo.
echo Installing npm dependencies...
echo.
npm install
if %errorlevel% equ 0 (
    echo [OK] Dependencies installed successfully
) else (
    echo [ERROR] Installation failed
)
pause
goto menu

:create_env
cls
echo.
if exist ".env" (
    echo [WARNING] .env file already exists
    pause
    goto menu
)

echo Creating .env file...
(
    echo # Server Configuration
    echo PORT=3000
    echo NODE_ENV=development
    echo.
    echo # Razorpay Payment Keys
    echo RAZORPAY_KEY_ID=rzp_test_XXXXXXXXXXXXXXXX
    echo RAZORPAY_KEY_SECRET=XXXXXXXXXXXXXXXX
    echo.
    echo # Optional: Database
    echo MONGODB_URI=mongodb+srv://user:password@cluster.mongodb.net/angooti
    echo.
    echo # Optional: Email
    echo GMAIL_USER=your@gmail.com
    echo GMAIL_PASSWORD=your_app_password
) > .env

echo [OK] .env file created
echo [WARNING] Update with your Razorpay keys!
pause
goto menu

:test_local
cls
echo.
echo Testing local setup...
echo.

echo Checking Node.js...
node --version >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] Node.js available
) else (
    echo [ERROR] Node.js not installed
    pause
    goto menu
)

echo Checking npm...
npm --version >nul 2>nul
if %errorlevel% equ 0 (
    echo [OK] npm available
) else (
    echo [ERROR] npm not installed
    pause
    goto menu
)

echo Checking port 3000...
netstat -ano | findstr ":3000" >nul
if %errorlevel% equ 0 (
    echo [WARNING] Port 3000 already in use
) else (
    echo [OK] Port 3000 available
)

echo Checking port 8000...
netstat -ano | findstr ":8000" >nul
if %errorlevel% equ 0 (
    echo [WARNING] Port 8000 already in use
) else (
    echo [OK] Port 8000 available
)

echo.
echo Setup test complete!
pause
goto menu

:run_local
cls
echo.
echo Starting local development environment...
echo.
echo Frontend: http://localhost:8000
echo Backend: http://localhost:3000
echo.
echo Starting backend server...
echo.

start cmd /k "npm start"

timeout /t 2 /nobreak

echo.
echo In another terminal, run:
echo   python -m http.server 8000
echo.
echo Or if using Node.js http-server:
echo   npm install -g http-server
echo   http-server -p 8000
echo.

pause
goto menu

:deploy_vercel
cls
echo.
echo Deploying to Vercel...
echo.

where vercel >nul 2>nul
if %errorlevel% neq 0 (
    echo Installing Vercel CLI...
    npm install -g vercel
)

echo.
echo Follow the prompts below:
echo.
vercel

pause
goto menu

:deploy_netlify
cls
echo.
echo Deploying to Netlify...
echo.

where netlify >nul 2>nul
if %errorlevel% neq 0 (
    echo Installing Netlify CLI...
    npm install -g netlify-cli
)

echo.
echo Follow the prompts below:
echo.
netlify deploy

pause
goto menu

:view_docs
cls
echo.
echo === DOCUMENTATION FILES ===
echo.
echo QUICK_START.md
echo   - Deploy in 5 minutes
echo   - Test with Razorpay test cards
echo   - Frontend + Backend deployment
echo.
echo HOSTING_GUIDE.md
echo   - All hosting providers
echo   - Free vs. paid options
echo   - Step-by-step setup
echo.
echo BACKEND_SETUP.md
echo   - Backend configuration
echo   - Environment variables
echo   - API endpoints
echo   - Database integration
echo.
echo PROJECT_SUMMARY.md
echo   - Project overview
echo   - File structure
echo   - Feature list
echo   - Deployment workflow
echo.

pause
goto menu

:invalid
cls
echo.
echo [ERROR] Invalid choice. Please select 1-9.
echo.
pause
goto menu

:exit_script
cls
echo.
echo Thank you for using Angooti Booking System!
echo.
echo Next steps:
echo   1. Read QUICK_START.md
echo   2. Get Razorpay keys from https://dashboard.razorpay.com
echo   3. Update .env file
echo   4. Deploy to Vercel or Netlify
echo.
timeout /t 3 /nobreak
exit /b
