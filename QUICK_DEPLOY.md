# Quick Deploy to AWS Elastic Beanstalk

## Prerequisites Setup (One-time)

1. **Install AWS CLI**:
   ```bash
   # Windows
   msiexec.exe /i https://awscli.amazonaws.com/AWSCLIV2.msi
   
   # macOS
   curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
   sudo installer -pkg AWSCLIV2.pkg -target /
   
   # Linux
   curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
   unzip awscliv2.zip
   sudo ./aws/install
   ```

2. **Configure AWS CLI**:
   ```bash
   aws configure
   # Enter your AWS Access Key ID
   # Enter your AWS Secret Access Key
   # Default region: us-east-1
   # Default output format: json
   ```

3. **Install EB CLI**:
   ```bash
   pip install awsebcli
   ```

## Quick Deploy (5 Minutes)

1. **Initialize EB Application**:
   ```bash
   eb init
   # Select region: us-east-1
   # Application name: techgears-pro
   # Platform: Node.js 18
   # SSH: Yes
   ```

2. **Create Environment with Database**:
   ```bash
   eb create production --database
   # Environment name: production
   # DNS CNAME prefix: techgears-pro-prod
   # Load balancer: Application Load Balancer
   # Database engine: mysql
   # Database username: admin
   # Database password: [enter secure password]
   ```

3. **Set Environment Variables**:
   ```bash
   eb setenv NODE_ENV=production PORT=8080 SESSION_SECRET=your-secret-key-here
   ```

4. **Deploy**:
   ```bash
   chmod +x eb-deploy.sh
   ./eb-deploy.sh
   ```

## Environment Variables to Set

```bash
eb setenv \
  NODE_ENV=production \
  PORT=8080 \
  SESSION_SECRET=your-super-secret-session-key \
  ALLOWED_ORIGINS=https://your-domain.com
```

## Post-Deployment

1. **Check Status**: `eb status`
2. **View Logs**: `eb logs`
3. **Open App**: `eb open`
4. **Health Check**: Visit `/health` endpoint

## Troubleshooting

- **Build fails**: Check `eb logs` for errors
- **Database connection**: Verify RDS security groups
- **Port issues**: Ensure PORT=8080 is set
- **Memory issues**: Upgrade instance type in EB console

## Useful Commands

```bash
eb health          # Check application health
eb config          # Edit environment configuration
eb printenv        # View all environment variables
eb logs --stream   # Stream logs in real-time
eb terminate       # Delete environment (careful!)
```