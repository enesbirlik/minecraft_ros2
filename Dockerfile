ARG ROS_DISTRO=jazzy
FROM ros:${ROS_DISTRO}-ros-base

ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=${ROS_DISTRO}

# Install build dependencies
SHELL ["/bin/bash", "-c"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    default-jdk \
    gradle \
    curl \
    git \
    python3-colcon-common-extensions \
    python3-pip \
    python3-vcstool && \
    rm -rf /var/lib/apt/lists/*

RUN python3 -m pip install --break-system-packages -U git+https://github.com/colcon/colcon-gradle \
    && python3 -m pip install --break-system-packages --no-deps -U git+https://github.com/colcon/colcon-ros-gradle \
    && rm -rf /root/.cache/pip

# Build ros2_java
WORKDIR /ws/ros2_java_ws

RUN apt-get update \
    && rosdep update \
    && mkdir -p src \
    && curl -sSL https://raw.githubusercontent.com/minecraft-ros2/ros2_java/jazzy/ros2_java_desktop.repos | vcs import src \
    && rosdep install --from-paths src -y -i --skip-keys "ament_tools" \
    && rm -rf /var/lib/apt/lists/* \
    && rm -rf /root/.ros/sources.cache

ENV ROS2JAVA_INSTALL_PATH=/ws/ros2_java_ws/install

RUN source /opt/ros/${ROS_DISTRO}/setup.bash && \
    colcon build && \
    rm -rf build log

# Install RViz2
RUN apt-get update && \
    apt-get install -y ros-${ROS_DISTRO}-rviz2 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /ws/minecraft_ros2
COPY . .

COPY --chmod=755 <<EOF runRviz.sh
#!/bin/bash
source /opt/ros/${ROS_DISTRO}/setup.bash
source /ws/ros2_java_ws/install/setup.bash
rviz2 -d ./minecraft.rviz
EOF
