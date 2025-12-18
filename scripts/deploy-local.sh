#!/bin/bash
set -e

# ============================================
# Local Deploy Script for Minikube
# ============================================
# This script deploys the devops-api to your local Minikube cluster.
# Run this after GitHub Actions builds and pushes the Docker image.

# Configuration
DOCKER_USERNAME="${DOCKER_USERNAME:-your-dockerhub-username}"
IMAGE_NAME="devops-api"
IMAGE_TAG="${1:-latest}"  # Use first argument or default to 'latest'

echo "🚀 Deploying devops-api to Minikube..."
echo "📦 Image: ${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}"
echo ""

# Check if minikube is running
if ! minikube status | grep -q "Running"; then
    echo "⚠️  Minikube is not running. Starting..."
    minikube start
fi

# Apply the manifests
echo "📄 Applying Kubernetes manifests..."
kubectl apply -f deployment.yaml

# Update the image to the specific tag from Docker Hub
echo "🔄 Updating deployment image..."
kubectl set image deployment/devops-api-deployment \
    devops-api=${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}

# Wait for rollout
echo "⏳ Waiting for rollout to complete..."
kubectl rollout status deployment/devops-api-deployment

# Get service info
echo ""
echo "✅ Deployment complete!"
echo ""
echo "📍 To access the application:"
echo "   minikube service devops-api-service"
echo ""
echo "📊 To check status:"
echo "   kubectl get pods"
echo "   kubectl get svc"
