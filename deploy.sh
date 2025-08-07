#!/bin/bash

# 🚀 Vercel Deployment Script for GenBotAI
# This script helps you deploy your Next.js app to Vercel

echo "🚀 Starting Vercel deployment for GenBotAI..."

# Check if Vercel CLI is installed
if ! command -v vercel &> /dev/null; then
    echo "📦 Installing Vercel CLI..."
    npm install -g vercel
fi

# Check if user is logged in to Vercel
if ! vercel whoami &> /dev/null; then
    echo "🔐 Please log in to Vercel..."
    vercel login
fi

# Check if project is already linked
if [ -f ".vercel/project.json" ]; then
    echo "🔗 Project is already linked to Vercel"
    echo "📤 Deploying to Vercel..."
    vercel --prod
else
    echo "🔗 Linking project to Vercel..."
    vercel
fi

echo "✅ Deployment complete!"
echo "🌐 Your app should be available at the URL shown above"
echo ""
echo "📋 Next steps:"
echo "1. Set up your production database (PostgreSQL)"
echo "2. Configure environment variables in Vercel dashboard"
echo "3. Run database migrations"
echo "4. Test your deployed application"
echo ""
echo "📖 See DEPLOYMENT.md for detailed instructions"
