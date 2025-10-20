#!/usr/bin/env bash
# Quick script to push to GitHub

echo "Setting up GitHub remote..."
echo ""
echo "First, create a new repository on GitHub:"
echo "  https://github.com/new"
echo ""
echo "Repository name: guix-config"
echo "Description: Clean GNU Guix system configuration with Flatpak + Nix support"
echo "Visibility: Public or Private (your choice)"
echo ""
read -p "Press Enter when repository is created..."
echo ""
read -p "Enter your GitHub username: " username
echo ""

# Add remote
git remote add origin "https://github.com/${username}/guix-config.git"

echo ""
echo "Remote added! Now pushing to GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "✅ Repository pushed to GitHub!"
echo ""
echo "View at: https://github.com/${username}/guix-config"
