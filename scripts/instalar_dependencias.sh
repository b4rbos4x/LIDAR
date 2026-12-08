#!/usr/bin/env bash

set -e

echo "========================================"
echo " INSTALADOR DE DEPENDENCIAS - LIROS"
echo "========================================"

source /etc/os-release

if [[ "$ID" != "ubuntu" || "$VERSION_ID" != "22.04" ]]; then
    echo "Este instalador requer Ubuntu 22.04."
    exit 1
fi

if [[ ! -f /opt/ros/humble/setup.bash ]]; then
    echo "Instale primeiro o ROS 2 Humble."
    echo "Documentacao oficial:"
    echo "https://docs.ros.org/en/humble/Installation/Ubuntu-Install-Debs.html"
    exit 1
fi

sudo apt update

sudo apt install -y \
    git \
    curl \
    unzip \
    build-essential \
    cmake \
    python3-pip \
    python3-rosdep \
    python3-colcon-common-extensions \
    ros-dev-tools \
    chrony \
    avahi-daemon \
    net-tools \
    openssh-client \
    psmisc \
    imagemagick

sudo apt install -y \
    ros-humble-desktop \
    ros-humble-slam-toolbox \
    ros-humble-navigation2 \
    ros-humble-nav2-bringup \
    ros-humble-nav2-rviz-plugins \
    ros-humble-rmw-cyclonedds-cpp \
    ros-humble-teleop-twist-keyboard \
    ros-humble-topic-tools \
    ros-humble-v4l2-camera \
    ros-humble-xacro \
    ros-humble-gazebo-ros-pkgs \
    ros-humble-ros2-control \
    ros-humble-ros2-controllers \
    ros-humble-gazebo-ros2-control \
    ros-humble-twist-mux \
    ros-humble-image-transport-plugins

source /opt/ros/humble/setup.bash

if [[ ! -f /etc/ros/rosdep/sources.list.d/20-default.list ]]; then
    sudo rosdep init
fi

rosdep update

echo "Dependencias instaladas com sucesso."
