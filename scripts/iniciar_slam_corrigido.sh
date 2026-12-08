#!/bin/bash

source /opt/ros/humble/setup.bash
source "$HOME/mogbe_ws/install/setup.bash"

export ROS_DOMAIN_ID=0

exec ros2 launch slam_toolbox online_async_launch.py \
slam_params_file:="$HOME/mogbe_ws/src/mogbe-main/config/mapper_params_online_async.yaml" \
use_sim_time:=false
