#!/bin/bash
# ==============================================
# setup.sh — Project Setup Script
# DevOps Internship Task 4
# ==============================================

set -e  # Exit on any error

echo "=========================================="
echo "  DevOps Git Project — Setup Script"
echo "=========================================="

# Check if Git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    echo "   Ubuntu/Debian: sudo apt install git"
    echo "   macOS:         brew install git"
    exit 1
fi

echo "✅ Git is installed: $(git --version)"

# Configure Git (prompt user)
echo ""
echo "📝 Configuring Git..."
read -p "Enter your Git username: " GIT_USERNAME
read -p "Enter your Git email: " GIT_EMAIL

git config --global user.name "$GIT_USERNAME"
git config --global user.email "$GIT_EMAIL"

echo "✅ Git configured for: $GIT_USERNAME <$GIT_EMAIL>"

# Initialize repo if not already initialized
if [ ! -d ".git" ]; then
    echo ""
    echo "📁 Initializing Git repository..."
    git init
    echo "✅ Repository initialized"
else
    echo ""
    echo "ℹ️  Git repository already initialized"
fi

# Create branches
echo ""
echo "🌿 Setting up branches..."

# Stage all files
git add .
git commit -m "chore: initial project setup" 2>/dev/null || echo "ℹ️  Nothing new to commit on main"

# Create dev branch
git checkout -b dev 2>/dev/null || git checkout dev
echo "✅ Switched to 'dev' branch"

# Create a sample feature branch
git checkout -b feature/initial-documentation 2>/dev/null || echo "ℹ️  Branch already exists"
echo "✅ Created 'feature/initial-documentation' branch"

# Commit on feature branch
git add . 2>/dev/null
git commit -m "docs: add project documentation and git workflow guides" 2>/dev/null || echo "ℹ️  Nothing to commit on feature branch"

# Merge feature → dev
git checkout dev
git merge feature/initial-documentation --no-ff -m "Merge feature/initial-documentation into dev" 2>/dev/null || true

# Merge dev → main
git checkout main 2>/dev/null || git checkout -b main
git merge dev --no-ff -m "Merge dev into main - v1.0.0 release" 2>/dev/null || true

# Tag the release
git tag -a v1.0.0 -m "Release v1.0.0 - Initial project setup with Git best practices" 2>/dev/null || echo "ℹ️  Tag v1.0.0 already exists"

echo ""
echo "🏷️  Tagged release: v1.0.0"
echo ""
echo "=========================================="
echo "  ✅ Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "  1. Create a repo on GitHub"
echo "  2. Run: git remote add origin https://github.com/<username>/<repo>.git"
echo "  3. Run: git push -u origin main"
echo "  4. Run: git push origin dev"
echo "  5. Run: git push origin --tags"
echo ""
