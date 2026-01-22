# Deployment Guide for Rice Haven E-Commerce

## Overview
This application uses a single-domain architecture with role-based access:
- **Main Site**: yourdomain.com (customer-facing e-commerce site)
- **Admin Panel**: yourdomain.com/admin (admin panel with dedicated login)

## Build Commands

### Production Build
```bash
npm run build  # Builds to dist/
```

### Development Build
```bash
npm run build:dev  # Builds to dist/ with development settings
```

## Deployment Options

### Option 1: Vercel (Recommended)

1. Connect your GitHub repository to Vercel
2. Deploy the main branch with default build settings
3. Set your custom domain (e.g., ricehaven.com)
4. The admin panel will be accessible at yourdomain.com/admin

### Option 2: Netlify

1. Connect your GitHub repository to Netlify
2. Use `npm run build` as build command
3. Set publish directory to `dist/`
4. Configure your custom domain

### Option 3: Manual Deployment

```bash
npm run build
# Deploy the dist/ folder to your web server
```

## Environment Variables

Make sure to set these environment variables in your deployment platform:

```env
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_key
VITE_RAZORPAY_KEY_ID=your_razorpay_key_id
```

## Admin Access

- Admin login page: `yourdomain.com/admin/login`
- Admin dashboard: `yourdomain.com/admin/dashboard`
- Admin credentials: Use the email that has 'admin' role in user_roles table
- Point `ricehaven.com` to user domain server
- Point `admin.ricehaven.com` to admin domain server

### SSL Certificates
- Ensure both domains have valid SSL certificates
- Use wildcard certificate if possible (*.ricehaven.com)

## Development

### Local Development
```bash
# User domain (default)
npm run dev

# Admin domain
npm run dev:admin
```

### Testing Domains Locally
- User: http://localhost:8080
- Admin: Set up local DNS or use different ports

## Security Notes

- Admin domain automatically redirects non-admin users to user domain
- Only `admin@ricehaven.com` can access admin domain
- All admin functionality is isolated to admin domain
- User domain has no admin routes