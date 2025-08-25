# Deploy to Elastic Beanstalk WITHOUT EB CLI

## Method 1: AWS Console (Web Interface)

### Step 1: Create ZIP Package
```bash
# Create deployment package (exclude unnecessary files)
# Windows PowerShell:
Compress-Archive -Path * -DestinationPath techgears-pro.zip -Exclude node_modules,.git,*.md,.env*,docker-compose.yml,Dockerfile

# Or manually:
# 1. Select all files EXCEPT: node_modules, .git, *.md, .env*, docker-compose.yml
# 2. Right-click > Send to > Compressed folder
# 3. Name it: techgears-pro.zip
```

### Step 2: Deploy via AWS Console
1. **Go to AWS Console**: https://console.aws.amazon.com/
2. **Search for "Elastic Beanstalk"**
3. **Create Application**:
   - Application name: `techgears-pro`
   - Platform: `Node.js`
   - Platform version: `Node.js 18 running on 64bit Amazon Linux 2023`
4. **Upload Code**: Select `techgears-pro.zip`
5. **Create Environment**:
   - Environment name: `production`
   - Domain: `techgears-pro-prod` (or available name)

### Step 3: Configure Environment Variables
1. **Go to Configuration > Software**
2. **Add Environment Properties**:
   ```
   NODE_ENV = production
   PORT = 8080
   SESSION_SECRET = your-super-secret-key-here
   ALLOWED_ORIGINS = *
   ```

### Step 4: Add Database (Optional)
1. **Go to Configuration > Database**
2. **Enable RDS**:
   - Engine: MySQL 8.0
   - Instance class: db.t3.micro
   - Username: admin
   - Password: [secure password]
   - Database name: ebdb

## Method 2: AWS CLI (Alternative to EB CLI)

### Install AWS CLI v2:
```bash
# Windows - Download and install:
# https://awscli.amazonaws.com/AWSCLIV2.msi

# Configure AWS
aws configure
```

### Deploy using AWS CLI:
```bash
# Create application
aws elasticbeanstalk create-application --application-name techgears-pro

# Create application version
aws elasticbeanstalk create-application-version \
  --application-name techgears-pro \
  --version-label v1.0 \
  --source-bundle S3Bucket=your-bucket,S3Key=techgears-pro.zip

# Create environment
aws elasticbeanstalk create-environment \
  --application-name techgears-pro \
  --environment-name production \
  --version-label v1.0 \
  --solution-stack-name "64bit Amazon Linux 2023 v6.0.0 running Node.js 18"
```

## Method 3: GitHub Actions (Automated)

### Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Elastic Beanstalk

on:
  push:
    branches: [ main ]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '18'
        
    - name: Install dependencies
      run: npm ci
      
    - name: Build application
      run: npm run build
      
    - name: Deploy to EB
      uses: einaregilsson/beanstalk-deploy@v21
      with:
        aws_access_key: ${{ secrets.AWS_ACCESS_KEY_ID }}
        aws_secret_key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
        application_name: techgears-pro
        environment_name: production
        version_label: ${{ github.sha }}
        region: us-east-1
        deployment_package: .
```

## Method 4: VS Code Extension

### Install AWS Toolkit:
1. **Install Extension**: "AWS Toolkit" in VS Code
2. **Configure AWS Credentials**
3. **Right-click project** > Deploy to AWS
4. **Select Elastic Beanstalk**

## Method 5: Docker + AWS CLI

### Create deployment script:
```bash
# Use AWS CLI in Docker
docker run --rm -it \
  -v ~/.aws:/root/.aws \
  -v $(pwd):/aws \
  amazon/aws-cli \
  elasticbeanstalk create-application --application-name techgears-pro
```

## Quick Deployment Checklist:

### ✅ Files to Include in ZIP:
- `.ebextensions/` (EB configuration)
- `.platform/` (Build hooks)
- `client/` (Frontend source)
- `server/` (Backend source)
- `shared/` (Shared code)
- `package.json` & `package-lock.json`
- `Procfile`
- `tsconfig.json`
- `vite.config.ts`
- `tailwind.config.ts`
- `postcss.config.js`
- `components.json`
- `drizzle.config.ts`

### ❌ Files to Exclude:
- `node_modules/`
- `.git/`
- `*.md` files
- `.env*` files
- `docker-compose.yml`
- `Dockerfile`
- `dist/` (will be built on server)

## Environment Variables to Set:

| Variable | Value |
|----------|-------|
| `NODE_ENV` | `production` |
| `PORT` | `8080` |
| `SESSION_SECRET` | `your-secret-key` |
| `ALLOWED_ORIGINS` | `*` or your domain |

## Post-Deployment:

1. **Check Health**: Go to EB Console > Health
2. **View Logs**: EB Console > Logs > Request Logs
3. **Test Application**: Click environment URL
4. **Monitor**: CloudWatch metrics automatically enabled

## Troubleshooting:

### Application Won't Start:
- Check logs in EB Console
- Verify PORT=8080 is set
- Ensure package.json has correct start script

### Build Failures:
- Check if all build dependencies are in `dependencies` (not `devDependencies`)
- Verify Node.js version compatibility

### Database Connection:
- Set DATABASE_URL environment variable
- Check RDS security groups allow connections

This method works without installing any CLI tools locally!