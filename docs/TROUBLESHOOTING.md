# Diagnóstico e solução de problemas

## 1. Porta serial ocupada

Sintoma:

O driver LiDAR não consegue abrir a porta USB.

Diagnóstico:

    sudo lsof /dev/ttyUSB0
    sudo lsof /dev/ttyUSB1

Possível causa:

Outro processo ROS 2 está utilizando a mesma porta.

Identificar o processo e encerrar corretamente
a aplicação responsável antes de reiniciar o driver.

## 2. Porta serial incorreta

Diagnóstico:

    lsusb
    ls -l /dev/serial/by-id/
    ls -l /dev/ttyUSB*

Os nomes ttyUSB0 e ttyUSB1 podem mudar.

## 3. Problemas de QoS

Diagnóstico:

    ros2 topic info /scan -v

Verificar as políticas de confiabilidade
do publicador e dos assinantes.

## 4. Mapa duplicado ou deslocado

Possíveis causas:

- Erros de odometria.
- Transformações TF inconsistentes.
- Parâmetros SLAM inadequados.
- Problemas de sincronização.
- Erros de calibração.

Diagnóstico:

    ros2 topic hz /scan
    ros2 topic hz /diff_cont/odom

    ros2 run tf2_ros tf2_echo odom base_footprint

    ros2 run tf2_ros tf2_echo map odom

## 5. Parâmetros YAML não aplicados

Diagnóstico:

    ros2 param dump /slam_toolbox

Comparar os parâmetros ativos com o arquivo YAML.

Confirmar qual arquivo de configuração foi
efetivamente carregado pelo launch.

## 6. Nós ROS 2 não encontrados

Diagnóstico:

    printenv ROS_DOMAIN_ID
    printenv ROS_LOCALHOST_ONLY
    printenv RMW_IMPLEMENTATION

    ros2 node list
    ros2 topic list

Verificar a configuração dos dois computadores
e a comunicação pela rede local.

## 7. Mapa não salvo

Diagnóstico:

    ros2 topic info /map
    ros2 pkg prefix nav2_map_server

Confirmar a existência do tópico e as permissões
do diretório de destino.

## 8. Recursos visuais ausentes

Alguns modelos e meshes não foram incluídos
na distribuição pública.

Consultar o backup original e as respectivas licenças.

## 9. Erro de referência HEAD no Git

Diagnóstico:

    git status
    git fetch origin
    git rev-parse HEAD
    git rev-parse origin/main
    git fsck --full

Evitar comandos destrutivos antes de identificar
a causa do conflito.

## 10. Registro de novos problemas

Registrar:

- Data.
- Ambiente utilizado.
- Mensagem de erro.
- Possível causa.
- Procedimento realizado.
- Resultado obtido.

As causas descritas neste documento são hipóteses
de diagnóstico e não se aplicam necessariamente
a todas as ocorrências.
