# Push TechGearsPro to GitHub

## Quick Setup (Automated)

Run the automated script:
```bash
push-to-github.bat
```

## Manual Setup

### Step 1: Install Git (if not installed)
- Download: https://git-scm.com/download/win
- Install with default settings

### Step 2: Initialize Git Repository
```bash
git init
git add .
git commit -m "Initial commit: TechGearsPro e-commerce application"
```

### Step 3: Create GitHub Repository
1. Go to: https://github.com/new
2. Repository name: `TechGearsPro`
3. Description: `E-commerce application for tech products with AWS deployment`
4. Make it **Public** or **Private**
5. **DO NOT** check "Initialize with README"
6. Click **"Create repository"**

### Step 4: Connect and Push
```bash
# Replace YOUR_USERNAME with your GitHub username
git remote add origin https://github.com/YOUR_USERNAME/TechGearsPro.git
git branch -M main
git push -u origin main
```

## Authentication Options

### Option 1: GitHub CLI (Recommended)
```bash
# Install GitHub CLI
winget install GitHub.cli

# Login
gh auth login

# Push will work automatically
```

### Option 2: Personal Access Token
1. Go to GitHub Settings > Developer settings > Personal access tokens
2. Generate new token with `repo` permissions
3. Use token as password when prompted

### Option 3: SSH Keys
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your-email@example.com"

# Add to GitHub: Settings > SSH and GPG keys
# Use SSH URL: git@github.com:username/TechGearsPro.git
```

## What Gets Pushed

### ✅ Included Files:
- All source code (`client/`, `server/`, `shared/`)
- Configuration files (`.ebextensions/`, `.platform/`)
- Package files (`package.json`, `package-lock.json`)
- Build configurations (`vite.config.ts`, `tailwind.config.ts`)
- Deployment scripts and guides

### ❌ Excluded Files (via .gitignore):
- `node_modules/`
- `.env` files
- `dist/` build output
- Log files
- OS specific files

## After Pushing to GitHub

### Benefits:
1. **Version Control**: Track all changes
2. **Backup**: Code is safely stored
3. **Collaboration**: Share with team members
4. **CI/CD**: Set up automated deployments
5. **AWS Integration**: Deploy directly from GitHub

### Next Steps:
1. **Deploy from GitHub**: Use AWS CodePipeline
2. **Set up Actions**: Automated testing and deployment
3. **Branch Protection**: Protect main branch
4. **Issues/Projects**: Track development

## GitHub Actions for AWS Deployment

Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to AWS
on:
  push:
    branches: [ main ]
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v3
    - uses: actions/setup-node@v3
      with:
        node-version: '18'
    - run: npm ci
    - run: npm run build
    - name: Deploy to EB
      uses: einaregilsson/beanstalk-deploy@v21
      with:
        aws_access_key: ${{ secrets.AWS_ACCESS_KEY_ID }}
        aws_secret_key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
        application_name: techgears-pro
        environment_name: production
        region: us-east-1
```

## Troubleshooting

### Authentication Failed:
- Use GitHub CLI: `gh auth login`
- Or create Personal Access Token
- Or set up SSH keys

### Repository Exists Error:
- Repository already exists on GitHub
- Use different name or delete existing repo

### Large Files Warning:
- Files over 100MB need Git LFS
- Check if any large files in project

Run `push-to-github.bat` for automated setup!