#!/usr/bin/env bash

set -e

if ! grep -qF '# INICIO CONFIGURACAO LIROS' "$HOME/.bashrc"; then

    cp -a "$HOME/.bashrc" \
    "$HOME/.bashrc.backup_liros_$(date +%Y%m%d_%H%M%S)"

    cat >> "$HOME/.bashrc" <<'CONFIG'

# INICIO CONFIGURACAO LIROS

if [ -f /opt/ros/humble/setup.bash ]; then
    source /opt/ros/humble/setup.bash
fi

if [ -f "$HOME/mogbe_ws/install/setup.bash" ]; then
    source "$HOME/mogbe_ws/install/setup.bash"
fi

export ROS_DOMAIN_ID=0
export ROS_LOCALHOST_ONLY=0
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

# FIM CONFIGURACAO LIROS
CONFIG

fi

sudo usermod -aG dialout "$USER"

echo "Ambiente configurado."
echo "Encerre a sessao e entre novamente."
