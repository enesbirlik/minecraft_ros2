#!/bin/bash

# Docker image name and tag
IMAGE_NAME="minecraft_ros2"
ROS_DISTRO="${ROS_DISTRO:-jazzy}"
TAG="${ROS_DISTRO}"

echo "Building for ROS 2 ${ROS_DISTRO}..."

# Docker build with ROS_DISTRO argument
docker build --build-arg ROS_DISTRO=${ROS_DISTRO} -t ${IMAGE_NAME}:${TAG} .

# Check build result
if [ $? -eq 0 ]; then
    echo "Docker image built successfully: ${IMAGE_NAME}:${TAG}"
else
    echo "Docker image build failed"
    exit 1
fi
