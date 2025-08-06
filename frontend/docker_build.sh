#!/bin/bash

FRONTEND_VERSION=$(jq -r '.version' frontend/package.json)

IMAGE_NAME=frontend-app:$FRONTEND_VERSION

docker build \
  --build-arg APP_VERSION=$FRONTEND_VERSION \
  -t $IMAGE_NAME \
  -f frontend/Dockerfile frontend

docker run \
  -e APP_VERSION=$FRONTEND_VERSION \
  $IMAGE_NAME
