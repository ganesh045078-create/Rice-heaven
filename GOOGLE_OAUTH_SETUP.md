# Google OAuth Setup Guide for RiceKart

## 🚨 **Current Issue**
The "Continue with Google" button is not working because Google OAuth hasn't been configured in your Supabase project.

## 📋 **Step-by-Step Setup Instructions**

### **Step 1: Access Supabase Dashboard**
1. Go to [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Sign in to your account
3. Select your project: `zrsgrvcvtgiiyebvfezf`

### **Step 2: Enable Google OAuth**
1. In your Supabase dashboard, go to **Authentication** → **Providers**
2. Find **Google** in the list and click to enable it
3. You'll need to provide:
   - **Google Client ID**
   - **Google Client Secret**

### **Step 3: Create Google OAuth Credentials**
1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing one
3. Enable the **Google+ API** (required for OAuth)
4. Go to **Credentials** → **Create Credentials** → **OAuth 2.0 Client IDs**
5. Configure OAuth consent screen if prompted
6. Set application type to **Web application**
7. **AUTHORIZED JAVASCRIPT ORIGINS** (domains only - no paths or trailing slashes):
   ```
   https://zrsgrvcvtgiiyebvfezf.supabase.co
   http://localhost:8080
   http://localhost:8081
   http://localhost:8082
   http://localhost:8083
   http://localhost:8084
   https://rice-haven.vercel.app
   ```
8. **AUTHORIZED REDIRECT URIS** (full URLs with paths):
   ```
   https://zrsgrvcvtgiiyebvfezf.supabase.co/auth/v1/callback
   http://localhost:8080/auth/v1/callback
   http://localhost:8081/auth/v1/callback
   http://localhost:8082/auth/v1/callback
   http://localhost:8083/auth/v1/callback
   http://localhost:8084/auth/v1/callback
   https://rice-haven.vercel.app/auth/v1/callback
   ```
9. Copy the **Client ID** and **Client Secret**

### **Step 4: Configure in Supabase**
1. Back in Supabase dashboard → **Authentication** → **Providers** → **Google**
2. Paste your **Client ID** and **Client Secret**
3. Add redirect URLs (these should be auto-filled):
   ```
   https://zrsgrvcvtgiiyebvfezf.supabase.co/auth/v1/callback
   ```

### **Step 5: Test the Integration**
1. Save the Google OAuth settings in Supabase
2. Go to your app at `http://localhost:8084/auth`
3. Click "Continue with Google"
4. You should be redirected to Google for authentication

## 🔧 **Additional Configuration**

### **Redirect URLs for Development**
If you want to test OAuth in development, add these additional redirect URLs in Google Cloud Console:
```
http://localhost:8080/auth/v1/callback
http://localhost:8081/auth/v1/callback
http://localhost:8082/auth/v1/callback
http://localhost:8083/auth/v1/callback
http://localhost:8084/auth/v1/callback
```

### **Environment Variables**
Your `.env` file already has the correct Supabase configuration:
```env
VITE_SUPABASE_URL="https://zrsgrvcvtgiiyebvfezf.supabase.co"
VITE_SUPABASE_PUBLISHABLE_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
```

## 🐛 **Troubleshooting**

### **Common Issues:**

1. **"OAuth provider not configured"**
   - Solution: Enable Google provider in Supabase dashboard

2. **"Invalid OAuth access token"**
   - Solution: Check your Google Client ID and Secret are correct

3. **"Redirect URI mismatch"**
   - Solution: Ensure the redirect URI in Google Cloud Console matches Supabase callback URL

4. **CORS errors**
   - Solution: Make sure your domain is allowed in Google OAuth settings

5. **"Invalid Origin: URIs must not contain a path or end with '/'"**
   - **Cause**: You're adding redirect URIs to the "Authorized JavaScript origins" field
   - **Solution**: 
     - **Authorized JavaScript origins**: Add domains only (e.g., `https://rice-haven.vercel.app`)
     - **Authorized redirect URIs**: Add full URLs with paths (e.g., `https://rice-haven.vercel.app/auth/v1/callback`)

6. **"redirect_uri_mismatch"**
   - Solution: Ensure the redirect URI in your app matches exactly what's in Google Cloud Console
1. Open browser Developer Tools (F12)
2. Go to Console tab
3. Click "Continue with Google"
4. Check for any error messages in the console
5. Check Network tab for failed requests

## ✅ **Expected Behavior After Setup**

1. Click "Continue with Google" → Redirects to Google
2. User signs in with Google → Redirects back to your app
3. User profile is automatically created in Supabase
4. User is logged in and redirected to home page

## 📞 **Need Help?**

If you encounter issues:
1. Check the browser console for error messages
2. Verify all credentials are entered correctly
3. Ensure redirect URLs match exactly
4. Try clearing browser cache/cookies

The Google OAuth setup is the missing piece to make social login work!