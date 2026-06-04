#!/bin/bash
# ==============================================
# deploy.sh — Deployment Script
# DevOps Internship Task 4
# ==============================================

set -e

echo "=========================================="
echo "  DevOps Git Project — Deploy Script"
echo "=========================================="

BRANCH=$(git rev-parse --abbrev-ref HEAD)
COMMIT=$(git rev-parse --short HEAD)
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo ""
echo "📋 Deployment Info:"
echo "   Branch  : $BRANCH"
echo "   Commit  : $COMMIT"
echo "   Time    : $TIMESTAMP"
echo ""

# Only allow deploy from main
if [ "$BRANCH" != "main" ]; then
    echo "❌ Deployments are only allowed from the 'main' branch."
    echo "   Current branch: $BRANCH"
    echo "   Please merge your changes to main first."
    exit 1
fi

echo "✅ Deploying from 'main' branch..."
echo ""

# Simulate build steps
echo "🔨 Step 1: Running pre-deploy checks..."
sleep 1
echo "   ✅ Code quality check passed"
echo "   ✅ No secrets detected in code"

echo ""
echo "📦 Step 2: Building project..."
sleep 1
echo "   ✅ Build successful"

echo ""
echo "🚀 Step 3: Deploying..."
sleep 1
echo "   ✅ Deployment complete!"

echo ""
echo "=========================================="
echo "  ✅ Deployed successfully!"
echo "  Commit: $COMMIT | Time: $TIMESTAMP"
echo "=========================================="
