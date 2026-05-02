#!/usr/bin/env bash

# Config
IMAGE_NAME="dev-env"
DOCKERFILE="dockerfile"
CONTEXT="."

# Functions
log() {
  echo -e "[INFO] $1"
}

error() {
  echo -e "[ERROR] $1" >&2
}

# Pre-checks

# Docker 설치 확인
if ! command -v docker &> /dev/null; then
  error "Docker is not installed. Please install Docker first."
  exit 1
fi

# Docker 데몬 실행 확인
if ! docker info &> /dev/null; then
  error "Docker daemon is not running."
  exit 1
fi

# Dockerfile 존재 확인
if [ ! -f "$DOCKERFILE" ]; then
  error "Dockerfile not found in current directory."
  exit 1
fi

# Build
log "Starting Docker build..."
log "Image: $IMAGE_NAME"

set -e  # 에러 발생 시 즉시 종료

if docker build -t "$IMAGE_NAME" "$CONTEXT"; then
  log "Build completed successfully!"
  log "Image: $IMAGE_NAME"
else
  error "Docker build failed."
  exit 1
fi

# Post-check

if docker images | grep -q "$IMAGE_NAME"; then
  log "Image verification passed."
else
  error "Image not found after build."
  exit 1
fi