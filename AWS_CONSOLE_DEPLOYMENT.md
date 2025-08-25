# Deploy to AWS Elastic Beanstalk via Console (No Python Required)

## Step 1: Create Deployment Package

Run the automated script:
```bash
create-deployment-zip.bat
```

Or create manually:
1. Build the app: `npm run build`
2. Select all files EXCEPT: `node_modules`, `.git`, `*.md`, `.env*`, `docker-compose.yml`
3. Right-click > Send to > Compressed folder
4. Name it: `techgears-pro.zip`

## Step 2: Deploy via AWS Console

### 1. Go to AWS Console
- Open: https://console.aws.amazon.com/elasticbeanstalk/
- Sign in with your AWS account

### 2. Create Application
- Click **"Create Application"**
- Application name: `techgears-pro`
- Platform: **Node.js**
- Platform version: **Node.js 18 running on 64bit Amazon Linux 2023**
- Application code: **Upload your code**
- Choose file: `techgears-pro.zip`

### 3. Configure Environment
- Environment name: `production`
- Domain: `techgears-pro-prod` (or any available name)
- Click **"Create environment"**

### 4. Set Environment Variables
After environment is created:
1. Go to **Configuration** > **Software**
2. Click **"Edit"**
3. Add **Environment properties**:
   ```
   NODE_ENV = production
   PORT = 8080
   SESSION_SECRET = your-super-secret-key-change-this
   ALLOWED_ORIGINS = *
   ```
4. Click **"Apply"**

### 5. Add Database (Optional)
1. Go to **Configuration** > **Database**
2. Click **"Edit"**
3. Enable database:
   - Engine: **MySQL**
   - Engine version: **8.0.35**
   - Instance class: **db.t3.micro** (free tier)
   - Storage: **20 GB**
   - Username: `admin`
   - Password: `[create secure password]`
   - Database name: `ebdb`
4. Click **"Apply"**

## Step 3: Monitor Deployment

### Check Status:
- **Health**: Should show "Ok" (green)
- **Events**: Monitor deployment progress
- **Logs**: View application logs if issues occur

### Test Application:
- Click the **environment URL** (e.g., `techgears-pro-prod.us-east-1.elasticbeanstalk.com`)
- Test endpoints:
  - `/health` - Health check
  - `/api/products` - API test
  - `/` - Frontend

## Step 4: Update Application

To deploy updates:
1. Create new ZIP package with changes
2. Go to **Application versions**
3. Click **"Upload and deploy"**
4. Upload new ZIP file
5. Deploy to environment

## Environment Variables Reference

| Variable | Value | Description |
|----------|-------|-------------|
| `NODE_ENV` | `production` | Environment mode |
| `PORT` | `8080` | Application port (required) |
| `SESSION_SECRET` | `your-secret-key` | Session encryption |
| `ALLOWED_ORIGINS` | `*` or domain | CORS origins |
| `DATABASE_URL` | Auto-set by RDS | Database connection |

## Troubleshooting

### Application Won't Start:
1. Check **Logs** > **Request Logs** > **Last 100 Lines**
2. Verify `PORT=8080` is set in environment variables
3. Check if build completed successfully

### Build Failures:
1. Ensure all build dependencies are in `dependencies` (not `devDependencies`)
2. Check Node.js version compatibility
3. Verify `package.json` scripts are correct

### Database Connection Issues:
1. Check if `DATABASE_URL` environment variable is set
2. Verify RDS security groups allow connections
3. Test database connectivity

### Performance Issues:
1. Upgrade instance type: **Configuration** > **Instances** > **Edit**
2. Enable auto-scaling: **Configuration** > **Capacity** > **Edit**
3. Monitor CloudWatch metrics

## Cost Optimization

### Free Tier Eligible:
- **Application**: t3.micro instance (750 hours/month free)
- **Database**: db.t3.micro (750 hours/month free)
- **Load Balancer**: Application Load Balancer (750 hours/month free)

### Monitor Costs:
- Set up billing alerts in AWS Console
- Use AWS Cost Explorer to track spending
- Consider scheduled scaling for development environments

## Security Best Practices

1. **Environment Variables**: Never commit secrets to code
2. **HTTPS**: Enable SSL certificate via Certificate Manager
3. **Database**: Use strong passwords, enable encryption
4. **Access**: Use IAM roles with least privilege
5. **Updates**: Keep platform version updated

## Success Checklist

- ✅ Application deployed successfully
- ✅ Health status shows "Ok"
- ✅ Environment URL accessible
- ✅ API endpoints responding
- ✅ Database connected (if enabled)
- ✅ Environment variables configured
- ✅ Logs showing no errors

## Next Steps

1. **Custom Domain**: Configure Route 53 and SSL certificate
2. **Monitoring**: Set up CloudWatch alarms
3. **Backup**: Configure RDS automated backups
4. **Scaling**: Configure auto-scaling policies
5. **CI/CD**: Set up automated deployments

This method requires no local CLI installation and works entirely through the web interface!