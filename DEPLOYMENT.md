# 🚀 Vercel Deployment Guide

This guide will help you deploy your GenBotAI application to Vercel.

## 📋 Prerequisites

1. **Vercel Account**: Sign up at [vercel.com](https://vercel.com)
2. **GitHub Repository**: Your code should be in a GitHub repository
3. **Production Database**: You'll need a PostgreSQL database (recommended: Vercel Postgres, Neon, or Supabase)

## 🗄️ Database Setup

### Option 1: Vercel Postgres (Recommended)
1. Go to your Vercel dashboard
2. Navigate to Storage → Create Database
3. Choose PostgreSQL
4. Select your project and region
5. Copy the connection string

### Option 2: Neon (Free Tier Available)
1. Visit [neon.tech](https://neon.tech)
2. Create a new project
3. Copy the connection string

### Option 3: Supabase
1. Visit [supabase.com](https://supabase.com)
2. Create a new project
3. Go to Settings → Database
4. Copy the connection string

## 🔧 Environment Variables Setup

In your Vercel dashboard, go to your project → Settings → Environment Variables and add:

### Required Variables
```bash
# Database
DATABASE_URL="postgresql://username:password@host:port/database"

# NextAuth
NEXTAUTH_SECRET="your-32-character-secret-here"
NEXTAUTH_URL="https://your-domain.vercel.app"

# App Configuration
NEXT_PUBLIC_APP_URL="https://your-domain.vercel.app"
NODE_ENV="production"

# OpenAI (for chatbot features)
OPENAI_API_KEY="sk-your-openai-api-key"

# Email (for password reset)
EMAIL_SERVER_HOST="smtp.gmail.com"
EMAIL_SERVER_PORT="587"
EMAIL_SERVER_USER="your-email@gmail.com"
EMAIL_SERVER_PASSWORD="your-app-password"
EMAIL_FROM="noreply@yourdomain.com"
```

### Optional Variables (add as needed)
```bash
# OAuth Providers
GOOGLE_CLIENT_ID="your-google-client-id"
GOOGLE_CLIENT_SECRET="your-google-client-secret"
GITHUB_CLIENT_ID="your-github-client-id"
GITHUB_CLIENT_SECRET="your-github-client-secret"

# Stripe (for payments)
STRIPE_PUBLIC_KEY="pk_test_your-stripe-public-key"
STRIPE_SECRET_KEY="sk_test_your-stripe-secret-key"
STRIPE_WEBHOOK_SECRET="whsec_your-webhook-secret"

# Redis (for caching)
REDIS_URL="redis://your-redis-url"

# Monitoring
SENTRY_DSN="your-sentry-dsn"
```

## 🚀 Deployment Steps

### Method 1: Vercel CLI (Recommended)

1. **Install Vercel CLI**:
   ```bash
   npm i -g vercel
   ```

2. **Login to Vercel**:
   ```bash
   vercel login
   ```

3. **Deploy**:
   ```bash
   vercel
   ```

4. **Follow the prompts**:
   - Link to existing project or create new
   - Set up environment variables
   - Deploy

### Method 2: GitHub Integration

1. **Push your code to GitHub**
2. **Connect Vercel to GitHub**:
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository
   - Configure environment variables
   - Deploy

### Method 3: Vercel Dashboard

1. **Go to Vercel Dashboard**
2. **Click "New Project"**
3. **Import your GitHub repository**
4. **Configure settings**:
   - Framework Preset: Next.js
   - Root Directory: `./` (if your project is in the root)
   - Build Command: `prisma generate && prisma db push && next build`
   - Output Directory: `.next`
5. **Add Environment Variables**
6. **Deploy**

## 🔄 Database Migration

After deployment, you need to run database migrations:

### Option 1: Vercel CLI
```bash
vercel env pull .env.production.local
npx prisma db push
```

### Option 2: Vercel Dashboard
1. Go to your project in Vercel dashboard
2. Navigate to Functions
3. Create a new API route for database setup (temporary)

## 🧪 Testing Your Deployment

1. **Check your domain**: Your app will be available at `https://your-project.vercel.app`
2. **Test authentication**: Try signing up/signing in
3. **Test database**: Verify data is being saved
4. **Test API routes**: Check that your API endpoints work

## 🔧 Troubleshooting

### Common Issues

1. **Database Connection Error**:
   - Verify `DATABASE_URL` is correct
   - Check if database is accessible from Vercel
   - Ensure database migrations have run

2. **Build Failures**:
   - Check build logs in Vercel dashboard
   - Verify all environment variables are set
   - Ensure `prisma generate` runs successfully

3. **Authentication Issues**:
   - Verify `NEXTAUTH_URL` matches your domain
   - Check `NEXTAUTH_SECRET` is set
   - Ensure OAuth providers are configured correctly

4. **API Route Errors**:
   - Check function timeout settings
   - Verify environment variables are available
   - Check serverless function logs

### Debug Commands

```bash
# Check build locally
npm run build

# Test database connection
npx prisma db push

# Generate Prisma client
npx prisma generate

# Check environment variables
vercel env ls
```

## 📈 Performance Optimization

1. **Enable Edge Functions** for faster API responses
2. **Use Vercel Analytics** for monitoring
3. **Configure caching** for static assets
4. **Optimize images** using Next.js Image component

## 🔒 Security Checklist

- [ ] All environment variables are set
- [ ] Database connection is secure
- [ ] OAuth providers are configured for production
- [ ] API keys are properly secured
- [ ] HTTPS is enabled (automatic with Vercel)
- [ ] CORS is configured if needed

## 🎉 Success!

Once deployed, your app will be available at your Vercel domain. Remember to:

1. **Update your domain** in environment variables
2. **Configure custom domain** if needed
3. **Set up monitoring** and analytics
4. **Test all features** thoroughly
5. **Monitor logs** for any issues

## 📞 Support

- **Vercel Documentation**: [vercel.com/docs](https://vercel.com/docs)
- **Prisma Documentation**: [pris.ly/docs](https://pris.ly/docs)
- **Next.js Documentation**: [nextjs.org/docs](https://nextjs.org/docs)
