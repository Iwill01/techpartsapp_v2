# Elastic Beanstalk Deployment Checklist ✅

## Files to Upload to Elastic Beanstalk

### ✅ Required Files (Will be uploaded):
```
├── .ebextensions/           # EB configuration
├── .platform/              # EB hooks
├── client/                  # Frontend source
├── server/                  # Backend source
├── shared/                  # Shared schemas
├── package.json            # Dependencies & scripts
├── package-lock.json       # Lock file
├── Procfile               # Process definition
├── tsconfig.json          # TypeScript config
├── vite.config.ts         # Build config
├── tailwind.config.ts     # Styling config
├── postcss.config.js      # CSS processing
├── components.json        # UI components config
├── drizzle.config.ts      # Database config
└── buildspec.yml          # Build specification
```

### ❌ Excluded Files (In .ebignore):
```
├── node_modules/          # Will be installed on server
├── .git/                  # Version control
├── .env*                  # Environment files
├── *.md                   # Documentation
├── docker-compose.yml     # Docker files
├── Dockerfile            
├── init.sql              # Database init (use RDS)
├── dist/                 # Build output (generated)
├── .replit               # Replit specific
└── security-middleware.js # Not needed for EB
```

## Pre-Deployment Checklist

### 1. ✅ Package.json Configuration
- [x] Build dependencies moved to `dependencies`
- [x] `postinstall` script added
- [x] `start` script points to built file
- [x] Node.js version compatible (18.x)

### 2. ✅ Environment Configuration
- [x] `.ebextensions/` folder created
- [x] Node.js runtime configured
- [x] Environment variables set
- [x] Database configuration ready
- [x] Nginx optimization enabled
- [x] HTTPS redirect configured

### 3. ✅ Application Configuration
- [x] Health check endpoint (`/health`) added
- [x] Port 8080 configured
- [x] Static files path configured
- [x] Database URL supports both MySQL/PostgreSQL

### 4. ✅ Build Configuration
- [x] Vite build outputs to `dist/public`
- [x] Server builds to `dist/index.js`
- [x] TypeScript compilation configured
- [x] Tailwind CSS processing enabled

## Deployment Commands

### Quick Deploy (Recommended):
```bash
# 1. Initialize EB
eb init

# 2. Create environment with database
eb create production --database

# 3. Set environment variables
eb setenv NODE_ENV=production PORT=8080 SESSION_SECRET=your-secret-key

# 4. Deploy
eb deploy

# 5. Open application
eb open
```

### Manual Deploy Steps:
```bash
# Install EB CLI
pip install awsebcli

# Configure AWS
aws configure

# Initialize project
eb init
# - Region: us-east-1
# - Application: techgears-pro
# - Platform: Node.js 18
# - SSH: Yes

# Create environment
eb create production --database
# - Environment: production
# - Load balancer: Application
# - Database: MySQL 8.0

# Set variables
eb setenv NODE_ENV=production
eb setenv PORT=8080
eb setenv SESSION_SECRET=your-super-secret-key
eb setenv ALLOWED_ORIGINS=https://yourdomain.com

# Deploy
eb deploy
```

## Post-Deployment Verification

### 1. Check Application Health
```bash
eb health
eb status
```

### 2. Test Endpoints
- Health check: `https://your-app.region.elasticbeanstalk.com/health`
- API endpoints: `https://your-app.region.elasticbeanstalk.com/api/products`
- Frontend: `https://your-app.region.elasticbeanstalk.com/`

### 3. Monitor Logs
```bash
eb logs
eb logs --stream
```

## Environment Variables to Set

| Variable | Value | Description |
|----------|-------|-------------|
| `NODE_ENV` | `production` | Environment mode |
| `PORT` | `8080` | Application port (required) |
| `SESSION_SECRET` | `your-secret-key` | Session encryption |
| `DATABASE_URL` | Auto-set by RDS | Database connection |
| `ALLOWED_ORIGINS` | `https://yourdomain.com` | CORS origins |

## Troubleshooting

### Common Issues:
1. **Build fails**: Check `eb logs` for npm install errors
2. **App won't start**: Verify PORT=8080 is set
3. **Database connection**: Check RDS security groups
4. **Static files not loading**: Verify build output path

### Debug Commands:
```bash
eb ssh                    # SSH into instance
eb config                 # Edit configuration
eb printenv               # View environment variables
eb logs --all             # Download all logs
```

## File Size Optimization

Total upload size should be < 512MB:
- Source code: ~50MB
- No node_modules (excluded)
- No documentation (excluded)
- No Docker files (excluded)

## Security Notes

- Environment variables are encrypted at rest
- RDS database in private subnet
- HTTPS redirect enabled
- Session secrets properly configured
- CORS origins restricted in production

## Ready to Deploy! 🚀

Your project is now optimized for Elastic Beanstalk deployment with:
- ✅ Minimal file upload size
- ✅ Proper build configuration
- ✅ Production-ready settings
- ✅ Database integration
- ✅ Security configurations