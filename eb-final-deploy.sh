#!/bin/bash

echo "🚀 TechGearsPro - Final Elastic Beanstalk Deployment"
echo "=================================================="

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v eb &> /dev/null; then
    echo "❌ EB CLI not found. Install with: pip install awsebcli"
    exit 1
fi

if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI not found. Please install AWS CLI first"
    exit 1
fi

if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS not configured. Run: aws configure"
    exit 1
fi

echo "✅ Prerequisites check passed"

# Clean build
echo "🧹 Cleaning previous builds..."
rm -rf dist/ node_modules/.cache

# Install dependencies
echo "📦 Installing dependencies..."
npm ci

# Build application
echo "🔨 Building application..."
npm run build

if [ $? -ne 0 ]; then
    echo "❌ Build failed. Check errors above."
    exit 1
fi

echo "✅ Build successful"

# Check if EB is initialized
if [ ! -f .elasticbeanstalk/config.yml ]; then
    echo "⚠️  EB not initialized. Run 'eb init' first"
    echo "   Select: Node.js 18, region us-east-1, app name: techgears-pro"
    exit 1
fi

# Deploy
echo "🌐 Deploying to Elastic Beanstalk..."
eb deploy

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 Deployment successful!"
    echo "📊 Checking application health..."
    eb health
    echo ""
    echo "🔗 Opening application..."
    eb open
    echo ""
    echo "✅ Deployment complete!"
    echo "📝 Monitor logs with: eb logs --stream"
else
    echo "❌ Deployment failed"
    echo "🔍 Check logs with: eb logs"
    exit 1
fi