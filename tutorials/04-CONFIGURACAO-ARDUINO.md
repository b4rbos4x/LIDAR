# Firmware Arduino

## 1. Hardware utilizado

Arduino Nano integrado ao sistema de controle
e leitura de odometria do robô.

## 2. Localização do firmware

    firmware/ROSArduinoBridge/

## 3. Arquivo principal

    firmware/ROSArduinoBridge/ROSArduinoBridge.ino

## 4. Arquivos complementares

- commands.h
- diff_controller.h
- encoder_driver.h
- encoder_driver.ino
- motor_driver.h
- motor_driver.ino
- sensors.h
- servos.h
- servos.ino

## 5. Ambiente de desenvolvimento

Arduino IDE:

https://www.arduino.cc/en/software

## 6. Identificação da porta serial

    lsusb
    ls -l /dev/serial/by-id/
    ls -l /dev/ttyUSB*
    ls -l /dev/ttyACM*

## 7. Verificação da comunicação

    ros2 topic list
    ros2 topic info /diff_cont/odom

## 8. Cuidados

Preservar uma cópia do firmware original.

Confirmar a versão da placa, o circuito elétrico
e as configurações antes de atualizar o firmware.

A gravação e os testes de acionamento devem ser
realizados no laboratório sob supervisão.

## 9. Créditos

O firmware é baseado no ROSArduinoBridge.

Consultar docs/CREDITOS.md e os avisos de direitos
autorais presentes nos arquivos originais.
