# Node.js major version baked into the image.
export NODE_MAJOR_VERSION=26

# Image build revision. Manually bump this (v1 -> v2 -> v3 ...) whenever you
# rebuild and republish the image WITHOUT changing the Node.js major version
# (e.g. base image patch, new global tool, dependency refresh).
export IMAGE_REVISION=v1

export IMAGE_NAME=kubevious/node-builder

# Resulting tag, e.g. "26-v1".
export IMAGE_VERSION=${NODE_MAJOR_VERSION}-${IMAGE_REVISION}
export IMAGE_FULL_NAME=${IMAGE_NAME}:${IMAGE_VERSION}
export IMAGE_LATEST_NAME=${IMAGE_NAME}:latest
