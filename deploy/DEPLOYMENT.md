# Deployment Guide for Digital Ocean Droplet

This guide will help you deploy your Astro portfolio site to a Digital Ocean droplet.

## Prerequisites

- A Digital Ocean droplet (Ubuntu 22.04 LTS recommended)
- A domain name pointed to your droplet's IP address
- SSH access to your droplet

## Initial Droplet Setup

### 1. Connect to Your Droplet

```bash
ssh root@your.droplet.ip.address
```

### 2. Update System

```bash
apt update && apt upgrade -y
```

### 3. Install Nginx

```bash
apt install nginx -y
systemctl enable nginx
systemctl start nginx
```

### 4. Install Node.js (for building on the server)

```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs
```

### 5. Install Certbot for SSL (Optional but Recommended)

```bash
apt install certbot python3-certbot-nginx -y
```

## Nginx Configuration

### 1. Copy Nginx Configuration

Copy the `nginx.conf` file from this directory to your droplet:

```bash
scp deploy/nginx.conf root@your.droplet.ip.address:/etc/nginx/sites-available/portfolio
```

### 2. Update the Configuration

Edit the configuration file on your droplet:

```bash
nano /etc/nginx/sites-available/portfolio
```

Replace `your-domain.com` with your actual domain name.

### 3. Enable the Site

```bash
ln -s /etc/nginx/sites-available/portfolio /etc/nginx/sites-enabled/
nginx -t  # Test configuration
systemctl reload nginx
```

## Deployment Methods

### Method 1: Automated Deployment Script (Recommended)

1. Make the deploy script executable:

```bash
chmod +x deploy/deploy.sh
```

2. Edit the script and update the configuration variables:
   - `DROPLET_IP`: Your droplet's IP address
   - `DROPLET_USER`: SSH user (usually `root`)

3. Set up SSH key authentication (if not already done):

```bash
ssh-copy-id root@your.droplet.ip.address
```

4. Run the deployment:

```bash
./deploy/deploy.sh
```

### Method 2: Manual Deployment

1. Build the site locally:

```bash
npm run build
```

2. Upload to droplet:

```bash
rsync -avz --delete dist/ root@your.droplet.ip.address:/var/www/portfolio/dist/
```

3. Set permissions:

```bash
ssh root@your.droplet.ip.address "chown -R www-data:www-data /var/www/portfolio"
```

## SSL Setup (Recommended)

After deploying your site, set up SSL with Let's Encrypt:

```bash
certbot --nginx -d your-domain.com -d www.your-domain.com
```

Follow the prompts to complete the SSL setup. Certbot will automatically configure Nginx for HTTPS and set up auto-renewal.

## Continuous Deployment with GitHub Actions (Optional)

For automated deployments on every push to main, create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Digital Ocean

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '20'

      - name: Install dependencies
        run: npm ci

      - name: Build
        run: npm run build
        env:
          TINA_CLIENT_ID: ${{ secrets.TINA_CLIENT_ID }}
          TINA_TOKEN: ${{ secrets.TINA_TOKEN }}

      - name: Deploy to Droplet
        uses: easingthemes/ssh-deploy@v4
        with:
          SSH_PRIVATE_KEY: ${{ secrets.SSH_PRIVATE_KEY }}
          REMOTE_HOST: ${{ secrets.DROPLET_IP }}
          REMOTE_USER: root
          SOURCE: "dist/"
          TARGET: "/var/www/portfolio/dist/"
```

Add these secrets to your GitHub repository settings:
- `SSH_PRIVATE_KEY`: Your SSH private key
- `DROPLET_IP`: Your droplet's IP address
- `TINA_CLIENT_ID`: Your TinaCMS client ID
- `TINA_TOKEN`: Your TinaCMS token

## Troubleshooting

### Nginx not serving files

Check nginx error logs:
```bash
tail -f /var/log/nginx/error.log
```

### Permission issues

Ensure proper ownership:
```bash
chown -R www-data:www-data /var/www/portfolio
```

### Site not updating

Clear browser cache and verify files on server:
```bash
ls -la /var/www/portfolio/dist/
```

## Maintenance

### Update content

After updating content in TinaCMS, rebuild and redeploy:

```bash
./deploy/deploy.sh
```

### Monitor logs

Check nginx access logs:
```bash
tail -f /var/log/nginx/access.log
```

### Backup

Regular backups are recommended:
```bash
tar -czf portfolio-backup-$(date +%Y%m%d).tar.gz /var/www/portfolio
```
