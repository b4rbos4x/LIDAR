#!/usr/bin/env bash

ERROS=0

echo "========== SISTEMA =========="
cat /etc/os-release

echo "========== ROS 2 =========="

if [[ -f /opt/ros/humble/setup.bash ]]; then
    source /opt/ros/humble/setup.bash
else
    echo "ERRO: ROS 2 Humble nao instalado."
    exit 1
fi

if [[ -f "$HOME/mogbe_ws/install/setup.bash" ]]; then
    source "$HOME/mogbe_ws/install/setup.bash"
else
    echo "ERRO: Workspace nao compilado."
    exit 1
fi

echo "========== PACOTES =========="

for pacote in \
    mogbe \
    slam_toolbox \
    nav2_bringup \
    rviz2 \
    teleop_twist_keyboard \
    rmw_cyclonedds_cpp
do
    if ros2 pkg prefix "$pacote" >/dev/null 2>&1; then
        echo "OK: $pacote"
    else
        echo "ERRO: $pacote"
        ERROS=$((ERROS + 1))
    fi
done

echo "========== CONFIGURACOES =========="

echo "ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-NAO DEFINIDO}"
echo "ROS_LOCALHOST_ONLY=${ROS_LOCALHOST_ONLY:-NAO DEFINIDO}"
echo "RMW_IMPLEMENTATION=${RMW_IMPLEMENTATION:-NAO DEFINIDO}"

echo "========== MAPAS =========="

ls -lh "$HOME/mogbe_ws/maps/" 2>/dev/null

echo "========== DEPENDENCIAS =========="

rosdep check --from-paths "$HOME/mogbe_ws/src" --ignore-src \
|| ERROS=$((ERROS + 1))

echo "========== RESULTADO =========="

echo "Erros encontrados: $ERROS"

echo "A comunicacao com a Raspberry Pi deve ser testada separadamente."

exit "$ERROS"
