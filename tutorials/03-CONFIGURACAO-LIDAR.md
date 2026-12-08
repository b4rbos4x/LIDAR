# Configuração do sensor LiDAR LD19

## 1. Características do projeto

- Sensor: LD19
- Comunicação: serial USB
- Baud rate: 230400
- Tópico ROS 2: /scan
- Frame: laser_frame

## 2. Identificação do dispositivo

    lsusb
    ls -l /dev/serial/by-id/
    ls -l /dev/ttyUSB*

## 3. Verificação do alias utilizado no projeto

    ls -l /dev/ttyLDLIAR
    readlink -f /dev/ttyLDLIAR

O alias pode não existir em uma instalação nova.

## 4. Verificação de portas ocupadas

    sudo lsof /dev/ttyUSB0
    sudo lsof /dev/ttyUSB1

Identificar o dispositivo correto antes de alterar
as configurações do driver.

## 5. Verificação do pacote

    ros2 pkg prefix ldlidar_stl_ros2
    ros2 pkg executables ldlidar_stl_ros2

## 6. Verificação dos dados publicados

Com o driver corretamente configurado e inicializado:

    ros2 topic info /scan -v
    ros2 topic hz /scan
    ros2 topic echo /scan --once

## 7. Visualização

No RViz2, adicionar uma visualização LaserScan
associada ao tópico /scan.

## 8. Problemas conhecidos

- Porta serial incorreta.
- Porta ocupada por outro processo.
- Permissões insuficientes.
- Incompatibilidade de QoS.
- Transformações TF ausentes.

## Observação

Consultar o manual operacional e as configurações
originais preservadas no backup da pesquisa.
