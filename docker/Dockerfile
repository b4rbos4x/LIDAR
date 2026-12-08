FROM ros:humble-ros-base-jammy

ENV DEBIAN_FRONTEND=noninteractive
ENV ROS_DISTRO=humble

SHELL ["/bin/bash", "-c"]

RUN apt-get update && apt-get install -y \
    git \
    curl \
    build-essential \
    cmake \
    python3-pip \
    python3-rosdep \
    python3-colcon-common-extensions \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/liros

COPY scripts/instalar_dependencias.sh scripts/
COPY scripts/instalar_workspace.sh scripts/
COPY dependencies/ dependencies/
COPY src/ src/

RUN apt-get update && \
    bash scripts/instalar_dependencias.sh

RUN bash scripts/instalar_workspace.sh

RUN source /opt/ros/humble/setup.bash && \
    source /root/mogbe_ws/install/setup.bash && \
    ros2 pkg prefix mogbe

CMD ["bash"]
