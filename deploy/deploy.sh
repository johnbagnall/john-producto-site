#!/bin/bash

# Digital Ocean Droplet Deployment Script
# This script builds the site and deploys it to your droplet

set -e

echo "🚀 Starting deployment..."

# Configuration
DROPLET_USER="root"
DROPLET_IP="your.droplet.ip.address"
DEPLOY_PATH="/var/www/portfolio"

# Build the site
echo "📦 Building site..."
npm run build

# Create deployment directory on droplet if it doesn't exist
echo "📁 Preparing deployment directory..."
ssh $DROPLET_USER@$DROPLET_IP "mkdir -p $DEPLOY_PATH"

# Upload build files
echo "📤 Uploading files..."
rsync -avz --delete dist/ $DROPLET_USER@$DROPLET_IP:$DEPLOY_PATH/dist/

# Set proper permissions
echo "🔐 Setting permissions..."
ssh $DROPLET_USER@$DROPLET_IP "chown -R www-data:www-data $DEPLOY_PATH"

echo "✅ Deployment complete!"
echo "🌐 Your site should now be live at your domain"
