#!/bin/bash

# ClaimFlow AI - Automated Git Upload Script
# This script will upload your project to GitHub

echo "🚀 ClaimFlow AI - GitHub Upload Script"
echo "========================================"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null
then
    echo "❌ Git is not installed. Please install git first:"
    echo "   macOS: brew install git"
    echo "   Or download from: https://git-scm.com/downloads"
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Initialize git repo
echo "📦 Initializing git repository..."
git init
echo ""

# Add all files
echo "📝 Adding all files..."
git add .
echo ""

# Commit
echo "💾 Creating commit..."
git commit -m "Add ClaimFlow AI - Ema APM Take-Home Project"
echo ""

# Rename branch to main
echo "🌿 Setting branch to main..."
git branch -M main
echo ""

# Add remote
echo "🔗 Adding GitHub remote..."
git remote add origin https://github.com/Sharry2205/EMA-APM-Project.git
echo ""

# Push to GitHub
echo "🚀 Pushing to GitHub..."
echo ""
echo "⚠️  You'll be prompted for your GitHub credentials:"
echo "   Username: Sharry2205"
echo "   Password: Use a Personal Access Token (NOT your password!)"
echo ""
echo "📌 Don't have a token? Generate one here:"
echo "   https://github.com/settings/tokens/new"
echo "   - Give it a name like 'EMA Project Upload'"
echo "   - Check the 'repo' scope"
echo "   - Click 'Generate token'"
echo "   - Copy the token and paste it when prompted for password"
echo ""

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ SUCCESS! Your project is now on GitHub!"
    echo ""
    echo "📍 Repository: https://github.com/Sharry2205/EMA-APM-Project"
    echo ""
    echo "🌐 Next Steps:"
    echo "   1. Go to: https://github.com/Sharry2205/EMA-APM-Project/settings/pages"
    echo "   2. Under 'Source', select: main branch"
    echo "   3. Click Save"
    echo "   4. Wait 2-3 minutes"
    echo "   5. Your live site will be at:"
    echo "      https://sharry2205.github.io/EMA-APM-Project/"
    echo ""
else
    echo ""
    echo "❌ Push failed. Common issues:"
    echo "   - Wrong username/token"
    echo "   - Repository already has content"
    echo "   - Need to force push: git push -u origin main --force"
    echo ""
fi

