@echo off
echo Setting up Amazon Q CLI Access
echo ===============================

echo.
echo Checking for AWS CLI...
aws --version >nul 2>&1
if %errorlevel% == 0 (
    echo ✅ AWS CLI found
    goto :configure_aws
) else (
    echo ❌ AWS CLI not found
    goto :install_aws_cli
)

:install_aws_cli
echo.
echo Installing AWS CLI v2...
echo Downloading installer...
curl -o AWSCLIV2.msi https://awscli.amazonaws.com/AWSCLIV2.msi
if %errorlevel% == 0 (
    echo Starting installation...
    msiexec.exe /i AWSCLIV2.msi /quiet
    echo ✅ AWS CLI installed
    del AWSCLIV2.msi
) else (
    echo ❌ Download failed. Please install manually:
    echo https://awscli.amazonaws.com/AWSCLIV2.msi
    start https://awscli.amazonaws.com/AWSCLIV2.msi
    pause
    exit /b 1
)

:configure_aws
echo.
echo Configuring AWS CLI...
echo Please enter your AWS credentials:
aws configure

echo.
echo Testing AWS connection...
aws sts get-caller-identity >nul 2>&1
if %errorlevel__ == 0 (
    echo ✅ AWS configured successfully
) else (
    echo ❌ AWS configuration failed
    echo Please run: aws configure
    pause
    exit /b 1
)

echo.
echo 🎉 Amazon Q CLI is ready!
echo.
echo Available commands:
echo   aws q ask "your question"
echo   aws q code-suggest --language javascript
echo   aws q explain --file filename.js
echo.
echo Example usage:
echo   aws q ask "How to deploy Node.js to Elastic Beanstalk?"
echo.
echo Alternative: Use AWS CloudShell (no installation needed)
echo https://console.aws.amazon.com/cloudshell/
echo.
pause