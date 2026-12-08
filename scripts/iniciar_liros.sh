#!/bin/bash

# ============================================================
# LIROS - INICIALIZAÇÃO COMPLETA
# PC Ubuntu + Raspberry Pi / ROS 2 Humble
# ============================================================

set +u

HOST="${1:-liros.local}"
PI="liros@$HOST"
DOMAIN_ID=0

WS="$HOME/mogbe_ws"

SLAM_CONFIG="$WS/src/mogbe-main/config/mapper_params_online_async.yaml"
RVIZ_CONFIG="$WS/src/mogbe-main/config/view_mogbe_real.rviz"

TMP_DIR=$(mktemp -d /tmp/liros.XXXXXXXX) || exit 1
SSH_SOCK="$TMP_DIR/ssh.sock"

export ROS_DOMAIN_ID="$DOMAIN_ID"

# ============================================================
# LIMPEZA
# ============================================================

cleanup() {
    trap - EXIT INT TERM

    for f in "$TMP_DIR"/*.pid; do
        [ -f "$f" ] || continue

        read -r pid < "$f"

        [[ "$pid" =~ ^[0-9]+$ ]] || continue

        kill -INT -- "-$pid" 2>/dev/null || true
    done

    sleep 2

    ssh -S "$SSH_SOCK" -O exit "$PI" \
        >/dev/null 2>&1 || true

    rm -rf -- "$TMP_DIR"
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# ============================================================
# FUNÇÕES AUXILIARES
# ============================================================

falha() {
    echo "ERRO: $*" >&2
    exit 1
}

confirmar() {
    local resp

    read -r -p "$1 [s/N]: " resp

    [[ "$resp" =~ ^[sS]$ ]]
}

cabecalho() {
    clear

    echo "=================================================="
    echo "$1"
    echo "=================================================="
    echo
}

abrir_guia() {
    local titulo="$1"
    local nome="$2"

    shift 2

    gnome-terminal \
        --tab \
        --title="$titulo" \
        -- bash -c '

        clear

        echo "=================================================="
        echo "$1"
        echo "=================================================="
        echo

        titulo=$1
        pidfile=$2

        shift 2

        case "$titulo" in
            *BASE*|*LiDAR*)
                setsid "$@" > >(tee -a "${pidfile%.pid}.log") 2>&1 &
                ;;
            *)
                setsid "$@" &
                ;;
        esac

        pid=$!

        printf "%s\n" "$pid" > "$pidfile"

        trap '\''kill -INT -- "-$pid" 2>/dev/null || true'\'' INT TERM HUP

        wait "$pid"
        rc=$?

        rm -f -- "$pidfile"

        echo
        echo "=================================================="
        echo "Processo encerrado. Codigo: $rc"
        echo "=================================================="
        echo

        read -r -p "Pressione ENTER para fechar esta guia..." || true

    ' bash "$titulo" "$TMP_DIR/$nome.pid" "$@" \
        || falha "Não foi possível abrir $titulo"
}

# ============================================================
# VERIFICAÇÃO DO AMBIENTE LOCAL
# ============================================================

[ -r /opt/ros/humble/setup.bash ] \
    || falha "ROS Humble não encontrado no PC."

[ -r "$WS/install/setup.bash" ] \
    || falha "Workspace do PC não encontrado."

[ -r "$SLAM_CONFIG" ] \
    || falha "YAML não encontrado: $SLAM_CONFIG"

source /opt/ros/humble/setup.bash
source "$WS/install/setup.bash"

set +u

export ROS_DOMAIN_ID="$DOMAIN_ID"

# ============================================================
# APRESENTAÇÃO
# ============================================================

cabecalho "PROJETO LIROS - INICIALIZAÇÃO"

printf '\033[1;32m'
echo "Desenvolvido por: Gustavo Barbosa"
echo "Apresentado no CONICT 2026"
printf '\033[0m'

echo

cat <<'INTRO'
O LIROS é um projeto de robótica móvel para localização
e mapeamento simultâneos (SLAM) de ambientes internos.

Integra Raspberry Pi, LiDAR LD19, odometria e controle
de motores com ROS 2 Humble, SLAM Toolbox e RViz2
para construir mapas bidimensionais em tempo real.
INTRO

echo
echo "Raspberry: $PI"
echo "ROS_DOMAIN_ID: $DOMAIN_ID"
echo

confirmar "Deseja iniciar o LIROS?" || exit 0

# ============================================================
# 1/6 - DIAGNÓSTICO
# ============================================================

cabecalho "1/6 - DIAGNÓSTICO RASPBERRY + ROS 2"

echo "Conectando em $PI..."
echo

ssh -M -S "$SSH_SOCK" -fnN \
    -o ControlPersist=3600 \
    -o ConnectTimeout=5 \
    -o ServerAliveInterval=10 \
    -o ServerAliveCountMax=3 \
    "$PI" || falha "Conexão SSH indisponível."

ssh -S "$SSH_SOCK" "$PI" bash -s <<'REMOTE'

set -e

export ROS_DOMAIN_ID=0

source /opt/ros/humble/setup.bash
source "$HOME/mogbe_ws/install/setup.bash"

echo "========== RASPBERRY =========="

echo "Hostname: $(hostname)"

printf 'Modelo: '
tr -d '\0' < /proc/device-tree/model 2>/dev/null || true
echo

echo "IP: $(hostname -I)"

echo
echo "========== MEMÓRIA =========="

free -h

echo
echo "========== ARMAZENAMENTO =========="

df -h /

echo
echo "========== ALIMENTAÇÃO =========="

if command -v vcgencmd >/dev/null 2>&1; then

    estado=$(vcgencmd get_throttled)

    echo "Alimentação: $estado"

    if [ "$estado" != "throttled=0x0" ]; then
        echo "ERRO: Alerta de alimentação atual ou histórico."
        exit 1
    fi

else

    echo "ERRO: Não foi possível verificar a alimentação."
    exit 1

fi

echo
echo "========== PACOTES ROS 2 =========="

ros2 pkg prefix mogbe
ros2 pkg prefix ldlidar_stl_ros2

echo
echo "========== PORTAS SERIAIS =========="

for porta in /dev/ttyBASE /dev/ttyLDLIAR; do

    if [ ! -c "$porta" ]; then
        echo "ERRO: Porta ausente: $porta"
        exit 1
    fi

    ls -l "$porta"

done

BASE_REAL=$(readlink -f /dev/ttyBASE)
LIDAR_REAL=$(readlink -f /dev/ttyLDLIAR)

echo
echo "========== IDENTIFICAÇÃO =========="

echo "Arduino: /dev/ttyBASE -> $BASE_REAL"
echo "LiDAR:   /dev/ttyLDLIAR -> $LIDAR_REAL"

if [ "$BASE_REAL" = "$LIDAR_REAL" ]; then

    echo "ERRO: Arduino e LiDAR apontam para a mesma porta."
    exit 1

fi

echo
echo "========== DIAGNÓSTICO CONCLUÍDO =========="

REMOTE

[ "$?" -eq 0 ] || falha "Diagnóstico remoto falhou."

echo
echo "========== VERIFICAÇÃO DOS NÓS =========="

nos=$(timeout 15s ros2 node list 2>/dev/null) \
    || falha "Não foi possível consultar os nós ROS."

if printf '%s\n' "$nos" | grep -Ex \
'/(controller_manager|diff_cont|joint_broad|ldlidar_published|slam_toolbox|robot_state_publisher|rviz|rviz2|teleop_twist_keyboard)'; then

    falha "Existem nós ativos. Encerre a sessão anterior."

fi

echo

confirmar "Diagnóstico OK?" || exit 0

# ============================================================
# 2/6 - BASE + MOTORES
# ============================================================

cabecalho "2/6 - BASE + MOTORES"

abrir_guia "1 - BASE + MOTORES" base \
    ssh -tt -S "$SSH_SOCK" "$PI" \
    'export ROS_DOMAIN_ID=0;
    source /opt/ros/humble/setup.bash &&
    source "$HOME/mogbe_ws/install/setup.bash" &&
    exec ros2 launch mogbe mogbe_robot_pi.launch.py'

echo "Aguarde a inicialização da base."
echo
echo "Verifique as seguintes mensagens:"
echo
echo "Configured and activated joint_broad"
echo "Configured and activated diff_cont"
echo

confirmar "Os dois controladores foram ativados?" || exit 0

for controlador in joint_broad diff_cont; do

    if grep -Fq "Configured and activated $controlador" \
        "$TMP_DIR/base.log" 2>/dev/null; then

        printf '\033[1;32m[OK] %s configurado e ativado.\033[0m\n' \
            "$controlador"

    else

        falha "Controlador não confirmado: $controlador"

    fi

done

echo

confirmar "Base iniciou corretamente? Mantenha os motores desabilitados" \
    || exit 0

# ============================================================
# 3/6 - LiDAR LD19
# CORREÇÃO: UTILIZAÇÃO DA PORTA PERSISTENTE
# ============================================================

cabecalho "3/6 - LiDAR LD19"

echo "Verificando disponibilidade da porta do LiDAR..."
echo

ssh -S "$SSH_SOCK" "$PI" '
    test -c /dev/ttyLDLIAR &&
    command -v fuser >/dev/null &&
    ! fuser /dev/ttyLDLIAR >/dev/null 2>&1
' || falha "Porta LiDAR indisponível ou ocupada. Confira a configuração da base."

echo "Porta configurada: /dev/ttyLDLIAR"
echo "Modelo: LDLiDAR_LD19"
echo "Baud rate: 230400"
echo "Topico: /scan"
echo "Frame: laser_frame"
echo

abrir_guia "2 - LiDAR LD19" lidar \
    ssh -tt -S "$SSH_SOCK" "$PI" \
    'export ROS_DOMAIN_ID=0;
    source /opt/ros/humble/setup.bash &&
    source "$HOME/mogbe_ws/install/setup.bash" &&
    exec ros2 run ldlidar_stl_ros2 ldlidar_stl_ros2_node \
    --ros-args \
    -p port_name:=/dev/ttyLDLIAR \
    -p product_name:=LDLiDAR_LD19 \
    -p topic_name:=scan \
    -p frame_id:=laser_frame \
    -p port_baudrate:=230400'

echo
echo "Aguarde a inicialização na guia LiDAR."
echo
echo "Para verificar os dados em outro terminal:"
echo
echo "ros2 topic hz /scan"
echo
echo "ros2 topic echo /scan sensor_msgs/msg/LaserScan --once --qos-reliability best_effort"
echo
echo "ros2 run tf2_ros tf2_echo base_footprint laser_frame"
echo

confirmar "Você confirmou mensagens /scan e a TF do LiDAR?" \
    || exit 0

printf '\033[1;32m[OK] LiDAR confirmado manualmente.\033[0m\n'

# ============================================================
# 4/6 - SLAM TOOLBOX
# ============================================================

cabecalho "4/6 - SLAM TOOLBOX"

echo "Arquivo de configuração:"
echo "$SLAM_CONFIG"
echo

abrir_guia "3 - SLAM TOOLBOX" slam \
    ros2 launch slam_toolbox online_async_launch.py \
    "slam_params_file:=$SLAM_CONFIG" \
    use_sim_time:=false

echo
echo "Aguarde a inicialização do SLAM Toolbox."
echo
echo "Verifique o tópico /map e a transformação map -> odom."
echo
echo "ros2 topic list"
echo
echo "ros2 run tf2_ros tf2_echo map odom"
echo

confirmar "SLAM iniciou e você confirmou /map e TF map -> odom?" \
    || exit 0

# ============================================================
# 5/6 - RViz2
# ============================================================

cabecalho "5/6 - RViz2"

if [ -r "$RVIZ_CONFIG" ]; then

    echo "Carregando configuração personalizada:"
    echo "$RVIZ_CONFIG"

    abrir_guia "4 - RViz2" rviz \
        rviz2 -d "$RVIZ_CONFIG"

else

    echo "Aviso: configuração personalizada não encontrada."
    echo "Abrindo RViz2 padrão."

    abrir_guia "4 - RViz2" rviz rviz2

fi

echo

confirmar "RViz abriu corretamente?" || exit 0

# ============================================================
# 6/6 - FINALIZAÇÃO
# ============================================================

cabecalho "6/6 - FINALIZAÇÃO"

echo "Mantenha os motores desabilitados durante o diagnóstico."

cabecalho "LIROS - INICIALIZAÇÃO CONCLUÍDA"

printf '\033[1;32m'

echo "[OK] Conexão SSH"
echo "[OK] Diagnóstico Raspberry Pi"
echo "[OK] Portas seriais verificadas"
echo "[OK] Controladores confirmados por log"
echo "[OK] LiDAR confirmado manualmente"
echo "[OK] SLAM Toolbox confirmado manualmente"
echo "[OK] RViz2 confirmado manualmente"

printf '\033[0m'

echo
echo "=================================================="
echo "CONFIGURAÇÃO SERIAL"
echo "=================================================="
echo
echo "Arduino: /dev/ttyBASE"
echo "LiDAR:   /dev/ttyLDLIAR"
echo
echo "=================================================="
echo
echo "Mantenha este terminal aberto durante a sessão."
echo

read -r -p "Com o robô parado, pressione ENTER para encerrar..." || true
