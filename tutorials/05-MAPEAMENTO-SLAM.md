# Mapeamento 2D com SLAM Toolbox

## 1. Objetivo

Construir mapas bidimensionais de ocupação
utilizando dados do LiDAR e da odometria.

## 2. Pacotes utilizados

- ROS 2 Humble
- SLAM Toolbox
- RViz2
- Navigation2
- MOGBE

## 3. Tópicos principais

- /scan
- /map
- /map_updates
- /diff_cont/odom
- /tf
- /tf_static

## 4. Frames de referência

    map
      |
    odom
      |
    base_footprint
      |
    laser_frame

Representação simplificada da cadeia de transformações.

## 5. Verificação dos dados

    ros2 topic hz /scan
    ros2 topic hz /diff_cont/odom
    ros2 topic info /scan -v

## 6. Verificação das transformações

    ros2 run tf2_ros tf2_echo odom base_footprint

    ros2 run tf2_ros tf2_echo base_footprint laser_frame

    ros2 run tf2_ros tf2_echo map odom

## 7. Configuração do SLAM

Consultar:

    config/mapper_params_online_async.yaml

E a configuração instalada no pacote MOGBE:

    src/mogbe-main/config/mapper_params_online_async.yaml

## 8. Parâmetros relevantes

- resolution
- max_laser_range
- map_update_interval
- minimum_time_interval
- minimum_travel_distance
- minimum_travel_heading
- transform_timeout
- tf_buffer_duration
- do_loop_closing

## 9. Verificação do SLAM

Com o sistema inicializado:

    ros2 node list
    ros2 param list /slam_toolbox
    ros2 param dump /slam_toolbox

## 10. Visualização

Utilizar o RViz2 para visualizar o mapa,
os dados LaserScan e as transformações TF.

## 11. Limitações

A qualidade do mapa depende da odometria,
da calibração, das transformações, da comunicação
e das características do ambiente.

A validação experimental deve ser realizada
em condições controladas de laboratório.
