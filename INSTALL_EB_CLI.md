# Fix EB CLI Installation Issues

## Method 1: Install Python First (Recommended)

### Windows:
```bash
# Download Python from python.org
# OR install via Microsoft Store
# OR use Chocolatey
choco install python

# Verify installation
python --version
pip --version
```

### Install EB CLI with Virtual Environment:
```bash
# Create virtual environment
python -m venv eb-venv

# Activate virtual environment
# Windows:
eb-venv\Scripts\activate
# macOS/Linux:
source eb-venv/bin/activate

# Install EB CLI
pip install awsebcli

# Verify installation
eb --version
```

## Method 2: Use AWS CLI v2 (Alternative)

### Install AWS CLI v2:
```bash
# Windows - Download installer
https://awscli.amazonaws.com/AWSCLIV2.msi

# macOS
curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
sudo installer -pkg AWSCLIV2.pkg -target /

# Linux
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
```

### Configure AWS:
```bash
aws configure
# Enter: Access Key, Secret Key, Region (us-east-1), Format (json)
```

## Method 3: Use Docker (No Python needed)

### Create EB CLI Docker container:
```bash
# Pull AWS CLI image
docker pull amazon/aws-cli

# Create alias for eb command
# Windows (PowerShell):
function eb { docker run --rm -it -v ${PWD}:/aws -v ~/.aws:/root/.aws amazon/aws-cli eb $args }

# macOS/Linux:
alias eb='docker run --rm -it -v "$PWD":/aws -v ~/.aws:/root/.aws amazon/aws-cli eb'
```

## Method 4: Use AWS Console (Web-based)

### Deploy via AWS Console:
1. Go to AWS Elastic Beanstalk Console
2. Create Application: "techgears-pro"
3. Create Environment: "production"
4. Upload ZIP file of your project
5. Configure environment variables in console

### Create deployment ZIP:
```bash
# Exclude unnecessary files
zip -r techgears-pro.zip . -x "node_modules/*" ".git/*" "*.md" ".env*" "docker-compose.yml"
```

## Method 5: Fix Python PATH Issues

### Windows PATH Fix:
```bash
# Add Python to PATH manually
# 1. Find Python installation: C:\Users\[username]\AppData\Local\Programs\Python\Python3x\
# 2. Add to System PATH:
#    - C:\Users\[username]\AppData\Local\Programs\Python\Python3x\
#    - C:\Users\[username]\AppData\Local\Programs\Python\Python3x\Scripts\

# OR use py launcher
py --version
py -m pip install awsebcli
```

## Quick Test Commands:

```bash
# Test Python
python --version
# OR
py --version

# Test pip
pip --version
# OR
py -m pip --version

# Test EB CLI after installation
eb --version

# Test AWS CLI
aws --version
```

## Troubleshooting:

### Error: "Python not found"
- Install Python from python.org
- Add Python to system PATH
- Use `py` command instead of `python`

### Error: "pip not found"
- Use `python -m pip` instead of `pip`
- Reinstall Python with pip option checked

### Error: "Permission denied"
- Run as Administrator (Windows)
- Use `sudo` (macOS/Linux)
- Use virtual environment

### Error: "SSL Certificate"
```bash
pip install --trusted-host pypi.org --trusted-host pypi.python.org --trusted-host files.pythonhosted.org awsebcli
```

## Alternative: Use AWS CloudShell

1. Go to AWS Console
2. Open CloudShell (top right)
3. EB CLI is pre-installed
4. Upload your project files
5. Run deployment commands

## Recommended Solution:

1. **Install Python 3.9+** from python.org
2. **Create virtual environment**
3. **Install EB CLI in virtual environment**
4. **Keep virtual environment activated** during deployment

This ensures clean installation without system conflicts.