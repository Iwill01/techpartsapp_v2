@echo off
echo Installing Node.js (Required for TechGearsPro)
echo =============================================

echo.
echo Checking for Node.js...
node --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Node.js found
    npm --version
    goto :ready
) else (
    echo ❌ Node.js not found
)

echo.
echo Installing Node.js...
echo Downloading Node.js LTS...

curl -o nodejs.msi https://nodejs.org/dist/v18.19.0/node-v18.19.0-x64.msi
if %errorlevel__ == 0 (
    echo Installing Node.js...
    msiexec.exe /i nodejs.msi /quiet
    echo ✅ Node.js installed
    del nodejs.msi
    echo.
    echo Please restart your terminal and run this script again.
) else (
    echo ❌ Download failed. Installing manually...
    echo Opening Node.js download page...
    start https://nodejs.org/en/download/
    echo.
    echo 1. Download Node.js LTS (18.x)
    echo 2. Install with default settings
    echo 3. Restart terminal
    echo 4. Run: deploy-now.bat
)

pause
exit /b 0

:ready
echo.
echo 🎉 Node.js is ready!
echo.
echo Next step: Run deployment
echo   deploy-now.bat
echo.
pause