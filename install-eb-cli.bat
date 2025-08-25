@echo off
echo Installing AWS EB CLI - Multiple Methods
echo ========================================

echo.
echo Method 1: Check if Python is installed
python --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Python found
    goto :install_eb
) else (
    echo ❌ Python not found
)

py --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ Python launcher found
    goto :install_eb_py
) else (
    echo ❌ Python launcher not found
)

echo.
echo Method 2: Install Python first
echo Please install Python from: https://python.org/downloads/
echo Make sure to check "Add Python to PATH" during installation
echo.
echo After installing Python, run this script again.
pause
exit /b 1

:install_eb
echo.
echo Creating virtual environment...
python -m venv eb-venv
if %errorlevel% neq 0 (
    echo ❌ Failed to create virtual environment
    goto :manual_install
)

echo Activating virtual environment...
call eb-venv\Scripts\activate.bat

echo Installing AWS EB CLI...
pip install awsebcli
if %errorlevel% == 0 (
    echo ✅ EB CLI installed successfully
    eb --version
    goto :success
) else (
    echo ❌ Failed to install EB CLI
    goto :manual_install
)

:install_eb_py
echo.
echo Creating virtual environment with py launcher...
py -m venv eb-venv
if %errorlevel% neq 0 (
    echo ❌ Failed to create virtual environment
    goto :manual_install
)

echo Activating virtual environment...
call eb-venv\Scripts\activate.bat

echo Installing AWS EB CLI...
py -m pip install awsebcli
if %errorlevel% == 0 (
    echo ✅ EB CLI installed successfully
    eb --version
    goto :success
) else (
    echo ❌ Failed to install EB CLI
    goto :manual_install
)

:manual_install
echo.
echo ⚠️ Automatic installation failed. Try manual installation:
echo.
echo 1. Install Python from: https://python.org/downloads/
echo 2. Open new Command Prompt as Administrator
echo 3. Run: python -m pip install awsebcli
echo 4. Or try: pip install --user awsebcli
echo.
echo Alternative: Use AWS CloudShell (no installation needed)
echo Go to AWS Console > CloudShell
pause
exit /b 1

:success
echo.
echo 🎉 Installation successful!
echo.
echo Next steps:
echo 1. Configure AWS: aws configure
echo 2. Initialize EB: eb init
echo 3. Deploy: eb create production --database
echo.
echo To activate EB CLI in future sessions:
echo call eb-venv\Scripts\activate.bat
echo.
pause