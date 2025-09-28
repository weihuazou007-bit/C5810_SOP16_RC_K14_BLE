// /******************************************************
//  *                    Include files
//  ******************************************************/
#include <stdio.h>
#include "string.h"
#include "key_scan.h"
#include "omw_gpio.h"
#include "t1001_gpio.h"
#include "omw_config.h"


// //#endif /* end of CONFIG_KEYBOARD_SCAN */
// /******************************************************
//  *                      Macros
//  ******************************************************/

// /******************************************************
//  *                    Constants
//  ******************************************************/

// /******************************************************
//  *                   Enumerations
//  ******************************************************/

// /******************************************************
//  *                 Type Definitions
//  ******************************************************/

// /******************************************************
//  *                    Structures
//  ******************************************************/

// /******************************************************
//  *           External Variable Declarations
//  ******************************************************/

// /******************************************************
//  *           External Function Declarations
//  ******************************************************/

// /******************************************************
//  *                 Global Variables
//  ******************************************************/
key_scan_value_t g_key_scan_value;
// /******************************************************
//  *                 Static Variables
//  ******************************************************/

// /******************************************************
//  *              Static Function Declarations
//  ******************************************************/

// /******************************************************
//  *              Static Function Definitions
//  ******************************************************/
//矩阵键盘扫描定义
////             ROW1(PB7)        ROW2(PB6)          ROW3(PA3)
static uint32_t s_key_scan_get_bitmap_value(void)
{
    uint32_t key_value;
    key_value = KEY_NONE;
#if DEVELOPMENT_BOARDS_ENABLE//开发板
    omw_gpio_set_output(OMW_GPIO_PIN8, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN9, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
    // 读取0、1的电平状态
    if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
    {
        key_value |= KEY_S13;
    }
    if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
    {
        key_value |= KEY_S14;
    }

    if (key_value == KEY_NONE)
    {
        omw_gpio_set_output(OMW_GPIO_PIN8, LOW);
        omw_gpio_set_output(OMW_GPIO_PIN9, HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
        // 读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
        {
            key_value |= KEY_S1;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
        {
            key_value |= KEY_S5;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S9;
        }

        omw_gpio_set_output(OMW_GPIO_PIN8, HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN9, LOW);
        omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
        // 读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
        {
            key_value |= KEY_S2;
        }   
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
        {
            key_value |= KEY_S6;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S10;
        }

        omw_gpio_set_output(OMW_GPIO_PIN8,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN9,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN18,LOW);
        omw_gpio_set_output(OMW_GPIO_PIN19,HIGH);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
        {
            key_value |= KEY_S3;
        }

        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
        {
            key_value |= KEY_S7;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S11;
        }
        //设置10、11、12为高，14为低电平
        omw_gpio_set_output(OMW_GPIO_PIN8,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN9,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN18,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN19,LOW);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
        {
            key_value |= KEY_S4;
        }

        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
        {
            key_value |= KEY_S8;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S12;
        }
    }
    return key_value;

    

#else//芯片的按键扫描


    omw_gpio_set_output(OMW_GPIO_PIN10, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN11, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN12, HIGH);
    omw_gpio_set_output(OMW_GPIO_PIN14, HIGH);
    // 读取0、1的电平状态
    if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
    {
        key_value |= KEY_S13;
    }
    if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
    {
        key_value |= KEY_S14;
    }
    
    if (key_value == KEY_NONE)
    {
        //设置10为低，11、12、14为高电平
        omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
        {
            key_value |= KEY_S1;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
        {
            key_value |= KEY_S5;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S9;
        }

        //设置10为高，11为低，12、14为高电平
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
        {
            key_value |= KEY_S2;
        }   
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
        {
            key_value |= KEY_S6;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S10;
        }
        //设置10、11为高，12为低，14为高电平
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
        {
            key_value |= KEY_S3;
        }

        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
        {
            key_value |= KEY_S7;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S11;
        }
        //设置10、11、12为高，14为低电平
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
        omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
        //读取0、1、2的电平状态
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
        {
            key_value |= KEY_S4;
        }

        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
        {
            key_value |= KEY_S8;
        }
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
        {
            key_value |= KEY_S12;
        }
    }
    return key_value;
    //     if (omw_gpio_read_input_data(OMW_GPIO_PIN11) == LOW)
    // {
    //     key_value |= KEY_S15;
    // }
    // return key_value;
#endif
}

// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
    static uint32_t key_unstable_flag;
    static uint32_t last_key_value_temp;
    uint32_t key_scan_temp;
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
    if (key_unstable_flag != 0)
    {
        g_key_scan_value.value = last_key_value_temp;
    }
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
    last_key_value_temp = key_value_temp;
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
    }
}



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
    {
        return 1;
    }
    return 0;
}


void key_scan_init(void)
{
    //      //OPTION_REG &= ~0x80; //RBPU=0, ??????PHCON?????????
    //       //ANSELH = 0x00;       //PORTB?????锟斤拷??????
    //     //   PORTB_INT_Disable(0xFF);
}
#if 0
void key_enter_sleep(void)
{
    Y0_OUT_L;
    Y1_OUT_L;
    Y2_OUT_L;
    Y3_OUT_L;
    X0_IN;
    X1_IN;
    X2_IN;
    X3_IN;
    X4_IN;
    X0_INT_ENABLE;
    X1_INT_ENABLE;
    X2_INT_ENABLE;
    X3_INT_ENABLE;
    X4_INT_ENABLE;

    FPBIE = 1; 
}

void key_exit_sleep(void)
{
    Y0_OUT_L;
    Y1_OUT_L;
    Y2_OUT_L;
    Y3_OUT_L;
    X0_IN;
    X1_IN;
    X2_IN;
    X3_IN;
    X4_IN;
    X0_INT_DISABLE;
    X1_INT_DISABLE;
    X2_INT_DISABLE;
    X3_INT_DISABLE;
    X4_INT_DISABLE;

    FPBIE = 0; 
}
#else
void key_enter_sleep(void)
{
    omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
    omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
    omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
    omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
    omw_gpio_set_output(OMW_GPIO_PIN15,LOW);

    omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
}
#endif
#if 0
void key_dump_scan_value(void)
{
    jc_uart_send_string("Key:");
    jc_uart_send_hex(g_key_scan_value.value);
    jc_uart_send_hex(g_key_scan_value.change_flg);
    jc_uart_send_hex(g_key_scan_value.pressed_cnt);
    jc_uart_send_string("\r\n");
}
#endif
