@echo off
echo 🚀 Deploy TechGearsPro to AWS (No EB CLI Required)
echo ================================================

echo.
echo Step 1: Building application...
call npm run build
if %errorlevel% neq 0 (
    echo ❌ Build failed
    pause
    exit /b 1
)

echo.
echo Step 2: Creating deployment package...
call create-deployment-zip.bat

echo.
echo Step 3: Opening AWS Console...
start https://console.aws.amazon.com/elasticbeanstalk/

echo.
echo 📋 DEPLOYMENT INSTRUCTIONS:
echo ===========================
echo.
echo 1. In AWS Console:
echo    - Click "Create Application"
echo    - Name: techgears-pro
echo    - Platform: Node.js 18
echo    - Upload: techgears-pro.zip
echo.
echo 2. Set Environment Variables:
echo    - NODE_ENV = production
echo    - PORT = 8080
echo    - SESSION_SECRET = your-secret-key
echo.
echo 3. Optional: Add MySQL Database
echo    - Engine: MySQL 8.0
echo    - Instance: db.t3.micro
echo.
echo ✅ Your deployment package is ready: techgears-pro.zip
echo.
pause