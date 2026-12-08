#!/bin/bash
# ============================================================
# LIROS - TESTE DE ODOMETRIA + COMANDOS PRONTOS
# ============================================================
#
# Ordem:
#   1) Conecta SSH + abre guia 1 - BASE (ODOM) e aguarda confirmação
#   2) Abre guia 2 - TELEOP
#   3) Abre guia 3 - COMANDOS PRONTOS (ex: 30 cm frente) + diagnóstico
#
# Uso:
#   ./testar_odometria.sh
#   ./testar_odometria.sh raspberrypi.local
# ============================================================

set -u

HOST="${1:-liros.local}"
PI="liros@$HOST"
DOMAIN_ID=0
WS="$HOME/mogbe_ws"
CMD_VEL_TOPIC="/diff_cont/cmd_vel_unstamped"

SSH_SOCK="/tmp/liros_odom_${HOST}_$$.sock"
TMP_DIR="/tmp/liros_odom_tabs_$$"

cleanup() {
    rm -rf "$TMP_DIR" 2>/dev/null || true
    ssh -S "$SSH_SOCK" -O exit "$PI" 2>/dev/null || true
    rm -f "$SSH_SOCK" 2>/dev/null || true
}
trap cleanup EXIT

confirmar() {
    read -p "$1 [s/N]: " RESP
    [[ "$RESP" =~ ^[sS]$ ]]
}

abrir_guia() {
    local titulo="$1"
    local script_path="$2"
    gnome-terminal --tab --title="$titulo" -- bash -c "'$script_path'"
    sleep 0.6
}

mkdir -p "$TMP_DIR"

clear
echo "=========================================="
echo "   LIROS - TESTE DE ODOMETRIA"
echo "=========================================="
echo "Destino   : $PI"
echo "DOMAIN_ID : $DOMAIN_ID"
echo "Tópico cmd: $CMD_VEL_TOPIC"
echo

confirmar "Iniciar teste de odometria?" || exit 0

# ============================================================
# 1. CONEXÃO SSH + GUIA BASE
# ============================================================
echo
echo "Conectando em $PI..."
ssh -M -S "$SSH_SOCK" -fnN \
    -o ControlPersist=3600 \
    -o ConnectTimeout=5 \
    -o ServerAliveInterval=10 \
    -o ServerAliveCountMax=3 \
    "$PI" || {
    echo "ERRO: Não foi possível conectar em $PI."
    exit 1
}

cat > "$TMP_DIR/base.sh" <<EOF
#!/bin/bash
export ROS_DOMAIN_ID=$DOMAIN_ID
set +u
source /opt/ros/humble/setup.bash
[ -f ~/mogbe_ws/install/setup.bash ] && source ~/mogbe_ws/install/setup.bash
set -u

echo "=========================================="
echo "          1 - BASE + MOTORES (ODOM)"
echo "=========================================="
ssh -t -S "$SSH_SOCK" "$PI" '
    export ROS_DOMAIN_ID=$DOMAIN_ID
    set +u
    source /opt/ros/humble/setup.bash
    [ -f ~/mogbe_ws/install/setup.bash ] && source ~/mogbe_ws/install/setup.bash
    set -u
    ros2 launch mogbe mogbe_robot_pi.launch.py
'
exec bash
EOF
chmod +x "$TMP_DIR/base.sh"

abrir_guia "1 - BASE (ODOM)" "$TMP_DIR/base.sh"
sleep 3

echo
confirmar "A BASE conectou e iniciou corretamente para abrir o TELEOP?" || exit 0

# ============================================================
# 2. GUIA TELEOP
# ============================================================
cat > "$TMP_DIR/teleop.sh" <<EOF
#!/bin/bash
export ROS_DOMAIN_ID=$DOMAIN_ID
set +u
source /opt/ros/humble/setup.bash
[ -f "$WS/install/setup.bash" ] && source "$WS/install/setup.bash"
set -u

echo "=========================================="
echo "               2 - TELEOP"
echo "=========================================="
ros2 run teleop_twist_keyboard teleop_twist_keyboard --ros-args -r /cmd_vel:=$CMD_VEL_TOPIC
exec bash
EOF
chmod +x "$TMP_DIR/teleop.sh"

abrir_guia "2 - TELEOP" "$TMP_DIR/teleop.sh"
sleep 2

# ============================================================
# 3. GUIA COMANDOS PRONTOS + CHECAGEM DE ODOMETRIA
# ============================================================
cat > "$TMP_DIR/comandos_odom.py" <<PYEOF
import math
import time
import rclpy
from rclpy.node import Node
from nav_msgs.msg import Odometry
from geometry_msgs.msg import Twist

CMD_TOPIC = "$CMD_VEL_TOPIC"

def get_yaw(q):
    siny_cosp = 2.0 * (q.w * q.z + q.x * q.y)
    cosy_cosp = 1.0 - 2.0 * (q.y * q.y + q.z * q.z)
    return math.atan2(siny_cosp, cosy_cosp)

class LirosTester(Node):
    def __init__(self, odom_topic):
        super().__init__('liros_odom_quick_test')
        self.odom_topic = odom_topic
        self.last_odom = None
        self.create_subscription(Odometry, odom_topic, self._odom_cb, 10)
        self.cmd_pub = self.create_publisher(Twist, CMD_TOPIC, 10)

    def _odom_cb(self, msg):
        self.last_odom = msg

    def get_odom(self, timeout_sec=3.0):
        self.last_odom = None
        end = time.monotonic() + timeout_sec
        while rclpy.ok() and self.last_odom is None and time.monotonic() < end:
            rclpy.spin_once(self, timeout_sec=0.05)
        return self.last_odom

    def send_pulse(self, vx, wz, duration_sec, label):
        print(f"\n>>> Executando: {label} (vx={vx:+.2f} m/s, wz={wz:+.2f} rad/s por {duration_sec:.2f}s)")
        m0 = self.get_odom()
        if m0 is None:
            print(f"ERRO: Nenhuma mensagem recebida em '{self.odom_topic}'. Verifique se a BASE está publicando odometria.")
            return

        x0, y0 = m0.pose.pose.position.x, m0.pose.pose.position.y
        yaw0 = get_yaw(m0.pose.pose.orientation)

        twist = Twist()
        twist.linear.x = float(vx)
        twist.angular.z = float(wz)

        rate_hz = 20.0
        dt = 1.0 / rate_hz
        steps = max(1, int(round(duration_sec * rate_hz)))

        for _ in range(steps):
            self.cmd_pub.publish(twist)
            rclpy.spin_once(self, timeout_sec=0.0)
            time.sleep(dt)

        stop = Twist()
        for _ in range(5):
            self.cmd_pub.publish(stop)
            rclpy.spin_once(self, timeout_sec=0.0)
            time.sleep(0.05)

        time.sleep(0.2)
        m1 = self.get_odom()
        if m1 is None:
            print("ERRO: Perdeu leitura de odometria após o movimento.")
            return

        x1, y1 = m1.pose.pose.position.x, m1.pose.pose.position.y
        yaw1 = get_yaw(m1.pose.pose.orientation)

        dist = math.hypot(x1 - x0, y1 - y0)
        dyaw_deg = math.degrees(math.atan2(math.sin(yaw1 - yaw0), math.cos(yaw1 - yaw0)))

        print(f"Inicial   : x={x0:+.4f} m | y={y0:+.4f} m | yaw={math.degrees(yaw0):+.2f}°")
        print(f"Final     : x={x1:+.4f} m | y={y1:+.4f} m | yaw={math.degrees(yaw1):+.2f}°")
        print(f"Deslocam. : {dist:.4f} m (alvo linear: {abs(vx)*duration_sec:.4f} m) | ΔYaw: {dyaw_deg:+.2f}°")

        if abs(vx) > 0 and abs(wz) == 0:
            alvo = abs(vx) * duration_sec
            erro_pct = ((dist - alvo) / alvo) * 100.0
            print(f"Erro linear vs alvo teórico: {erro_pct:+.2f}%  (meça com trena no chão e compare com {dist:.4f} m)")

def main():
    rclpy.init()
    probe = rclpy.create_node('liros_odom_probe')
    topics = [t[0] for t in probe.get_topic_names_and_types()]
    probe.destroy_node()

    odom_topic = '/diff_cont/odom' if '/diff_cont/odom' in topics else '/odom'
    print("==========================================")
    print("      3 - COMANDOS PRONTOS / ODOMETRIA")
    print("==========================================")
    print(f"Tópico de odometria detectado: {odom_topic}")
    print(f"Tópico de comando           : {CMD_TOPIC}")

    tester = LirosTester(odom_topic)

    try:
        while True:
            print("\nEscolha um comando:")
            print("  [1] Andar 30 cm (0.30 m) para frente  (0.15 m/s por 2.0s)")
            print("  [2] Andar 30 cm (0.30 m) para trás    (-0.15 m/s por 2.0s)")
            print("  [3] Andar 1.00 m para frente          (0.20 m/s por 5.0s)")
            print("  [4] Girar ~90° anti-horário           (0.50 rad/s por ~1.57s)")
            print("  [5] Apenas ler odometria atual (parado)")
            print("  [0] Sair")
            choice = input("Opção: ").strip()

            if choice == '0':
                break
            elif choice == '1':
                tester.send_pulse(0.15, 0.0, 2.0, "30 cm para frente")
            elif choice == '2':
                tester.send_pulse(-0.15, 0.0, 2.0, "30 cm para trás")
            elif choice == '3':
                tester.send_pulse(0.20, 0.0, 5.0, "1.00 m para frente")
            elif choice == '4':
                tester.send_pulse(0.0, 0.50, math.pi / 2.0 / 0.50, "Giro ~90°")
            elif choice == '5':
                m = tester.get_odom()
                if m:
                    p = m.pose.pose.position
                    y = math.degrees(get_yaw(m.pose.pose.orientation))
                    print(f"Odometria atual -> x={p.x:+.4f} m | y={p.y:+.4f} m | yaw={y:+.2f}°")
                else:
                    print("Sem dados no tópico de odometria.")
            else:
                print("Opção inválida.")
    except (EOFError, KeyboardInterrupt):
        print("\nEncerrando menu de comandos...")
    finally:
        tester.destroy_node()
        rclpy.shutdown()

if __name__ == '__main__':
    main()
PYEOF

cat > "$TMP_DIR/comandos.sh" <<EOF
#!/bin/bash
export ROS_DOMAIN_ID=$DOMAIN_ID
set +u
source /opt/ros/humble/setup.bash
[ -f "$WS/install/setup.bash" ] && source "$WS/install/setup.bash"
set -u

python3 "$TMP_DIR/comandos_odom.py"
exec bash
EOF
chmod +x "$TMP_DIR/comandos.sh"

abrir_guia "3 - COMANDOS PRONTOS" "$TMP_DIR/comandos.sh"

echo
echo "Guias abertas em sequência na mesma janela:"
echo "  1 - BASE (ODOM)"
echo "  2 - TELEOP"
echo "  3 - COMANDOS PRONTOS"
echo
read -p "Pressione ENTER para encerrar o script principal..."
