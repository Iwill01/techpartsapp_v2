# AWS Elastic Beanstalk Deployment Guide for TechGearsPro

## Prerequisites

1. **AWS CLI installed and configured**
   ```bash
   aws configure
   ```

2. **EB CLI installed**
   ```bash
   pip install awsebcli
   ```

3. **Node.js 18.x** (for local development)

## Step 1: Initialize Elastic Beanstalk Application

```bash
# Navigate to project directory
cd TechGearsPro

# Initialize EB application
eb init

# Select:
# - Region: us-east-1 (or your preferred region)
# - Application name: techgears-pro
# - Platform: Node.js
# - Platform version: Node.js 18 running on 64bit Amazon Linux 2023
# - CodeCommit: No
# - SSH: Yes (recommended)
```

## Step 2: Create RDS Database (Optional but Recommended)

```bash
# Create environment with RDS
eb create production --database

# Or create environment first, then add RDS later
eb create production
```

### RDS Configuration:
- **Engine**: MySQL 8.0
- **Instance Class**: db.t3.micro (free tier) or db.t3.small
- **Storage**: 20 GB
- **Username**: admin
- **Password**: (set a strong password)

## Step 3: Set Environment Variables

```bash
# Set environment variables
eb setenv NODE_ENV=production
eb setenv PORT=8080
eb setenv SESSION_SECRET=your-super-secret-session-key-change-this
eb setenv DATABASE_URL=mysql://admin:password@rds-endpoint:3306/ebdb
eb setenv ALLOWED_ORIGINS=https://your-domain.com,https://www.your-domain.com
```

### If using RDS, set these automatically:
```bash
eb setenv DATABASE_URL=mysql://$RDS_USERNAME:$RDS_PASSWORD@$RDS_HOSTNAME:$RDS_PORT/$RDS_DB_NAME
```

## Step 4: Deploy Application

```bash
# Deploy to Elastic Beanstalk
eb deploy

# Check status
eb status

# View logs
eb logs

# Open application in browser
eb open
```

## Step 5: Configure Custom Domain (Optional)

1. **Route 53 Setup**:
   - Create hosted zone for your domain
   - Add CNAME record pointing to EB environment URL

2. **SSL Certificate**:
   ```bash
   # Request SSL certificate via ACM
   aws acm request-certificate --domain-name yourdomain.com --validation-method DNS
   ```

3. **Load Balancer Configuration**:
   - Go to EC2 > Load Balancers
   - Add HTTPS listener with SSL certificate
   - Configure security groups

## Step 6: Database Migration

```bash
# SSH into EB instance
eb ssh

# Run database migrations (if using Drizzle)
cd /var/app/current
npm run db:push
```

## Environment Variables Reference

| Variable | Description | Example |
|----------|-------------|---------|
| `NODE_ENV` | Environment mode | `production` |
| `PORT` | Application port | `8080` |
| `DATABASE_URL` | Database connection string | `mysql://user:pass@host:3306/db` |
| `SESSION_SECRET` | Session encryption key | `your-secret-key` |
| `ALLOWED_ORIGINS` | CORS allowed origins | `https://yourdomain.com` |
| `RDS_HOSTNAME` | RDS endpoint (auto-set) | `xxx.rds.amazonaws.com` |
| `RDS_PORT` | RDS port (auto-set) | `3306` |
| `RDS_DB_NAME` | RDS database name (auto-set) | `ebdb` |
| `RDS_USERNAME` | RDS username (auto-set) | `admin` |
| `RDS_PASSWORD` | RDS password (auto-set) | `your-password` |

## Monitoring and Maintenance

### Health Monitoring
- Health check endpoint: `/health`
- CloudWatch metrics automatically enabled
- Set up CloudWatch alarms for critical metrics

### Scaling Configuration
```bash
# Configure auto-scaling
eb config

# Edit scaling settings:
# - Min instances: 1
# - Max instances: 4
# - Scaling triggers: CPU > 70%
```

### Log Management
```bash
# View recent logs
eb logs

# Download all logs
eb logs --all

# Stream logs in real-time
eb logs --stream
```

## Troubleshooting

### Common Issues:

1. **Build Failures**
   ```bash
   # Check build logs
   eb logs
   
   # Ensure all dependencies are in package.json
   npm install --save-dev typescript @types/node
   ```

2. **Database Connection Issues**
   ```bash
   # Verify environment variables
   eb printenv
   
   # Check security groups allow port 3306
   ```

3. **Memory Issues**
   ```bash
   # Increase instance size
   eb config
   # Change InstanceType to t3.small or larger
   ```

4. **Port Issues**
   - Ensure PORT=8080 in environment variables
   - EB expects applications to run on port 8080

### Useful Commands:

```bash
# Check application health
eb health

# View environment info
eb status

# Restart application
eb deploy --staged

# Terminate environment (careful!)
eb terminate

# List all environments
eb list

# Switch between environments
eb use staging
eb use production
```

## Security Best Practices

1. **Environment Variables**: Never commit secrets to code
2. **RDS Security**: Use security groups to restrict database access
3. **HTTPS**: Always use SSL certificates in production
4. **IAM Roles**: Use least privilege principle
5. **VPC**: Deploy in private subnets when possible

## Cost Optimization

1. **Instance Types**: Start with t3.micro, scale as needed
2. **Auto Scaling**: Configure based on actual usage
3. **RDS**: Use appropriate instance size
4. **CloudWatch**: Monitor costs and set billing alerts

## Backup Strategy

1. **RDS Automated Backups**: Enable with 7-day retention
2. **Application Code**: Use CodeCommit or GitHub
3. **Environment Configuration**: Export EB configuration regularly

```bash
# Save environment configuration
eb config save production --cfg production-config
```

This guide provides a complete setup for deploying TechGearsPro on AWS Elastic Beanstalk with best practices for production use.