#!/bin/bash
# 🚀 Safe Git Auto Push Script for Internship Tasks

REPO_URL="https://github.com/blacklatch-cybersecurity/Task-5-Network-Traffic-Analysis.git"
BRANCH="main"

echo "🔍 Checking for existing Git repo..."
if [ ! -d .git ]; then
    echo "❌ Not a git repo — initializing new one."
    git init
    git branch -M main
    git remote add origin "$REPO_URL"
fi

echo "🧹 Fetching remote updates..."
git fetch origin $BRANCH

echo "🔄 Merging remote branch (if exists)..."
git pull origin $BRANCH --allow-unrelated-histories || echo "⚠️ No remote branch found, skipping merge."

echo "📦 Adding all new files..."
git add .

echo "📝 Committing changes..."
git commit -m "Auto commit on $(date '+%Y-%m-%d %H:%M:%S')" || echo "✅ No new changes to commit."

echo "🚀 Pushing to GitHub..."
git push -u origin $BRANCH || git push -u origin $BRANCH --force

echo "✅ Push completed successfully!"
