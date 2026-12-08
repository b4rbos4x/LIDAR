/***************************************************************
   Motor driver function definitions - by James Nugen
   *************************************************************/

#ifndef MOTOR_DRIVER_H
#define MOTOR_DRIVER_H

#ifdef L298_MOTOR_DRIVER
  #define LEFT_MOTOR_ENABLE   6
  #define LEFT_MOTOR_FORWARD  8
  #define LEFT_MOTOR_BACKWARD 7

  #define RIGHT_MOTOR_ENABLE   11
  #define RIGHT_MOTOR_FORWARD  12
  #define RIGHT_MOTOR_BACKWARD 10
#endif

void initMotorController();
void setMotorSpeed(int i, int spd);
void setMotorSpeeds(int leftSpeed, int rightSpeed);

#endif