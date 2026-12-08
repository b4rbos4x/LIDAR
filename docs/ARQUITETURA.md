# Arquitetura do sistema LIROS

## 1. Visão geral

O LIROS utiliza uma arquitetura distribuída
para aquisição, processamento e visualização
de dados de mapeamento bidimensional.

## 2. Camada de hardware

- Raspberry Pi 3.
- Arduino Nano.
- Sensor LiDAR LD19.
- Motores e encoders.
- Computador de processamento.

## 3. Camada de software

- Ubuntu 22.04.
- ROS 2 Humble.
- SLAM Toolbox.
- RViz2.
- Navigation2.
- Pacote MOGBE.
- ROSArduinoBridge.

## 4. Comunicação

O computador e a Raspberry Pi comunicam-se
por meio da rede local e do middleware ROS 2.

## 5. Diagrama funcional

```mermaid
flowchart TD
    PC[Computador ROS 2] <--> PI[Raspberry Pi]
    PC --- SLAM[SLAM Toolbox]
    PC --- RVIZ[RViz2]
    PI <--> LIDAR[LiDAR LD19]
    PI <--> ARD[Arduino Nano]
    ARD --- MOT[Motores e encoders]
```

## 6. Fluxo de informações

Os dados do LiDAR são disponibilizados no tópico /scan.

Os dados de odometria são disponibilizados
no tópico /diff_cont/odom.

O SLAM Toolbox utiliza os dados e as transformações
para estimar a localização e gerar o mapa.

O RViz2 permite visualizar os resultados.

## 7. Transformações

- map
- odom
- base_footprint
- laser_frame

## 8. Expansão futura

O sistema constitui uma base experimental
para estudos de localização, mapeamento
e navegação autônoma com Navigation2.
