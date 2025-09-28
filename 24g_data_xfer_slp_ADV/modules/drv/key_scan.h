#ifndef _KEY_SCAN_H_
#define _KEY_SCAN_H_
#include <stdio.h>
#include "string.h"

/*********************************************************************
*����ֵ�����key_value������
*����ɨ����Ҫ��Timer1��Timer1�ж�
*��Ҫ��Timer1_ISR�����е���key_scan()����
*key_Init();
*Timer1_Init(TIMER1_DIV_8);
*Timer1_start(10000,0);		//��ʱ10ms
**********************************************************************/

//���Ŷ���

//             ROW1(PB7)        ROW2(PB6)          ROW3(PA3)
// COL1(PB0)
// COL2(PB1)
// COL3(PB2)
//
//
//
#define LED                          GPIO_PIN15
#define LED_ON                       1
#define LED_OFF                      0

#define CONFIG_KEY_SCAN_BITMAP_ENABLE   1
#if 0
//ROW1
#define X0_OUT_L   (TRISB7=IO_DIR_OUTPUT,RB7=IO_LOW)
#define X0_OUT_H   (TRISB7=IO_DIR_OUTPUT,RB7=IO_HIGH)
#define X0_IN      (TRISB7=IO_DIR_INPUT,PHCON7=IO_PULLUP_ENABLE)
#define X0_INT_ENABLE       (WUB7=WUCON_ENABLE )
#define X0_INT_DISABLE      (WUB7=WUCON_DISABLE)
#define X0   RB7
//ROW2
#define X1_OUT_L   (TRISB6=IO_DIR_OUTPUT,RB6=IO_LOW)
#define X1_OUT_H   (TRISB6=IO_DIR_OUTPUT,RB6=IO_HIGH)
#define X1_IN      (TRISB6=IO_DIR_INPUT,PHCON6=IO_PULLUP_ENABLE)
#define X1_INT_ENABLE       (WUB6=WUCON_ENABLE )
#define X1_INT_DISABLE      (WUB6=WUCON_DISABLE)
#define X1   RB6
//ROW3
#define X2_OUT_L   (TRISB5=IO_DIR_OUTPUT,RB5=IO_LOW)
#define X2_OUT_H   (TRISB5=IO_DIR_OUTPUT,RB5=IO_HIGH)
#define X2_IN      (TRISB5=IO_DIR_INPUT,PHCON5=IO_PULLUP_ENABLE)
#define X2_INT_ENABLE       (WUB5=WUCON_ENABLE )
#define X2_INT_DISABLE      (WUB5=WUCON_DISABLE)
#define X2   RB5
//ROW4
#define X3_OUT_L   (TRISB4=IO_DIR_OUTPUT,RB4=0)
#define X3_OUT_H   (TRISB4=IO_DIR_OUTPUT,RB4=IO_HIGH)
#define X3_IN      (TRISB4=IO_DIR_INPUT,PHCON4=IO_PULLUP_ENABLE)
#define X3_INT_ENABLE    (WUB4=WUCON_ENABLE )
#define X3_INT_DISABLE   (WUB4=WUCON_DISABLE)
#define X3   RB4
//ROW5
#define X4_OUT_L   (TRISB3=IO_DIR_OUTPUT,RB3=IO_LOW)
#define X4_OUT_H   (TRISB3=IO_DIR_OUTPUT,RB3=IO_HIGH)
#define X4_IN      (TRISB3=IO_DIR_INPUT,PHCON3=IO_PULLUP_ENABLE)
#define X4_INT_ENABLE  (WUB3=WUCON_ENABLE )
#define X4_INT_DISABLE  (WUB3=WUCON_DISABLE)
#define X4   RB3




//COL1
#define Y0_IN      (TRISB0=IO_DIR_INPUT,PHCON0=IO_PULLUP_ENABLE)
#define Y0_OUT_L   (TRISB0=IO_DIR_OUTPUT,RB0=IO_LOW)
#define Y0_OUT_H   (TRISB0=IO_DIR_OUTPUT,RB0=IO_HIGH)
#define Y0_INT_ENABLE  (WUB0=WUCON_ENABLE )
#define Y0_INT_DISABLE  (WUB0=WUCON_DISABLE)
#define Y0   RB0
//COL2
#define Y1_IN      (TRISB1=IO_DIR_INPUT,PHCON1=IO_PULLUP_ENABLE)
#define Y1_OUT_L   (TRISB1=IO_DIR_OUTPUT,RB1=IO_LOW)
#define Y1_OUT_H   (TRISB1=IO_DIR_OUTPUT,RB1=IO_HIGH)
#define Y1_INT_ENABLE  (WUB1=WUCON_ENABLE )
#define Y1_INT_DISABLE  (WUB1=WUCON_DISABLE)
#define Y1   RB1
//COL3
#define Y2_IN      (TRISB2=IO_DIR_INPUT,PHCON2=IO_PULLUP_ENABLE)
#define Y2_OUT_L   (TRISB2=IO_DIR_OUTPUT,RB2=IO_LOW)
#define Y2_OUT_H   (TRISB2=IO_DIR_OUTPUT,RB2=IO_HIGH)
#define Y2_INT_ENABLE  (WUB2=WUCON_ENABLE )
#define Y2_INT_DISABLE  (WUB2=WUCON_DISABLE)
#define Y2   RB2
//COL4
#define Y3_IN      (TRISA3=IO_DIR_INPUT,PHCON3=IO_PULLUP_ENABLE)
#define Y3_OUT_L   (TRISA3=IO_DIR_OUTPUT,RA3=IO_LOW)
#define Y3_OUT_H   (TRISA3=IO_DIR_OUTPUT,RA3=IO_HIGH)
#define Y3   RA3
#endif

#define S_KEY_IDLE_VALUE        0x00000000
#define KEY_NONE                0x00000000
#define KEY_S1                  0x00000001
#define KEY_S2                  0x00000002
#define KEY_S3                  0x00000004
#define KEY_S4                  0x00000008
#define KEY_S5                  0x00000010
#define KEY_S6                  0x00000020
#define KEY_S7                  0x00000040
#define KEY_S8                  0x00000080
#define KEY_S9                  0x00000100
#define KEY_S10                 0x00000200
#define KEY_S11                 0x00000400
#define KEY_S12                 0x00000800
#define KEY_S13                 0x00001000
#define KEY_S14                 0x00002000
#define KEY_S15                 0x00004000
#define KEY_S16                 0x00008000
#define KEY_S17                 0x00010000
#define KEY_S18                 0x00020000
#define KEY_S19                 0x00040000
#define KEY_S20                 0x00080000
#define KEY_S21                 0x00100000
#define KEY_S22                 0x00200000
#define KEY_S23                 0x00400000
#define KEY_S24                 0x00800000
#define KEY_S25                 0x01000000 // For S25

/******************************************************
 *                    Constants
 ******************************************************/

/******************************************************
 *                   Enumerations
 ******************************************************/

/******************************************************
 *                 Type Definitions
 ******************************************************/
typedef struct
{
    uint32_t value;
    uint32_t change_flg;
    uint16_t pressed_cnt;
}key_scan_value_t;

/******************************************************
 *                 Global Variables
 ******************************************************/

extern key_scan_value_t g_key_scan_value;

/******************************************************
 *             Function Declarations
 ******************************************************/

extern void key_scan(void);
extern uint8_t key_is_pressed();
extern void key_enter_sleep(void);
extern void key_exit_sleep(void);
extern void key_enter_sleep(void);

extern void key_dump_scan_value(void);
void key_scan_init(void);


#endif



