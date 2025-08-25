@echo off
echo Creating Elastic Beanstalk Deployment Package
echo =============================================

echo.
echo Cleaning up previous builds...
if exist techgears-pro.zip del techgears-pro.zip
if exist dist rmdir /s /q dist

echo.
echo Building application...
call npm run build
if %errorlevel% neq 0 (
    echo ❌ Build failed. Please fix errors and try again.
    pause
    exit /b 1
)

echo.
echo Creating deployment ZIP (excluding unnecessary files)...

powershell -Command "& {
    $exclude = @('node_modules', '.git', '*.md', '.env*', 'docker-compose.yml', 'Dockerfile', '.replit', 'security-middleware.js', 'init.sql')
    $files = Get-ChildItem -Path . -Recurse | Where-Object { 
        $item = $_
        $shouldExclude = $false
        foreach ($pattern in $exclude) {
            if ($item.Name -like $pattern -or $item.FullName -like '*\' + $pattern + '\*') {
                $shouldExclude = $true
                break
            }
        }
        -not $shouldExclude -and -not $item.PSIsContainer
    }
    $files | Compress-Archive -DestinationPath 'techgears-pro.zip' -Force
}"

if exist techgears-pro.zip (
    echo ✅ Deployment package created: techgears-pro.zip
    echo.
    echo 📦 Package contents:
    echo    ✅ .ebextensions/ (EB configuration)
    echo    ✅ .platform/ (Build hooks)
    echo    ✅ client/ (Frontend source)
    echo    ✅ server/ (Backend source)
    echo    ✅ shared/ (Shared code)
    echo    ✅ package.json
    echo    ✅ Procfile
    echo    ✅ Config files
    echo.
    echo 🚀 Next steps:
    echo 1. Go to AWS Console: https://console.aws.amazon.com/elasticbeanstalk/
    echo 2. Create Application: "techgears-pro"
    echo 3. Upload: techgears-pro.zip
    echo 4. Set environment variables:
    echo    - NODE_ENV = production
    echo    - PORT = 8080
    echo    - SESSION_SECRET = your-secret-key
    echo.
    echo Opening AWS Console...
    start https://console.aws.amazon.com/elasticbeanstalk/
) else (
    echo ❌ Failed to create ZIP package
    echo Try creating manually:
    echo 1. Select all files except: node_modules, .git, *.md, .env*
    echo 2. Right-click > Send to > Compressed folder
    echo 3. Name it: techgears-pro.zip
)

echo.
pause