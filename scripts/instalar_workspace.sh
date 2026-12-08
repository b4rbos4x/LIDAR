#!/usr/bin/env bash

set -eo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WS="$HOME/mogbe_ws"

echo "========================================"
echo " INSTALACAO DO WORKSPACE LIROS"
echo "========================================"

if [[ ! -f /opt/ros/humble/setup.bash ]]; then
    echo "ERRO: ROS 2 Humble nao instalado."
    exit 1
fi

if [[ ! -f "$REPO/src/mogbe-main/package.xml" ]]; then
    echo "ERRO: Pacote MOGBE nao encontrado."
    exit 1
fi

if [[ -e "$WS" ]]; then
    echo "Ja existe um workspace em $WS."
    echo "Instalacao interrompida para evitar sobrescrita."
    exit 1
fi

source /opt/ros/humble/setup.bash

mkdir -p "$WS/src" "$WS/maps"

echo "Copiando pacote LIROS/MOGBE..."

cp -a "$REPO/src/mogbe-main" "$WS/src/"

echo "Obtendo dependencias externas..."

while read -r name url commit; do
    [[ -z "$name" || "$name" == \#* ]] && continue

    echo "Instalando $name na revisao $commit"

    git clone "$url" "$WS/src/$name"
    git -C "$WS/src/$name" checkout --detach "$commit"

done < "$REPO/dependencies/repos.lock"

cd "$WS"

echo "Resolvendo dependencias ROS 2..."

rosdep install --from-paths src --ignore-src -r -y

echo "Compilando workspace..."

colcon build --symlink-install

source install/setup.bash

echo "========================================"
echo " INSTALACAO CONCLUIDA"
echo "========================================"

ros2 pkg prefix mogbe

echo "Workspace: $WS"
