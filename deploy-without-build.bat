@echo off
echo 🚀 Deploy TechGearsPro (Source Code Only)
echo ========================================

echo.
echo Creating deployment package without build...
echo (Build will happen on AWS server)

powershell -Command "& {
    Write-Host 'Creating ZIP package...'
    $exclude = @('node_modules', '.git', '*.md', '.env*', 'docker-compose.yml', 'Dockerfile', '.replit', 'security-middleware.js', 'init.sql', 'dist', 'build')
    
    Get-ChildItem -Path . -Recurse | Where-Object { 
        $item = $_
        $shouldExclude = $false
        foreach ($pattern in $exclude) {
            if ($item.Name -like $pattern -or $item.FullName -like '*\' + $pattern + '\*') {
                $shouldExclude = $true
                break
            }
        }
        -not $shouldExclude -and -not $item.PSIsContainer
    } | Compress-Archive -DestinationPath 'techgears-pro-source.zip' -Force
    
    Write-Host 'Package created: techgears-pro-source.zip'
}"

if exist techgears-pro-source.zip (
    echo ✅ Source package created: techgears-pro-source.zip
    echo.
    echo 📦 Package includes:
    echo    ✅ Source code (client/, server/, shared/)
    echo    ✅ Configuration files
    echo    ✅ package.json (dependencies)
    echo    ✅ Build scripts (will run on AWS)
    echo.
    echo 🚀 Opening AWS Console...
    start https://console.aws.amazon.com/elasticbeanstalk/
    echo.
    echo 📋 DEPLOYMENT STEPS:
    echo ===================
    echo 1. Create Application: "techgears-pro"
    echo 2. Platform: Node.js 18
    echo 3. Upload: techgears-pro-source.zip
    echo 4. Environment Variables:
    echo    - NODE_ENV = production
    echo    - PORT = 8080
    echo    - SESSION_SECRET = your-secret-key
    echo.
    echo ⚠️  Build will happen automatically on AWS
    echo    (postinstall script runs npm run build)
) else (
    echo ❌ Failed to create package
    echo.
    echo Manual steps:
    echo 1. Select all files except: node_modules, .git, *.md, .env*
    echo 2. Right-click > Send to > Compressed folder
    echo 3. Name: techgears-pro-source.zip
    echo 4. Upload to AWS Console
)

echo.
pause