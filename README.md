# Minecraft\_ros2
[![build mod](https://github.com/minecraft-ros2/minecraft_ros2/actions/workflows/build_test.yaml/badge.svg)](https://github.com/minecraft-ros2/minecraft_ros2/actions/workflows/build_test.yaml)
[![build docker image](https://github.com/minecraft-ros2/minecraft_ros2/actions/workflows/docker_build_main.yaml/badge.svg)](https://github.com/minecraft-ros2/minecraft_ros2/actions/workflows/docker_build_main.yaml)

A Minecraft mod that enables communication with ROS 2. It allows for LiDAR simulation, sensor data transmission, command reception, and more.

## ROS 2 Compatibility

| Branch | ROS 2 Version | Ubuntu Version | Status |
|--------|---------------|----------------|--------|
| `jazzy-support` | Jazzy | 24.04 | ✅ Supported |
| `main` | Humble | 22.04 | ✅ Supported |

## Quick Start (Docker)

For ROS 2 Jazzy (default):
```bash
docker compose up
```

For ROS 2 Humble:
```bash
ROS_DISTRO=humble docker compose up
```

## Documents
- [**English Document**](https://minecraft-ros2.github.io/minecraft_ros2/)
- [**日本語ドキュメント**](https://minecraft-ros2.github.io/minecraft_ros2/jp/)
