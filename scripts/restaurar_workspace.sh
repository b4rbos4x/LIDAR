#!/usr/bin/env bash

set -eo pipefail

BACKUP="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ORIGEM="$BACKUP/01_Workspace/mogbe_ws"
DESTINO="$HOME/mogbe_ws"

echo "========================================"
echo " RESTAURACAO DO WORKSPACE LIROS"
echo "========================================"

if [[ ! -d "$ORIGEM/src" ]]; then
    echo "Codigo-fonte nao encontrado no backup."
    exit 1
fi

if [[ ! -f /opt/ros/humble/setup.bash ]]; then
    echo "ROS 2 Humble nao encontrado."
    exit 1
fi

if [[ -e "$DESTINO" ]]; then
    echo "Ja existe um workspace em $DESTINO."
    echo "Restauracao interrompida para evitar sobrescrita."
    exit 1
fi

mkdir -p "$DESTINO"

cp -a "$ORIGEM/src" "$DESTINO/"

if [[ -d "$ORIGEM/maps" ]]; then
    cp -a "$ORIGEM/maps" "$DESTINO/"
fi

source /opt/ros/humble/setup.bash

cd "$DESTINO"

rosdep install --from-paths src --ignore-src -r -y

colcon build --symlink-install

source install/setup.bash

echo "========================================"
echo " WORKSPACE RESTAURADO"
echo "========================================"

ros2 pkg prefix mogbe

echo "Local: $DESTINO"
