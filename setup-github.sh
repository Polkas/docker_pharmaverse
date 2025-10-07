#!/bin/bash

# Pharmaverse Docker Image - Quick GitHub Setup Script
# This script helps you push your Docker image to GitHub Container Registry

set -e

echo "🚀 Pharmaverse Docker Image - GitHub Deployment Setup"
echo "======================================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📁 Initializing git repository..."
    git init
    echo "✓ Git initialized"
else
    echo "✓ Git already initialized"
fi

# Get GitHub username
echo ""
read -p "Enter your GitHub username: " GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ GitHub username is required"
    exit 1
fi

# Check if remote exists
if git remote get-url origin > /dev/null 2>&1; then
    echo "✓ Git remote already configured"
    CURRENT_REMOTE=$(git remote get-url origin)
    echo "  Current remote: $CURRENT_REMOTE"
    read -p "Do you want to change it? (y/N): " CHANGE_REMOTE
    if [ "$CHANGE_REMOTE" = "y" ] || [ "$CHANGE_REMOTE" = "Y" ]; then
        git remote remove origin
        git remote add origin "https://github.com/$GITHUB_USERNAME/docker_pharmaverse.git"
        echo "✓ Remote updated"
    fi
else
    git remote add origin "https://github.com/$GITHUB_USERNAME/docker_pharmaverse.git"
    echo "✓ Git remote added: https://github.com/$GITHUB_USERNAME/docker_pharmaverse.git"
fi

# Stage all files
echo ""
echo "📝 Staging files..."
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo "✓ No changes to commit"
else
    echo "✓ Files staged"
    
    # Show what will be committed
    echo ""
    echo "Files to be committed:"
    git diff --staged --name-only
    
    echo ""
    read -p "Enter commit message (or press Enter for default): " COMMIT_MSG
    
    if [ -z "$COMMIT_MSG" ]; then
        COMMIT_MSG="Add pharmaverse Docker image with GitHub Actions workflow"
    fi
    
    git commit -m "$COMMIT_MSG"
    echo "✓ Changes committed"
fi

# Check current branch
CURRENT_BRANCH=$(git branch --show-current)
if [ -z "$CURRENT_BRANCH" ]; then
    CURRENT_BRANCH="main"
    git checkout -b main
fi

echo ""
echo "📤 Ready to push to GitHub!"
echo ""
echo "Next steps:"
echo "1. Create a repository on GitHub named 'docker_pharmaverse'"
echo "   URL: https://github.com/new"
echo ""
echo "2. Then run this command to push:"
echo "   git push -u origin $CURRENT_BRANCH"
echo ""
echo "3. After pushing, GitHub Actions will automatically:"
echo "   - Build your Docker image"
echo "   - Push it to ghcr.io/$GITHUB_USERNAME/docker_pharmaverse:latest"
echo ""
echo "4. Monitor the build at:"
echo "   https://github.com/$GITHUB_USERNAME/docker_pharmaverse/actions"
echo ""
echo "5. Once built, pull your image with:"
echo "   docker pull ghcr.io/$GITHUB_USERNAME/docker_pharmaverse:latest"
echo ""

read -p "Do you want to push now? (y/N): " PUSH_NOW

if [ "$PUSH_NOW" = "y" ] || [ "$PUSH_NOW" = "Y" ]; then
    echo ""
    echo "🚀 Pushing to GitHub..."
    git push -u origin $CURRENT_BRANCH
    echo ""
    echo "✅ Successfully pushed to GitHub!"
    echo ""
    echo "🔗 Visit your repository: https://github.com/$GITHUB_USERNAME/docker_pharmaverse"
    echo "🔗 Monitor build: https://github.com/$GITHUB_USERNAME/docker_pharmaverse/actions"
else
    echo ""
    echo "ℹ️  When you're ready, push with:"
    echo "   git push -u origin $CURRENT_BRANCH"
fi

echo ""
echo "📖 For more details, see DEPLOYMENT.md"
echo "✨ Done!"
