
#include "t1001.h"

#include "omw_dbg.h"
#include "omw_gpio.h"
#include "Inital.h"

#include <stdio.h>
#include "string.h"

#include "t100x_hal_2g4.h"
#include "key_scan.h"

// only for demo
#define SLEEP_ELAPSE 0xFFFFFFFF // ms
#define PAYLOAD_WIDTH 10        // 2 bytes header + 4 bytes rolling code + 2 bytes cmd + 1 bytes seq + 1 bytes crc
#define APP_PKT_HEADER1 0x55
#define APP_PKT_HEADER2 0xAA
#define ROLLING_CODE_ADDR1 0x1F803F14
#define ROLLING_CODE_ADDR2 0x1F803F15
#define ROLLING_CODE_ADDR3 0x1F803F16
#define ROLLING_CODE_ADDR4 0x1F803F17

#define RF_PKT_ID_HEADER1 0+13
#define RF_PKT_ID_HEADER2 1+13
#define RF_PKT_ID_ADDR3 2+13
#define RF_PKT_ID_ADDR2 3+13
#define RF_PKT_ID_ADDR1 4+13
#define RF_PKT_ID_ADDR0 5+13
#define RF_PKT_ID_CTRL_CH 6+13
#define RF_PKT_ID_CMD 7+13
#define RF_PKT_ID_KEY_SEQ 8+13
#define RF_PKT_ID_CHKSUM 9+13

#define G_APP_KEY_LONG_PRESS 150 //长按150*20ms=3s
#define G_APP_KEY_SHORT_PRESS 2//短按2*20ms=40ms

#define LED_CMD_ALL_ON 0x00  //短按-总开
#define LED_CMD_ALL_OFF 0x01//短按-总关
#define LED_CMD_ALL_MATCH_ID 0xC0//长按-总对码
#define LED_CMD_ALL_CLEAR_ID 0xC1//长按-总清码
#define LED_CMD_BRIGHT_UP_SHORT 0x02//短按-亮度加
#define LED_CMD_BRIGHT_UP_LONG  0x42    //长按-亮度加
#define LED_CMD_BRIGHT_DOWN_SHORT 0x03  //短按-亮度减
#define LED_CMD_BRIGHT_DOWN_LONG 0x43   //长按-亮度减
#define LED_CMD_COLOR_UP_SHORT 0x04 //短按-色温加
#define LED_CMD_COLOR_UP_LONG 0x44  //长按-色温加
#define LED_CMD_COLOR_DOWN_SHORT 0x05   //短按-色温减
#define LED_CMD_COLOR_DOWN_LONG 0x45    //长按-色温减
#define LED_CMD_GROUP1_ON 0x06  //短按-组1开
#define LED_CMD_GROUP1_OFF 0xC7 //短按-组1关
#define LED_CMD_GROUP1_MATCH_ID 0xC6    //长按-组1对码
#define LED_CMD_GROUP1_CLEAR_ID 0xC7    //长按-组1清码
#define LED_CMD_GROUP2_ON 0x08  //短按-组2开
#define LED_CMD_GROUP2_OFF 0x09 //短按-组2关
#define LED_CMD_GROUP2_MATCH_ID 0xC8    //长按-组2对码
#define LED_CMD_GROUP2_CLEAR_ID 0xC9    //长按-组2清码
#define LED_CMD_GROUP3_ON 0x0A  //短按-组3开
#define LED_CMD_GROUP3_OFF 0x0B //短按-组3关
#define LED_CMD_GROUP3_MATCH_ID 0xCA    //长按-组3对码
#define LED_CMD_GROUP3_CLEAR_ID 0xCB    //长按-组3清码
#define LED_CMD_GROUP4_ON 0x0C  //短按-组4开
#define LED_CMD_GROUP4_OFF 0x0D //短按-组4关
#define LED_CMD_GROUP4_MATCH_ID 0xCC    //长按-组4对码
#define LED_CMD_GROUP4_CLEAR_ID 0xCD    //长按-组4清码


void RF_2G4_PrepareStart(void);
void RF_2G4_UpdateDesc_TxPkt(void);
void RF_2G4_UpdateDesc_RxPkt(void);

extern omw_2g4_param_t rf_2g4_mgr;

uint8_t num_timer1,num_timer2;
uint32_t Key_1,Key_2,Key_3,Key_4;
uint8_t TX_FLG;
uint8_t Key_success_FLG;
uint8_t Key_status,Sleep_flg;
uint8_t R_LED_TIME;
uint8_t group_temp;
uint8_t g_app_seq_num;

enum
{
    LED_CMD_GROUP_ALL = 0X00,
    LED_CMD_GROUP_1,
    LED_CMD_GROUP_2,
    LED_CMD_GROUP_3,
    LED_CMD_GROUP_4,
    LED_CMD_GROUP_NONE
};

//only for demo
//重新定义数据协议格式
//HEADER: 2 bytes
uint8_t g_app_rf_pkt_buf[]={
    // BLE ADV HDR
    0x42, 0x15,                         // ADV TYPE, RFU, TX/RX ADDR, LEN = 6(DEVICE ADDR) + PAYLOAD LEN
    0x66, 0x55, 0x44, 0x33, 0x22, 0x11, // DEVICE ADDR
    // PAYLOAD
    0x02, 0x01, 0x06,                         // 长度，类型
    0x0B, 0xAA, 0x78, 0x9F, 0x04, 0x43, 0x08,0x99, 0xAA ,0xBB,0xCC,0xDD,// 长度，类型，数据
};
uint8_t tx_ble_adv_data_buf[] = {
    // BLE ADV HDR
    0x42, 0x15,                         // ADV TYPE, RFU, TX/RX ADDR, LEN = 6(DEVICE ADDR) + PAYLOAD LEN
    0x66, 0x55, 0x44, 0x33, 0x22, 0x11, // DEVICE ADDR
    // PAYLOAD
    0x02, 0x01, 0x06,                         // 长度，类型
    0x0B, 0xAA, 0x78, 0x9F, 0x04, 0x43, 0x08,0x99, 0xAA ,0xBB,0xCC,0xDD,// 长度，类型，数据
};
//CRC: 1 byte
uint8_t app_check_sum(uint8_t *buf, int len) // 获取校验和
{
    uint8_t i;
    uint8_t sum = 0;

    for (i = 0; i < len; i++)
    {
        sum += buf[i]; // sum=sum+buf[i];
    }
    return (sum);
}

#if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP)) || defined(OMW_2G4_RX_ON_SLEEP)
//only for demo
#define RX_DATA_LEN  (sizeof(tx_ble_adv_data_buf))
#define MAX_RX_DATA_BUF_LEN  8
uint32_t rx_ble_adv_data_buf[MAX_RX_DATA_BUF_LEN];

int  sync_cnts, crc_ok_cnts;
//if need to call when not wakeup fully, MUST put omw_svc_rx_end into RAM， and DO NOT CALL functions at FLASH SECTION
//otherwise, can put into FLASH(del __RAM_CODE_SECTION)
//when sync ok, this callback will be called
//OP: will call one time per-rxok
__RAM_CODE_SECTION
void omw_svc_24g_sync_end()
{
    sync_cnts++;
}

//if need to call when not wakeup fully, MUST put omw_svc_rx_end into RAM， and DO NOT CALL functions at FLASH SECTION
//otherwise, can put into FLASH(del __RAM_CODE_SECTION)
__RAM_CODE_SECTION
void omw_svc_24g_rx_end(uint8_t is_crc_err)
{
    //TODO: your code start
    if (!is_crc_err)
    {//data is rcved into rx_ble_adv_data_buf
        //only for demo, if call omw_svc_24g_rx_end when not wakeup fully, should not call printf(@flash)
        crc_ok_cnts++;
        if (rx_ble_adv_data_buf[0] == 0x15201042 && rx_ble_adv_data_buf[1] == 0x349382EB)
        {
//			printf("rx data: %08X, %08X, %08X, %08X, %08X\n", (unsigned int)rx_ble_adv_data_buf[0], (unsigned int)rx_ble_adv_data_buf[1], (unsigned int)rx_ble_adv_data_buf[2], (unsigned int)rx_ble_adv_data_buf[3], (unsigned int)rx_ble_adv_data_buf[4]);
//          printf("sync: %u, crc ok: %u\n", (unsigned int)sync_cnts, (unsigned int)crc_ok_cnts);
        }
    }
    //TODO: your code end
}

__RAM_CODE_SECTION
void omw_svc_24g_tx_end()
{
    //TODO: Custom code after TX, should NOT place huge codes here
}
#endif
//wkup_type: 0 timeout,  != 0 GPIO trigger, mask
//reture: 0 goto sleep again, 1 fully wake-up
//DO NOT CALL omw_sleep_goto_sleep in omw_sleep_wkup_worker
//DO NOT CALL omw_sleep_goto_sleep in omw_sleep_wkup_worker
//DO NOT CALL omw_sleep_goto_sleep in omw_sleep_wkup_worker
__RAM_CODE_SECTION
uint8_t omw_sleep_wkup_worker(uint32_t wkup_type)
{
    if (wkup_type)  return 1;  //wakeup fully

    int chl_idx = 0;
    uint8_t chl_map[]     = {38,  62, 116};
    uint8_t ble_chl_map[] = {37,  38, 39};

    __enable_irq();
    //only for demo
    while(1)
    {
        #ifdef OMW_EN_WDG
        if (SYS_CTRL->WDT_CFG != 0)
        {
            uint32_t cur_fd_wdt_val = *(volatile uint32_t *)(SYS_CTRL_BASE + WTD_SET_ADDR);
            FEED_WTD(cur_fd_wdt_val);
        }
        #endif

        omw_svc_2g4_tx_data(tx_ble_adv_data_buf, sizeof(tx_ble_adv_data_buf), chl_map[chl_idx], ble_chl_map[chl_idx]);

        ////wait for TX done
        while(rf_2g4_mgr.status_WTR)
        {
            __WFI();
        }

        #ifdef OMW_2G4_RX_ON_SLEEP
        omw_svc_2g4_rx_data((uint8_t*)rx_ble_adv_data_buf, RX_DATA_LEN, 62, 38);

        while(rf_2g4_mgr.status_WTR)
        {
            __WFI();
        }
        #endif

        if (sizeof(tx_ble_adv_data_buf) > 8)
        {
            tx_ble_adv_data_buf[sizeof(tx_ble_adv_data_buf) - 1]++;
        }

        chl_idx++;
        if (chl_idx >= sizeof(chl_map))
        {
            break;
        }
    }

    __disable_irq();

    return 0; //not wakeup fully
}
void app_tx_packet_fixed_frames(void)
{
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER1] = APP_PKT_HEADER1;
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER2] = APP_PKT_HEADER2;
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR3] = REG_RD(ROLLING_CODE_ADDR4);
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR2] = REG_RD(ROLLING_CODE_ADDR3);
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR1] = REG_RD(ROLLING_CODE_ADDR2);
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR0] = REG_RD(ROLLING_CODE_ADDR1);
}

void test_tx_packet(void)
{
    app_tx_packet_fixed_frames();
    switch (g_key_scan_value.value)
    {
    case KEY_S1:
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) // 20ms*150=3s-对码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_MATCH_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-开灯键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_ON;
        }
        group_temp = LED_CMD_GROUP_ALL;//总开的组号控制
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S2:
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-清码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_CLEAR_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-关灯键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_OFF;
        }
        group_temp = LED_CMD_GROUP_ALL;//总关的组号控制
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S3://亮度加
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_LONG;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_SHORT;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S4://色温减
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_LONG;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_SHORT;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S5://色温加
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_LONG;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_SHORT;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S6://亮度减
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS)
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_LONG;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS)
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S7://组1开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1对码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_MATCH_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
        }   
        group_temp = LED_CMD_GROUP_1;//组1开
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S12://组1关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1清码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_CLEAR_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_OFF;
        }
        group_temp = LED_CMD_GROUP_1;//组1关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;  
    case KEY_S8://组2开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
        }   
        group_temp = LED_CMD_GROUP_2;//组2开
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S13://组2关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
        }
        group_temp = LED_CMD_GROUP_2;//组2关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S9://组3开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3对码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_MATCH_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
        }   
        group_temp = LED_CMD_GROUP_3;//组3开
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S14://组3关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3清码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_CLEAR_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
        }
        group_temp = LED_CMD_GROUP_3;//组3关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S10://组4开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
        }   
        group_temp = LED_CMD_GROUP_4;//组4开
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S11://组4关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
        }
        group_temp = LED_CMD_GROUP_4;//组4关    
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;

    default:
        break;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列
    if (g_key_scan_value.value == KEY_S1  ||
        g_key_scan_value.value == KEY_S2  ||
        g_key_scan_value.value == KEY_S7  ||
        g_key_scan_value.value == KEY_S8  ||
        g_key_scan_value.value == KEY_S9  ||
        g_key_scan_value.value == KEY_S10 ||
        g_key_scan_value.value == KEY_S11 ||
        g_key_scan_value.value == KEY_S12 ||
        g_key_scan_value.value == KEY_S13 ||
        g_key_scan_value.value == KEY_S14) // 按键1、2、7、8、9、10、11、12、13、14，包序列不加
    {
        //NOT add seq num
    }
    else if ((g_key_scan_value.value == KEY_S3) ||(g_key_scan_value.value == KEY_S4)||(g_key_scan_value.value == KEY_S5)||(g_key_scan_value.value == KEY_S6))
    {
       if (g_key_scan_value.change_flg == 0 && g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS)
       {
        g_app_seq_num++;
       }
       else if (g_key_scan_value.change_flg == 0 && g_key_scan_value.pressed_cnt > G_APP_KEY_SHORT_PRESS)
       {
        g_app_seq_num++;
       }
    }
    else
    {
        g_app_seq_num++;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_CHKSUM] = app_check_sum(g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf) - 1);
}

int main(void)
{
    omw_rf_init();

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
        .channel = 60,
        .phy_mode = RF_RATE_1M,  //2M: RF_RATE_2M
        .preamble_len = 1, //2M: 2
        .access_code = { 0xD6, 0xBE, 0x89, 0x8E },
        .access_len = 4,

        .white_en = 0,
        .white_init = 37,

        .crc_en = 1,
        .crc_len = 3,
        .crc_init = 0x555555,
        .crc_poly = 0x100065b,

        #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP)) || defined(OMW_2G4_RX_ON_SLEEP) || defined(OMW_2G4_ROLE_BOTH)
        //only for demo
        .rx_timeout = 0x5000,
        .fifo_len   = RX_DATA_LEN,
        #endif
    };

    omw_svc_2g4_init(&tmp_rf_cfg);

    omw_rf_set_tx_power(0);   // 0 dbm, int: -25 ~ 12

    RF_2G4_PrepareStart();
    RF_2G4_UpdateDesc_TxPkt();
    RF_2G4_UpdateDesc_RxPkt();

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;

	#ifdef OMW_2G4_ROLE_SLAVE_NO_SLP
	hc_Timer_init();
    hc_gpio_init();
	printf("start 2g4 data xfer test[tx_no_slp]!\n");
    omw_svc_2g4_en_whiten_tx(1);
	#else
    #ifdef OMW_2G4_ROLE_SLAVE_ON_SLP
	printf("start 2g4 data xfer test[tx]!\n");
    omw_svc_2g4_en_whiten_tx(1);
    //set sleep len and goto sleep
    omw_sleep_set_sleep_len(SLEEP_ELAPSE);
	hc_gpio_init();
	hc_Timer_init();
	// omw_sleep_goto_sleep();
    #else
    #ifndef OMW_2G4_ROLE_SLAVE_NO_SLP
	omw_gpio_set_output_en(OMW_GPIO_PIN19,ENABLE);
	omw_gpio_set_output(OMW_GPIO_PIN19,HIGH);
	printf("start 2g4 data xfer test[rx]!\n");
    omw_svc_2g4_en_whiten_rx(1);
    omw_svc_2g4_rx_data((uint8_t*)rx_ble_adv_data_buf, RX_DATA_LEN, 62, 38);

    #endif
    #endif
    #endif

    while(1)
    {
        #ifdef OMW_2G4_ROLE_SLAVE_ON_SLP
        //TODO: do your bussiness
		KEY_statusswitch();
		
		// if(TX_FLG)
		// {
		// 	TX_FLG = 0;
		// 	omw_timer_it_en(TIMER0,DISABLE);
		// 	omw_svc_2g4_tx_data((uint8_t*)tx_ble_adv_data_buf, sizeof(tx_ble_adv_data_buf), 62, 38);
		// 	while(rf_2g4_mgr.status_WTR == 1){
		// 		__WFI();
		// 	}
		// 	omw_timer_it_en(TIMER0,ENABLE);
		// 	Sleep_flg = 0;
		// 	num_timer2 = 0;
		// }
		
		// if(Sleep_flg == 1)
		// {
		// 	Sleep_flg = 0;
		// 	KEY_off_status();
		// 	if(Key_success_FLG==1)
		// 	{
		// 		omw_sleep_goto_sleep();
		// 	}
		// }
        #else
        #ifndef OMW_2G4_ROLE_SLAVE_NO_SLP
        while(rf_2g4_mgr.status_WTR == 1) {
            __WFI();
        }

        omw_svc_2g4_rx_data((uint8_t*)rx_ble_adv_data_buf, RX_DATA_LEN, 62, 38);
		if(rx_ble_adv_data_buf[3] == 0x049F78AA)
		{
			R_LED_TIME = 0;
			omw_gpio_set_output(OMW_GPIO_PIN19,LOW);
		}
		else
		{
			R_LED_TIME++;
			if(R_LED_TIME>20)
			{
				R_LED_TIME = 0;
				omw_gpio_set_output(OMW_GPIO_PIN19,HIGH);
			}
		}
		
        #ifdef OMW_2G4_ROLE_BOTH
        while(rf_2g4_mgr.status_WTR == 1) {
            __WFI();
        }
        omw_svc_2g4_tx_data((uint8_t*)tx_ble_adv_data_buf, sizeof(tx_ble_adv_data_buf), 62, 38);
        #endif
#else
        // KEY_statusswitch();
        omw_timer_it_en(TIMER0, ENABLE);
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
        {
            Key_status = 0;
            // omw_gpio_set_output(OMW_GPIO_PIN19, TOGGLE);//test
            key_scan();
            if (key_is_pressed() == 1)
            {
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, LOW);
#else//芯片亮灯（正逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN15, HIGH); 
#endif
                // printf("key_scan_value: %08X, change_flg: %08X, pressed_cnt: %d\n", g_key_scan_value.value, g_key_scan_value.change_flg, g_key_scan_value.pressed_cnt);
                omw_timer_it_en(TIMER0, DISABLE);
                // 组包函数
                test_tx_packet();
                printf("Packet Data: ");
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
                {
                    printf("%02X ", g_app_rf_pkt_buf[i]); // 打印为两位十六进制
                }
                printf("\n");
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
                while (rf_2g4_mgr.status_WTR == 1)
                {
                    __WFI();
                }
            }
            else // 休眠关灯
            {
// printf("key_scan_value: %08X, change_flg: %08X, pressed_cnt: %d\n", g_key_scan_value.value, g_key_scan_value.change_flg, g_key_scan_value.pressed_cnt);
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
#else // 芯片亮灯（正逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN15, LOW);
#endif
            }
        }

        // if (TX_FLG)
        // {
        //     TX_FLG = 0;
        //     omw_timer_it_en(TIMER0, DISABLE);
            // omw_svc_2g4_tx_data((uint8_t *)tx_ble_adv_data_buf, sizeof(tx_ble_adv_data_buf), 62, 38);
        //     while(rf_2g4_mgr.status_WTR == 1){
		// 		__WFI();
		// 	}
		// 	omw_timer_it_en(TIMER0,ENABLE);
        // }
#endif
#endif
    }
}
