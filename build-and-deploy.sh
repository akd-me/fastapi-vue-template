#!/bin/bash

# Exit on any error
set -e

echo "🚀 Starting build and deploy process..."

# Change to the frontend directory
echo "📁 Changing to frontend directory..."
cd akd.dev.fe

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    pnpm install
fi

# Build the frontend
echo "🔨 Building frontend..."
pnpm run build

# Check if build was successful
if [ ! -d "dist" ]; then
    echo "❌ Build failed - dist directory not found"
    exit 1
fi

echo "✅ Frontend build completed successfully"

# Go back to root directory
cd ..

# Create assets directory if it doesn't exist
echo "📁 Creating assets directory..."
mkdir -p app/assets

# Remove existing assets if they exist
echo "🧹 Cleaning existing assets..."
rm -rf app/assets/*

# Copy built files to assets directory
echo "📋 Copying build files to assets directory..."
cp -r akd.dev.fe/dist/* app/assets/

echo "✅ Build files copied to app/assets/"

# Run docker compose
echo "🐳 Starting Docker Compose..."
docker compose up --build

echo "🎉 Deployment completed!"
