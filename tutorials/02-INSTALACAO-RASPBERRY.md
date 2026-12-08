# Configuração da Raspberry Pi

## 1. Hardware

- Raspberry Pi 3
- Arduino Nano
- Sensor LiDAR LD19
- Sistema de acionamento dos motores
- Rede local

## 2. Sistema operacional

Utilizar uma instalação compatível do Ubuntu 22.04
com ROS 2 Humble.

## 3. Identificação do sistema

    uname -m
    cat /etc/os-release
    hostname
    hostname -I

## 4. Configuração do ambiente ROS 2

    source /opt/ros/humble/setup.bash

    export ROS_DOMAIN_ID=0
    export ROS_LOCALHOST_ONLY=0
    export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

O computador e a Raspberry Pi devem utilizar
configurações ROS 2 compatíveis.

## 5. Instalação do projeto

    git clone https://github.com/b4rbos4x/LIDAR.git
    cd LIDAR

    bash scripts/instalar_dependencias.sh
    bash scripts/instalar_workspace.sh
    bash scripts/configurar_ambiente.sh

## 6. Permissões das portas seriais

    sudo usermod -aG dialout "$USER"

Encerrar a sessão e entrar novamente.

## 7. Identificação dos dispositivos USB

    lsusb
    ls -l /dev/serial/by-id/
    ls -l /dev/ttyUSB*
    ls -l /dev/ttyACM*

## 8. Verificação da comunicação ROS 2

    ros2 node list
    ros2 topic list

## Observações

Os nomes das portas USB podem variar.

Não assumir que o Arduino ou o LiDAR sempre
utilizarão a mesma porta serial.

A instalação na Raspberry Pi deve ser validada
considerando sua arquitetura, memória e sistema operacional.

Os testes de hardware devem ser realizados no laboratório,
com supervisão e condições seguras de operação.
