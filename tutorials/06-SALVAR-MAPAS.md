# Salvamento e exportação de mapas

## 1. Configurar o ambiente

    source /opt/ros/humble/setup.bash
    source ~/mogbe_ws/install/setup.bash

## 2. Criar diretório

    mkdir -p ~/mogbe_ws/maps

## 3. Verificar o tópico do mapa

    ros2 topic info /map

## 4. Salvar o mapa

    ros2 run nav2_map_server map_saver_cli \
    -f ~/mogbe_ws/maps/mapa_liros

## 5. Arquivos gerados

    mapa_liros.pgm
    mapa_liros.yaml

## 6. Verificar os arquivos

    ls -lh ~/mogbe_ws/maps/

## 7. Exportação para PDF

Instalar a biblioteca Pillow, se necessário:

    sudo apt install python3-pil

Converter a imagem:

    python3 -c "from PIL import Image; Image.open('mapa_liros.pgm').convert('RGB').save('mapa_liros.pdf')" 

Executar o comando dentro do diretório do mapa.

## 8. Preservação

Manter os arquivos PGM e YAML juntos.

O PDF é destinado à visualização e documentação.

O arquivo YAML contém informações necessárias
para interpretar o mapa no ROS 2.

## 9. Publicação

Publicar somente mapas cuja divulgação
tenha sido devidamente autorizada.
