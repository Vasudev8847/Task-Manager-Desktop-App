
#!/bin/bash

set -e

echo "Starting Kubernetes Deployment Update..."

# Docker Image Details
IMAGE_NAME="vasudevsharma123/task-manager"
IMAGE_TAG="v${BUILD_NUMBER}"

# Kubernetes Deployment File
DEPLOYMENT_FILE="kubernetes/04-java-deployment.yaml"

# Configure SSH Remote URL
echo "Configuring GitHub SSH URL..."
git remote set-url origin git@github.com:Vasudev8847/Task-Manager-Desktop-App.git

# Fetch Latest Changes
echo "Fetching latest changes from GitHub..."
git fetch origin

# Reset workspace to match remote main exactly
echo "Switching to main branch..."
git checkout -f -B main origin/main
git clean -fd

# Update Docker image
echo "Updating Docker image..."
sed -i "s|image: ${IMAGE_NAME}.*|image: ${IMAGE_NAME}:${IMAGE_TAG}|" "$DEPLOYMENT_FILE"

# Git Add
git add "$DEPLOYMENT_FILE"

# Check for Changes
if git diff --cached --quiet; then
    echo "No changes detected. Image tag is already updated."
    exit 0
fi

# Git Commit
echo "Committing changes..."
git commit -m "Update Docker image to ${IMAGE_TAG}"

# Git Push
echo "Pushing changes to GitHub using SSH..."
git push origin HEAD:main

echo "Kubernetes deployment image updated successfully!"
