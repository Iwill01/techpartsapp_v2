@echo off
echo 🚀 Push TechGearsPro to GitHub
echo ==============================

echo.
echo Checking for Git...
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Git not found. Installing Git...
    start https://git-scm.com/download/win
    echo Please install Git and run this script again.
    pause
    exit /b 1
)

echo ✅ Git found

echo.
echo Step 1: Initialize Git repository...
if not exist .git (
    git init
    echo ✅ Git repository initialized
) else (
    echo ✅ Git repository already exists
)

echo.
echo Step 2: Add all files...
git add .
echo ✅ Files added to staging

echo.
echo Step 3: Create initial commit...
git commit -m "Initial commit: TechGearsPro e-commerce application with AWS deployment setup"
echo ✅ Initial commit created

echo.
echo Step 4: GitHub repository setup...
echo.
echo Please create a new repository on GitHub:
echo 1. Go to: https://github.com/new
echo 2. Repository name: TechGearsPro
echo 3. Description: E-commerce application for tech products
echo 4. Make it Public or Private
echo 5. DO NOT initialize with README (we have files already)
echo 6. Click "Create repository"
echo.
start https://github.com/new
echo.
set /p GITHUB_URL="Enter your GitHub repository URL (e.g., https://github.com/username/TechGearsPro.git): "

if "%GITHUB_URL%"=="" (
    echo ❌ No URL provided
    pause
    exit /b 1
)

echo.
echo Step 5: Adding remote origin...
git remote add origin %GITHUB_URL%
echo ✅ Remote origin added

echo.
echo Step 6: Pushing to GitHub...
git branch -M main
git push -u origin main

if %errorlevel% == 0 (
    echo.
    echo 🎉 Successfully pushed to GitHub!
    echo.
    echo Your repository: %GITHUB_URL%
    echo.
    echo Next steps:
    echo 1. Your code is now on GitHub
    echo 2. You can deploy from GitHub to AWS
    echo 3. Set up GitHub Actions for CI/CD
    echo.
    start %GITHUB_URL%
) else (
    echo.
    echo ❌ Push failed. This might be due to:
    echo 1. Authentication issues - set up GitHub CLI or SSH keys
    echo 2. Repository doesn't exist
    echo 3. Network issues
    echo.
    echo Manual steps:
    echo 1. git remote add origin %GITHUB_URL%
    echo 2. git branch -M main  
    echo 3. git push -u origin main
)

echo.
pause