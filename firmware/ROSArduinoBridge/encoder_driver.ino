/* *************************************************************
   Encoder definitions and implementations
   
   Modificado para o robô LIROS:
   - Inversão da polaridade do encoder esquerdo em readEncoder(LEFT)
     utilizando (-left_enc_pos) para alinhar a odometria positiva
     ao avançar em linha reta.
   ************************************************************ */
   
#ifdef USE_BASE

#ifdef ROBOGAIA
  /* The Robogaia Mega Encoder shield */
  #include "MegaEncoderCounter.h"

  /* Create the encoder shield object */
  MegaEncoderCounter encoders = MegaEncoderCounter(4); // Mode 4X Count
  
  /* Wrap the encoder reading function */
  long readEncoder(int i) {
    if (i == LEFT) return encoders.YAxisGetCount();
    else return encoders.XAxisGetCount();
  }

  /* Wrap the encoder reset function */
  void resetEncoder(int i) {
    if (i == LEFT) return encoders.YAxisReset();
    else return encoders.XAxisReset();
  }

#elif defined(ARDUINO_ENC_COUNTER)
  volatile long left_enc_pos = 0L;
  volatile long right_enc_pos = 0L;
  static const int8_t ENC_STATES [] = {0,1,-1,0,-1,0,0,1,1,0,0,-1,0,-1,1,0}; // Tabela de estados de quadratura
    
  /* Rotina de Interrupção para o Encoder ESQUERDO (Pinos D2 / D3 - PORTD) */
  ISR (PCINT2_vect){
    static uint8_t enc_last = 0;
        
    enc_last <<= 2; // Desloca 2 bits para a posição anterior
    enc_last |= (PIND & (3 << 2)) >> 2; // Lê os pinos PD2 e PD3
  
    left_enc_pos += ENC_STATES[(enc_last & 0x0f)];
  }
  
  /* Rotina de Interrupção para o Encoder DIREITO (Pinos A4 / A5 - PORTC) */
  ISR (PCINT1_vect){
    static uint8_t enc_last = 0;
            
    enc_last <<= 2; // Desloca 2 bits para a posição anterior
    enc_last |= (PINC & (3 << 4)) >> 4; // Lê os pinos PC4 e PC5
  
    right_enc_pos += ENC_STATES[(enc_last & 0x0f)];
  }
  
  /* Retorna a contagem atualizada dos encoders */
  long readEncoder(int i) {
    if (i == LEFT) return left_enc_pos; // Inverte o sinal para tornar a contagem positiva ao avançar
    else return right_enc_pos;
  }

  /* Reseta a contagem de um encoder individual */
  void resetEncoder(int i) {
    if (i == LEFT){
      left_enc_pos = 0L;
      return;
    } else { 
      right_enc_pos = 0L;
      return;
    }
  }

#else
  #error A valid encoder driver must be selected in ROSArduinoBridge.ino!
#endif

/* Reseta a contagem de ambos os encoders */
void resetEncoders() {
  resetEncoder(LEFT);
  resetEncoder(RIGHT);
}

#endif