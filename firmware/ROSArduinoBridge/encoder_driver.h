/* *************************************************************
   Encoder driver function definitions - por James Nugen
   ************************************************************ */
   
#ifndef ENCODER_DRIVER_H
#define ENCODER_DRIVER_H

#ifdef ARDUINO_ENC_COUNTER
  // Mapeamento dos pinos do encoder esquerdo (Porta D - Pinos D2 e D3 no Arduino Nano)
  #define LEFT_ENC_PIN_A PD2  // Pino D2
  #define LEFT_ENC_PIN_B PD3  // Pino D3
  
  // Mapeamento dos pinos do encoder direito (Porta C - Pinos A4 e A5 no Arduino Nano)
  #define RIGHT_ENC_PIN_A PC4  // Pino A4
  #define RIGHT_ENC_PIN_B PC5  // Pino A5
#endif
   
long readEncoder(int i);
void resetEncoder(int i);
void resetEncoders();

#endif