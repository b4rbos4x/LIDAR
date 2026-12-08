# Instalação do LIROS no computador

## 1. Requisitos

- Ubuntu 22.04 LTS
- ROS 2 Humble
- Python 3
- Git
- Colcon
- Conexão de rede com a Raspberry Pi

## 2. Atualização do sistema

    sudo apt update

## 3. Verificação do ROS 2

    source /opt/ros/humble/setup.bash
    printenv ROS_DISTRO
    ros2 --help

O resultado de ROS_DISTRO deve ser humble.

Caso o ROS 2 não esteja instalado, consultar:

https://docs.ros.org/en/humble/Installation.html

## 4. Download do projeto

    git clone https://github.com/b4rbos4x/LIDAR.git
    cd LIDAR

## 5. Instalação das dependências

    bash scripts/instalar_dependencias.sh

## 6. Instalação do workspace

    bash scripts/instalar_workspace.sh

## 7. Configuração do ambiente

    bash scripts/configurar_ambiente.sh

Após iniciar uma nova sessão:

    source ~/.bashrc

## 8. Verificação da instalação

    bash scripts/verificar_instalacao.sh

## 9. Verificação dos pacotes

    ros2 pkg prefix mogbe
    ros2 pkg prefix slam_toolbox
    ros2 pkg prefix nav2_bringup

## 10. Inicialização do RViz2

    rviz2

## Observações

O instalador pressupõe que o ROS 2 Humble esteja instalado.

Caso o workspace mogbe_ws já exista, realizar um backup
antes de qualquer alteração.

A instalação automatizada ainda necessita de validação
em uma instalação limpa do Ubuntu 22.04.

Os recursos visuais e modelos de simulação não estão
integralmente incluídos nesta distribuição.
