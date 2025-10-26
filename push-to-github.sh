#!/bin/bash

# Push to GitHub script
# Replace YOUR_USERNAME and YOUR_REPO_NAME below

echo "🚀 Ready to push to GitHub!"
echo ""
echo "First, create a repository at: https://github.com/new"
echo "Name it something like: axiom-learning-labs"
echo ""
read -p "Enter your GitHub username: " USERNAME
read -p "Enter your repository name: " REPO

# Add remote and push
git remote add origin https://github.com/$USERNAME/$REPO.git
git branch -M main
git push -u origin main

echo "✅ Code pushed to GitHub!"
echo ""
echo "Next steps:"
echo "1. Go to https://render.com to deploy backend"
echo "2. Go to https://app.netlify.com to deploy frontend"
echo "3. Follow RENDER-DEPLOY-GUIDE.md for detailed instructions"

