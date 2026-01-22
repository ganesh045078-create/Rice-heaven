# 🚀 Vercel Deployment Guide for RiceKart

## 📋 **Prerequisites**
- GitHub repository with your RiceKart code
- Vercel account (free at vercel.com)
- Google OAuth configured (see GOOGLE_OAUTH_SETUP.md)

## 🎯 **Step 1: Connect GitHub to Vercel**

### **Option A: Import from GitHub (Recommended)**
1. Go to [vercel.com](https://vercel.com)
2. Click **"Add New..."** → **"Project"**
3. Click **"Import Git Repository"**
4. Connect your GitHub account
5. Select your **rice-haven** repository
6. Click **"Import"**

### **Option B: Deploy from Local**
```bash
# Install Vercel CLI
npm install -g vercel

# Login to Vercel
vercel login

# Deploy
vercel
```

## ⚙️ **Step 2: Configure Environment Variables**

In Vercel dashboard, go to your project → **Settings** → **Environment Variables** and add:

### **Required Variables:**
```
VITE_SUPABASE_PROJECT_ID=zrsgrvcvtgiiyebvfezf
VITE_SUPABASE_PUBLISHABLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inpyc2dydmN2dGdpaXllYnZmZXpmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njg1OTc0NzksImV4cCI6MjA4NDE3MzQ3OX0.m83pwJwF8mnzt9mlh7P1DH61dIdY3J6MYY395HJ8C08
VITE_SUPABASE_URL=https://zrsgrvcvtgiiyebvfezf.supabase.co
VITE_API_URL=https://your-backend-url.vercel.app/api
VITE_RAZORPAY_KEY_ID=rzp_test_your_key_here
```

### **Environment:**
- Set to **"Production"**, **"Preview"**, and **"Development"**

## 🔧 **Backend Deployment Options**

### **Option A: Deploy Backend to Vercel (Recommended)**
1. Create separate Vercel project for backend
2. Set `VERCEL_URL` environment variable
3. Update frontend `VITE_API_URL`

### **Option B: Use Supabase Edge Functions**
- Deploy API routes as Supabase Edge Functions
- No separate backend hosting needed

### **Option C: Other Platforms**
- Railway, Render, or Heroku for backend
- Update `VITE_API_URL` accordingly

## 📱 **Mobile & PWA Support**

Vercel automatically handles:
- HTTPS certificates
- Mobile optimization
- Service worker support (if added)

## 🌐 **Step 4: Update Google OAuth for Production**

### **Add Vercel Domain to Google Cloud Console:**

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. **APIs & Services** → **Credentials**
3. Click your **OAuth 2.0 Client ID**
4. **Authorized JavaScript origins** (domains only - no paths):
   ```
   https://rice-haven.vercel.app
   ```
5. **Authorized redirect URIs** (full URLs with paths):
   ```
   https://rice-haven.vercel.app/auth/v1/callback
   ```
6. **Save changes**

## 🚀 **Step 5: Deploy**

### **Automatic Deployment:**
- Push to your main branch → Vercel auto-deploys
- Check deployment status in Vercel dashboard

### **Manual Deployment:**
```bash
# Deploy to production
vercel --prod
```

## ✅ **Step 6: Verify Deployment**

After deployment, test these features:

1. **✅ Basic functionality** - Homepage loads
2. **✅ Authentication** - Sign up/sign in works
3. **✅ Google OAuth** - "Continue with Google" works
4. **✅ Protected routes** - Cart, checkout, profile accessible
5. **✅ Admin panel** - Admin routes protected

## 🔗 **Step 7: Update Supabase (Optional)**

If you want to restrict to production domain only:

1. Go to **Supabase Dashboard** → **Authentication** → **URL Configuration**
2. **Site URL**: `https://rice-haven.vercel.app`
3. **Redirect URLs**: Add `https://rice-haven.vercel.app`

## 🐛 **Troubleshooting**

### **Build Fails:**
```bash
# Check build locally
npm run build
```

### **Environment Variables Not Working:**
- Ensure variable names start with `VITE_`
- Redeploy after adding variables

### **Google OAuth Not Working:**
- Check Vercel domain is added to Google Cloud Console
- Verify environment variables are set correctly
- **"Invalid Origin" error**: Make sure you're adding domains to "Authorized JavaScript origins" and full URLs to "Authorized redirect URIs"

### **API Calls Failing:**
- Update `VITE_API_URL` to your backend URL
- Check CORS settings on backend

## 📊 **Performance Optimization**

### **Vercel Features to Enable:**
- **Analytics**: Monitor performance
- **Speed Insights**: Optimize loading times
- **Preview Deployments**: Test changes before production

## 🎉 **Post-Deployment Checklist**

- [ ] Site loads correctly
- [ ] Authentication works
- [ ] Google OAuth works
- [ ] Protected routes work
- [ ] Admin panel accessible
- [ ] Mobile responsive
- [ ] All links work
- [ ] Forms submit correctly

## 🔄 **Updates & Maintenance**

- **Automatic**: Push to main branch → auto-deploy
- **Manual**: Use Vercel CLI or dashboard
- **Rollback**: Use Vercel dashboard to rollback versions

Your RiceKart is now live on Vercel! 🎊