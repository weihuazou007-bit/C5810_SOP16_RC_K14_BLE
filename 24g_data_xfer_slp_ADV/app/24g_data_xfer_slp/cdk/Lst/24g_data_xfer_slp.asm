
.//Obj/24g_data_xfer_slp.elf:     file format elf32-littleriscv


Disassembly of section .text:

10000000 <reset_handler>:
10000000:	00000093          	li	ra,0
10000004:	8106                	mv	sp,ra
10000006:	8186                	mv	gp,ra
10000008:	8206                	mv	tp,ra
1000000a:	8286                	mv	t0,ra
1000000c:	8306                	mv	t1,ra
1000000e:	8386                	mv	t2,ra
10000010:	8406                	mv	s0,ra
10000012:	8486                	mv	s1,ra
10000014:	8506                	mv	a0,ra
10000016:	8586                	mv	a1,ra
10000018:	8606                	mv	a2,ra
1000001a:	8686                	mv	a3,ra
1000001c:	8706                	mv	a4,ra
1000001e:	8786                	mv	a5,ra
10000020:	10000517          	auipc	a0,0x10000
10000024:	5a050513          	addi	a0,a0,1440 # 200005c0 <trap_handler>
10000028:	00356513          	ori	a0,a0,3
1000002c:	30551073          	csrw	mtvec,a0
10000030:	10000517          	auipc	a0,0x10000
10000034:	fd050513          	addi	a0,a0,-48 # 20000000 <__VECTOR_TABLE>
10000038:	30751073          	csrw	mtvt,a0
1000003c:	10004117          	auipc	sp,0x10004
10000040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
10000044:	34011073          	csrw	mscratch,sp
10000048:	112010ef          	jal	1000115a <sys_entry>

1000004c <__exit>:
1000004c:	a001                	j	1000004c <__exit>

1000004e <app_check_sum>:
    0x02, 0x01, 0x06,                         // 长度，类型
    0x0B, 0xAA, 0x78, 0x9F, 0x04, 0x43, 0x08,0x99, 0xAA ,0xBB,0xCC,0xDD,// 长度，类型，数据
};
//CRC: 1 byte
uint8_t app_check_sum(uint8_t *buf, int len) // 获取校验和
{
1000004e:	86aa                	mv	a3,a0
    uint8_t i;
    uint8_t sum = 0;

    for (i = 0; i < len; i++)
10000050:	02b05163          	blez	a1,10000072 <app_check_sum+0x24>
    uint8_t sum = 0;
10000054:	4501                	li	a0,0
    for (i = 0; i < len; i++)
10000056:	4781                	li	a5,0
    {
        sum += buf[i]; // sum=sum+buf[i];
10000058:	00f68733          	add	a4,a3,a5
1000005c:	00074703          	lbu	a4,0(a4)
10000060:	953a                	add	a0,a0,a4
10000062:	0ff57513          	zext.b	a0,a0
    for (i = 0; i < len; i++)
10000066:	0785                	addi	a5,a5,1
10000068:	0ff7f793          	zext.b	a5,a5
1000006c:	feb7c6e3          	blt	a5,a1,10000058 <app_check_sum+0xa>
10000070:	8082                	ret
    uint8_t sum = 0;
10000072:	4501                	li	a0,0
    }
    return (sum);
}
10000074:	8082                	ret

10000076 <app_tx_packet_fixed_frames>:

    return 0; //not wakeup fully
}
void app_tx_packet_fixed_frames(void)
{
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER1] = APP_PKT_HEADER1;
10000076:	20000737          	lui	a4,0x20000
1000007a:	0c070713          	addi	a4,a4,192 # 200000c0 <g_app_rf_pkt_buf>
1000007e:	05500793          	li	a5,85
10000082:	00f706a3          	sb	a5,13(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER2] = APP_PKT_HEADER2;
10000086:	faa00793          	li	a5,-86
1000008a:	00f70723          	sb	a5,14(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR3] = REG_RD(ROLLING_CODE_ADDR4);
1000008e:	1f8047b7          	lui	a5,0x1f804
10000092:	f177c683          	lbu	a3,-233(a5) # 1f803f17 <__etext+0xf801923>
10000096:	f187c603          	lbu	a2,-232(a5)
1000009a:	f197c603          	lbu	a2,-231(a5)
1000009e:	f1a7c603          	lbu	a2,-230(a5)
100000a2:	00d707a3          	sb	a3,15(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR2] = REG_RD(ROLLING_CODE_ADDR3);
100000a6:	f167d683          	lhu	a3,-234(a5)
100000aa:	f187d603          	lhu	a2,-232(a5)
100000ae:	00d70823          	sb	a3,16(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR1] = REG_RD(ROLLING_CODE_ADDR2);
100000b2:	f157c683          	lbu	a3,-235(a5)
100000b6:	f167c603          	lbu	a2,-234(a5)
100000ba:	f177c603          	lbu	a2,-233(a5)
100000be:	f187c603          	lbu	a2,-232(a5)
100000c2:	00d708a3          	sb	a3,17(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR0] = REG_RD(ROLLING_CODE_ADDR1);
100000c6:	f147a783          	lw	a5,-236(a5)
100000ca:	00f70923          	sb	a5,18(a4)
}
100000ce:	8082                	ret

100000d0 <test_tx_packet>:

void test_tx_packet(void)
{
100000d0:	1161                	addi	sp,sp,-8
100000d2:	c206                	sw	ra,4(sp)
100000d4:	c022                	sw	s0,0(sp)
    app_tx_packet_fixed_frames();
100000d6:	3745                	jal	10000076 <app_tx_packet_fixed_frames>
    switch (g_key_scan_value.value)
100000d8:	200017b7          	lui	a5,0x20001
100000dc:	ec47a783          	lw	a5,-316(a5) # 20000ec4 <g_key_scan_value>
100000e0:	08000713          	li	a4,128
100000e4:	30e78a63          	beq	a5,a4,100003f8 <test_tx_packet+0x328>
100000e8:	04f76f63          	bltu	a4,a5,10000146 <test_tx_packet+0x76>
100000ec:	02000713          	li	a4,32
100000f0:	00f76f63          	bltu	a4,a5,1000010e <test_tx_packet+0x3e>
100000f4:	4c078663          	beqz	a5,100005c0 <test_tx_packet+0x4f0>
100000f8:	42f76663          	bltu	a4,a5,10000524 <test_tx_packet+0x454>
100000fc:	00279713          	slli	a4,a5,0x2
10000100:	100026b7          	lui	a3,0x10002
10000104:	32c68693          	addi	a3,a3,812 # 1000232c <memset+0x14>
10000108:	9736                	add	a4,a4,a3
1000010a:	4318                	lw	a4,0(a4)
1000010c:	8702                	jr	a4
1000010e:	04000713          	li	a4,64
10000112:	40e79963          	bne	a5,a4,10000524 <test_tx_packet+0x454>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S7://组1开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1对码键值
10000116:	200017b7          	lui	a5,0x20001
1000011a:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1000011e:	09500713          	li	a4,149
10000122:	28f77063          	bgeu	a4,a5,100003a2 <test_tx_packet+0x2d2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_MATCH_ID;
10000126:	200007b7          	lui	a5,0x20000
1000012a:	fc600713          	li	a4,-58
1000012e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
        }   
        group_temp = LED_CMD_GROUP_1;//组1开
10000132:	4785                	li	a5,1
10000134:	20001737          	lui	a4,0x20001
10000138:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1000013c:	20000737          	lui	a4,0x20000
10000140:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
10000144:	a0d1                	j	10000208 <test_tx_packet+0x138>
    switch (g_key_scan_value.value)
10000146:	80078713          	addi	a4,a5,-2048
1000014a:	26070563          	beqz	a4,100003b4 <test_tx_packet+0x2e4>
1000014e:	6705                	lui	a4,0x1
10000150:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
10000154:	04f76663          	bltu	a4,a5,100001a0 <test_tx_packet+0xd0>
10000158:	20000713          	li	a4,512
1000015c:	34e78263          	beq	a5,a4,100004a0 <test_tx_packet+0x3d0>
10000160:	40000713          	li	a4,1024
10000164:	36e78f63          	beq	a5,a4,100004e2 <test_tx_packet+0x412>
10000168:	10000713          	li	a4,256
1000016c:	3ae79c63          	bne	a5,a4,10000524 <test_tx_packet+0x454>
        }
        group_temp = LED_CMD_GROUP_2;//组2关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S9://组3开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3对码键值
10000170:	200017b7          	lui	a5,0x20001
10000174:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000178:	09500713          	li	a4,149
1000017c:	30f77063          	bgeu	a4,a5,1000047c <test_tx_packet+0x3ac>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_MATCH_ID;
10000180:	200007b7          	lui	a5,0x20000
10000184:	fca00713          	li	a4,-54
10000188:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
        }   
        group_temp = LED_CMD_GROUP_3;//组3开
1000018c:	478d                	li	a5,3
1000018e:	20001737          	lui	a4,0x20001
10000192:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
10000196:	20000737          	lui	a4,0x20000
1000019a:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1000019e:	a0ad                	j	10000208 <test_tx_packet+0x138>
    switch (g_key_scan_value.value)
100001a0:	6705                	lui	a4,0x1
100001a2:	28e78c63          	beq	a5,a4,1000043a <test_tx_packet+0x36a>
100001a6:	6709                	lui	a4,0x2
100001a8:	36e79e63          	bne	a5,a4,10000524 <test_tx_packet+0x454>
    case KEY_S14://组3关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3清码键值
100001ac:	200017b7          	lui	a5,0x20001
100001b0:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100001b4:	09500713          	li	a4,149
100001b8:	2cf77b63          	bgeu	a4,a5,1000048e <test_tx_packet+0x3be>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_CLEAR_ID;
100001bc:	200007b7          	lui	a5,0x20000
100001c0:	fcb00713          	li	a4,-53
100001c4:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        }
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
        }
        group_temp = LED_CMD_GROUP_3;//组3关
100001c8:	478d                	li	a5,3
100001ca:	20001737          	lui	a4,0x20001
100001ce:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
100001d2:	20000737          	lui	a4,0x20000
100001d6:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
100001da:	a03d                	j	10000208 <test_tx_packet+0x138>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) // 20ms*150=3s-对码键值
100001dc:	200017b7          	lui	a5,0x20001
100001e0:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100001e4:	09500713          	li	a4,149
100001e8:	02f77963          	bgeu	a4,a5,1000021a <test_tx_packet+0x14a>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_MATCH_ID;
100001ec:	200007b7          	lui	a5,0x20000
100001f0:	fc000713          	li	a4,-64
100001f4:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_ALL;//总开的组号控制
100001f8:	200017b7          	lui	a5,0x20001
100001fc:	ea078ca3          	sb	zero,-327(a5) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
10000200:	200007b7          	lui	a5,0x20000
10000204:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;

    default:
        break;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列
10000208:	200017b7          	lui	a5,0x20001
1000020c:	eb87c703          	lbu	a4,-328(a5) # 20000eb8 <g_app_seq_num>
10000210:	200007b7          	lui	a5,0x20000
10000214:	0ce78aa3          	sb	a4,213(a5) # 200000d5 <g_app_rf_pkt_buf+0x15>
    if (g_key_scan_value.value == KEY_S1  ||
10000218:	ae15                	j	1000054c <test_tx_packet+0x47c>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-开灯键值
1000021a:	4705                	li	a4,1
1000021c:	fcf77ee3          	bgeu	a4,a5,100001f8 <test_tx_packet+0x128>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_ON;
10000220:	200007b7          	lui	a5,0x20000
10000224:	0c078a23          	sb	zero,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000228:	bfc1                	j	100001f8 <test_tx_packet+0x128>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-清码键值
1000022a:	200017b7          	lui	a5,0x20001
1000022e:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000232:	09500713          	li	a4,149
10000236:	02f77163          	bgeu	a4,a5,10000258 <test_tx_packet+0x188>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_CLEAR_ID;
1000023a:	200007b7          	lui	a5,0x20000
1000023e:	fc100713          	li	a4,-63
10000242:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_ALL;//总关的组号控制
10000246:	200017b7          	lui	a5,0x20001
1000024a:	ea078ca3          	sb	zero,-327(a5) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1000024e:	200007b7          	lui	a5,0x20000
10000252:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
10000256:	bf4d                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-关灯键值
10000258:	4705                	li	a4,1
1000025a:	fef776e3          	bgeu	a4,a5,10000246 <test_tx_packet+0x176>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_OFF;
1000025e:	200007b7          	lui	a5,0x20000
10000262:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000266:	b7c5                	j	10000246 <test_tx_packet+0x176>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
10000268:	200017b7          	lui	a5,0x20001
1000026c:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000270:	09500713          	li	a4,149
10000274:	04f77e63          	bgeu	a4,a5,100002d0 <test_tx_packet+0x200>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_LONG;
10000278:	200007b7          	lui	a5,0x20000
1000027c:	04200713          	li	a4,66
10000280:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
10000284:	200017b7          	lui	a5,0x20001
10000288:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
1000028c:	200007b7          	lui	a5,0x20000
10000290:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列
10000294:	200017b7          	lui	a5,0x20001
10000298:	eb87c703          	lbu	a4,-328(a5) # 20000eb8 <g_app_seq_num>
1000029c:	200007b7          	lui	a5,0x20000
100002a0:	0ce78aa3          	sb	a4,213(a5) # 200000d5 <g_app_rf_pkt_buf+0x15>
    {
        //NOT add seq num
    }
    else if ((g_key_scan_value.value == KEY_S3) ||(g_key_scan_value.value == KEY_S4)||(g_key_scan_value.value == KEY_S5)||(g_key_scan_value.value == KEY_S6))
    {
       if (g_key_scan_value.change_flg == 0 && g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS)
100002a4:	200017b7          	lui	a5,0x20001
100002a8:	ec87a783          	lw	a5,-312(a5) # 20000ec8 <g_key_scan_value+0x4>
100002ac:	2a079063          	bnez	a5,1000054c <test_tx_packet+0x47c>
100002b0:	200017b7          	lui	a5,0x20001
100002b4:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100002b8:	4689                	li	a3,2
100002ba:	2ed78d63          	beq	a5,a3,100005b4 <test_tx_packet+0x4e4>
       {
        g_app_seq_num++;
       }
       else if (g_key_scan_value.change_flg == 0 && g_key_scan_value.pressed_cnt > G_APP_KEY_SHORT_PRESS)
100002be:	4689                	li	a3,2
100002c0:	28f6f663          	bgeu	a3,a5,1000054c <test_tx_packet+0x47c>
       {
        g_app_seq_num++;
100002c4:	0705                	addi	a4,a4,1
100002c6:	200017b7          	lui	a5,0x20001
100002ca:	eae78c23          	sb	a4,-328(a5) # 20000eb8 <g_app_seq_num>
100002ce:	acbd                	j	1000054c <test_tx_packet+0x47c>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
100002d0:	4705                	li	a4,1
100002d2:	faf779e3          	bgeu	a4,a5,10000284 <test_tx_packet+0x1b4>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_SHORT;
100002d6:	200007b7          	lui	a5,0x20000
100002da:	4709                	li	a4,2
100002dc:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
100002e0:	b755                	j	10000284 <test_tx_packet+0x1b4>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
100002e2:	200017b7          	lui	a5,0x20001
100002e6:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100002ea:	09500713          	li	a4,149
100002ee:	02f77163          	bgeu	a4,a5,10000310 <test_tx_packet+0x240>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_LONG;
100002f2:	200007b7          	lui	a5,0x20000
100002f6:	04500713          	li	a4,69
100002fa:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
100002fe:	200017b7          	lui	a5,0x20001
10000302:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
10000306:	200007b7          	lui	a5,0x20000
1000030a:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1000030e:	b759                	j	10000294 <test_tx_packet+0x1c4>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
10000310:	4705                	li	a4,1
10000312:	fef776e3          	bgeu	a4,a5,100002fe <test_tx_packet+0x22e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_SHORT;
10000316:	200007b7          	lui	a5,0x20000
1000031a:	4715                	li	a4,5
1000031c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000320:	bff9                	j	100002fe <test_tx_packet+0x22e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
10000322:	200017b7          	lui	a5,0x20001
10000326:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1000032a:	09500713          	li	a4,149
1000032e:	02f77163          	bgeu	a4,a5,10000350 <test_tx_packet+0x280>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_LONG;
10000332:	200007b7          	lui	a5,0x20000
10000336:	04400713          	li	a4,68
1000033a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1000033e:	200017b7          	lui	a5,0x20001
10000342:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
10000346:	200007b7          	lui	a5,0x20000
1000034a:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1000034e:	b799                	j	10000294 <test_tx_packet+0x1c4>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) 
10000350:	4705                	li	a4,1
10000352:	fef776e3          	bgeu	a4,a5,1000033e <test_tx_packet+0x26e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_SHORT;
10000356:	200007b7          	lui	a5,0x20000
1000035a:	4711                	li	a4,4
1000035c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000360:	bff9                	j	1000033e <test_tx_packet+0x26e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS)
10000362:	200017b7          	lui	a5,0x20001
10000366:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1000036a:	09500713          	li	a4,149
1000036e:	02f77163          	bgeu	a4,a5,10000390 <test_tx_packet+0x2c0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_LONG;
10000372:	200007b7          	lui	a5,0x20000
10000376:	04300713          	li	a4,67
1000037a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1000037e:	200017b7          	lui	a5,0x20001
10000382:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
10000386:	200007b7          	lui	a5,0x20000
1000038a:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1000038e:	b719                	j	10000294 <test_tx_packet+0x1c4>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS)
10000390:	4705                	li	a4,1
10000392:	fef776e3          	bgeu	a4,a5,1000037e <test_tx_packet+0x2ae>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
10000396:	200007b7          	lui	a5,0x20000
1000039a:	470d                	li	a4,3
1000039c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
100003a0:	bff9                	j	1000037e <test_tx_packet+0x2ae>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
100003a2:	4705                	li	a4,1
100003a4:	d8f777e3          	bgeu	a4,a5,10000132 <test_tx_packet+0x62>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
100003a8:	200007b7          	lui	a5,0x20000
100003ac:	4719                	li	a4,6
100003ae:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
100003b2:	b341                	j	10000132 <test_tx_packet+0x62>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1清码键值
100003b4:	200017b7          	lui	a5,0x20001
100003b8:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100003bc:	09500713          	li	a4,149
100003c0:	02f77263          	bgeu	a4,a5,100003e4 <test_tx_packet+0x314>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_CLEAR_ID;
100003c4:	200007b7          	lui	a5,0x20000
100003c8:	fc700713          	li	a4,-57
100003cc:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_1;//组1关
100003d0:	4785                	li	a5,1
100003d2:	20001737          	lui	a4,0x20001
100003d6:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
100003da:	20000737          	lui	a4,0x20000
100003de:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;  
100003e2:	b51d                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1关键值
100003e4:	4705                	li	a4,1
100003e6:	fef775e3          	bgeu	a4,a5,100003d0 <test_tx_packet+0x300>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_OFF;
100003ea:	200007b7          	lui	a5,0x20000
100003ee:	fc700713          	li	a4,-57
100003f2:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
100003f6:	bfe9                	j	100003d0 <test_tx_packet+0x300>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
100003f8:	200017b7          	lui	a5,0x20001
100003fc:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000400:	09500713          	li	a4,149
10000404:	02f77263          	bgeu	a4,a5,10000428 <test_tx_packet+0x358>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
10000408:	200007b7          	lui	a5,0x20000
1000040c:	fc800713          	li	a4,-56
10000410:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_2;//组2开
10000414:	4789                	li	a5,2
10000416:	20001737          	lui	a4,0x20001
1000041a:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1000041e:	20000737          	lui	a4,0x20000
10000422:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
10000426:	b3cd                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
10000428:	4705                	li	a4,1
1000042a:	fef775e3          	bgeu	a4,a5,10000414 <test_tx_packet+0x344>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
1000042e:	200007b7          	lui	a5,0x20000
10000432:	4721                	li	a4,8
10000434:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000438:	bff1                	j	10000414 <test_tx_packet+0x344>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
1000043a:	200017b7          	lui	a5,0x20001
1000043e:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000442:	09500713          	li	a4,149
10000446:	02f77263          	bgeu	a4,a5,1000046a <test_tx_packet+0x39a>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
1000044a:	200007b7          	lui	a5,0x20000
1000044e:	fc900713          	li	a4,-55
10000452:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_2;//组2关
10000456:	4789                	li	a5,2
10000458:	20001737          	lui	a4,0x20001
1000045c:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
10000460:	20000737          	lui	a4,0x20000
10000464:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
10000468:	b345                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
1000046a:	4705                	li	a4,1
1000046c:	fef775e3          	bgeu	a4,a5,10000456 <test_tx_packet+0x386>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
10000470:	200007b7          	lui	a5,0x20000
10000474:	4725                	li	a4,9
10000476:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
1000047a:	bff1                	j	10000456 <test_tx_packet+0x386>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
1000047c:	4705                	li	a4,1
1000047e:	d0f777e3          	bgeu	a4,a5,1000018c <test_tx_packet+0xbc>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
10000482:	200007b7          	lui	a5,0x20000
10000486:	4729                	li	a4,10
10000488:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
1000048c:	b301                	j	1000018c <test_tx_packet+0xbc>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
1000048e:	4705                	li	a4,1
10000490:	d2f77ce3          	bgeu	a4,a5,100001c8 <test_tx_packet+0xf8>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
10000494:	200007b7          	lui	a5,0x20000
10000498:	472d                	li	a4,11
1000049a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
1000049e:	b32d                	j	100001c8 <test_tx_packet+0xf8>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
100004a0:	200017b7          	lui	a5,0x20001
100004a4:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100004a8:	09500713          	li	a4,149
100004ac:	02f77263          	bgeu	a4,a5,100004d0 <test_tx_packet+0x400>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
100004b0:	200007b7          	lui	a5,0x20000
100004b4:	fcc00713          	li	a4,-52
100004b8:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_4;//组4开
100004bc:	4791                	li	a5,4
100004be:	20001737          	lui	a4,0x20001
100004c2:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
100004c6:	20000737          	lui	a4,0x20000
100004ca:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
100004ce:	bb2d                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
100004d0:	4705                	li	a4,1
100004d2:	fef775e3          	bgeu	a4,a5,100004bc <test_tx_packet+0x3ec>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
100004d6:	200007b7          	lui	a5,0x20000
100004da:	4731                	li	a4,12
100004dc:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
100004e0:	bff1                	j	100004bc <test_tx_packet+0x3ec>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
100004e2:	200017b7          	lui	a5,0x20001
100004e6:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
100004ea:	09500713          	li	a4,149
100004ee:	02f77263          	bgeu	a4,a5,10000512 <test_tx_packet+0x442>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
100004f2:	200007b7          	lui	a5,0x20000
100004f6:	fcd00713          	li	a4,-51
100004fa:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
        group_temp = LED_CMD_GROUP_4;//组4关    
100004fe:	4791                	li	a5,4
10000500:	20001737          	lui	a4,0x20001
10000504:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
10000508:	20000737          	lui	a4,0x20000
1000050c:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
10000510:	b9e5                	j	10000208 <test_tx_packet+0x138>
        else if (g_key_scan_value.pressed_cnt >= G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
10000512:	4705                	li	a4,1
10000514:	fef775e3          	bgeu	a4,a5,100004fe <test_tx_packet+0x42e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
10000518:	200007b7          	lui	a5,0x20000
1000051c:	4735                	li	a4,13
1000051e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
10000522:	bff1                	j	100004fe <test_tx_packet+0x42e>
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列
10000524:	20001737          	lui	a4,0x20001
10000528:	eb874703          	lbu	a4,-328(a4) # 20000eb8 <g_app_seq_num>
1000052c:	200006b7          	lui	a3,0x20000
10000530:	0ce68aa3          	sb	a4,213(a3) # 200000d5 <g_app_rf_pkt_buf+0x15>
    if (g_key_scan_value.value == KEY_S1  ||
10000534:	02000693          	li	a3,32
10000538:	04f6e263          	bltu	a3,a5,1000057c <test_tx_packet+0x4ac>
1000053c:	468d                	li	a3,3
1000053e:	02f6e563          	bltu	a3,a5,10000568 <test_tx_packet+0x498>
       }
    }
    else
    {
        g_app_seq_num++;
10000542:	0705                	addi	a4,a4,1
10000544:	200017b7          	lui	a5,0x20001
10000548:	eae78c23          	sb	a4,-328(a5) # 20000eb8 <g_app_seq_num>
    }
    g_app_rf_pkt_buf[RF_PKT_ID_CHKSUM] = app_check_sum(g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf) - 1);
1000054c:	45d9                	li	a1,22
1000054e:	20000437          	lui	s0,0x20000
10000552:	0c040513          	addi	a0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
10000556:	3ce5                	jal	1000004e <app_check_sum>
10000558:	0c040413          	addi	s0,s0,192
1000055c:	00a40b23          	sb	a0,22(s0)
}
10000560:	4092                	lw	ra,4(sp)
10000562:	4402                	lw	s0,0(sp)
10000564:	0121                	addi	sp,sp,8
10000566:	8082                	ret
10000568:	ffc78693          	addi	a3,a5,-4
1000056c:	100017b7          	lui	a5,0x10001
10000570:	07c5                	addi	a5,a5,17 # 10001011 <SystemInit+0x19>
10000572:	00d7d7b3          	srl	a5,a5,a3
10000576:	8b85                	andi	a5,a5,1
10000578:	d7e9                	beqz	a5,10000542 <test_tx_packet+0x472>
1000057a:	b32d                	j	100002a4 <test_tx_packet+0x1d4>
1000057c:	6689                	lui	a3,0x2
1000057e:	fcf6e2e3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
10000582:	6685                	lui	a3,0x1
10000584:	faf6efe3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
10000588:	80068693          	addi	a3,a3,-2048 # 800 <__STACK_SIZE+0x500>
1000058c:	faf6ebe3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
10000590:	40000693          	li	a3,1024
10000594:	faf6e7e3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
10000598:	20000693          	li	a3,512
1000059c:	faf6e3e3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
100005a0:	10000693          	li	a3,256
100005a4:	f8f6efe3          	bltu	a3,a5,10000542 <test_tx_packet+0x472>
100005a8:	fc078793          	addi	a5,a5,-64
100005ac:	fbf7f793          	andi	a5,a5,-65
100005b0:	fbc9                	bnez	a5,10000542 <test_tx_packet+0x472>
100005b2:	bf69                	j	1000054c <test_tx_packet+0x47c>
        g_app_seq_num++;
100005b4:	0705                	addi	a4,a4,1
100005b6:	200017b7          	lui	a5,0x20001
100005ba:	eae78c23          	sb	a4,-328(a5) # 20000eb8 <g_app_seq_num>
100005be:	b779                	j	1000054c <test_tx_packet+0x47c>
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列
100005c0:	200017b7          	lui	a5,0x20001
100005c4:	eb87c703          	lbu	a4,-328(a5) # 20000eb8 <g_app_seq_num>
100005c8:	200007b7          	lui	a5,0x20000
100005cc:	0ce78aa3          	sb	a4,213(a5) # 200000d5 <g_app_rf_pkt_buf+0x15>
    if (g_key_scan_value.value == KEY_S1  ||
100005d0:	bf8d                	j	10000542 <test_tx_packet+0x472>

100005d2 <main>:

int main(void)
{
100005d2:	7139                	addi	sp,sp,-64
100005d4:	de06                	sw	ra,60(sp)
100005d6:	dc22                	sw	s0,56(sp)
100005d8:	da26                	sw	s1,52(sp)
    omw_rf_init();
100005da:	010010ef          	jal	100015ea <omw_rf_init>

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
100005de:	03200613          	li	a2,50
100005e2:	4581                	li	a1,0
100005e4:	00210513          	addi	a0,sp,2
100005e8:	531010ef          	jal	10002318 <memset>
100005ec:	03c00793          	li	a5,60
100005f0:	00f11023          	sh	a5,0(sp)
100005f4:	4405                	li	s0,1
100005f6:	008101a3          	sb	s0,3(sp)
100005fa:	8e89c7b7          	lui	a5,0x8e89c
100005fe:	ed678793          	addi	a5,a5,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
10000602:	c23e                	sw	a5,4(sp)
10000604:	4791                	li	a5,4
10000606:	00f10623          	sb	a5,12(sp)
1000060a:	02500793          	li	a5,37
1000060e:	00f10823          	sb	a5,16(sp)
10000612:	00810923          	sb	s0,18(sp)
10000616:	478d                	li	a5,3
10000618:	00f109a3          	sb	a5,19(sp)
1000061c:	005557b7          	lui	a5,0x555
10000620:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
10000624:	ca3e                	sw	a5,20(sp)
10000626:	010007b7          	lui	a5,0x1000
1000062a:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
1000062e:	cc3e                	sw	a5,24(sp)
        .rx_timeout = 0x5000,
        .fifo_len   = RX_DATA_LEN,
        #endif
    };

    omw_svc_2g4_init(&tmp_rf_cfg);
10000630:	850a                	mv	a0,sp
10000632:	747000ef          	jal	10001578 <omw_svc_2g4_init>

    omw_rf_set_tx_power(0);   // 0 dbm, int: -25 ~ 12
10000636:	4501                	li	a0,0
10000638:	7a7000ef          	jal	100015de <omw_rf_set_tx_power>

    RF_2G4_PrepareStart();
1000063c:	447000ef          	jal	10001282 <RF_2G4_PrepareStart>
    RF_2G4_UpdateDesc_TxPkt();
10000640:	5df000ef          	jal	1000141e <RF_2G4_UpdateDesc_TxPkt>
    RF_2G4_UpdateDesc_RxPkt();
10000644:	697000ef          	jal	100014da <RF_2G4_UpdateDesc_RxPkt>

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;
10000648:	400807b7          	lui	a5,0x40080
1000064c:	07a00713          	li	a4,122
10000650:	00e78023          	sb	a4,0(a5) # 40080000 <__StackTop+0x2007c000>

	#ifdef OMW_2G4_ROLE_SLAVE_NO_SLP
	hc_Timer_init();
10000654:	2739                	jal	10000d62 <hc_Timer_init>
    hc_gpio_init();
10000656:	2551                	jal	10000cda <hc_gpio_init>
	printf("start 2g4 data xfer test[tx_no_slp]!\n");
10000658:	10002537          	lui	a0,0x10002
1000065c:	3b050513          	addi	a0,a0,944 # 100023b0 <memset+0x98>
10000660:	2d05                	jal	10000c90 <puts>
    omw_svc_2g4_en_whiten_tx(1);
10000662:	8522                	mv	a0,s0
10000664:	10000097          	auipc	ra,0x10000
10000668:	2f4080e7          	jalr	756(ra) # 20000958 <omw_svc_2g4_en_whiten_tx>
1000066c:	a021                	j	10000674 <main+0xa2>
            {
// printf("key_scan_value: %08X, change_flg: %08X, pressed_cnt: %d\n", g_key_scan_value.value, g_key_scan_value.change_flg, g_key_scan_value.pressed_cnt);
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
1000066e:	4585                	li	a1,1
10000670:	4545                	li	a0,17
10000672:	2a3d                	jal	100007b0 <omw_gpio_set_output>
        omw_timer_it_en(TIMER0, ENABLE);
10000674:	4585                	li	a1,1
10000676:	4501                	li	a0,0
10000678:	247d                	jal	10000926 <omw_timer_it_en>
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
1000067a:	200017b7          	lui	a5,0x20001
1000067e:	ebb7c783          	lbu	a5,-325(a5) # 20000ebb <Key_status>
10000682:	dbed                	beqz	a5,10000674 <main+0xa2>
            Key_status = 0;
10000684:	200017b7          	lui	a5,0x20001
10000688:	ea078da3          	sb	zero,-325(a5) # 20000ebb <Key_status>
            key_scan();
1000068c:	2735                	jal	10000db8 <key_scan>
            if (key_is_pressed() == 1)
1000068e:	0cd000ef          	jal	10000f5a <key_is_pressed>
10000692:	4785                	li	a5,1
10000694:	fcf51de3          	bne	a0,a5,1000066e <main+0x9c>
                omw_gpio_set_output(OMW_GPIO_PIN17, LOW);
10000698:	4581                	li	a1,0
1000069a:	4545                	li	a0,17
1000069c:	2a11                	jal	100007b0 <omw_gpio_set_output>
                omw_timer_it_en(TIMER0, DISABLE);
1000069e:	4581                	li	a1,0
100006a0:	4501                	li	a0,0
100006a2:	2451                	jal	10000926 <omw_timer_it_en>
                test_tx_packet();
100006a4:	3435                	jal	100000d0 <test_tx_packet>
                printf("Packet Data: ");
100006a6:	10002537          	lui	a0,0x10002
100006aa:	3d850513          	addi	a0,a0,984 # 100023d8 <memset+0xc0>
100006ae:	2d01                	jal	10000cbe <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
100006b0:	20000437          	lui	s0,0x20000
100006b4:	0c040413          	addi	s0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
100006b8:	01740493          	addi	s1,s0,23
                    printf("%02X ", g_app_rf_pkt_buf[i]); // 打印为两位十六进制
100006bc:	00044583          	lbu	a1,0(s0)
100006c0:	10002537          	lui	a0,0x10002
100006c4:	3e850513          	addi	a0,a0,1000 # 100023e8 <memset+0xd0>
100006c8:	2bdd                	jal	10000cbe <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
100006ca:	0405                	addi	s0,s0,1
100006cc:	fe9418e3          	bne	s0,s1,100006bc <main+0xea>
                printf("\n");
100006d0:	4529                	li	a0,10
100006d2:	234d                	jal	10000c74 <putchar>
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
100006d4:	02600693          	li	a3,38
100006d8:	03e00613          	li	a2,62
100006dc:	45dd                	li	a1,23
100006de:	20000537          	lui	a0,0x20000
100006e2:	0c050513          	addi	a0,a0,192 # 200000c0 <g_app_rf_pkt_buf>
100006e6:	10000097          	auipc	ra,0x10000
100006ea:	1f8080e7          	jalr	504(ra) # 200008de <omw_svc_2g4_tx_data>
                while (rf_2g4_mgr.status_WTR == 1)
100006ee:	200017b7          	lui	a5,0x20001
100006f2:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
100006f6:	0287c703          	lbu	a4,40(a5)
100006fa:	4785                	li	a5,1
100006fc:	f6f71ce3          	bne	a4,a5,10000674 <main+0xa2>
10000700:	200017b7          	lui	a5,0x20001
10000704:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
10000708:	4685                	li	a3,1
  \brief   Wait For Interrupt
  \details Wait For Interrupt is a hint instruction that suspends execution until one of a number of events occurs.
 */
__ALWAYS_STATIC_INLINE void __WFI(void)
{
    __ASM volatile("wfi");
1000070a:	10500073          	wfi
1000070e:	0287c703          	lbu	a4,40(a5)
10000712:	f6d711e3          	bne	a4,a3,10000674 <main+0xa2>
10000716:	bfd5                	j	1000070a <main+0x138>

10000718 <omw_uart_send>:

    #ifdef OMW_HAS_SCH
    __disable_irq();
    #endif

    while (pos < len)
10000718:	ce11                	beqz	a2,10000734 <omw_uart_send+0x1c>
1000071a:	872e                	mv	a4,a1
1000071c:	00c586b3          	add	a3,a1,a2
    {
        while (!(uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_TRANS_EMPTY));
10000720:	495c                	lw	a5,20(a0)
10000722:	0207f793          	andi	a5,a5,32
10000726:	dfed                	beqz	a5,10000720 <omw_uart_send+0x8>

        uart_cfg_addr[OMW_UART_THR] = ptmp[pos++];
10000728:	00074783          	lbu	a5,0(a4)
1000072c:	c11c                	sw	a5,0(a0)
    while (pos < len)
1000072e:	0705                	addi	a4,a4,1
10000730:	fed718e3          	bne	a4,a3,10000720 <omw_uart_send+0x8>
    }

    #ifdef OMW_HAS_SCH
    __enable_irq();
    #endif
}
10000734:	8082                	ret

10000736 <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
10000736:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1000073a:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1000073c:	9971                	andi	a0,a0,-4
1000073e:	400107b7          	lui	a5,0x40010
10000742:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10000746:	953e                	add	a0,a0,a5
10000748:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1000074a:	0ff00793          	li	a5,255
1000074e:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
10000752:	fff7c793          	not	a5,a5
10000756:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
10000758:	00e595b3          	sll	a1,a1,a4
1000075c:	8ddd                	or	a1,a1,a5

    *(pcfg + wof) = rv;
1000075e:	c10c                	sw	a1,0(a0)

}
10000760:	8082                	ret

10000762 <omw_gpio_init>:
}



void omw_gpio_init(OMW_ENUM_GPIO_PIN pin,OMW_ENUM_GPIO_MODE mode,OMW_ENUM_GPIO_DRIVE_STRENTH drive_strenth)
{
10000762:	1171                	addi	sp,sp,-4
10000764:	c006                	sw	ra,0(sp)
    uint32_t cfg = mode + (drive_strenth<<3);
10000766:	060e                	slli	a2,a2,0x3
    omw_gpio_set_func(pin, cfg);
10000768:	95b2                	add	a1,a1,a2
1000076a:	37f1                	jal	10000736 <omw_gpio_set_func>
}
1000076c:	4082                	lw	ra,0(sp)
1000076e:	0111                	addi	sp,sp,4
10000770:	8082                	ret

10000772 <omw_gpio_read_input_data>:

uint8_t omw_gpio_read_input_data(OMW_ENUM_GPIO_PIN pin)
{
    uint8_t bitstatus = 0x00;
	uint32_t flag = (0x01 << pin);
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
10000772:	400107b7          	lui	a5,0x40010
10000776:	5398                	lw	a4,32(a5)
	uint32_t flag = (0x01 << pin);
10000778:	4785                	li	a5,1
1000077a:	00a79533          	sll	a0,a5,a0
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1000077e:	8d79                	and	a0,a0,a4
    else
    {
        bitstatus = RESET;
    }
  return bitstatus;
}
10000780:	00a03533          	snez	a0,a0
10000784:	8082                	ret

10000786 <omw_gpio_set_output_en>:
}


void omw_gpio_set_output_en(OMW_ENUM_GPIO_PIN pin,FunctionalState state)
{
	if(state != DISABLE)
10000786:	c991                	beqz	a1,1000079a <omw_gpio_set_output_en+0x14>
		GPIO_INOUT ->GPIO_OE |= (ENABLE <<pin);
10000788:	40010737          	lui	a4,0x40010
1000078c:	5b14                	lw	a3,48(a4)
1000078e:	4785                	li	a5,1
10000790:	00a797b3          	sll	a5,a5,a0
10000794:	8fd5                	or	a5,a5,a3
10000796:	db1c                	sw	a5,48(a4)
10000798:	8082                	ret
	else
		GPIO_INOUT ->GPIO_OE &= ~(ENABLE <<pin);
1000079a:	40010737          	lui	a4,0x40010
1000079e:	5b14                	lw	a3,48(a4)
100007a0:	4785                	li	a5,1
100007a2:	00a797b3          	sll	a5,a5,a0
100007a6:	fff7c793          	not	a5,a5
100007aa:	8ff5                	and	a5,a5,a3
100007ac:	db1c                	sw	a5,48(a4)
}
100007ae:	8082                	ret

100007b0 <omw_gpio_set_output>:

void omw_gpio_set_output(OMW_ENUM_GPIO_PIN pin, lineStatus flag)
{
	if(flag == LOW)
100007b0:	ed81                	bnez	a1,100007c8 <omw_gpio_set_output+0x18>
		
        GPIO_INOUT ->GPIO_O &= ~(HIGH <<pin);
100007b2:	40010737          	lui	a4,0x40010
100007b6:	4334                	lw	a3,64(a4)
100007b8:	4785                	li	a5,1
100007ba:	00a79533          	sll	a0,a5,a0
100007be:	fff54513          	not	a0,a0
100007c2:	8d75                	and	a0,a0,a3
100007c4:	c328                	sw	a0,64(a4)
100007c6:	8082                	ret
	else if (flag == HIGH)
100007c8:	4785                	li	a5,1
100007ca:	00f58663          	beq	a1,a5,100007d6 <omw_gpio_set_output+0x26>
    {
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
    }
    else if (flag == TOGGLE)
100007ce:	4789                	li	a5,2
100007d0:	00f58b63          	beq	a1,a5,100007e6 <omw_gpio_set_output+0x36>
    {
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
    }		
}
100007d4:	8082                	ret
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
100007d6:	40010737          	lui	a4,0x40010
100007da:	4334                	lw	a3,64(a4)
100007dc:	00a797b3          	sll	a5,a5,a0
100007e0:	8fd5                	or	a5,a5,a3
100007e2:	c33c                	sw	a5,64(a4)
100007e4:	8082                	ret
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
100007e6:	40010737          	lui	a4,0x40010
100007ea:	4334                	lw	a3,64(a4)
100007ec:	4785                	li	a5,1
100007ee:	00a797b3          	sll	a5,a5,a0
100007f2:	8fb5                	xor	a5,a5,a3
100007f4:	c33c                	sw	a5,64(a4)
}
100007f6:	8082                	ret

100007f8 <omw_timer_struct_init>:

}

void omw_timer_struct_init(TIMER_InitTypeDef *timer_struct)
{
  timer_struct->timer_pwm_en = OMW_TIMER_PWM_DISABLE;
100007f8:	00050023          	sb	zero,0(a0)
  timer_struct->timer_pwm0n100_en = OMW_TIMER_PWM0N100_DISABLE;
100007fc:	000500a3          	sb	zero,1(a0)
  timer_struct->timer_mode = OMW_TIMER_MODE_FREE_RUNNING;
10000800:	00050123          	sb	zero,2(a0)
  timer_struct->timer_loadcount = 0xffff;
10000804:	57fd                	li	a5,-1
10000806:	00f51223          	sh	a5,4(a0)
  timer_struct->timer_loadcount2= 0xffff;
1000080a:	00f51323          	sh	a5,6(a0)
  timer_struct->timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;
1000080e:	00051423          	sh	zero,8(a0)
  timer_struct->timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;
10000812:	00052623          	sw	zero,12(a0)
}
10000816:	8082                	ret

10000818 <omw_timer_en>:


void omw_timer_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{

	if (NEWSTATE != DISABLE)
10000818:	cd91                	beqz	a1,10000834 <omw_timer_en+0x1c>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1000081a:	00251793          	slli	a5,a0,0x2
1000081e:	97aa                	add	a5,a5,a0
10000820:	078a                	slli	a5,a5,0x2
10000822:	41008737          	lui	a4,0x41008
10000826:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
10000828:	97ba                	add	a5,a5,a4
1000082a:	4398                	lw	a4,0(a5)
1000082c:	00176713          	ori	a4,a4,1
10000830:	c398                	sw	a4,0(a5)
10000832:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE ;
10000834:	00251793          	slli	a5,a0,0x2
10000838:	97aa                	add	a5,a5,a0
1000083a:	078a                	slli	a5,a5,0x2
1000083c:	41008737          	lui	a4,0x41008
10000840:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
10000842:	97ba                	add	a5,a5,a4
10000844:	4398                	lw	a4,0(a5)
10000846:	9b79                	andi	a4,a4,-2
10000848:	c398                	sw	a4,0(a5)
  }
	
}
1000084a:	8082                	ret

1000084c <omw_timer_init>:
{
1000084c:	1151                	addi	sp,sp,-12
1000084e:	c406                	sw	ra,8(sp)
10000850:	c222                	sw	s0,4(sp)
10000852:	c026                	sw	s1,0(sp)
10000854:	842a                	mv	s0,a0
10000856:	84ae                	mv	s1,a1
  omw_timer_en(TIMERx,DISABLE);
10000858:	4581                	li	a1,0
1000085a:	3f7d                	jal	10000818 <omw_timer_en>
  uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1000085c:	400006b7          	lui	a3,0x40000
10000860:	5a98                	lw	a4,48(a3)
  clk &= ~(0x3 << (TIMERx * 2));
10000862:	00141613          	slli	a2,s0,0x1
10000866:	478d                	li	a5,3
10000868:	00c797b3          	sll	a5,a5,a2
1000086c:	fff7c793          	not	a5,a5
10000870:	8ff9                	and	a5,a5,a4
  clk |= (timer_struct->timer_clk << (TIMERx * 2));
10000872:	0084d703          	lhu	a4,8(s1)
10000876:	00c71733          	sll	a4,a4,a2
1000087a:	8fd9                	or	a5,a5,a4
1000087c:	07c2                	slli	a5,a5,0x10
1000087e:	83c1                	srli	a5,a5,0x10
  *(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
10000880:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
  if(timer_struct->timer_clk == OMW_TIMER_CLK_SEL_PLL48M)
10000884:	0084d703          	lhu	a4,8(s1)
10000888:	4789                	li	a5,2
1000088a:	06f70563          	beq	a4,a5,100008f4 <omw_timer_init+0xa8>
  uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1000088e:	40000637          	lui	a2,0x40000
10000892:	5a54                	lw	a3,52(a2)
  divide &= ~(0xf << (TIMERx * 4));
10000894:	00241713          	slli	a4,s0,0x2
10000898:	47bd                	li	a5,15
1000089a:	00e797b3          	sll	a5,a5,a4
1000089e:	fff7c793          	not	a5,a5
100008a2:	8ff5                	and	a5,a5,a3
  divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
100008a4:	44d4                	lw	a3,12(s1)
100008a6:	00e696b3          	sll	a3,a3,a4
100008aa:	8fd5                	or	a5,a5,a3
  *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
100008ac:	da5c                	sw	a5,52(a2)
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
100008ae:	943a                	add	s0,s0,a4
100008b0:	040a                	slli	s0,s0,0x2
100008b2:	410085b7          	lui	a1,0x41008
100008b6:	00858693          	addi	a3,a1,8 # 41008008 <__StackTop+0x21004008>
100008ba:	96a2                	add	a3,a3,s0
100008bc:	0006c603          	lbu	a2,0(a3)
  tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
100008c0:	0004c783          	lbu	a5,0(s1)
100008c4:	0014c503          	lbu	a0,1(s1)
100008c8:	8fc9                	or	a5,a5,a0
100008ca:	0024c503          	lbu	a0,2(s1)
100008ce:	8fc9                	or	a5,a5,a0
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
100008d0:	8fd1                	or	a5,a5,a2
100008d2:	00f68023          	sb	a5,0(a3)
  *(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
100008d6:	942e                	add	s0,s0,a1
100008d8:	0044d783          	lhu	a5,4(s1)
100008dc:	00f41023          	sh	a5,0(s0)
  if(timer_struct->timer_pwm_en == OMW_TIMER_PWM_ENABLE) 
100008e0:	0004c683          	lbu	a3,0(s1)
100008e4:	47a1                	li	a5,8
100008e6:	02f68863          	beq	a3,a5,10000916 <omw_timer_init+0xca>
}
100008ea:	40a2                	lw	ra,8(sp)
100008ec:	4412                	lw	s0,4(sp)
100008ee:	4482                	lw	s1,0(sp)
100008f0:	0131                	addi	sp,sp,12
100008f2:	8082                	ret
	  *(volatile uint8_t*)(0x42002000) |= 2;
100008f4:	42002737          	lui	a4,0x42002
100008f8:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
100008fc:	0027e793          	ori	a5,a5,2
10000900:	00f70023          	sb	a5,0(a4)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) &= ~(0X37 << 4);
10000904:	52d8                	lw	a4,36(a3)
10000906:	c8f77713          	andi	a4,a4,-881
1000090a:	d2d8                	sw	a4,36(a3)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) |= (0X23 << 4);
1000090c:	52d8                	lw	a4,36(a3)
1000090e:	23076713          	ori	a4,a4,560
10000912:	d2d8                	sw	a4,36(a3)
10000914:	bfad                	j	1000088e <omw_timer_init+0x42>
      *(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
10000916:	0b058793          	addi	a5,a1,176
1000091a:	973e                	add	a4,a4,a5
1000091c:	0064d783          	lhu	a5,6(s1)
10000920:	00f71023          	sh	a5,0(a4)
}
10000924:	b7d9                	j	100008ea <omw_timer_init+0x9e>

10000926 <omw_timer_it_en>:


void omw_timer_it_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{
    
  if (NEWSTATE != DISABLE)
10000926:	cd89                	beqz	a1,10000940 <omw_timer_it_en+0x1a>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(OMW_TIMER_INTR_DISABLE);
10000928:	00251793          	slli	a5,a0,0x2
1000092c:	97aa                	add	a5,a5,a0
1000092e:	078a                	slli	a5,a5,0x2
10000930:	41008737          	lui	a4,0x41008
10000934:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
10000936:	97ba                	add	a5,a5,a4
10000938:	4398                	lw	a4,0(a5)
1000093a:	9b6d                	andi	a4,a4,-5
1000093c:	c398                	sw	a4,0(a5)
1000093e:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (OMW_TIMER_INTR_DISABLE) ;
10000940:	00251793          	slli	a5,a0,0x2
10000944:	97aa                	add	a5,a5,a0
10000946:	078a                	slli	a5,a5,0x2
10000948:	41008737          	lui	a4,0x41008
1000094c:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1000094e:	97ba                	add	a5,a5,a4
10000950:	4398                	lw	a4,0(a5)
10000952:	00476713          	ori	a4,a4,4
10000956:	c398                	sw	a4,0(a5)
  }
}
10000958:	8082                	ret

1000095a <omw_timer_it_clr>:
  return bitstatus;
}

void omw_timer_it_clr(void)
{
	*(volatile uint8_t*)(TIMER_BASE + 0xA4);
1000095a:	410087b7          	lui	a5,0x41008
1000095e:	0a47c783          	lbu	a5,164(a5) # 410080a4 <__StackTop+0x210040a4>
}
10000962:	8082                	ret

10000964 <print_string_to_buf>:

#endif

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000964:	02d05a63          	blez	a3,10000998 <print_string_to_buf+0x34>
10000968:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000096a:	0c700313          	li	t1,199
1000096e:	0005c703          	lbu	a4,0(a1)
10000972:	02e36363          	bltu	t1,a4,10000998 <print_string_to_buf+0x34>
		{
			return;
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000976:	00f602b3          	add	t0,a2,a5
1000097a:	0002c283          	lbu	t0,0(t0)
1000097e:	972a                	add	a4,a4,a0
10000980:	00570023          	sb	t0,0(a4)

		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000984:	0005c703          	lbu	a4,0(a1)
10000988:	0705                	addi	a4,a4,1
1000098a:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1000098e:	0785                	addi	a5,a5,1
10000990:	0ff7f793          	zext.b	a5,a5
10000994:	fcd7cde3          	blt	a5,a3,1000096e <print_string_to_buf+0xa>
	}
}
10000998:	8082                	ret

1000099a <omw_dbg_print_string_raw>:

void omw_dbg_print_string_raw(const char *format, va_list vaArgP)
{
1000099a:	f0410113          	addi	sp,sp,-252
1000099e:	dd86                	sw	ra,248(sp)
100009a0:	dba2                	sw	s0,244(sp)
100009a2:	d9a6                	sw	s1,240(sp)
100009a4:	c02a                	sw	a0,0(sp)
100009a6:	c22e                	sw	a1,4(sp)
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
100009a8:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
100009ac:	c402                	sw	zero,8(sp)

    while(*format)
100009ae:	a471                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>

        format += ulIdx;

        if(*format == '%')
        {
            format++;
100009b0:	00140613          	addi	a2,s0,1

            // Set the digit count to zero, and the fill character to space
            // (i.e. to the defaults).
            ulCount = 0;
            cFill = ' ';
100009b4:	02000313          	li	t1,32
            ulCount = 0;
100009b8:	4401                	li	s0,0

        again:
           switch(*format++)
100009ba:	05500593          	li	a1,85
100009be:	00160513          	addi	a0,a2,1 # 40000001 <__StackTop+0x1fffc001>
100009c2:	00064703          	lbu	a4,0(a2)
100009c6:	fdb70793          	addi	a5,a4,-37
100009ca:	0ff7f693          	zext.b	a3,a5
100009ce:	22d5e063          	bltu	a1,a3,10000bee <omw_dbg_print_string_raw+0x254>
100009d2:	00269793          	slli	a5,a3,0x2
100009d6:	100026b7          	lui	a3,0x10002
100009da:	42468693          	addi	a3,a3,1060 # 10002424 <memset+0x10c>
100009de:	97b6                	add	a5,a5,a3
100009e0:	439c                	lw	a5,0(a5)
100009e2:	8782                	jr	a5
                case '6':
                case '7':
                case '8':
                case '9':
                {
                    if((format[-1] == '0') && (ulCount == 0))
100009e4:	03000793          	li	a5,48
100009e8:	00f70c63          	beq	a4,a5,10000a00 <omw_dbg_print_string_raw+0x66>
                    {
                        cFill = '0';
                    }

                    ulCount *= 10;
100009ec:	00241793          	slli	a5,s0,0x2
100009f0:	97a2                	add	a5,a5,s0
100009f2:	0786                	slli	a5,a5,0x1
100009f4:	fd078793          	addi	a5,a5,-48
                    ulCount += format[-1] - '0';
100009f8:	00f70433          	add	s0,a4,a5
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
100009fc:	862a                	mv	a2,a0
100009fe:	b7c1                	j	100009be <omw_dbg_print_string_raw+0x24>
                    if((format[-1] == '0') && (ulCount == 0))
10000a00:	f475                	bnez	s0,100009ec <omw_dbg_print_string_raw+0x52>
                        cFill = '0';
10000a02:	833a                	mv	t1,a4
10000a04:	b7e5                	j	100009ec <omw_dbg_print_string_raw+0x52>
                    goto again;
                }

                case 'c':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
10000a06:	c02a                	sw	a0,0(sp)
10000a08:	4792                	lw	a5,4(sp)
10000a0a:	00478413          	addi	s0,a5,4
10000a0e:	439c                	lw	a5,0(a5)
10000a10:	d7be                	sw	a5,236(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
10000a12:	4685                	li	a3,1
10000a14:	11f0                	addi	a2,sp,236
10000a16:	01310593          	addi	a1,sp,19
10000a1a:	0848                	addi	a0,sp,20
10000a1c:	37a1                	jal	10000964 <print_string_to_buf>
                    ulValue = va_arg(vaArgP, unsigned long);
10000a1e:	c222                	sw	s0,4(sp)
                    break;
10000a20:	ac29                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>
                }

                case 'd':
                case 'z':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
10000a22:	c02a                	sw	a0,0(sp)
10000a24:	4712                	lw	a4,4(sp)
10000a26:	00470793          	addi	a5,a4,4
10000a2a:	430c                	lw	a1,0(a4)
                    ulPos = 0;

                    if((long)ulValue < 0)
10000a2c:	0005c663          	bltz	a1,10000a38 <omw_dbg_print_string_raw+0x9e>
                    ulValue = va_arg(vaArgP, unsigned long);
10000a30:	d7ae                	sw	a1,236(sp)
10000a32:	c23e                	sw	a5,4(sp)
                    else
                    {
                        ulNeg = 0;
                    }

                    ulBase = 10;
10000a34:	4729                	li	a4,10
10000a36:	a049                	j	10000ab8 <omw_dbg_print_string_raw+0x11e>
                        ulValue = -(long)ulValue;
10000a38:	40b005b3          	neg	a1,a1
10000a3c:	d7ae                	sw	a1,236(sp)
                    ulNeg = 0;
                     HexFormat='x';

        convert:
                    for(ulIdx = 1;
                        (((ulIdx * ulBase) <= ulValue) &&
10000a3e:	4625                	li	a2,9
                    ulValue = va_arg(vaArgP, unsigned long);
10000a40:	c23e                	sw	a5,4(sp)
                        ulNeg = 1;
10000a42:	4685                	li	a3,1
                    ulBase = 10;
10000a44:	4729                	li	a4,10
                    for(ulIdx = 1;
10000a46:	87b6                	mv	a5,a3
                        (((ulIdx * ulBase) <= ulValue) &&
10000a48:	06b66c63          	bltu	a2,a1,10000ac0 <omw_dbg_print_string_raw+0x126>
10000a4c:	a0c1                	j	10000b0c <omw_dbg_print_string_raw+0x172>
                    pcStr = va_arg(vaArgP, char *);
10000a4e:	c02a                	sw	a0,0(sp)
10000a50:	4792                	lw	a5,4(sp)
10000a52:	00478713          	addi	a4,a5,4
10000a56:	c63a                	sw	a4,12(sp)
10000a58:	4390                	lw	a2,0(a5)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000a5a:	00064783          	lbu	a5,0(a2)
10000a5e:	c3b9                	beqz	a5,10000aa4 <omw_dbg_print_string_raw+0x10a>
10000a60:	4481                	li	s1,0
10000a62:	0485                	addi	s1,s1,1
10000a64:	009607b3          	add	a5,a2,s1
10000a68:	0007c783          	lbu	a5,0(a5)
10000a6c:	fbfd                	bnez	a5,10000a62 <omw_dbg_print_string_raw+0xc8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
10000a6e:	86a6                	mv	a3,s1
10000a70:	01310593          	addi	a1,sp,19
10000a74:	0848                	addi	a0,sp,20
10000a76:	35fd                	jal	10000964 <print_string_to_buf>
                    pcStr = va_arg(vaArgP, char *);
10000a78:	47b2                	lw	a5,12(sp)
10000a7a:	c23e                	sw	a5,4(sp)
                    if(ulCount > ulIdx)
10000a7c:	1a84ff63          	bgeu	s1,s0,10000c3a <omw_dbg_print_string_raw+0x2a0>
                        ulCount -= ulIdx;
10000a80:	147d                	addi	s0,s0,-1
                        while(ulCount--)
10000a82:	8c05                	sub	s0,s0,s1
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10000a84:	4685                	li	a3,1
10000a86:	10002637          	lui	a2,0x10002
10000a8a:	3e460613          	addi	a2,a2,996 # 100023e4 <memset+0xcc>
10000a8e:	01310593          	addi	a1,sp,19
10000a92:	0848                	addi	a0,sp,20
10000a94:	3dc1                	jal	10000964 <print_string_to_buf>
                        while(ulCount--)
10000a96:	147d                	addi	s0,s0,-1
10000a98:	57fd                	li	a5,-1
10000a9a:	fef415e3          	bne	s0,a5,10000a84 <omw_dbg_print_string_raw+0xea>
                    pcStr = va_arg(vaArgP, char *);
10000a9e:	47b2                	lw	a5,12(sp)
10000aa0:	c23e                	sw	a5,4(sp)
10000aa2:	aa61                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000aa4:	4481                	li	s1,0
10000aa6:	b7e1                	j	10000a6e <omw_dbg_print_string_raw+0xd4>
                    ulValue = va_arg(vaArgP, unsigned long);
10000aa8:	c02a                	sw	a0,0(sp)
10000aaa:	4712                	lw	a4,4(sp)
10000aac:	431c                	lw	a5,0(a4)
10000aae:	d7be                	sw	a5,236(sp)
10000ab0:	00470793          	addi	a5,a4,4
10000ab4:	c23e                	sw	a5,4(sp)
                    ulBase = 10;
10000ab6:	4729                	li	a4,10
                        (((ulIdx * ulBase) <= ulValue) &&
10000ab8:	55be                	lw	a1,236(sp)
10000aba:	16e5e163          	bltu	a1,a4,10000c1c <omw_dbg_print_string_raw+0x282>
10000abe:	4681                	li	a3,0
10000ac0:	87ba                	mv	a5,a4
                    for(ulIdx = 1;
10000ac2:	4505                	li	a0,1
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
10000ac4:	02e7d633          	divu	a2,a5,a4
                        (((ulIdx * ulBase) <= ulValue) &&
10000ac8:	04a61063          	bne	a2,a0,10000b08 <omw_dbg_print_string_raw+0x16e>
                        ulIdx *= ulBase, ulCount--)
10000acc:	147d                	addi	s0,s0,-1
                        (((ulIdx * ulBase) <= ulValue) &&
10000ace:	02e78633          	mul	a2,a5,a4
10000ad2:	853e                	mv	a0,a5
10000ad4:	02c5eb63          	bltu	a1,a2,10000b0a <omw_dbg_print_string_raw+0x170>
10000ad8:	87b2                	mv	a5,a2
10000ada:	b7ed                	j	10000ac4 <omw_dbg_print_string_raw+0x12a>
                    ulValue = va_arg(vaArgP, unsigned long);
10000adc:	c02a                	sw	a0,0(sp)
10000ade:	4692                	lw	a3,4(sp)
10000ae0:	429c                	lw	a5,0(a3)
10000ae2:	d7be                	sw	a5,236(sp)
10000ae4:	00468793          	addi	a5,a3,4
10000ae8:	c23e                	sw	a5,4(sp)
                    HexFormat='X';
10000aea:	c43a                	sw	a4,8(sp)
                    ulBase = 16;
10000aec:	4741                	li	a4,16
                    goto convert;
10000aee:	b7e9                	j	10000ab8 <omw_dbg_print_string_raw+0x11e>
                    ulValue = va_arg(vaArgP, unsigned long);
10000af0:	c02a                	sw	a0,0(sp)
10000af2:	4712                	lw	a4,4(sp)
10000af4:	431c                	lw	a5,0(a4)
10000af6:	d7be                	sw	a5,236(sp)
10000af8:	00470793          	addi	a5,a4,4
10000afc:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
10000afe:	07800793          	li	a5,120
10000b02:	c43e                	sw	a5,8(sp)
                    ulBase = 16;
10000b04:	4741                	li	a4,16
10000b06:	bf4d                	j	10000ab8 <omw_dbg_print_string_raw+0x11e>
10000b08:	87aa                	mv	a5,a0
                    {
                    }

                    if(ulNeg)
10000b0a:	c29d                	beqz	a3,10000b30 <omw_dbg_print_string_raw+0x196>
                    {
                        ulCount--;
10000b0c:	fff40693          	addi	a3,s0,-1
                    }

                    if(ulNeg && (cFill == '0'))
10000b10:	03000613          	li	a2,48
10000b14:	00c30863          	beq	t1,a2,10000b24 <omw_dbg_print_string_raw+0x18a>
                    {
                        pcBuf[ulPos++] = '-';
                        ulNeg = 0;
                    }

                    if((ulCount > 1) && (ulCount < 16))
10000b18:	1475                	addi	s0,s0,-3
10000b1a:	4635                	li	a2,13
10000b1c:	06867963          	bgeu	a2,s0,10000b8e <omw_dbg_print_string_raw+0x1f4>
10000b20:	4601                	li	a2,0
10000b22:	a82d                	j	10000b5c <omw_dbg_print_string_raw+0x1c2>
                        pcBuf[ulPos++] = '-';
10000b24:	02d00613          	li	a2,45
10000b28:	0cc10e23          	sb	a2,220(sp)
                        ulCount--;
10000b2c:	8436                	mv	s0,a3
                        pcBuf[ulPos++] = '-';
10000b2e:	4685                	li	a3,1
                    if((ulCount > 1) && (ulCount < 16))
10000b30:	ffe40613          	addi	a2,s0,-2
10000b34:	4535                	li	a0,13
10000b36:	02c56d63          	bltu	a0,a2,10000b70 <omw_dbg_print_string_raw+0x1d6>
10000b3a:	4281                	li	t0,0
                    {
                        for(ulCount--; ulCount; ulCount--)
10000b3c:	09f0                	addi	a2,sp,220
10000b3e:	9636                	add	a2,a2,a3
10000b40:	0db10513          	addi	a0,sp,219
10000b44:	9536                	add	a0,a0,a3
10000b46:	9522                	add	a0,a0,s0
                        {
                            pcBuf[ulPos++] = cFill;
10000b48:	00660023          	sb	t1,0(a2)
                        for(ulCount--; ulCount; ulCount--)
10000b4c:	0605                	addi	a2,a2,1
10000b4e:	fea61de3          	bne	a2,a0,10000b48 <omw_dbg_print_string_raw+0x1ae>
10000b52:	00868633          	add	a2,a3,s0
10000b56:	167d                	addi	a2,a2,-1
                        }
                    }

                    if(ulNeg)
10000b58:	02028f63          	beqz	t0,10000b96 <omw_dbg_print_string_raw+0x1fc>
                    {
                        pcBuf[ulPos++] = '-';
10000b5c:	00160693          	addi	a3,a2,1
10000b60:	0e060613          	addi	a2,a2,224
10000b64:	0808                	addi	a0,sp,16
10000b66:	962a                	add	a2,a2,a0
10000b68:	02d00513          	li	a0,45
10000b6c:	fea60623          	sb	a0,-20(a2)
                    }

                    for(; ulIdx; ulIdx /= ulBase)
10000b70:	c3b5                	beqz	a5,10000bd4 <omw_dbg_print_string_raw+0x23a>
10000b72:	0685                	addi	a3,a3,1
                    {
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000b74:	07800313          	li	t1,120
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000b78:	100022b7          	lui	t0,0x10002
10000b7c:	40428293          	addi	t0,t0,1028 # 10002404 <memset+0xec>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000b80:	100023b7          	lui	t2,0x10002
10000b84:	3f038393          	addi	t2,t2,1008 # 100023f0 <memset+0xd8>
10000b88:	09e8                	addi	a0,sp,220
10000b8a:	4422                	lw	s0,8(sp)
10000b8c:	a815                	j	10000bc0 <omw_dbg_print_string_raw+0x226>
                        ulCount--;
10000b8e:	8436                	mv	s0,a3
                    if((ulCount > 1) && (ulCount < 16))
10000b90:	4285                	li	t0,1
10000b92:	4681                	li	a3,0
10000b94:	b765                	j	10000b3c <omw_dbg_print_string_raw+0x1a2>
10000b96:	86b2                	mv	a3,a2
10000b98:	bfe1                	j	10000b70 <omw_dbg_print_string_raw+0x1d6>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000b9a:	02f5d633          	divu	a2,a1,a5
10000b9e:	02e67633          	remu	a2,a2,a4
10000ba2:	961e                	add	a2,a2,t2
10000ba4:	00064483          	lbu	s1,0(a2)
10000ba8:	00d50633          	add	a2,a0,a3
10000bac:	fe960fa3          	sb	s1,-1(a2)
                    for(; ulIdx; ulIdx /= ulBase)
10000bb0:	02e7d4b3          	divu	s1,a5,a4
10000bb4:	00168613          	addi	a2,a3,1
10000bb8:	00e7ee63          	bltu	a5,a4,10000bd4 <omw_dbg_print_string_raw+0x23a>
10000bbc:	86b2                	mv	a3,a2
10000bbe:	87a6                	mv	a5,s1
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000bc0:	fc640de3          	beq	s0,t1,10000b9a <omw_dbg_print_string_raw+0x200>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000bc4:	02f5d633          	divu	a2,a1,a5
10000bc8:	02e67633          	remu	a2,a2,a4
10000bcc:	9616                	add	a2,a2,t0
10000bce:	00064483          	lbu	s1,0(a2)
10000bd2:	bfd9                	j	10000ba8 <omw_dbg_print_string_raw+0x20e>
                    }

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
10000bd4:	09f0                	addi	a2,sp,220
10000bd6:	01310593          	addi	a1,sp,19
10000bda:	0848                	addi	a0,sp,20
10000bdc:	3361                	jal	10000964 <print_string_to_buf>
                    break;
10000bde:	a8b1                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>
                }

                case '%':
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
10000be0:	c02a                	sw	a0,0(sp)
10000be2:	4685                	li	a3,1
10000be4:	01310593          	addi	a1,sp,19
10000be8:	0848                	addi	a0,sp,20
10000bea:	3bad                	jal	10000964 <print_string_to_buf>
                    break;
10000bec:	a0b9                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>
                    goto again;
                }

                default:
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
10000bee:	c02a                	sw	a0,0(sp)
10000bf0:	4695                	li	a3,5
10000bf2:	10002637          	lui	a2,0x10002
10000bf6:	41860613          	addi	a2,a2,1048 # 10002418 <memset+0x100>
10000bfa:	01310593          	addi	a1,sp,19
10000bfe:	0848                	addi	a0,sp,20
10000c00:	3395                	jal	10000964 <print_string_to_buf>
                    break;
10000c02:	a825                	j	10000c3a <omw_dbg_print_string_raw+0x2a0>
        }//if
    }//while

    // Send packet
#if defined(DEBUG_STRING_NO_PROTOCOL) || defined(FUNCTION_CONTROL_DEBUG_PRINTF_ONLY_ENABLE)
    omw_uart_send(OMW_LOG_UART, uart_tx_buff, uart_tx_local_ptr);
10000c04:	01314603          	lbu	a2,19(sp)
10000c08:	084c                	addi	a1,sp,20
10000c0a:	41001537          	lui	a0,0x41001
10000c0e:	3629                	jal	10000718 <omw_uart_send>
#else
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}
10000c10:	50ee                	lw	ra,248(sp)
10000c12:	545e                	lw	s0,244(sp)
10000c14:	54ce                	lw	s1,240(sp)
10000c16:	0fc10113          	addi	sp,sp,252
10000c1a:	8082                	ret
                    for(ulIdx = 1;
10000c1c:	4785                	li	a5,1
                        (((ulIdx * ulBase) <= ulValue) &&
10000c1e:	4681                	li	a3,0
10000c20:	bf01                	j	10000b30 <omw_dbg_print_string_raw+0x196>
        if(ulIdx>0)
10000c22:	d80687e3          	beqz	a3,100009b0 <omw_dbg_print_string_raw+0x16>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10000c26:	4602                	lw	a2,0(sp)
10000c28:	01310593          	addi	a1,sp,19
10000c2c:	0848                	addi	a0,sp,20
10000c2e:	3b1d                	jal	10000964 <print_string_to_buf>
        if(*format == '%')
10000c30:	02500793          	li	a5,37
10000c34:	d6f48ee3          	beq	s1,a5,100009b0 <omw_dbg_print_string_raw+0x16>
        format += ulIdx;
10000c38:	c022                	sw	s0,0(sp)
    while(*format)
10000c3a:	4402                	lw	s0,0(sp)
10000c3c:	00044703          	lbu	a4,0(s0)
10000c40:	d371                	beqz	a4,10000c04 <omw_dbg_print_string_raw+0x26a>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
10000c42:	02500613          	li	a2,37
10000c46:	4681                	li	a3,0
10000c48:	87b2                	mv	a5,a2
10000c4a:	d6c703e3          	beq	a4,a2,100009b0 <omw_dbg_print_string_raw+0x16>
10000c4e:	0685                	addi	a3,a3,1
10000c50:	0405                	addi	s0,s0,1
10000c52:	00044483          	lbu	s1,0(s0)
10000c56:	fcf486e3          	beq	s1,a5,10000c22 <omw_dbg_print_string_raw+0x288>
10000c5a:	f8f5                	bnez	s1,10000c4e <omw_dbg_print_string_raw+0x2b4>
        if(ulIdx>0)
10000c5c:	def1                	beqz	a3,10000c38 <omw_dbg_print_string_raw+0x29e>
10000c5e:	b7e1                	j	10000c26 <omw_dbg_print_string_raw+0x28c>

10000c60 <strlen>:
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
}

size_t strlen(const char * str)
{
10000c60:	86aa                	mv	a3,a0
    int c = 0;

    while(str[c++] != '\0');
10000c62:	4781                	li	a5,0
10000c64:	853e                	mv	a0,a5
10000c66:	0785                	addi	a5,a5,1
10000c68:	00f68733          	add	a4,a3,a5
10000c6c:	fff74703          	lbu	a4,-1(a4)
10000c70:	fb75                	bnez	a4,10000c64 <strlen+0x4>

    return (c - 1);
}
10000c72:	8082                	ret

10000c74 <putchar>:

int putchar(int ch)
{
10000c74:	1161                	addi	sp,sp,-8
10000c76:	c206                	sw	ra,4(sp)
    int8_t u8_ch = ch;
10000c78:	00a101a3          	sb	a0,3(sp)
    omw_uart_send(OMW_LOG_UART, &u8_ch, 1);
10000c7c:	4605                	li	a2,1
10000c7e:	00310593          	addi	a1,sp,3
10000c82:	41001537          	lui	a0,0x41001
10000c86:	3c49                	jal	10000718 <omw_uart_send>

    return 0;
}
10000c88:	4501                	li	a0,0
10000c8a:	4092                	lw	ra,4(sp)
10000c8c:	0121                	addi	sp,sp,8
10000c8e:	8082                	ret

10000c90 <puts>:

int puts(const char * str)
{
10000c90:	1161                	addi	sp,sp,-8
10000c92:	c206                	sw	ra,4(sp)
10000c94:	c022                	sw	s0,0(sp)
10000c96:	842a                	mv	s0,a0
	omw_uart_send(OMW_LOG_UART, (void *)str, strlen(str));
10000c98:	37e1                	jal	10000c60 <strlen>
10000c9a:	862a                	mv	a2,a0
10000c9c:	85a2                	mv	a1,s0
10000c9e:	41001537          	lui	a0,0x41001
10000ca2:	3c9d                	jal	10000718 <omw_uart_send>
    omw_uart_send(OMW_LOG_UART, "\n", 1);
10000ca4:	4605                	li	a2,1
10000ca6:	100025b7          	lui	a1,0x10002
10000caa:	42058593          	addi	a1,a1,1056 # 10002420 <memset+0x108>
10000cae:	41001537          	lui	a0,0x41001
10000cb2:	349d                	jal	10000718 <omw_uart_send>

    return 0;
}
10000cb4:	4501                	li	a0,0
10000cb6:	4092                	lw	ra,4(sp)
10000cb8:	4402                	lw	s0,0(sp)
10000cba:	0121                	addi	sp,sp,8
10000cbc:	8082                	ret

10000cbe <printf>:

int printf(const char *format, ...)
{
10000cbe:	1111                	addi	sp,sp,-28
10000cc0:	c206                	sw	ra,4(sp)
10000cc2:	c42e                	sw	a1,8(sp)
10000cc4:	c632                	sw	a2,12(sp)
10000cc6:	c836                	sw	a3,16(sp)
10000cc8:	ca3a                	sw	a4,20(sp)
10000cca:	cc3e                	sw	a5,24(sp)
	va_list ap;

	va_start(ap, format);
10000ccc:	002c                	addi	a1,sp,8
10000cce:	c02e                	sw	a1,0(sp)

    omw_dbg_print_string_raw(format, ap);
10000cd0:	31e9                	jal	1000099a <omw_dbg_print_string_raw>

    va_end(ap);

    return 0;
}
10000cd2:	4501                	li	a0,0
10000cd4:	4092                	lw	ra,4(sp)
10000cd6:	0171                	addi	sp,sp,28
10000cd8:	8082                	ret

10000cda <hc_gpio_init>:
#define NVIC_SetPriority(IRQn, priority) csi_vic_set_prio(IRQn, priority)

uint8_t Key_num[4] = {0};

void hc_gpio_init(void)
{
10000cda:	1171                	addi	sp,sp,-4
10000cdc:	c006                	sw	ra,0(sp)
//  omw_gpio_init(OMW_GPIO_PIN19,OMW_GPIO_MODE_IN_PULL_UP,OMW_GPIO_DRIVE_STRENTH0);
//	omw_gpio_init(OMW_GPIO_PIN20,OMW_GPIO_MODE_IN_PULL_UP,OMW_GPIO_DRIVE_STRENTH0);
//	omw_gpio_init(OMW_GPIO_PIN21,OMW_GPIO_MODE_IN_PULL_UP,OMW_GPIO_DRIVE_STRENTH0);
#if DEVELOPMENT_BOARDS_ENABLE // 开发板
	// 设置列IO的输出使能，8，9，18，19
	omw_gpio_set_output_en(OMW_GPIO_PIN8, ENABLE);
10000cde:	4585                	li	a1,1
10000ce0:	4521                	li	a0,8
10000ce2:	3455                	jal	10000786 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN9, ENABLE);
10000ce4:	4585                	li	a1,1
10000ce6:	4525                	li	a0,9
10000ce8:	3c79                	jal	10000786 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN18, ENABLE);
10000cea:	4585                	li	a1,1
10000cec:	4549                	li	a0,18
10000cee:	3c61                	jal	10000786 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN19, ENABLE);
10000cf0:	4585                	li	a1,1
10000cf2:	454d                	li	a0,19
10000cf4:	3c49                	jal	10000786 <omw_gpio_set_output_en>
	// 使能LED的IO
	omw_gpio_set_output_en(OMW_GPIO_PIN17, ENABLE);
10000cf6:	4585                	li	a1,1
10000cf8:	4545                	li	a0,17
10000cfa:	3471                	jal	10000786 <omw_gpio_set_output_en>

	omw_gpio_init(OMW_GPIO_PIN4, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
10000cfc:	4601                	li	a2,0
10000cfe:	02000593          	li	a1,32
10000d02:	4511                	li	a0,4
10000d04:	3cb9                	jal	10000762 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN5, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
10000d06:	4601                	li	a2,0
10000d08:	02000593          	li	a1,32
10000d0c:	4515                	li	a0,5
10000d0e:	3c91                	jal	10000762 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
10000d10:	4601                	li	a2,0
10000d12:	02000593          	li	a1,32
10000d16:	4509                	li	a0,2
10000d18:	34a9                	jal	10000762 <omw_gpio_init>
	// 设置0、1、2为输入上拉高电平
	omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
#endif
}
10000d1a:	4082                	lw	ra,0(sp)
10000d1c:	0111                	addi	sp,sp,4
10000d1e:	8082                	ret

10000d20 <hc_irq_init>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
10000d20:	e08007b7          	lui	a5,0xe0800
10000d24:	43dc                	lw	a5,4(a5)
10000d26:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000d28:	8bbd                	andi	a5,a5,15
10000d2a:	4621                	li	a2,8
10000d2c:	8e1d                	sub	a2,a2,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000d2e:	e08016b7          	lui	a3,0xe0801
10000d32:	0a36c783          	lbu	a5,163(a3) # e08010a3 <__StackTop+0xc07fd0a3>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
10000d36:	0ff00713          	li	a4,255
10000d3a:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
10000d3e:	fff74713          	not	a4,a4
10000d42:	8ff9                	and	a5,a5,a4
10000d44:	4711                	li	a4,4
10000d46:	00c71733          	sll	a4,a4,a2
10000d4a:	8fd9                	or	a5,a5,a4
10000d4c:	0ff7f793          	zext.b	a5,a5
10000d50:	0af681a3          	sb	a5,163(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
10000d54:	0a16c783          	lbu	a5,161(a3)
10000d58:	0017e793          	ori	a5,a5,1
10000d5c:	0af680a3          	sb	a5,161(a3)

void hc_irq_init(void)
{
	NVIC_SetPriority(TIMER0_IRQn,IRQ_CRITICAL_PRIORITY);
	NVIC_EnableIRQ(TIMER0_IRQn);								//总中断开启  
}
10000d60:	8082                	ret

10000d62 <hc_Timer_init>:

void hc_Timer_init(void)
{
10000d62:	1121                	addi	sp,sp,-24
10000d64:	ca06                	sw	ra,20(sp)
10000d66:	c822                	sw	s0,16(sp)
	num_timer1 = 0;
10000d68:	200017b7          	lui	a5,0x20001
10000d6c:	ea078ea3          	sb	zero,-323(a5) # 20000ebd <num_timer1>
	num_timer2 = 0;
10000d70:	200017b7          	lui	a5,0x20001
10000d74:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
	
	hc_irq_init();
10000d78:	3765                	jal	10000d20 <hc_irq_init>
		
	TIMER_InitTypeDef timer_struct_0;
	omw_timer_struct_init(&timer_struct_0);
10000d7a:	850a                	mv	a0,sp
10000d7c:	3cb5                	jal	100007f8 <omw_timer_struct_init>
	timer_struct_0.timer_mode = OMW_TIMER_MODE_USER_DEFINED;	//自由定义count数值，free_mode模式下，计数器数值最大为65535
10000d7e:	4789                	li	a5,2
10000d80:	00f10123          	sb	a5,2(sp)
	timer_struct_0.timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;	//时钟分频，默认二分频
10000d84:	c602                	sw	zero,12(sp)
	timer_struct_0.timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;		//时钟选择
10000d86:	00011423          	sh	zero,8(sp)
	timer_struct_0.timer_loadcount = 6000;						//定义count数值，当前设定下以12M时钟计数自减,0.5ms进入中断一次
10000d8a:	6785                	lui	a5,0x1
10000d8c:	77078793          	addi	a5,a5,1904 # 1770 <__STACK_SIZE+0x1470>
10000d90:	00f11223          	sh	a5,4(sp)
	timer_struct_0.timer_pwm_en = OMW_TIMER_PWM_DISABLE;		//PWM使能位
10000d94:	00010023          	sb	zero,0(sp)
	omw_timer_en(TIMER0,DISABLE);
10000d98:	4581                	li	a1,0
10000d9a:	4501                	li	a0,0
10000d9c:	3cb5                	jal	10000818 <omw_timer_en>
	omw_timer_init(TIMER0,&timer_struct_0);
10000d9e:	858a                	mv	a1,sp
10000da0:	4501                	li	a0,0
10000da2:	346d                	jal	1000084c <omw_timer_init>
	omw_timer_it_en(TIMER0,ENABLE);
10000da4:	4585                	li	a1,1
10000da6:	4501                	li	a0,0
10000da8:	3ebd                	jal	10000926 <omw_timer_it_en>
	omw_timer_en(TIMER0,ENABLE);
10000daa:	4585                	li	a1,1
10000dac:	4501                	li	a0,0
10000dae:	34ad                	jal	10000818 <omw_timer_en>
}
10000db0:	40d2                	lw	ra,20(sp)
10000db2:	4442                	lw	s0,16(sp)
10000db4:	0161                	addi	sp,sp,24
10000db6:	8082                	ret

10000db8 <key_scan>:
// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
10000db8:	1151                	addi	sp,sp,-12
10000dba:	c406                	sw	ra,8(sp)
10000dbc:	c222                	sw	s0,4(sp)
10000dbe:	c026                	sw	s1,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN8, HIGH);
10000dc0:	4585                	li	a1,1
10000dc2:	4521                	li	a0,8
10000dc4:	32f5                	jal	100007b0 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN9, HIGH);
10000dc6:	4585                	li	a1,1
10000dc8:	4525                	li	a0,9
10000dca:	32dd                	jal	100007b0 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
10000dcc:	4585                	li	a1,1
10000dce:	4549                	li	a0,18
10000dd0:	32c5                	jal	100007b0 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
10000dd2:	4585                	li	a1,1
10000dd4:	454d                	li	a0,19
10000dd6:	3ae9                	jal	100007b0 <omw_gpio_set_output>
    if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
10000dd8:	4511                	li	a0,4
10000dda:	3a61                	jal	10000772 <omw_gpio_read_input_data>
10000ddc:	84aa                	mv	s1,a0
10000dde:	00153413          	seqz	s0,a0
10000de2:	0432                	slli	s0,s0,0xc
    if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
10000de4:	4515                	li	a0,5
10000de6:	3271                	jal	10000772 <omw_gpio_read_input_data>
10000de8:	ed0d                	bnez	a0,10000e22 <key_scan+0x6a>
        key_value |= KEY_S14;
10000dea:	6709                	lui	a4,0x2
10000dec:	8f41                	or	a4,a4,s0
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000dee:	20001637          	lui	a2,0x20001
10000df2:	ec062783          	lw	a5,-320(a2) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
10000df6:	200016b7          	lui	a3,0x20001
10000dfa:	ec468693          	addi	a3,a3,-316 # 20000ec4 <g_key_scan_value>
10000dfe:	c29c                	sw	a5,0(a3)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000e00:	00f745b3          	xor	a1,a4,a5
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
10000e04:	c2cc                	sw	a1,4(a3)
    last_key_value_temp = key_value_temp;
10000e06:	ece62023          	sw	a4,-320(a2)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
10000e0a:	02f70f63          	beq	a4,a5,10000e48 <key_scan+0x90>
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
10000e0e:	4701                	li	a4,0
10000e10:	200017b7          	lui	a5,0x20001
10000e14:	ece79623          	sh	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
    }
}
10000e18:	40a2                	lw	ra,8(sp)
10000e1a:	4412                	lw	s0,4(sp)
10000e1c:	4482                	lw	s1,0(sp)
10000e1e:	0131                	addi	sp,sp,12
10000e20:	8082                	ret
    if (key_value == KEY_NONE)
10000e22:	ec8d                	bnez	s1,10000e5c <key_scan+0xa4>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000e24:	200016b7          	lui	a3,0x20001
10000e28:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
10000e2c:	20001737          	lui	a4,0x20001
10000e30:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
10000e34:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000e36:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
10000e3a:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
10000e3c:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
10000e40:	00878663          	beq	a5,s0,10000e4c <key_scan+0x94>
        g_key_scan_value.pressed_cnt = 0;
10000e44:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
10000e46:	f469                	bnez	s0,10000e10 <key_scan+0x58>
        g_key_scan_value.pressed_cnt = 0;
10000e48:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
10000e4a:	d3f9                	beqz	a5,10000e10 <key_scan+0x58>
        g_key_scan_value.pressed_cnt++;
10000e4c:	200017b7          	lui	a5,0x20001
10000e50:	ecc7d703          	lhu	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
10000e54:	0705                	addi	a4,a4,1
10000e56:	0742                	slli	a4,a4,0x10
10000e58:	8341                	srli	a4,a4,0x10
10000e5a:	bf5d                	j	10000e10 <key_scan+0x58>
        omw_gpio_set_output(OMW_GPIO_PIN8, LOW);
10000e5c:	4581                	li	a1,0
10000e5e:	4521                	li	a0,8
10000e60:	3a81                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN9, HIGH);
10000e62:	4585                	li	a1,1
10000e64:	4525                	li	a0,9
10000e66:	32a9                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
10000e68:	4585                	li	a1,1
10000e6a:	4549                	li	a0,18
10000e6c:	3291                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
10000e6e:	4585                	li	a1,1
10000e70:	454d                	li	a0,19
10000e72:	3a3d                	jal	100007b0 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
10000e74:	4511                	li	a0,4
10000e76:	38f5                	jal	10000772 <omw_gpio_read_input_data>
10000e78:	00153413          	seqz	s0,a0
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
10000e7c:	4515                	li	a0,5
10000e7e:	38d5                	jal	10000772 <omw_gpio_read_input_data>
10000e80:	e119                	bnez	a0,10000e86 <key_scan+0xce>
            key_value |= KEY_S5;
10000e82:	01046413          	ori	s0,s0,16
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
10000e86:	4509                	li	a0,2
10000e88:	30ed                	jal	10000772 <omw_gpio_read_input_data>
10000e8a:	e119                	bnez	a0,10000e90 <key_scan+0xd8>
            key_value |= KEY_S9;
10000e8c:	10046413          	ori	s0,s0,256
        omw_gpio_set_output(OMW_GPIO_PIN8, HIGH);
10000e90:	4585                	li	a1,1
10000e92:	4521                	li	a0,8
10000e94:	3a31                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN9, LOW);
10000e96:	4581                	li	a1,0
10000e98:	4525                	li	a0,9
10000e9a:	3a19                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN18, HIGH);
10000e9c:	4585                	li	a1,1
10000e9e:	4549                	li	a0,18
10000ea0:	3a01                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN19, HIGH);
10000ea2:	4585                	li	a1,1
10000ea4:	454d                	li	a0,19
10000ea6:	3229                	jal	100007b0 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
10000ea8:	4511                	li	a0,4
10000eaa:	30e1                	jal	10000772 <omw_gpio_read_input_data>
10000eac:	e119                	bnez	a0,10000eb2 <key_scan+0xfa>
            key_value |= KEY_S2;
10000eae:	00246413          	ori	s0,s0,2
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
10000eb2:	4515                	li	a0,5
10000eb4:	387d                	jal	10000772 <omw_gpio_read_input_data>
10000eb6:	e119                	bnez	a0,10000ebc <key_scan+0x104>
            key_value |= KEY_S6;
10000eb8:	02046413          	ori	s0,s0,32
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
10000ebc:	4509                	li	a0,2
10000ebe:	3855                	jal	10000772 <omw_gpio_read_input_data>
10000ec0:	e119                	bnez	a0,10000ec6 <key_scan+0x10e>
            key_value |= KEY_S10;
10000ec2:	20046413          	ori	s0,s0,512
        omw_gpio_set_output(OMW_GPIO_PIN8,HIGH);
10000ec6:	4585                	li	a1,1
10000ec8:	4521                	li	a0,8
10000eca:	30dd                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN9,HIGH);
10000ecc:	4585                	li	a1,1
10000ece:	4525                	li	a0,9
10000ed0:	30c5                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN18,LOW);
10000ed2:	4581                	li	a1,0
10000ed4:	4549                	li	a0,18
10000ed6:	38e9                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN19,HIGH);
10000ed8:	4585                	li	a1,1
10000eda:	454d                	li	a0,19
10000edc:	38d1                	jal	100007b0 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
10000ede:	4511                	li	a0,4
10000ee0:	3849                	jal	10000772 <omw_gpio_read_input_data>
10000ee2:	e119                	bnez	a0,10000ee8 <key_scan+0x130>
            key_value |= KEY_S3;
10000ee4:	00446413          	ori	s0,s0,4
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
10000ee8:	4515                	li	a0,5
10000eea:	3061                	jal	10000772 <omw_gpio_read_input_data>
10000eec:	e119                	bnez	a0,10000ef2 <key_scan+0x13a>
            key_value |= KEY_S7;
10000eee:	04046413          	ori	s0,s0,64
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
10000ef2:	4509                	li	a0,2
10000ef4:	38bd                	jal	10000772 <omw_gpio_read_input_data>
10000ef6:	e119                	bnez	a0,10000efc <key_scan+0x144>
            key_value |= KEY_S11;
10000ef8:	40046413          	ori	s0,s0,1024
        omw_gpio_set_output(OMW_GPIO_PIN8,HIGH);
10000efc:	4585                	li	a1,1
10000efe:	4521                	li	a0,8
10000f00:	3845                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN9,HIGH);
10000f02:	4585                	li	a1,1
10000f04:	4525                	li	a0,9
10000f06:	306d                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN18,HIGH);
10000f08:	4585                	li	a1,1
10000f0a:	4549                	li	a0,18
10000f0c:	3055                	jal	100007b0 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN19,LOW);
10000f0e:	4581                	li	a1,0
10000f10:	454d                	li	a0,19
10000f12:	3879                	jal	100007b0 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN4) == LOW)
10000f14:	4511                	li	a0,4
10000f16:	38b1                	jal	10000772 <omw_gpio_read_input_data>
10000f18:	e119                	bnez	a0,10000f1e <key_scan+0x166>
            key_value |= KEY_S4;
10000f1a:	00846413          	ori	s0,s0,8
        if (omw_gpio_read_input_data(OMW_GPIO_PIN5) == LOW)
10000f1e:	4515                	li	a0,5
10000f20:	3889                	jal	10000772 <omw_gpio_read_input_data>
10000f22:	e119                	bnez	a0,10000f28 <key_scan+0x170>
            key_value |= KEY_S8;
10000f24:	08046413          	ori	s0,s0,128
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
10000f28:	4509                	li	a0,2
10000f2a:	30a1                	jal	10000772 <omw_gpio_read_input_data>
10000f2c:	e511                	bnez	a0,10000f38 <key_scan+0x180>
            key_value |= KEY_S12;
10000f2e:	6785                	lui	a5,0x1
10000f30:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
10000f34:	8c5d                	or	s0,s0,a5
10000f36:	b5fd                	j	10000e24 <key_scan+0x6c>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000f38:	200016b7          	lui	a3,0x20001
10000f3c:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
10000f40:	20001737          	lui	a4,0x20001
10000f44:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
10000f48:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
10000f4a:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
10000f4e:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
10000f50:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
10000f54:	ee8798e3          	bne	a5,s0,10000e44 <key_scan+0x8c>
10000f58:	bdc5                	j	10000e48 <key_scan+0x90>

10000f5a <key_is_pressed>:



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
10000f5a:	200017b7          	lui	a5,0x20001
10000f5e:	ec478793          	addi	a5,a5,-316 # 20000ec4 <g_key_scan_value>
10000f62:	4388                	lw	a0,0(a5)
10000f64:	43dc                	lw	a5,4(a5)
10000f66:	8d5d                	or	a0,a0,a5
    {
        return 1;
    }
    return 0;
}
10000f68:	00a03533          	snez	a0,a0
10000f6c:	8082                	ret

10000f6e <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
10000f6e:	10002737          	lui	a4,0x10002
10000f72:	5e070713          	addi	a4,a4,1504 # 100025e0 <__copy_table_start__>
10000f76:	100027b7          	lui	a5,0x10002
10000f7a:	5ec78793          	addi	a5,a5,1516 # 100025ec <__copy_table_end__>
10000f7e:	86ba                	mv	a3,a4
10000f80:	853e                	mv	a0,a5
10000f82:	04f76563          	bltu	a4,a5,10000fcc <ram_init+0x5e>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
10000f86:	10002737          	lui	a4,0x10002
10000f8a:	5ec70713          	addi	a4,a4,1516 # 100025ec <__copy_table_end__>
10000f8e:	100027b7          	lui	a5,0x10002
10000f92:	5f478793          	addi	a5,a5,1524 # 100025f4 <__etext>
10000f96:	06f77063          	bgeu	a4,a5,10000ff6 <ram_init+0x88>
10000f9a:	86ba                	mv	a3,a4
10000f9c:	100025b7          	lui	a1,0x10002
10000fa0:	5f358593          	addi	a1,a1,1523 # 100025f3 <__copy_table_end__+0x7>
10000fa4:	8d99                	sub	a1,a1,a4
10000fa6:	99e1                	andi	a1,a1,-8
10000fa8:	05a1                	addi	a1,a1,8
10000faa:	95ba                	add	a1,a1,a4
10000fac:	a089                	j	10000fee <ram_init+0x80>
            pTable->dest[i] = pTable->src[i];
10000fae:	00279613          	slli	a2,a5,0x2
10000fb2:	4298                	lw	a4,0(a3)
10000fb4:	9732                	add	a4,a4,a2
10000fb6:	430c                	lw	a1,0(a4)
10000fb8:	42d8                	lw	a4,4(a3)
10000fba:	9732                	add	a4,a4,a2
10000fbc:	c30c                	sw	a1,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
10000fbe:	0785                	addi	a5,a5,1
10000fc0:	4698                	lw	a4,8(a3)
10000fc2:	fee7e6e3          	bltu	a5,a4,10000fae <ram_init+0x40>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
10000fc6:	06b1                	addi	a3,a3,12
10000fc8:	faa6ffe3          	bgeu	a3,a0,10000f86 <ram_init+0x18>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
10000fcc:	4698                	lw	a4,8(a3)
10000fce:	4781                	li	a5,0
10000fd0:	ff79                	bnez	a4,10000fae <ram_init+0x40>
10000fd2:	bfd5                	j	10000fc6 <ram_init+0x58>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
10000fd4:	4298                	lw	a4,0(a3)
10000fd6:	00279613          	slli	a2,a5,0x2
10000fda:	9732                	add	a4,a4,a2
10000fdc:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
10000fe0:	0785                	addi	a5,a5,1
10000fe2:	42d8                	lw	a4,4(a3)
10000fe4:	fee7e8e3          	bltu	a5,a4,10000fd4 <ram_init+0x66>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
10000fe8:	06a1                	addi	a3,a3,8
10000fea:	00b68663          	beq	a3,a1,10000ff6 <ram_init+0x88>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
10000fee:	42d8                	lw	a4,4(a3)
10000ff0:	4781                	li	a5,0
10000ff2:	f36d                	bnez	a4,10000fd4 <ram_init+0x66>
10000ff4:	bfd5                	j	10000fe8 <ram_init+0x7a>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
10000ff6:	8082                	ret

10000ff8 <SystemInit>:

void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
10000ff8:	1161                	addi	sp,sp,-8
10000ffa:	c206                	sw	ra,4(sp)
10000ffc:	c022                	sw	s0,0(sp)
    EN_RTC();
10000ffe:	40080437          	lui	s0,0x40080
10001002:	4785                	li	a5,1
10001004:	c83c                	sw	a5,80(s0)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
10001006:	42000737          	lui	a4,0x42000
1000100a:	6785                	lui	a5,0x1
1000100c:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
10001010:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>

    #ifndef OMW_ON_FPGA
    #ifndef OMW_MCU_ONLY
    PMU_OnChip_Init();
10001014:	7fc000ef          	jal	10001810 <PMU_OnChip_Init>
    #endif
    #endif

	#ifdef OMW_EN_DEEP_SLEEP
    #ifndef OMW_OTP_ROM_TEST
    AON_CTRL->AON_CTRL0 = 0x7A;
10001018:	07a00793          	li	a5,122
1000101c:	00f40023          	sb	a5,0(s0) # 40080000 <__StackTop+0x2007c000>
    #else
    AON_CTRL->AON_CTRL0 = 0xFA;
    #endif
    AON_CTRL->GOSLEEP   = 0;
10001020:	04040423          	sb	zero,72(s0)

    #ifdef OMW_EN_FORCE_SLEEP
    force_sleep_wakeup_check();
    #endif

    (void)omw_sleep_clr_wkup_rec();
10001024:	20d1                	jal	100010e8 <omw_sleep_clr_wkup_rec>
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
10001026:	400007b7          	lui	a5,0x40000
1000102a:	53d8                	lw	a4,36(a5)
1000102c:	22076713          	ori	a4,a4,544
10001030:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
10001032:	53d8                	lw	a4,36(a5)
10001034:	fffd06b7          	lui	a3,0xfffd0
10001038:	16fd                	addi	a3,a3,-1 # fffcffff <__StackTop+0xdffcbfff>
1000103a:	8f75                	and	a4,a4,a3
1000103c:	66c1                	lui	a3,0x10
1000103e:	8f55                	or	a4,a4,a3
10001040:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
10001042:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // int t = *(volatile int *)(0x40000024);
    // t = t + (0x02<<18);
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
10001046:	00c73537          	lui	a0,0xc73
1000104a:	bf850513          	addi	a0,a0,-1032 # c72bf8 <__ROM_SIZE+0xc32bf8>
1000104e:	0ffff097          	auipc	ra,0xffff
10001052:	49e080e7          	jalr	1182(ra) # 200004ec <unused_gpio_mask_parse_and_set>
    #endif
}
10001056:	4092                	lw	ra,4(sp)
10001058:	4402                	lw	s0,0(sp)
1000105a:	0121                	addi	sp,sp,8
1000105c:	8082                	ret

1000105e <TIMER0_Handler>:
    RF_2G4_RADIO_Handler();
}
#endif

ATTRIBUTE_ISR void  TIMER0_Handler(void)
{
1000105e:	fd810113          	addi	sp,sp,-40
10001062:	d206                	sw	ra,36(sp)
10001064:	d016                	sw	t0,32(sp)
10001066:	ce1a                	sw	t1,28(sp)
10001068:	cc1e                	sw	t2,24(sp)
1000106a:	ca2a                	sw	a0,20(sp)
1000106c:	c82e                	sw	a1,16(sp)
1000106e:	c632                	sw	a2,12(sp)
10001070:	c436                	sw	a3,8(sp)
10001072:	c23a                	sw	a4,4(sp)
10001074:	c03e                	sw	a5,0(sp)
    omw_timer_it_clr();
10001076:	30d5                	jal	1000095a <omw_timer_it_clr>
	num_timer1++;
10001078:	200017b7          	lui	a5,0x20001
1000107c:	ebd7c703          	lbu	a4,-323(a5) # 20000ebd <num_timer1>
10001080:	0705                	addi	a4,a4,1
10001082:	0ff77713          	zext.b	a4,a4
10001086:	eae78ea3          	sb	a4,-323(a5)
	num_timer2++;
1000108a:	200016b7          	lui	a3,0x20001
1000108e:	ebc6c783          	lbu	a5,-324(a3) # 20000ebc <num_timer2>
10001092:	0785                	addi	a5,a5,1
10001094:	0ff7f793          	zext.b	a5,a5
10001098:	eaf68e23          	sb	a5,-324(a3)
	if (num_timer1>=20) {
1000109c:	46cd                	li	a3,19
1000109e:	00e6fb63          	bgeu	a3,a4,100010b4 <TIMER0_Handler+0x56>
		num_timer1 = 0;
100010a2:	20001737          	lui	a4,0x20001
100010a6:	ea070ea3          	sb	zero,-323(a4) # 20000ebd <num_timer1>
		Key_status = 1;
100010aa:	20001737          	lui	a4,0x20001
100010ae:	4685                	li	a3,1
100010b0:	ead70da3          	sb	a3,-325(a4) # 20000ebb <Key_status>
	}
	
	if (num_timer2>=20) {
100010b4:	474d                	li	a4,19
100010b6:	00f77b63          	bgeu	a4,a5,100010cc <TIMER0_Handler+0x6e>
		num_timer2 = 0;
100010ba:	200017b7          	lui	a5,0x20001
100010be:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
		Sleep_flg = 1;
100010c2:	200017b7          	lui	a5,0x20001
100010c6:	4705                	li	a4,1
100010c8:	eae78d23          	sb	a4,-326(a5) # 20000eba <Sleep_flg>
	}
}
100010cc:	5092                	lw	ra,36(sp)
100010ce:	5282                	lw	t0,32(sp)
100010d0:	4372                	lw	t1,28(sp)
100010d2:	43e2                	lw	t2,24(sp)
100010d4:	4552                	lw	a0,20(sp)
100010d6:	45c2                	lw	a1,16(sp)
100010d8:	4632                	lw	a2,12(sp)
100010da:	46a2                	lw	a3,8(sp)
100010dc:	4712                	lw	a4,4(sp)
100010de:	4782                	lw	a5,0(sp)
100010e0:	02810113          	addi	sp,sp,40
100010e4:	30200073          	mret

100010e8 <omw_sleep_clr_wkup_rec>:

}

uint32_t omw_sleep_clr_wkup_rec()
{
    uint32_t  w_rec = AON_CTRL->WAKEUP_RECORD;
100010e8:	400807b7          	lui	a5,0x40080
100010ec:	4fc8                	lw	a0,28(a5)

    if (w_rec)
100010ee:	c515                	beqz	a0,1000111a <omw_sleep_clr_wkup_rec+0x32>
{
100010f0:	1171                	addi	sp,sp,-4
    {
        AON_CTRL->WAKEUP_CLEAR = w_rec;
100010f2:	cf88                	sw	a0,24(a5)
        for (volatile int i = 0; i < 500; i++);
100010f4:	c002                	sw	zero,0(sp)
100010f6:	4702                	lw	a4,0(sp)
100010f8:	1f300793          	li	a5,499
100010fc:	00e7c963          	blt	a5,a4,1000110e <omw_sleep_clr_wkup_rec+0x26>
10001100:	873e                	mv	a4,a5
10001102:	4782                	lw	a5,0(sp)
10001104:	0785                	addi	a5,a5,1 # 40080001 <__StackTop+0x2007c001>
10001106:	c03e                	sw	a5,0(sp)
10001108:	4782                	lw	a5,0(sp)
1000110a:	fef75ce3          	bge	a4,a5,10001102 <omw_sleep_clr_wkup_rec+0x1a>
        AON_CTRL->WAKEUP_CLEAR = 0;
1000110e:	400807b7          	lui	a5,0x40080
10001112:	0007ac23          	sw	zero,24(a5) # 40080018 <__StackTop+0x2007c018>
    }

    return w_rec;
}
10001116:	0111                	addi	sp,sp,4
10001118:	8082                	ret
1000111a:	8082                	ret

1000111c <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
1000111c:	300477f3          	csrrci	a5,mstatus,8

    while(1);
10001120:	a001                	j	10001120 <Default_Handler+0x4>

10001122 <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
10001122:	e0800737          	lui	a4,0xe0800
10001126:	435c                	lw	a5,4(a4)
10001128:	83d1                	srli	a5,a5,0x14
1000112a:	8bf9                	andi	a5,a5,30
1000112c:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
10001130:	4701                	li	a4,0
10001132:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
10001136:	6585                	lui	a1,0x1
10001138:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
1000113a:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
1000113e:	00271793          	slli	a5,a4,0x2
10001142:	97aa                	add	a5,a5,a0
10001144:	97ae                	add	a5,a5,a1
10001146:	00d78023          	sb	a3,0(a5)
        CLIC->CLICINT[i].IE = 0;
1000114a:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
1000114e:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
10001152:	0705                	addi	a4,a4,1
10001154:	fec715e3          	bne	a4,a2,1000113e <clic_init+0x1c>
}
10001158:	8082                	ret

1000115a <sys_entry>:
{
1000115a:	1171                	addi	sp,sp,-4
1000115c:	c006                	sw	ra,0(sp)
    ram_init();
1000115e:	3d01                	jal	10000f6e <ram_init>
    clic_init();
10001160:	37c9                	jal	10001122 <clic_init>
    SystemInit();
10001162:	3d59                	jal	10000ff8 <SystemInit>
    GLOBAL_INT_START();
10001164:	300467f3          	csrrsi	a5,mstatus,8
    main();
10001168:	c6aff0ef          	jal	100005d2 <main>
}
1000116c:	4082                	lw	ra,0(sp)
1000116e:	0111                	addi	sp,sp,4
10001170:	8082                	ret

10001172 <RF_2G4_DescInit_Mode>:
10001172:	200017b7          	lui	a5,0x20001
10001176:	f627c703          	lbu	a4,-158(a5) # 20000f62 <rf_2g4_thld+0x2>
1000117a:	420027b7          	lui	a5,0x42002
1000117e:	0c07a683          	lw	a3,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
10001182:	07f6f693          	andi	a3,a3,127
10001186:	0cd7a023          	sw	a3,192(a5)
1000118a:	0cc7a683          	lw	a3,204(a5)
1000118e:	ffd00637          	lui	a2,0xffd00
10001192:	167d                	addi	a2,a2,-1 # ffcfffff <__StackTop+0xdfcfbfff>
10001194:	8ef1                	and	a3,a3,a2
10001196:	0cd7a623          	sw	a3,204(a5)
1000119a:	0cc7a683          	lw	a3,204(a5)
1000119e:	00100637          	lui	a2,0x100
100011a2:	8ed1                	or	a3,a3,a2
100011a4:	0cd7a623          	sw	a3,204(a5)
100011a8:	0cc7a683          	lw	a3,204(a5)
100011ac:	cff6f693          	andi	a3,a3,-769
100011b0:	0cd7a623          	sw	a3,204(a5)
100011b4:	0cc7a683          	lw	a3,204(a5)
100011b8:	1006e693          	ori	a3,a3,256
100011bc:	0cd7a623          	sw	a3,204(a5)
100011c0:	420017b7          	lui	a5,0x42001
100011c4:	53f4                	lw	a3,100(a5)
100011c6:	0607a223          	sw	zero,100(a5) # 42001064 <__StackTop+0x21ffd064>
100011ca:	200017b7          	lui	a5,0x20001
100011ce:	ede7c783          	lbu	a5,-290(a5) # 20000ede <rf_2g4_mgr+0x2>
100011d2:	cf9d                	beqz	a5,10001210 <RF_2G4_DescInit_Mode+0x9e>
100011d4:	4685                	li	a3,1
100011d6:	04d78563          	beq	a5,a3,10001220 <RF_2G4_DescInit_Mode+0xae>
100011da:	08000793          	li	a5,128
100011de:	46c5                	li	a3,17
100011e0:	42001637          	lui	a2,0x42001
100011e4:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
100011e8:	c10c                	sw	a1,0(a0)
100011ea:	06c2                	slli	a3,a3,0x10
100011ec:	6589                	lui	a1,0x2
100011ee:	8ecd                	or	a3,a3,a1
100011f0:	c154                	sw	a3,4(a0)
100011f2:	08c60693          	addi	a3,a2,140
100011f6:	c514                	sw	a3,8(a0)
100011f8:	0742                	slli	a4,a4,0x10
100011fa:	8f4d                	or	a4,a4,a1
100011fc:	c558                	sw	a4,12(a0)
100011fe:	05060613          	addi	a2,a2,80
10001202:	c910                	sw	a2,16(a0)
10001204:	07c2                	slli	a5,a5,0x10
10001206:	8fcd                	or	a5,a5,a1
10001208:	0087e793          	ori	a5,a5,8
1000120c:	c95c                	sw	a5,20(a0)
1000120e:	8082                	ret
10001210:	200017b7          	lui	a5,0x20001
10001214:	f607c703          	lbu	a4,-160(a5) # 20000f60 <rf_2g4_thld>
10001218:	08000793          	li	a5,128
1000121c:	4685                	li	a3,1
1000121e:	b7c9                	j	100011e0 <RF_2G4_DescInit_Mode+0x6e>
10001220:	420027b7          	lui	a5,0x42002
10001224:	0c07a703          	lw	a4,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
10001228:	08076713          	ori	a4,a4,128
1000122c:	0ce7a023          	sw	a4,192(a5)
10001230:	0cc7a703          	lw	a4,204(a5)
10001234:	ffd006b7          	lui	a3,0xffd00
10001238:	16fd                	addi	a3,a3,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1000123a:	8f75                	and	a4,a4,a3
1000123c:	0ce7a623          	sw	a4,204(a5)
10001240:	0cc7a703          	lw	a4,204(a5)
10001244:	002006b7          	lui	a3,0x200
10001248:	8f55                	or	a4,a4,a3
1000124a:	0ce7a623          	sw	a4,204(a5)
1000124e:	0cc7a703          	lw	a4,204(a5)
10001252:	cff77713          	andi	a4,a4,-769
10001256:	0ce7a623          	sw	a4,204(a5)
1000125a:	0cc7a703          	lw	a4,204(a5)
1000125e:	20076713          	ori	a4,a4,512
10001262:	0ce7a623          	sw	a4,204(a5)
10001266:	42001737          	lui	a4,0x42001
1000126a:	537c                	lw	a5,100(a4)
1000126c:	0017e793          	ori	a5,a5,1
10001270:	d37c                	sw	a5,100(a4)
10001272:	200017b7          	lui	a5,0x20001
10001276:	f617c703          	lbu	a4,-159(a5) # 20000f61 <rf_2g4_thld+0x1>
1000127a:	08400793          	li	a5,132
1000127e:	468d                	li	a3,3
10001280:	b785                	j	100011e0 <RF_2G4_DescInit_Mode+0x6e>

10001282 <RF_2G4_PrepareStart>:
10001282:	1151                	addi	sp,sp,-12
10001284:	c406                	sw	ra,8(sp)
10001286:	c222                	sw	s0,4(sp)
10001288:	c026                	sw	s1,0(sp)
1000128a:	20001437          	lui	s0,0x20001
1000128e:	edc40413          	addi	s0,s0,-292 # 20000edc <rf_2g4_mgr>
10001292:	00244703          	lbu	a4,2(s0)
10001296:	100027b7          	lui	a5,0x10002
1000129a:	57c78793          	addi	a5,a5,1404 # 1000257c <freq_ratios>
1000129e:	97ba                	add	a5,a5,a4
100012a0:	0007c483          	lbu	s1,0(a5)
100012a4:	00249793          	slli	a5,s1,0x2
100012a8:	97a6                	add	a5,a5,s1
100012aa:	07c2                	slli	a5,a5,0x10
100012ac:	6715                	lui	a4,0x5
100012ae:	8fd9                	or	a5,a5,a4
100012b0:	0087e793          	ori	a5,a5,8
100012b4:	20000737          	lui	a4,0x20000
100012b8:	24f72a23          	sw	a5,596(a4) # 20000254 <rf_common_desc_tx_end_delay+0x4>
100012bc:	4058                	lw	a4,4(s0)
100012be:	420007b7          	lui	a5,0x42000
100012c2:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
100012c6:	01344703          	lbu	a4,19(s0)
100012ca:	cfd8                	sw	a4,28(a5)
100012cc:	4858                	lw	a4,20(s0)
100012ce:	d398                	sw	a4,32(a5)
100012d0:	4c18                	lw	a4,24(s0)
100012d2:	d3d8                	sw	a4,36(a5)
100012d4:	01044703          	lbu	a4,16(s0)
100012d8:	00e79a23          	sh	a4,20(a5)
100012dc:	00045583          	lhu	a1,0(s0)
100012e0:	20000537          	lui	a0,0x20000
100012e4:	40c50513          	addi	a0,a0,1036 # 2000040c <rf_common_desc_tx_setfreq>
100012e8:	0ffff097          	auipc	ra,0xffff
100012ec:	7d0080e7          	jalr	2000(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
100012f0:	00045583          	lhu	a1,0(s0)
100012f4:	20000537          	lui	a0,0x20000
100012f8:	37c50513          	addi	a0,a0,892 # 2000037c <rf_common_desc_rx_setfreq>
100012fc:	0ffff097          	auipc	ra,0xffff
10001300:	7bc080e7          	jalr	1980(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
10001304:	20001537          	lui	a0,0x20001
10001308:	fdc50513          	addi	a0,a0,-36 # 20000fdc <rf_common_desc_modem_tx>
1000130c:	359d                	jal	10001172 <RF_2G4_DescInit_Mode>
1000130e:	20001537          	lui	a0,0x20001
10001312:	fc450513          	addi	a0,a0,-60 # 20000fc4 <rf_common_desc_modem_rx>
10001316:	3db1                	jal	10001172 <RF_2G4_DescInit_Mode>
10001318:	4785                	li	a5,1
1000131a:	0a97f563          	bgeu	a5,s1,100013c4 <RF_2G4_PrepareStart+0x142>
1000131e:	0ff48713          	addi	a4,s1,255
10001322:	420017b7          	lui	a5,0x42001
10001326:	06e79823          	sh	a4,112(a5) # 42001070 <__StackTop+0x21ffd070>
1000132a:	420007b7          	lui	a5,0x42000
1000132e:	4705                	li	a4,1
10001330:	0ce787a3          	sb	a4,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
10001334:	67c1                	lui	a5,0x10
10001336:	94be                	add	s1,s1,a5
10001338:	420006b7          	lui	a3,0x42000
1000133c:	cee4                	sw	s1,92(a3)
1000133e:	200007b7          	lui	a5,0x20000
10001342:	10878793          	addi	a5,a5,264 # 20000108 <rf_2g4_common_desc_pll_delay>
10001346:	0047d703          	lhu	a4,4(a5)
1000134a:	001e0637          	lui	a2,0x1e0
1000134e:	8f51                	or	a4,a4,a2
10001350:	c3d8                	sw	a4,4(a5)
10001352:	20000737          	lui	a4,0x20000
10001356:	200017b7          	lui	a5,0x20001
1000135a:	f6478793          	addi	a5,a5,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1000135e:	18f72c23          	sw	a5,408(a4) # 20000198 <rf_call_desc_list_tx_process+0x38>
10001362:	20000737          	lui	a4,0x20000
10001366:	200017b7          	lui	a5,0x20001
1000136a:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1000136e:	14f72023          	sw	a5,320(a4) # 20000140 <rf_call_desc_list_rx_process+0x30>
10001372:	4ebc                	lw	a5,88(a3)
10001374:	83a1                	srli	a5,a5,0x8
10001376:	8b85                	andi	a5,a5,1
10001378:	20001737          	lui	a4,0x20001
1000137c:	ee074703          	lbu	a4,-288(a4) # 20000ee0 <rf_2g4_mgr+0x4>
10001380:	8b05                	andi	a4,a4,1
10001382:	05500693          	li	a3,85
10001386:	04e78863          	beq	a5,a4,100013d6 <RF_2G4_PrepareStart+0x154>
1000138a:	200017b7          	lui	a5,0x20001
1000138e:	edf7c703          	lbu	a4,-289(a5) # 20000edf <rf_2g4_mgr+0x3>
10001392:	cb19                	beqz	a4,100013a8 <RF_2G4_PrepareStart+0x126>
10001394:	200017b7          	lui	a5,0x20001
10001398:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
1000139c:	973e                	add	a4,a4,a5
1000139e:	00d78023          	sb	a3,0(a5)
100013a2:	0785                	addi	a5,a5,1
100013a4:	fee79de3          	bne	a5,a4,1000139e <RF_2G4_PrepareStart+0x11c>
100013a8:	200017b7          	lui	a5,0x20001
100013ac:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
100013b0:	4705                	li	a4,1
100013b2:	02e78423          	sb	a4,40(a5)
100013b6:	020784a3          	sb	zero,41(a5)
100013ba:	40a2                	lw	ra,8(sp)
100013bc:	4412                	lw	s0,4(sp)
100013be:	4482                	lw	s1,0(sp)
100013c0:	0131                	addi	sp,sp,12
100013c2:	8082                	ret
100013c4:	420017b7          	lui	a5,0x42001
100013c8:	06079823          	sh	zero,112(a5) # 42001070 <__StackTop+0x21ffd070>
100013cc:	420007b7          	lui	a5,0x42000
100013d0:	0c0787a3          	sb	zero,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
100013d4:	b785                	j	10001334 <RF_2G4_PrepareStart+0xb2>
100013d6:	0aa00693          	li	a3,170
100013da:	bf45                	j	1000138a <RF_2G4_PrepareStart+0x108>

100013dc <RF_2G4_UpdateDesc_TxCommon>:
100013dc:	20001537          	lui	a0,0x20001
100013e0:	f6450513          	addi	a0,a0,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
100013e4:	200017b7          	lui	a5,0x20001
100013e8:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
100013ec:	c11c                	sw	a5,0(a0)
100013ee:	200016b7          	lui	a3,0x20001
100013f2:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
100013f6:	0036c703          	lbu	a4,3(a3)
100013fa:	070e                	slli	a4,a4,0x3
100013fc:	177d                	addi	a4,a4,-1
100013fe:	0742                	slli	a4,a4,0x10
10001400:	6605                	lui	a2,0x1
10001402:	8f51                	or	a4,a4,a2
10001404:	c158                	sw	a4,4(a0)
10001406:	00468793          	addi	a5,a3,4
1000140a:	c51c                	sw	a5,8(a0)
1000140c:	00c6c783          	lbu	a5,12(a3)
10001410:	078e                	slli	a5,a5,0x3
10001412:	17fd                	addi	a5,a5,-1
10001414:	07c2                	slli	a5,a5,0x10
10001416:	8fd1                	or	a5,a5,a2
10001418:	c55c                	sw	a5,12(a0)
1000141a:	0521                	addi	a0,a0,8
1000141c:	8082                	ret

1000141e <RF_2G4_UpdateDesc_TxPkt>:
1000141e:	1141                	addi	sp,sp,-16
10001420:	c606                	sw	ra,12(sp)
10001422:	c422                	sw	s0,8(sp)
10001424:	c226                	sw	s1,4(sp)
10001426:	200017b7          	lui	a5,0x20001
1000142a:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
1000142e:	00803433          	snez	s0,s0
10001432:	041a                	slli	s0,s0,0x6
10001434:	200017b7          	lui	a5,0x20001
10001438:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
1000143c:	ebbd                	bnez	a5,100014b2 <RF_2G4_UpdateDesc_TxPkt+0x94>
1000143e:	c002                	sw	zero,0(sp)
10001440:	4481                	li	s1,0
10001442:	3f69                	jal	100013dc <RF_2G4_UpdateDesc_TxCommon>
10001444:	200016b7          	lui	a3,0x20001
10001448:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
1000144c:	01c6d583          	lhu	a1,28(a3)
10001450:	01e6d783          	lhu	a5,30(a3)
10001454:	8f8d                	sub	a5,a5,a1
10001456:	07c2                	slli	a5,a5,0x10
10001458:	83c1                	srli	a5,a5,0x10
1000145a:	00850713          	addi	a4,a0,8
1000145e:	20001637          	lui	a2,0x20001
10001462:	f6460613          	addi	a2,a2,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
10001466:	8f11                	sub	a4,a4,a2
10001468:	870d                	srai	a4,a4,0x3
1000146a:	0ff77713          	zext.b	a4,a4
1000146e:	20001637          	lui	a2,0x20001
10001472:	ece609a3          	sb	a4,-301(a2) # 20000ed3 <cur_whiten_desc_tx_st>
10001476:	20001637          	lui	a2,0x20001
1000147a:	ed862603          	lw	a2,-296(a2) # 20000ed8 <rf_2g4_fifo>
1000147e:	962e                	add	a2,a2,a1
10001480:	c510                	sw	a2,8(a0)
10001482:	078e                	slli	a5,a5,0x3
10001484:	17fd                	addi	a5,a5,-1
10001486:	07c2                	slli	a5,a5,0x10
10001488:	0116c683          	lbu	a3,17(a3)
1000148c:	8cd5                	or	s1,s1,a3
1000148e:	8cdd                	or	s1,s1,a5
10001490:	8c45                	or	s0,s0,s1
10001492:	4782                	lw	a5,0(sp)
10001494:	8c5d                	or	s0,s0,a5
10001496:	6785                	lui	a5,0x1
10001498:	8c5d                	or	s0,s0,a5
1000149a:	200017b7          	lui	a5,0x20001
1000149e:	ece78923          	sb	a4,-302(a5) # 20000ed2 <cur_whiten_desc_tx_ed>
100014a2:	00846413          	ori	s0,s0,8
100014a6:	c540                	sw	s0,12(a0)
100014a8:	40b2                	lw	ra,12(sp)
100014aa:	4422                	lw	s0,8(sp)
100014ac:	4492                	lw	s1,4(sp)
100014ae:	0141                	addi	sp,sp,16
100014b0:	8082                	ret
100014b2:	47c1                	li	a5,16
100014b4:	c03e                	sw	a5,0(sp)
100014b6:	02000493          	li	s1,32
100014ba:	b761                	j	10001442 <RF_2G4_UpdateDesc_TxPkt+0x24>

100014bc <RF_2G4_UpdateDesc_RxCommon>:
100014bc:	200017b7          	lui	a5,0x20001
100014c0:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
100014c4:	0007a023          	sw	zero,0(a5)
100014c8:	0542                	slli	a0,a0,0x10
100014ca:	09056513          	ori	a0,a0,144
100014ce:	c3c8                	sw	a0,4(a5)
100014d0:	6711                	lui	a4,0x4
100014d2:	c7d8                	sw	a4,12(a5)
100014d4:	01078513          	addi	a0,a5,16
100014d8:	8082                	ret

100014da <RF_2G4_UpdateDesc_RxPkt>:
100014da:	1131                	addi	sp,sp,-20
100014dc:	c806                	sw	ra,16(sp)
100014de:	c622                	sw	s0,12(sp)
100014e0:	c426                	sw	s1,8(sp)
100014e2:	200017b7          	lui	a5,0x20001
100014e6:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
100014ea:	00803433          	snez	s0,s0
100014ee:	041a                	slli	s0,s0,0x6
100014f0:	200017b7          	lui	a5,0x20001
100014f4:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
100014f8:	e7bd                	bnez	a5,10001566 <RF_2G4_UpdateDesc_RxPkt+0x8c>
100014fa:	c202                	sw	zero,4(sp)
100014fc:	c002                	sw	zero,0(sp)
100014fe:	200014b7          	lui	s1,0x20001
10001502:	edc48493          	addi	s1,s1,-292 # 20000edc <rf_2g4_mgr>
10001506:	44c8                	lw	a0,12(s1)
10001508:	8121                	srli	a0,a0,0x8
1000150a:	0542                	slli	a0,a0,0x10
1000150c:	8141                	srli	a0,a0,0x10
1000150e:	377d                	jal	100014bc <RF_2G4_UpdateDesc_RxCommon>
10001510:	20001737          	lui	a4,0x20001
10001514:	f2070713          	addi	a4,a4,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
10001518:	40e50733          	sub	a4,a0,a4
1000151c:	870d                	srai	a4,a4,0x3
1000151e:	0ff77713          	zext.b	a4,a4
10001522:	200017b7          	lui	a5,0x20001
10001526:	ece788a3          	sb	a4,-303(a5) # 20000ed1 <cur_whiten_desc_rx_st>
1000152a:	200017b7          	lui	a5,0x20001
1000152e:	ed87a783          	lw	a5,-296(a5) # 20000ed8 <rf_2g4_fifo>
10001532:	c11c                	sw	a5,0(a0)
10001534:	01e4d783          	lhu	a5,30(s1)
10001538:	078e                	slli	a5,a5,0x3
1000153a:	17fd                	addi	a5,a5,-1
1000153c:	07c2                	slli	a5,a5,0x10
1000153e:	0114c683          	lbu	a3,17(s1)
10001542:	8fd5                	or	a5,a5,a3
10001544:	8c5d                	or	s0,s0,a5
10001546:	4792                	lw	a5,4(sp)
10001548:	8c5d                	or	s0,s0,a5
1000154a:	4782                	lw	a5,0(sp)
1000154c:	8c5d                	or	s0,s0,a5
1000154e:	200017b7          	lui	a5,0x20001
10001552:	ece78823          	sb	a4,-304(a5) # 20000ed0 <cur_whiten_desc_rx_ed>
10001556:	00846413          	ori	s0,s0,8
1000155a:	c140                	sw	s0,4(a0)
1000155c:	40c2                	lw	ra,16(sp)
1000155e:	4432                	lw	s0,12(sp)
10001560:	44a2                	lw	s1,8(sp)
10001562:	0151                	addi	sp,sp,20
10001564:	8082                	ret
10001566:	47c1                	li	a5,16
10001568:	c23e                	sw	a5,4(sp)
1000156a:	02000793          	li	a5,32
1000156e:	c03e                	sw	a5,0(sp)
10001570:	b779                	j	100014fe <RF_2G4_UpdateDesc_RxPkt+0x24>

10001572 <omw_svc_24g_rx_end>:
10001572:	8082                	ret

10001574 <omw_svc_24g_tx_end>:
10001574:	8082                	ret

10001576 <omw_svc_24g_sync_end>:
10001576:	8082                	ret

10001578 <omw_svc_2g4_init>:
10001578:	1151                	addi	sp,sp,-12
1000157a:	c406                	sw	ra,8(sp)
1000157c:	85aa                	mv	a1,a0
1000157e:	200017b7          	lui	a5,0x20001
10001582:	f6078793          	addi	a5,a5,-160 # 20000f60 <rf_2g4_thld>
10001586:	4709                	li	a4,2
10001588:	00e78023          	sb	a4,0(a5)
1000158c:	00e780a3          	sb	a4,1(a5)
10001590:	00e78123          	sb	a4,2(a5)
10001594:	00e781a3          	sb	a4,3(a5)
10001598:	200017b7          	lui	a5,0x20001
1000159c:	fb478793          	addi	a5,a5,-76 # 20000fb4 <rf_common_desc_coded_recal>
100015a0:	6755                	lui	a4,0x15
100015a2:	c3d8                	sw	a4,4(a5)
100015a4:	0721                	addi	a4,a4,8 # 15008 <__RAM_SIZE+0x11008>
100015a6:	c7d8                	sw	a4,12(a5)
100015a8:	03400613          	li	a2,52
100015ac:	20001537          	lui	a0,0x20001
100015b0:	edc50513          	addi	a0,a0,-292 # 20000edc <rf_2g4_mgr>
100015b4:	54d000ef          	jal	10002300 <memcpy>
100015b8:	20000737          	lui	a4,0x20000
100015bc:	200007b7          	lui	a5,0x20000
100015c0:	40c78793          	addi	a5,a5,1036 # 2000040c <rf_common_desc_tx_setfreq>
100015c4:	0ef72823          	sw	a5,240(a4) # 200000f0 <rf_2g4_call_desc_list_tx>
100015c8:	20000737          	lui	a4,0x20000
100015cc:	200007b7          	lui	a5,0x20000
100015d0:	37c78793          	addi	a5,a5,892 # 2000037c <rf_common_desc_rx_setfreq>
100015d4:	0cf72c23          	sw	a5,216(a4) # 200000d8 <rf_2g4_call_desc_list_rx>
100015d8:	40a2                	lw	ra,8(sp)
100015da:	0131                	addi	sp,sp,12
100015dc:	8082                	ret

100015de <omw_rf_set_tx_power>:
100015de:	1151                	addi	sp,sp,-12
100015e0:	c406                	sw	ra,8(sp)
100015e2:	2225                	jal	1000170a <omw_rf_set_tx_pwr_lvl>
100015e4:	40a2                	lw	ra,8(sp)
100015e6:	0131                	addi	sp,sp,12
100015e8:	8082                	ret

100015ea <omw_rf_init>:
100015ea:	1151                	addi	sp,sp,-12
100015ec:	c406                	sw	ra,8(sp)
100015ee:	420006b7          	lui	a3,0x42000
100015f2:	6605                	lui	a2,0x1
100015f4:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
100015f8:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
100015fc:	478d                	li	a5,3
100015fe:	06f68023          	sb	a5,96(a3)
10001602:	e08007b7          	lui	a5,0xe0800
10001606:	43d8                	lw	a4,4(a5)
10001608:	8355                	srli	a4,a4,0x15
1000160a:	00f77793          	andi	a5,a4,15
1000160e:	4721                	li	a4,8
10001610:	8f1d                	sub	a4,a4,a5
10001612:	e08015b7          	lui	a1,0xe0801
10001616:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
1000161a:	0ff7f513          	zext.b	a0,a5
1000161e:	0ff00793          	li	a5,255
10001622:	00e797b3          	sll	a5,a5,a4
10001626:	fff7c793          	not	a5,a5
1000162a:	8fe9                	and	a5,a5,a0
1000162c:	4511                	li	a0,4
1000162e:	00e51733          	sll	a4,a0,a4
10001632:	8fd9                	or	a5,a5,a4
10001634:	0ff7f793          	zext.b	a5,a5
10001638:	04f585a3          	sb	a5,75(a1)
1000163c:	0495c783          	lbu	a5,73(a1)
10001640:	0ff7f793          	zext.b	a5,a5
10001644:	0017e793          	ori	a5,a5,1
10001648:	04f584a3          	sb	a5,73(a1)
1000164c:	02f00713          	li	a4,47
10001650:	0ce6a623          	sw	a4,204(a3)
10001654:	77fd                	lui	a5,0xfffff
10001656:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
1000165a:	00f69423          	sh	a5,8(a3)
1000165e:	420017b7          	lui	a5,0x42001
10001662:	30160613          	addi	a2,a2,769
10001666:	db90                	sw	a2,48(a5)
10001668:	0ca68723          	sb	a0,206(a3)
1000166c:	02c00713          	li	a4,44
10001670:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
10001674:	2421                	jal	1000187c <RF_OnChip_Init>
10001676:	200007b7          	lui	a5,0x20000
1000167a:	16078793          	addi	a5,a5,352 # 20000160 <rf_call_desc_list_tx_process>
1000167e:	20000737          	lui	a4,0x20000
10001682:	25c70713          	addi	a4,a4,604 # 2000025c <rf_common_desc_mdm_txon_ext>
10001686:	db98                	sw	a4,48(a5)
10001688:	20000737          	lui	a4,0x20000
1000168c:	36470713          	addi	a4,a4,868 # 20000364 <rf_common_desc_rftx_on>
10001690:	c798                	sw	a4,8(a5)
10001692:	20000737          	lui	a4,0x20000
10001696:	34c70713          	addi	a4,a4,844 # 2000034c <rf_common_desc_rftx_off>
1000169a:	d7b8                	sw	a4,104(a5)
1000169c:	200007b7          	lui	a5,0x20000
100016a0:	11078793          	addi	a5,a5,272 # 20000110 <rf_call_desc_list_rx_process>
100016a4:	20000737          	lui	a4,0x20000
100016a8:	32470713          	addi	a4,a4,804 # 20000324 <rf_common_desc_rfrx_on>
100016ac:	c798                	sw	a4,8(a5)
100016ae:	20000737          	lui	a4,0x20000
100016b2:	2fc70713          	addi	a4,a4,764 # 200002fc <rf_common_desc_rfrx_off>
100016b6:	c7b8                	sw	a4,72(a5)
100016b8:	40a2                	lw	ra,8(sp)
100016ba:	0131                	addi	sp,sp,12
100016bc:	8082                	ret

100016be <RF_OnChip_KVCO_CAL_Trig>:
100016be:	420027b7          	lui	a5,0x42002
100016c2:	0cc7a703          	lw	a4,204(a5) # 420020cc <__StackTop+0x21ffe0cc>
100016c6:	100006b7          	lui	a3,0x10000
100016ca:	8f55                	or	a4,a4,a3
100016cc:	0ce7a623          	sw	a4,204(a5)
100016d0:	0cc7a703          	lw	a4,204(a5)
100016d4:	f00006b7          	lui	a3,0xf0000
100016d8:	16fd                	addi	a3,a3,-1 # efffffff <__StackTop+0xcfffbfff>
100016da:	8f75                	and	a4,a4,a3
100016dc:	0ce7a623          	sw	a4,204(a5)
100016e0:	4705                	li	a4,1
100016e2:	cf98                	sw	a4,24(a5)
100016e4:	4715                	li	a4,5
100016e6:	cf98                	sw	a4,24(a5)
100016e8:	8082                	ret

100016ea <RF_BT_update_rfpll_off_bit1_val>:
100016ea:	20000737          	lui	a4,0x20000
100016ee:	2c470713          	addi	a4,a4,708 # 200002c4 <rf_common_desc_rfpll_off>
100016f2:	535c                	lw	a5,36(a4)
100016f4:	ff0106b7          	lui	a3,0xff010
100016f8:	16fd                	addi	a3,a3,-1 # ff00ffff <__StackTop+0xdf00bfff>
100016fa:	8ff5                	and	a5,a5,a3
100016fc:	0506                	slli	a0,a0,0x1
100016fe:	0ff57513          	zext.b	a0,a0
10001702:	0542                	slli	a0,a0,0x10
10001704:	8d5d                	or	a0,a0,a5
10001706:	d348                	sw	a0,36(a4)
10001708:	8082                	ret

1000170a <omw_rf_set_tx_pwr_lvl>:
1000170a:	01950713          	addi	a4,a0,25
1000170e:	02500793          	li	a5,37
10001712:	0ee7ed63          	bltu	a5,a4,1000180c <omw_rf_set_tx_pwr_lvl+0x102>
10001716:	200017b7          	lui	a5,0x20001
1000171a:	03278783          	lb	a5,50(a5) # 20001032 <rf_tx_power_offset>
1000171e:	953e                	add	a0,a0,a5
10001720:	579d                	li	a5,-25
10001722:	00f55363          	bge	a0,a5,10001728 <omw_rf_set_tx_pwr_lvl+0x1e>
10001726:	551d                	li	a0,-25
10001728:	200017b7          	lui	a5,0x20001
1000172c:	02f7c683          	lbu	a3,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
10001730:	01968593          	addi	a1,a3,25
10001734:	0ff5f593          	zext.b	a1,a1
10001738:	47b1                	li	a5,12
1000173a:	00a7d363          	bge	a5,a0,10001740 <omw_rf_set_tx_pwr_lvl+0x36>
1000173e:	4531                	li	a0,12
10001740:	01950793          	addi	a5,a0,25
10001744:	0ff7f793          	zext.b	a5,a5
10001748:	02000713          	li	a4,32
1000174c:	4601                	li	a2,0
1000174e:	00f77d63          	bgeu	a4,a5,10001768 <omw_rf_set_tx_pwr_lvl+0x5e>
10001752:	fdf78713          	addi	a4,a5,-33
10001756:	00171613          	slli	a2,a4,0x1
1000175a:	10002737          	lui	a4,0x10002
1000175e:	5d470713          	addi	a4,a4,1492 # 100025d4 <rf_pwr_lvl_map_1>
10001762:	9732                	add	a4,a4,a2
10001764:	00075603          	lhu	a2,0(a4)
10001768:	00561713          	slli	a4,a2,0x5
1000176c:	80077713          	andi	a4,a4,-2048
10001770:	03f67613          	andi	a2,a2,63
10001774:	8e59                	or	a2,a2,a4
10001776:	00168713          	addi	a4,a3,1
1000177a:	072e                	slli	a4,a4,0xb
1000177c:	06be                	slli	a3,a3,0xf
1000177e:	8ecd                	or	a3,a3,a1
10001780:	8ed9                	or	a3,a3,a4
10001782:	00c68733          	add	a4,a3,a2
10001786:	00179693          	slli	a3,a5,0x1
1000178a:	100027b7          	lui	a5,0x10002
1000178e:	58878793          	addi	a5,a5,1416 # 10002588 <rf_pwr_lvl_map_0>
10001792:	97b6                	add	a5,a5,a3
10001794:	0007d783          	lhu	a5,0(a5)
10001798:	420026b7          	lui	a3,0x42002
1000179c:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
100017a0:	03f7f613          	andi	a2,a5,63
100017a4:	fffc0537          	lui	a0,0xfffc0
100017a8:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
100017ac:	8de9                	and	a1,a1,a0
100017ae:	8e4d                	or	a2,a2,a1
100017b0:	0796                	slli	a5,a5,0x5
100017b2:	8007f793          	andi	a5,a5,-2048
100017b6:	8fd1                	or	a5,a5,a2
100017b8:	08f6a623          	sw	a5,140(a3)
100017bc:	469c                	lw	a5,8(a3)
100017be:	fff80637          	lui	a2,0xfff80
100017c2:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
100017c6:	8ff1                	and	a5,a5,a2
100017c8:	8fd9                	or	a5,a5,a4
100017ca:	c69c                	sw	a5,8(a3)
100017cc:	200007b7          	lui	a5,0x20000
100017d0:	40c78793          	addi	a5,a5,1036 # 2000040c <rf_common_desc_tx_setfreq>
100017d4:	00b75693          	srli	a3,a4,0xb
100017d8:	8abd                	andi	a3,a3,15
100017da:	06ce                	slli	a3,a3,0x13
100017dc:	5bcc                	lw	a1,52(a5)
100017de:	ff010637          	lui	a2,0xff010
100017e2:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
100017e4:	8df1                	and	a1,a1,a2
100017e6:	8ecd                	or	a3,a3,a1
100017e8:	dbd4                	sw	a3,52(a5)
100017ea:	00f75693          	srli	a3,a4,0xf
100017ee:	8a85                	andi	a3,a3,1
100017f0:	06de                	slli	a3,a3,0x17
100017f2:	5fcc                	lw	a1,60(a5)
100017f4:	8df1                	and	a1,a1,a2
100017f6:	8ecd                	or	a3,a3,a1
100017f8:	dfd4                	sw	a3,60(a5)
100017fa:	000706b7          	lui	a3,0x70
100017fe:	8f75                	and	a4,a4,a3
10001800:	43f4                	lw	a3,68(a5)
10001802:	8e75                	and	a2,a2,a3
10001804:	8f51                	or	a4,a4,a2
10001806:	c3f8                	sw	a4,68(a5)
10001808:	4501                	li	a0,0
1000180a:	8082                	ret
1000180c:	557d                	li	a0,-1
1000180e:	8082                	ret

10001810 <PMU_OnChip_Init>:
10001810:	1151                	addi	sp,sp,-12
10001812:	c406                	sw	ra,8(sp)
10001814:	2fc5                	jal	10002004 <otp_per_chip_calib>
10001816:	400807b7          	lui	a5,0x40080
1000181a:	6725                	lui	a4,0x9
1000181c:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
10001820:	d3b8                	sw	a4,96(a5)
10001822:	6719                	lui	a4,0x6
10001824:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
10001828:	10e7a623          	sw	a4,268(a5) # 4008010c <__StackTop+0x2007c10c>
1000182c:	670d                	lui	a4,0x3
1000182e:	08270713          	addi	a4,a4,130 # 3082 <__STACK_SIZE+0x2d82>
10001832:	10e7a223          	sw	a4,260(a5)
10001836:	1087a703          	lw	a4,264(a5)
1000183a:	f7f77713          	andi	a4,a4,-129
1000183e:	10e7a423          	sw	a4,264(a5)
10001842:	11020737          	lui	a4,0x11020
10001846:	177d                	addi	a4,a4,-1 # 1101ffff <__etext+0x101da0b>
10001848:	c798                	sw	a4,8(a5)
1000184a:	40a2                	lw	ra,8(sp)
1000184c:	0131                	addi	sp,sp,12
1000184e:	8082                	ret

10001850 <Radio_OnChip_Set_Freq_Sw>:
10001850:	4719                	li	a4,6
10001852:	02e547b3          	div	a5,a0,a4
10001856:	0c878793          	addi	a5,a5,200
1000185a:	07d2                	slli	a5,a5,0x14
1000185c:	02e57533          	remu	a0,a0,a4
10001860:	0002b737          	lui	a4,0x2b
10001864:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
10001868:	02e50533          	mul	a0,a0,a4
1000186c:	8fc9                	or	a5,a5,a0
1000186e:	80000737          	lui	a4,0x80000
10001872:	8fd9                	or	a5,a5,a4
10001874:	42001737          	lui	a4,0x42001
10001878:	d35c                	sw	a5,36(a4)
1000187a:	8082                	ret

1000187c <RF_OnChip_Init>:
1000187c:	fd810113          	addi	sp,sp,-40
10001880:	d206                	sw	ra,36(sp)
10001882:	d022                	sw	s0,32(sp)
10001884:	ce26                	sw	s1,28(sp)
10001886:	4505                	li	a0,1
10001888:	358d                	jal	100016ea <RF_BT_update_rfpll_off_bit1_val>
1000188a:	0ffff097          	auipc	ra,0xffff
1000188e:	49a080e7          	jalr	1178(ra) # 20000d24 <RF_OnChip_Base_Init>
10001892:	200017b7          	lui	a5,0x20001
10001896:	02f7c603          	lbu	a2,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
1000189a:	200004b7          	lui	s1,0x20000
1000189e:	36448593          	addi	a1,s1,868 # 20000364 <rf_common_desc_rftx_on>
100018a2:	41d8                	lw	a4,4(a1)
100018a4:	ff0107b7          	lui	a5,0xff010
100018a8:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
100018aa:	8f7d                	and	a4,a4,a5
100018ac:	01960693          	addi	a3,a2,25
100018b0:	0ff6f693          	zext.b	a3,a3
100018b4:	06c2                	slli	a3,a3,0x10
100018b6:	8f55                	or	a4,a4,a3
100018b8:	c1d8                	sw	a4,4(a1)
100018ba:	200006b7          	lui	a3,0x20000
100018be:	34c68693          	addi	a3,a3,844 # 2000034c <rf_common_desc_rftx_off>
100018c2:	42d8                	lw	a4,4(a3)
100018c4:	8f7d                	and	a4,a4,a5
100018c6:	200015b7          	lui	a1,0x20001
100018ca:	02b5c583          	lbu	a1,43(a1) # 2000102b <rf_aon_adda_vc>
100018ce:	05c2                	slli	a1,a1,0x10
100018d0:	8f4d                	or	a4,a4,a1
100018d2:	c2d8                	sw	a4,4(a3)
100018d4:	20000737          	lui	a4,0x20000
100018d8:	40c70413          	addi	s0,a4,1036 # 2000040c <rf_common_desc_tx_setfreq>
100018dc:	4478                	lw	a4,76(s0)
100018de:	8f7d                	and	a4,a4,a5
100018e0:	200016b7          	lui	a3,0x20001
100018e4:	02c6c683          	lbu	a3,44(a3) # 2000102c <rf_aon_adda_vc_tx>
100018e8:	06c2                	slli	a3,a3,0x10
100018ea:	8f55                	or	a4,a4,a3
100018ec:	c478                	sw	a4,76(s0)
100018ee:	5858                	lw	a4,52(s0)
100018f0:	8f7d                	and	a4,a4,a5
100018f2:	00160693          	addi	a3,a2,1
100018f6:	0ff6f693          	zext.b	a3,a3
100018fa:	06ce                	slli	a3,a3,0x13
100018fc:	8f55                	or	a4,a4,a3
100018fe:	d858                	sw	a4,52(s0)
10001900:	01761513          	slli	a0,a2,0x17
10001904:	00ff0337          	lui	t1,0xff0
10001908:	00657533          	and	a0,a0,t1
1000190c:	5c58                	lw	a4,60(s0)
1000190e:	8f7d                	and	a4,a4,a5
10001910:	8f49                	or	a4,a4,a0
10001912:	dc58                	sw	a4,60(s0)
10001914:	00165593          	srli	a1,a2,0x1
10001918:	05c2                	slli	a1,a1,0x10
1000191a:	4078                	lw	a4,68(s0)
1000191c:	8f7d                	and	a4,a4,a5
1000191e:	8f4d                	or	a4,a4,a1
10001920:	c078                	sw	a4,68(s0)
10001922:	fff60713          	addi	a4,a2,-1
10001926:	0ff77713          	zext.b	a4,a4
1000192a:	200002b7          	lui	t0,0x20000
1000192e:	37c28293          	addi	t0,t0,892 # 2000037c <rf_common_desc_rx_setfreq>
10001932:	0342a683          	lw	a3,52(t0)
10001936:	8efd                	and	a3,a3,a5
10001938:	01371393          	slli	t2,a4,0x13
1000193c:	0076e6b3          	or	a3,a3,t2
10001940:	02d2aa23          	sw	a3,52(t0)
10001944:	03c2a683          	lw	a3,60(t0)
10001948:	8efd                	and	a3,a3,a5
1000194a:	01771393          	slli	t2,a4,0x17
1000194e:	0063f3b3          	and	t2,t2,t1
10001952:	0076e6b3          	or	a3,a3,t2
10001956:	02d2ae23          	sw	a3,60(t0)
1000195a:	0442a683          	lw	a3,68(t0)
1000195e:	00f6f3b3          	and	t2,a3,a5
10001962:	00175693          	srli	a3,a4,0x1
10001966:	06c2                	slli	a3,a3,0x10
10001968:	00d3e6b3          	or	a3,t2,a3
1000196c:	04d2a223          	sw	a3,68(t0)
10001970:	ffe60713          	addi	a4,a2,-2
10001974:	0ff77713          	zext.b	a4,a4
10001978:	200006b7          	lui	a3,0x20000
1000197c:	32468693          	addi	a3,a3,804 # 20000324 <rf_common_desc_rfrx_on>
10001980:	46d0                	lw	a2,12(a3)
10001982:	8e7d                	and	a2,a2,a5
10001984:	01771293          	slli	t0,a4,0x17
10001988:	0062f333          	and	t1,t0,t1
1000198c:	00666333          	or	t1,a2,t1
10001990:	0066a623          	sw	t1,12(a3)
10001994:	4ad0                	lw	a2,20(a3)
10001996:	8e7d                	and	a2,a2,a5
10001998:	8305                	srli	a4,a4,0x1
1000199a:	0742                	slli	a4,a4,0x10
1000199c:	8f51                	or	a4,a4,a2
1000199e:	cad8                	sw	a4,20(a3)
100019a0:	20000737          	lui	a4,0x20000
100019a4:	2fc70713          	addi	a4,a4,764 # 200002fc <rf_common_desc_rfrx_off>
100019a8:	4354                	lw	a3,4(a4)
100019aa:	8efd                	and	a3,a3,a5
100019ac:	8d55                	or	a0,a0,a3
100019ae:	c348                	sw	a0,4(a4)
100019b0:	4754                	lw	a3,12(a4)
100019b2:	8ff5                	and	a5,a5,a3
100019b4:	8ddd                	or	a1,a1,a5
100019b6:	c74c                	sw	a1,12(a4)
100019b8:	21e1                	jal	10001e80 <rf_dcoc_calib>
100019ba:	6785                	lui	a5,0x1
100019bc:	50878793          	addi	a5,a5,1288 # 1508 <__STACK_SIZE+0x1208>
100019c0:	00f11c23          	sh	a5,24(sp)
100019c4:	02200793          	li	a5,34
100019c8:	00f10d23          	sb	a5,26(sp)
100019cc:	420027b7          	lui	a5,0x42002
100019d0:	20200713          	li	a4,514
100019d4:	cbd8                	sw	a4,20(a5)
100019d6:	400006b7          	lui	a3,0x40000
100019da:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
100019de:	7701                	lui	a4,0xfffe0
100019e0:	8ff9                	and	a5,a5,a4
100019e2:	6741                	lui	a4,0x10
100019e4:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
100019e8:	8fd9                	or	a5,a5,a4
100019ea:	18f6a223          	sw	a5,388(a3)
100019ee:	8660b7b7          	lui	a5,0x8660b
100019f2:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
100019f6:	c01c                	sw	a5,0(s0)
100019f8:	20000737          	lui	a4,0x20000
100019fc:	40c70513          	addi	a0,a4,1036 # 2000040c <rf_common_desc_tx_setfreq>
10001a00:	0ffff097          	auipc	ra,0xffff
10001a04:	112080e7          	jalr	274(ra) # 20000b12 <start_await_dma>
10001a08:	36448513          	addi	a0,s1,868
10001a0c:	0ffff097          	auipc	ra,0xffff
10001a10:	106080e7          	jalr	262(ra) # 20000b12 <start_await_dma>
10001a14:	083c                	addi	a5,sp,24
10001a16:	c03e                	sw	a5,0(sp)
10001a18:	200017b7          	lui	a5,0x20001
10001a1c:	00078793          	mv	a5,a5
10001a20:	c23e                	sw	a5,4(sp)
10001a22:	6785                	lui	a5,0x1
10001a24:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
10001a28:	ca3e                	sw	a5,20(sp)
10001a2a:	4782                	lw	a5,0(sp)
10001a2c:	0007c503          	lbu	a0,0(a5)
10001a30:	3505                	jal	10001850 <Radio_OnChip_Set_Freq_Sw>
10001a32:	42002437          	lui	s0,0x42002
10001a36:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
10001a3a:	4785                	li	a5,1
10001a3c:	cc1c                	sw	a5,24(s0)
10001a3e:	470d                	li	a4,3
10001a40:	cc18                	sw	a4,24(s0)
10001a42:	cc1c                	sw	a5,24(s0)
10001a44:	0c800513          	li	a0,200
10001a48:	0ffff097          	auipc	ra,0xffff
10001a4c:	b08080e7          	jalr	-1272(ra) # 20000550 <delay_us>
10001a50:	4c5c                	lw	a5,28(s0)
10001a52:	0002c737          	lui	a4,0x2c
10001a56:	8fd9                	or	a5,a5,a4
10001a58:	cc5c                	sw	a5,28(s0)
10001a5a:	6725                	lui	a4,0x9
10001a5c:	80270793          	addi	a5,a4,-2046 # 8802 <__RAM_SIZE+0x4802>
10001a60:	0cf42a23          	sw	a5,212(s0)
10001a64:	400004b7          	lui	s1,0x40000
10001a68:	1844a783          	lw	a5,388(s1) # 40000184 <__StackTop+0x1fffc184>
10001a6c:	7741                	lui	a4,0xffff0
10001a6e:	8ff9                	and	a5,a5,a4
10001a70:	19c7e793          	ori	a5,a5,412
10001a74:	18f4a223          	sw	a5,388(s1)
10001a78:	3199                	jal	100016be <RF_OnChip_KVCO_CAL_Trig>
10001a7a:	4c5c                	lw	a5,28(s0)
10001a7c:	83b9                	srli	a5,a5,0xe
10001a7e:	8b8d                	andi	a5,a5,3
10001a80:	46d2                	lw	a3,20(sp)
10001a82:	00f695b3          	sll	a1,a3,a5
10001a86:	47e1                	li	a5,24
10001a88:	c42e                	sw	a1,8(sp)
10001a8a:	02f5d7b3          	divu	a5,a1,a5
10001a8e:	03278693          	addi	a3,a5,50
10001a92:	c636                	sw	a3,12(sp)
10001a94:	8536                	mv	a0,a3
10001a96:	0ffff097          	auipc	ra,0xffff
10001a9a:	aba080e7          	jalr	-1350(ra) # 20000550 <delay_us>
10001a9e:	0f042603          	lw	a2,240(s0)
10001aa2:	c832                	sw	a2,16(sp)
10001aa4:	1844a783          	lw	a5,388(s1)
10001aa8:	7741                	lui	a4,0xffff0
10001aaa:	8ff9                	and	a5,a5,a4
10001aac:	2647e793          	ori	a5,a5,612
10001ab0:	18f4a223          	sw	a5,388(s1)
10001ab4:	3129                	jal	100016be <RF_OnChip_KVCO_CAL_Trig>
10001ab6:	4532                	lw	a0,12(sp)
10001ab8:	0ffff097          	auipc	ra,0xffff
10001abc:	a98080e7          	jalr	-1384(ra) # 20000550 <delay_us>
10001ac0:	0f042783          	lw	a5,240(s0)
10001ac4:	1844a703          	lw	a4,388(s1)
10001ac8:	76c1                	lui	a3,0xffff0
10001aca:	8f75                	and	a4,a4,a3
10001acc:	20076713          	ori	a4,a4,512
10001ad0:	18e4a223          	sw	a4,388(s1)
10001ad4:	4c58                	lw	a4,28(s0)
10001ad6:	7681                	lui	a3,0xfffe0
10001ad8:	16fd                	addi	a3,a3,-1 # fffdffff <__StackTop+0xdffdbfff>
10001ada:	8f75                	and	a4,a4,a3
10001adc:	cc58                	sw	a4,28(s0)
10001ade:	6725                	lui	a4,0x9
10001ae0:	81970713          	addi	a4,a4,-2023 # 8819 <__RAM_SIZE+0x4819>
10001ae4:	0ce42a23          	sw	a4,212(s0)
10001ae8:	00200737          	lui	a4,0x200
10001aec:	177d                	addi	a4,a4,-1 # 1fffff <__ROM_SIZE+0x1bffff>
10001aee:	8ff9                	and	a5,a5,a4
10001af0:	4642                	lw	a2,16(sp)
10001af2:	8f71                	and	a4,a4,a2
10001af4:	8f99                	sub	a5,a5,a4
10001af6:	00179713          	slli	a4,a5,0x1
10001afa:	97ba                	add	a5,a5,a4
10001afc:	0786                	slli	a5,a5,0x1
10001afe:	45a2                	lw	a1,8(sp)
10001b00:	00559713          	slli	a4,a1,0x5
10001b04:	8f0d                	sub	a4,a4,a1
10001b06:	070a                	slli	a4,a4,0x2
10001b08:	972e                	add	a4,a4,a1
10001b0a:	02f75733          	divu	a4,a4,a5
10001b0e:	46a9                	li	a3,10
10001b10:	02d77633          	remu	a2,a4,a3
10001b14:	00563613          	sltiu	a2,a2,5
10001b18:	00164613          	xori	a2,a2,1
10001b1c:	02d75733          	divu	a4,a4,a3
10001b20:	0705                	addi	a4,a4,1
10001b22:	9732                	add	a4,a4,a2
10001b24:	4512                	lw	a0,4(sp)
10001b26:	00e50123          	sb	a4,2(a0)
10001b2a:	0fa00713          	li	a4,250
10001b2e:	02e58733          	mul	a4,a1,a4
10001b32:	02f75733          	divu	a4,a4,a5
10001b36:	02d75633          	divu	a2,a4,a3
10001b3a:	060d                	addi	a2,a2,3
10001b3c:	02d77733          	remu	a4,a4,a3
10001b40:	00573713          	sltiu	a4,a4,5
10001b44:	00174713          	xori	a4,a4,1
10001b48:	9732                	add	a4,a4,a2
10001b4a:	00e50023          	sb	a4,0(a0)
10001b4e:	1f400713          	li	a4,500
10001b52:	02e58733          	mul	a4,a1,a4
10001b56:	02f757b3          	divu	a5,a4,a5
10001b5a:	02d7f733          	remu	a4,a5,a3
10001b5e:	00573713          	sltiu	a4,a4,5
10001b62:	00174713          	xori	a4,a4,1
10001b66:	02d7d7b3          	divu	a5,a5,a3
10001b6a:	0799                	addi	a5,a5,6
10001b6c:	97ba                	add	a5,a5,a4
10001b6e:	00f500a3          	sb	a5,1(a0)
10001b72:	4782                	lw	a5,0(sp)
10001b74:	0785                	addi	a5,a5,1
10001b76:	c03e                	sw	a5,0(sp)
10001b78:	00350793          	addi	a5,a0,3
10001b7c:	c23e                	sw	a5,4(sp)
10001b7e:	20001737          	lui	a4,0x20001
10001b82:	00970713          	addi	a4,a4,9 # 20001009 <g_hp+0x9>
10001b86:	eae792e3          	bne	a5,a4,10001a2a <RF_OnChip_Init+0x1ae>
10001b8a:	20000537          	lui	a0,0x20000
10001b8e:	34c50513          	addi	a0,a0,844 # 2000034c <rf_common_desc_rftx_off>
10001b92:	0ffff097          	auipc	ra,0xffff
10001b96:	f80080e7          	jalr	-128(ra) # 20000b12 <start_await_dma>
10001b9a:	40000737          	lui	a4,0x40000
10001b9e:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
10001ba2:	7681                	lui	a3,0xfffe0
10001ba4:	8ff5                	and	a5,a5,a3
10001ba6:	2007e793          	ori	a5,a5,512
10001baa:	18f72223          	sw	a5,388(a4)
10001bae:	00042a23          	sw	zero,20(s0)
10001bb2:	0ffff097          	auipc	ra,0xffff
10001bb6:	f14080e7          	jalr	-236(ra) # 20000ac6 <trigger_gpadc_temp_sampling>
10001bba:	4529                	li	a0,10
10001bbc:	0ffff097          	auipc	ra,0xffff
10001bc0:	994080e7          	jalr	-1644(ra) # 20000550 <delay_us>
10001bc4:	40040737          	lui	a4,0x40040
10001bc8:	5774                	lw	a3,108(a4)
10001bca:	200017b7          	lui	a5,0x20001
10001bce:	00d79823          	sh	a3,16(a5) # 20001010 <gpadc_temp_norm>
10001bd2:	0e842783          	lw	a5,232(s0)
10001bd6:	9bf9                	andi	a5,a5,-2
10001bd8:	0ef42423          	sw	a5,232(s0)
10001bdc:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
10001be0:	405c                	lw	a5,4(s0)
10001be2:	9bf9                	andi	a5,a5,-2
10001be4:	c05c                	sw	a5,4(s0)
10001be6:	0ffff097          	auipc	ra,0xffff
10001bea:	252080e7          	jalr	594(ra) # 20000e38 <RF_OnChip_Cali_Cfg>
10001bee:	4501                	li	a0,0
10001bf0:	3e29                	jal	1000170a <omw_rf_set_tx_pwr_lvl>
10001bf2:	5092                	lw	ra,36(sp)
10001bf4:	5402                	lw	s0,32(sp)
10001bf6:	44f2                	lw	s1,28(sp)
10001bf8:	02810113          	addi	sp,sp,40
10001bfc:	8082                	ret

10001bfe <start_adc_cap>:
10001bfe:	1161                	addi	sp,sp,-8
10001c00:	400007b7          	lui	a5,0x40000
10001c04:	4705                	li	a4,1
10001c06:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
10001c0a:	420007b7          	lui	a5,0x42000
10001c0e:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
10001c12:	c23e                	sw	a5,4(sp)
10001c14:	42000637          	lui	a2,0x42000
10001c18:	46cd                	li	a3,19
10001c1a:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
10001c1e:	4712                	lw	a4,4(sp)
10001c20:	8f99                	sub	a5,a5,a4
10001c22:	fef6fce3          	bgeu	a3,a5,10001c1a <start_adc_cap+0x1c>
10001c26:	400007b7          	lui	a5,0x40000
10001c2a:	470d                	li	a4,3
10001c2c:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
10001c30:	420007b7          	lui	a5,0x42000
10001c34:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
10001c38:	c03e                	sw	a5,0(sp)
10001c3a:	42000637          	lui	a2,0x42000
10001c3e:	46cd                	li	a3,19
10001c40:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
10001c44:	4702                	lw	a4,0(sp)
10001c46:	8f99                	sub	a5,a5,a4
10001c48:	fef6fce3          	bgeu	a3,a5,10001c40 <start_adc_cap+0x42>
10001c4c:	400007b7          	lui	a5,0x40000
10001c50:	4705                	li	a4,1
10001c52:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
10001c56:	40000737          	lui	a4,0x40000
10001c5a:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
10001c5e:	8b9d                	andi	a5,a5,7
10001c60:	ffed                	bnez	a5,10001c5a <start_adc_cap+0x5c>
10001c62:	40000737          	lui	a4,0x40000
10001c66:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
10001c6a:	000907b7          	lui	a5,0x90
10001c6e:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
10001c70:	16f72823          	sw	a5,368(a4)
10001c74:	0121                	addi	sp,sp,8
10001c76:	8082                	ret

10001c78 <get_dc_info_iq>:
10001c78:	fcc10113          	addi	sp,sp,-52
10001c7c:	d806                	sw	ra,48(sp)
10001c7e:	d622                	sw	s0,44(sp)
10001c80:	d426                	sw	s1,40(sp)
10001c82:	200007b7          	lui	a5,0x20000
10001c86:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
10001c8a:	0047a303          	lw	t1,4(a5)
10001c8e:	4788                	lw	a0,8(a5)
10001c90:	47cc                	lw	a1,12(a5)
10001c92:	4b90                	lw	a2,16(a5)
10001c94:	4bd4                	lw	a3,20(a5)
10001c96:	4f98                	lw	a4,24(a5)
10001c98:	4fdc                	lw	a5,28(a5)
10001c9a:	c416                	sw	t0,8(sp)
10001c9c:	c61a                	sw	t1,12(sp)
10001c9e:	c82a                	sw	a0,16(sp)
10001ca0:	ca2e                	sw	a1,20(sp)
10001ca2:	cc32                	sw	a2,24(sp)
10001ca4:	ce36                	sw	a3,28(sp)
10001ca6:	d03a                	sw	a4,32(sp)
10001ca8:	d23e                	sw	a5,36(sp)
10001caa:	400007b7          	lui	a5,0x40000
10001cae:	00110737          	lui	a4,0x110
10001cb2:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
10001cb6:	01090737          	lui	a4,0x1090
10001cba:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
10001cbc:	16e7a823          	sw	a4,368(a5)
10001cc0:	53d8                	lw	a4,36(a5)
10001cc2:	6689                	lui	a3,0x2
10001cc4:	8f55                	or	a4,a4,a3
10001cc6:	d3d8                	sw	a4,36(a5)
10001cc8:	47a1                	li	a5,8
10001cca:	c23e                	sw	a5,4(sp)
10001ccc:	4401                	li	s0,0
10001cce:	4481                	li	s1,0
10001cd0:	200007b7          	lui	a5,0x20000
10001cd4:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
10001cd8:	c03e                	sw	a5,0(sp)
10001cda:	a82d                	j	10001d14 <get_dc_info_iq+0x9c>
10001cdc:	943a                	add	s0,s0,a4
10001cde:	0691                	addi	a3,a3,4 # 2004 <__STACK_SIZE+0x1d04>
10001ce0:	4782                	lw	a5,0(sp)
10001ce2:	02f68563          	beq	a3,a5,10001d0c <get_dc_info_iq+0x94>
10001ce6:	429c                	lw	a5,0(a3)
10001ce8:	00a7d713          	srli	a4,a5,0xa
10001cec:	3ff77613          	andi	a2,a4,1023
10001cf0:	20077713          	andi	a4,a4,512
10001cf4:	c319                	beqz	a4,10001cfa <get_dc_info_iq+0x82>
10001cf6:	c0060613          	addi	a2,a2,-1024
10001cfa:	94b2                	add	s1,s1,a2
10001cfc:	3ff7f713          	andi	a4,a5,1023
10001d00:	2007f793          	andi	a5,a5,512
10001d04:	dfe1                	beqz	a5,10001cdc <get_dc_info_iq+0x64>
10001d06:	c0070713          	addi	a4,a4,-1024
10001d0a:	bfc9                	j	10001cdc <get_dc_info_iq+0x64>
10001d0c:	4792                	lw	a5,4(sp)
10001d0e:	17fd                	addi	a5,a5,-1
10001d10:	c23e                	sw	a5,4(sp)
10001d12:	c789                	beqz	a5,10001d1c <get_dc_info_iq+0xa4>
10001d14:	35ed                	jal	10001bfe <start_adc_cap>
10001d16:	200006b7          	lui	a3,0x20000
10001d1a:	b7f1                	j	10001ce6 <get_dc_info_iq+0x6e>
10001d1c:	200007b7          	lui	a5,0x20000
10001d20:	42b2                	lw	t0,12(sp)
10001d22:	4342                	lw	t1,16(sp)
10001d24:	4552                	lw	a0,20(sp)
10001d26:	45e2                	lw	a1,24(sp)
10001d28:	4672                	lw	a2,28(sp)
10001d2a:	5682                	lw	a3,32(sp)
10001d2c:	5712                	lw	a4,36(sp)
10001d2e:	43a2                	lw	t2,8(sp)
10001d30:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
10001d34:	0057a223          	sw	t0,4(a5)
10001d38:	0067a423          	sw	t1,8(a5)
10001d3c:	c7c8                	sw	a0,12(a5)
10001d3e:	cb8c                	sw	a1,16(a5)
10001d40:	cbd0                	sw	a2,20(a5)
10001d42:	cf94                	sw	a3,24(a5)
10001d44:	cfd8                	sw	a4,28(a5)
10001d46:	41f4d513          	srai	a0,s1,0x1f
10001d4a:	0ff57513          	zext.b	a0,a0
10001d4e:	9526                	add	a0,a0,s1
10001d50:	8521                	srai	a0,a0,0x8
10001d52:	0542                	slli	a0,a0,0x10
10001d54:	41f45793          	srai	a5,s0,0x1f
10001d58:	0ff7f793          	zext.b	a5,a5
10001d5c:	97a2                	add	a5,a5,s0
10001d5e:	87a1                	srai	a5,a5,0x8
10001d60:	07c2                	slli	a5,a5,0x10
10001d62:	83c1                	srli	a5,a5,0x10
10001d64:	8d5d                	or	a0,a0,a5
10001d66:	50c2                	lw	ra,48(sp)
10001d68:	5432                	lw	s0,44(sp)
10001d6a:	54a2                	lw	s1,40(sp)
10001d6c:	03410113          	addi	sp,sp,52
10001d70:	8082                	ret

10001d72 <rf_dcoc_calib_iq_bq>:
10001d72:	1101                	addi	sp,sp,-32
10001d74:	ce06                	sw	ra,28(sp)
10001d76:	cc22                	sw	s0,24(sp)
10001d78:	ca26                	sw	s1,20(sp)
10001d7a:	108017b7          	lui	a5,0x10801
10001d7e:	81078793          	addi	a5,a5,-2032 # 10800810 <__etext+0x7fe21c>
10001d82:	8f89                	sub	a5,a5,a0
10001d84:	078a                	slli	a5,a5,0x2
10001d86:	c83e                	sw	a5,16(sp)
10001d88:	0512                	slli	a0,a0,0x4
10001d8a:	08800793          	li	a5,136
10001d8e:	40a78533          	sub	a0,a5,a0
10001d92:	420017b7          	lui	a5,0x42001
10001d96:	10a7a223          	sw	a0,260(a5) # 42001104 <__StackTop+0x21ffd104>
10001d9a:	3df9                	jal	10001c78 <get_dc_info_iq>
10001d9c:	41055493          	srai	s1,a0,0x10
10001da0:	01051413          	slli	s0,a0,0x10
10001da4:	8441                	srai	s0,s0,0x10
10001da6:	0c000793          	li	a5,192
10001daa:	c23e                	sw	a5,4(sp)
10001dac:	fc000793          	li	a5,-64
10001db0:	c03e                	sw	a5,0(sp)
10001db2:	02905163          	blez	s1,10001dd4 <rf_dcoc_calib_iq_bq+0x62>
10001db6:	0c000793          	li	a5,192
10001dba:	c63e                	sw	a5,12(sp)
10001dbc:	fc000793          	li	a5,-64
10001dc0:	c43e                	sw	a5,8(sp)
10001dc2:	00805e63          	blez	s0,10001dde <rf_dcoc_calib_iq_bq+0x6c>
10001dc6:	04d1                	addi	s1,s1,20
10001dc8:	0294b493          	sltiu	s1,s1,41
10001dcc:	0451                	addi	s0,s0,20
10001dce:	02943413          	sltiu	s0,s0,41
10001dd2:	a0b1                	j	10001e1e <rf_dcoc_calib_iq_bq+0xac>
10001dd4:	04000793          	li	a5,64
10001dd8:	c23e                	sw	a5,4(sp)
10001dda:	c03e                	sw	a5,0(sp)
10001ddc:	bfe9                	j	10001db6 <rf_dcoc_calib_iq_bq+0x44>
10001dde:	04000793          	li	a5,64
10001de2:	c63e                	sw	a5,12(sp)
10001de4:	c43e                	sw	a5,8(sp)
10001de6:	b7c5                	j	10001dc6 <rf_dcoc_calib_iq_bq+0x54>
10001de8:	46c2                	lw	a3,16(sp)
10001dea:	429c                	lw	a5,0(a3)
10001dec:	fff01737          	lui	a4,0xfff01
10001df0:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
10001df2:	8f7d                	and	a4,a4,a5
10001df4:	4792                	lw	a5,4(sp)
10001df6:	07b2                	slli	a5,a5,0xc
10001df8:	8fd9                	or	a5,a5,a4
10001dfa:	c29c                	sw	a5,0(a3)
10001dfc:	ec0d                	bnez	s0,10001e36 <rf_dcoc_calib_iq_bq+0xc4>
10001dfe:	a01d                	j	10001e24 <rf_dcoc_calib_iq_bq+0xb2>
10001e00:	4592                	lw	a1,4(sp)
10001e02:	95b6                	add	a1,a1,a3
10001e04:	c22e                	sw	a1,4(sp)
10001e06:	c036                	sw	a3,0(sp)
10001e08:	a8b9                	j	10001e66 <rf_dcoc_calib_iq_bq+0xf4>
10001e0a:	46b2                	lw	a3,12(sp)
10001e0c:	96b2                	add	a3,a3,a2
10001e0e:	c636                	sw	a3,12(sp)
10001e10:	c432                	sw	a2,8(sp)
10001e12:	0751                	addi	a4,a4,20
10001e14:	02973493          	sltiu	s1,a4,41
10001e18:	07d1                	addi	a5,a5,20
10001e1a:	0297b413          	sltiu	s0,a5,41
10001e1e:	d4e9                	beqz	s1,10001de8 <rf_dcoc_calib_iq_bq+0x76>
10001e20:	04041b63          	bnez	s0,10001e76 <rf_dcoc_calib_iq_bq+0x104>
10001e24:	46c2                	lw	a3,16(sp)
10001e26:	429c                	lw	a5,0(a3)
10001e28:	777d                	lui	a4,0xfffff
10001e2a:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
10001e2c:	8f7d                	and	a4,a4,a5
10001e2e:	47b2                	lw	a5,12(sp)
10001e30:	0792                	slli	a5,a5,0x4
10001e32:	8fd9                	or	a5,a5,a4
10001e34:	c29c                	sw	a5,0(a3)
10001e36:	3589                	jal	10001c78 <get_dc_info_iq>
10001e38:	41055713          	srai	a4,a0,0x10
10001e3c:	01051793          	slli	a5,a0,0x10
10001e40:	87c1                	srai	a5,a5,0x10
10001e42:	4602                	lw	a2,0(sp)
10001e44:	40165693          	srai	a3,a2,0x1
10001e48:	02c68763          	beq	a3,a2,10001e76 <rf_dcoc_calib_iq_bq+0x104>
10001e4c:	45a2                	lw	a1,8(sp)
10001e4e:	4015d613          	srai	a2,a1,0x1
10001e52:	02b60263          	beq	a2,a1,10001e76 <rf_dcoc_calib_iq_bq+0x104>
10001e56:	00049863          	bnez	s1,10001e66 <rf_dcoc_calib_iq_bq+0xf4>
10001e5a:	fa0743e3          	bltz	a4,10001e00 <rf_dcoc_calib_iq_bq+0x8e>
10001e5e:	4592                	lw	a1,4(sp)
10001e60:	8d95                	sub	a1,a1,a3
10001e62:	c22e                	sw	a1,4(sp)
10001e64:	c036                	sw	a3,0(sp)
10001e66:	f455                	bnez	s0,10001e12 <rf_dcoc_calib_iq_bq+0xa0>
10001e68:	fa07c1e3          	bltz	a5,10001e0a <rf_dcoc_calib_iq_bq+0x98>
10001e6c:	46b2                	lw	a3,12(sp)
10001e6e:	8e91                	sub	a3,a3,a2
10001e70:	c636                	sw	a3,12(sp)
10001e72:	c432                	sw	a2,8(sp)
10001e74:	bf79                	j	10001e12 <rf_dcoc_calib_iq_bq+0xa0>
10001e76:	40f2                	lw	ra,28(sp)
10001e78:	4462                	lw	s0,24(sp)
10001e7a:	44d2                	lw	s1,20(sp)
10001e7c:	6105                	addi	sp,sp,32
10001e7e:	8082                	ret

10001e80 <rf_dcoc_calib>:
10001e80:	1151                	addi	sp,sp,-12
10001e82:	c406                	sw	ra,8(sp)
10001e84:	c222                	sw	s0,4(sp)
10001e86:	c026                	sw	s1,0(sp)
10001e88:	20000737          	lui	a4,0x20000
10001e8c:	8660b7b7          	lui	a5,0x8660b
10001e90:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
10001e94:	36f72e23          	sw	a5,892(a4) # 2000037c <rf_common_desc_rx_setfreq>
10001e98:	20000537          	lui	a0,0x20000
10001e9c:	4b450513          	addi	a0,a0,1204 # 200004b4 <rf_desc_dcoc_calib_rx_on>
10001ea0:	0ffff097          	auipc	ra,0xffff
10001ea4:	c72080e7          	jalr	-910(ra) # 20000b12 <start_await_dma>
10001ea8:	42002737          	lui	a4,0x42002
10001eac:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
10001eb0:	f40006b7          	lui	a3,0xf4000
10001eb4:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
10001eb6:	8ff5                	and	a5,a5,a3
10001eb8:	080006b7          	lui	a3,0x8000
10001ebc:	8fd5                	or	a5,a5,a3
10001ebe:	0cf72223          	sw	a5,196(a4)
10001ec2:	420016b7          	lui	a3,0x42001
10001ec6:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
10001eca:	0017e793          	ori	a5,a5,1
10001ece:	10f6a023          	sw	a5,256(a3)
10001ed2:	0c072783          	lw	a5,192(a4)
10001ed6:	9bbd                	andi	a5,a5,-17
10001ed8:	0cf72023          	sw	a5,192(a4)
10001edc:	4401                	li	s0,0
10001ede:	44a5                	li	s1,9
10001ee0:	0ff47513          	zext.b	a0,s0
10001ee4:	3579                	jal	10001d72 <rf_dcoc_calib_iq_bq>
10001ee6:	0405                	addi	s0,s0,1
10001ee8:	fe941ce3          	bne	s0,s1,10001ee0 <rf_dcoc_calib+0x60>
10001eec:	200016b7          	lui	a3,0x20001
10001ef0:	01468693          	addi	a3,a3,20 # 20001014 <rf_rx_abb_bq_dcoc>
10001ef4:	420027b7          	lui	a5,0x42002
10001ef8:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
10001efc:	42002637          	lui	a2,0x42002
10001f00:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
10001f04:	4398                	lw	a4,0(a5)
10001f06:	8311                	srli	a4,a4,0x4
10001f08:	00e69023          	sh	a4,0(a3)
10001f0c:	0791                	addi	a5,a5,4
10001f0e:	0689                	addi	a3,a3,2
10001f10:	fec79ae3          	bne	a5,a2,10001f04 <rf_dcoc_calib+0x84>
10001f14:	42002737          	lui	a4,0x42002
10001f18:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
10001f1c:	0107e793          	ori	a5,a5,16
10001f20:	0cf72023          	sw	a5,192(a4)
10001f24:	42001737          	lui	a4,0x42001
10001f28:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
10001f2c:	9bf9                	andi	a5,a5,-2
10001f2e:	10f72023          	sw	a5,256(a4)
10001f32:	20000537          	lui	a0,0x20000
10001f36:	49c50513          	addi	a0,a0,1180 # 2000049c <rf_desc_dcoc_calib_rx_off>
10001f3a:	0ffff097          	auipc	ra,0xffff
10001f3e:	bd8080e7          	jalr	-1064(ra) # 20000b12 <start_await_dma>
10001f42:	40a2                	lw	ra,8(sp)
10001f44:	4412                	lw	s0,4(sp)
10001f46:	4482                	lw	s1,0(sp)
10001f48:	0131                	addi	sp,sp,12
10001f4a:	8082                	ret

10001f4c <omw_clkcal_poll_corner>:
10001f4c:	1151                	addi	sp,sp,-12
10001f4e:	c406                	sw	ra,8(sp)
10001f50:	c222                	sw	s0,4(sp)
10001f52:	c026                	sw	s1,0(sp)
10001f54:	40000437          	lui	s0,0x40000
10001f58:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
10001f5c:	0fe7f793          	andi	a5,a5,254
10001f60:	06f40823          	sb	a5,112(s0)
10001f64:	6785                	lui	a5,0x1
10001f66:	07a1                	addi	a5,a5,8 # 1008 <__STACK_SIZE+0xd08>
10001f68:	06f41a23          	sh	a5,116(s0)
10001f6c:	47a9                	li	a5,10
10001f6e:	dc3c                	sw	a5,120(s0)
10001f70:	07044783          	lbu	a5,112(s0)
10001f74:	0ff7f793          	zext.b	a5,a5
10001f78:	0027e793          	ori	a5,a5,2
10001f7c:	06f40823          	sb	a5,112(s0)
10001f80:	06400513          	li	a0,100
10001f84:	0fffe097          	auipc	ra,0xfffe
10001f88:	5cc080e7          	jalr	1484(ra) # 20000550 <delay_us>
10001f8c:	07044783          	lbu	a5,112(s0)
10001f90:	0fd7f793          	andi	a5,a5,253
10001f94:	06f40823          	sb	a5,112(s0)
10001f98:	06400513          	li	a0,100
10001f9c:	0fffe097          	auipc	ra,0xfffe
10001fa0:	5b4080e7          	jalr	1460(ra) # 20000550 <delay_us>
10001fa4:	583c                	lw	a5,112(s0)
10001fa6:	0017e793          	ori	a5,a5,1
10001faa:	d83c                	sw	a5,112(s0)
10001fac:	40000737          	lui	a4,0x40000
10001fb0:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
10001fb4:	8bc1                	andi	a5,a5,16
10001fb6:	dfed                	beqz	a5,10001fb0 <omw_clkcal_poll_corner+0x64>
10001fb8:	40000437          	lui	s0,0x40000
10001fbc:	5c64                	lw	s1,124(s0)
10001fbe:	583c                	lw	a5,112(s0)
10001fc0:	9bf9                	andi	a5,a5,-2
10001fc2:	d83c                	sw	a5,112(s0)
10001fc4:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
10001fc8:	0ff7f793          	zext.b	a5,a5
10001fcc:	0027e793          	ori	a5,a5,2
10001fd0:	06f40823          	sb	a5,112(s0)
10001fd4:	06400513          	li	a0,100
10001fd8:	0fffe097          	auipc	ra,0xfffe
10001fdc:	578080e7          	jalr	1400(ra) # 20000550 <delay_us>
10001fe0:	07044783          	lbu	a5,112(s0)
10001fe4:	0fd7f793          	andi	a5,a5,253
10001fe8:	06f40823          	sb	a5,112(s0)
10001fec:	06400513          	li	a0,100
10001ff0:	0fffe097          	auipc	ra,0xfffe
10001ff4:	560080e7          	jalr	1376(ra) # 20000550 <delay_us>
10001ff8:	8526                	mv	a0,s1
10001ffa:	40a2                	lw	ra,8(sp)
10001ffc:	4412                	lw	s0,4(sp)
10001ffe:	4482                	lw	s1,0(sp)
10002000:	0131                	addi	sp,sp,12
10002002:	8082                	ret

10002004 <otp_per_chip_calib>:
10002004:	1151                	addi	sp,sp,-12
10002006:	c406                	sw	ra,8(sp)
10002008:	c222                	sw	s0,4(sp)
1000200a:	c026                	sw	s1,0(sp)
1000200c:	1f804737          	lui	a4,0x1f804
10002010:	f3074783          	lbu	a5,-208(a4) # 1f803f30 <__etext+0xf80193c>
10002014:	0ff7f793          	zext.b	a5,a5
10002018:	200016b7          	lui	a3,0x20001
1000201c:	02f68723          	sb	a5,46(a3) # 2000102e <rf_bg_vtrim>
10002020:	f3274603          	lbu	a2,-206(a4)
10002024:	200016b7          	lui	a3,0x20001
10002028:	02c68523          	sb	a2,42(a3) # 2000102a <aon_rg_bg_vref_trim>
1000202c:	f3475603          	lhu	a2,-204(a4)
10002030:	200016b7          	lui	a3,0x20001
10002034:	02c69323          	sh	a2,38(a3) # 20001026 <aon_rco24m_cc>
10002038:	f3675603          	lhu	a2,-202(a4)
1000203c:	200016b7          	lui	a3,0x20001
10002040:	02c69423          	sh	a2,40(a3) # 20001028 <aon_rco32k_cc>
10002044:	f3875603          	lhu	a2,-200(a4)
10002048:	200016b7          	lui	a3,0x20001
1000204c:	02c69823          	sh	a2,48(a3) # 20001030 <rf_tgt_freq>
10002050:	f6475703          	lhu	a4,-156(a4)
10002054:	0742                	slli	a4,a4,0x10
10002056:	8341                	srli	a4,a4,0x10
10002058:	66c1                	lui	a3,0x10
1000205a:	16fd                	addi	a3,a3,-1 # ffff <__RAM_SIZE+0xbfff>
1000205c:	00d70d63          	beq	a4,a3,10002076 <otp_per_chip_calib+0x72>
10002060:	0752                	slli	a4,a4,0x14
10002062:	8351                	srli	a4,a4,0x14
10002064:	30800693          	li	a3,776
10002068:	1ae6e463          	bltu	a3,a4,10002210 <otp_per_chip_calib+0x20c>
1000206c:	20001737          	lui	a4,0x20001
10002070:	468d                	li	a3,3
10002072:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002076:	0ff00713          	li	a4,255
1000207a:	20e78c63          	beq	a5,a4,10002292 <otp_per_chip_calib+0x28e>
1000207e:	42002637          	lui	a2,0x42002
10002082:	4618                	lw	a4,8(a2)
10002084:	880006b7          	lui	a3,0x88000
10002088:	16fd                	addi	a3,a3,-1 # 87ffffff <__StackTop+0x67ffbfff>
1000208a:	8f75                	and	a4,a4,a3
1000208c:	07ee                	slli	a5,a5,0x1b
1000208e:	8fd9                	or	a5,a5,a4
10002090:	c61c                	sw	a5,8(a2)
10002092:	200017b7          	lui	a5,0x20001
10002096:	0307d703          	lhu	a4,48(a5) # 20001030 <rf_tgt_freq>
1000209a:	67c1                	lui	a5,0x10
1000209c:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1000209e:	20f70b63          	beq	a4,a5,100022b4 <otp_per_chip_calib+0x2b0>
100020a2:	42002437          	lui	s0,0x42002
100020a6:	4044                	lw	s1,4(s0)
100020a8:	445c                	lw	a5,12(s0)
100020aa:	1007e793          	ori	a5,a5,256
100020ae:	c45c                	sw	a5,12(s0)
100020b0:	405c                	lw	a5,4(s0)
100020b2:	01c7e793          	ori	a5,a5,28
100020b6:	c05c                	sw	a5,4(s0)
100020b8:	405c                	lw	a5,4(s0)
100020ba:	2007e793          	ori	a5,a5,512
100020be:	c05c                	sw	a5,4(s0)
100020c0:	441c                	lw	a5,8(s0)
100020c2:	87f7f793          	andi	a5,a5,-1921
100020c6:	2807e793          	ori	a5,a5,640
100020ca:	c41c                	sw	a5,8(s0)
100020cc:	3541                	jal	10001f4c <omw_clkcal_poll_corner>
100020ce:	445c                	lw	a5,12(s0)
100020d0:	eff7f793          	andi	a5,a5,-257
100020d4:	c45c                	sw	a5,12(s0)
100020d6:	c044                	sw	s1,4(s0)
100020d8:	200017b7          	lui	a5,0x20001
100020dc:	0307d783          	lhu	a5,48(a5) # 20001030 <rf_tgt_freq>
100020e0:	0003b6b7          	lui	a3,0x3b
100020e4:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
100020e8:	02a6e733          	rem	a4,a3,a0
100020ec:	01f55613          	srli	a2,a0,0x1f
100020f0:	962a                	add	a2,a2,a0
100020f2:	8605                	srai	a2,a2,0x1
100020f4:	00c72733          	slt	a4,a4,a2
100020f8:	00174713          	xori	a4,a4,1
100020fc:	02a6c6b3          	div	a3,a3,a0
10002100:	9736                	add	a4,a4,a3
10002102:	40e78533          	sub	a0,a5,a4
10002106:	46e1                	li	a3,24
10002108:	02d54633          	div	a2,a0,a3
1000210c:	41f55593          	srai	a1,a0,0x1f
10002110:	00a5c733          	xor	a4,a1,a0
10002114:	8f0d                	sub	a4,a4,a1
10002116:	02d76733          	rem	a4,a4,a3
1000211a:	46ad                	li	a3,11
1000211c:	4781                	li	a5,0
1000211e:	00e6d463          	bge	a3,a4,10002126 <otp_per_chip_calib+0x122>
10002122:	0015e793          	ori	a5,a1,1
10002126:	963e                	add	a2,a2,a5
10002128:	0ff67793          	zext.b	a5,a2
1000212c:	00578713          	addi	a4,a5,5
10002130:	0ff77713          	zext.b	a4,a4
10002134:	0f000593          	li	a1,240
10002138:	4681                	li	a3,0
1000213a:	00e5e963          	bltu	a1,a4,1000214c <otp_per_chip_calib+0x148>
1000213e:	86ba                	mv	a3,a4
10002140:	45bd                	li	a1,15
10002142:	00e5f363          	bgeu	a1,a4,10002148 <otp_per_chip_calib+0x144>
10002146:	46bd                	li	a3,15
10002148:	0ff6f693          	zext.b	a3,a3
1000214c:	20001737          	lui	a4,0x20001
10002150:	02d707a3          	sb	a3,47(a4) # 2000102f <rf_rg_ldo_sx_vc>
10002154:	00260713          	addi	a4,a2,2 # 42002002 <__StackTop+0x21ffe002>
10002158:	0706                	slli	a4,a4,0x1
1000215a:	0ff77713          	zext.b	a4,a4
1000215e:	0f000593          	li	a1,240
10002162:	4681                	li	a3,0
10002164:	00e5e963          	bltu	a1,a4,10002176 <otp_per_chip_calib+0x172>
10002168:	86ba                	mv	a3,a4
1000216a:	45fd                	li	a1,31
1000216c:	00e5f363          	bgeu	a1,a4,10002172 <otp_per_chip_calib+0x16e>
10002170:	46fd                	li	a3,31
10002172:	0ff6f693          	zext.b	a3,a3
10002176:	20001737          	lui	a4,0x20001
1000217a:	02d706a3          	sb	a3,45(a4) # 2000102d <rf_aon_dig_core_vc>
1000217e:	0786                	slli	a5,a5,0x1
10002180:	0795                	addi	a5,a5,5
10002182:	20001737          	lui	a4,0x20001
10002186:	02f705a3          	sb	a5,43(a4) # 2000102b <rf_aon_adda_vc>
1000218a:	00860793          	addi	a5,a2,8
1000218e:	0786                	slli	a5,a5,0x1
10002190:	20001737          	lui	a4,0x20001
10002194:	02f70623          	sb	a5,44(a4) # 2000102c <rf_aon_adda_vc_tx>
10002198:	200017b7          	lui	a5,0x20001
1000219c:	02e7c703          	lbu	a4,46(a5) # 2000102e <rf_bg_vtrim>
100021a0:	8b3d                	andi	a4,a4,15
100021a2:	00261793          	slli	a5,a2,0x2
100021a6:	40f607b3          	sub	a5,a2,a5
100021aa:	078e                	slli	a5,a5,0x3
100021ac:	97aa                	add	a5,a5,a0
100021ae:	4699                	li	a3,6
100021b0:	02d7c6b3          	div	a3,a5,a3
100021b4:	1007c763          	bltz	a5,100022c2 <otp_per_chip_calib+0x2be>
100021b8:	4619                	li	a2,6
100021ba:	02c7e7b3          	rem	a5,a5,a2
100021be:	0037a793          	slti	a5,a5,3
100021c2:	0017c793          	xori	a5,a5,1
100021c6:	97b6                	add	a5,a5,a3
100021c8:	973e                	add	a4,a4,a5
100021ca:	46bd                	li	a3,15
100021cc:	00e6d363          	bge	a3,a4,100021d2 <otp_per_chip_calib+0x1ce>
100021d0:	473d                	li	a4,15
100021d2:	fff74693          	not	a3,a4
100021d6:	86fd                	srai	a3,a3,0x1f
100021d8:	8f75                	and	a4,a4,a3
100021da:	200016b7          	lui	a3,0x20001
100021de:	02e68723          	sb	a4,46(a3) # 2000102e <rf_bg_vtrim>
100021e2:	20001737          	lui	a4,0x20001
100021e6:	02a74703          	lbu	a4,42(a4) # 2000102a <aon_rg_bg_vref_trim>
100021ea:	0ff00693          	li	a3,255
100021ee:	10d70363          	beq	a4,a3,100022f4 <otp_per_chip_calib+0x2f0>
100021f2:	8b3d                	andi	a4,a4,15
100021f4:	469d                	li	a3,7
100021f6:	00e6d363          	bge	a3,a4,100021fc <otp_per_chip_calib+0x1f8>
100021fa:	1741                	addi	a4,a4,-16
100021fc:	97ba                	add	a5,a5,a4
100021fe:	5761                	li	a4,-8
10002200:	0ce7cd63          	blt	a5,a4,100022da <otp_per_chip_calib+0x2d6>
10002204:	471d                	li	a4,7
10002206:	0ef74563          	blt	a4,a5,100022f0 <otp_per_chip_calib+0x2ec>
1000220a:	0c07da63          	bgez	a5,100022de <otp_per_chip_calib+0x2da>
1000220e:	a0f9                	j	100022dc <otp_per_chip_calib+0x2d8>
10002210:	36700693          	li	a3,871
10002214:	00e6e863          	bltu	a3,a4,10002224 <otp_per_chip_calib+0x220>
10002218:	20001737          	lui	a4,0x20001
1000221c:	4689                	li	a3,2
1000221e:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002222:	bd91                	j	10002076 <otp_per_chip_calib+0x72>
10002224:	3d100693          	li	a3,977
10002228:	00e6e863          	bltu	a3,a4,10002238 <otp_per_chip_calib+0x234>
1000222c:	20001737          	lui	a4,0x20001
10002230:	4685                	li	a3,1
10002232:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002236:	b581                	j	10002076 <otp_per_chip_calib+0x72>
10002238:	44800693          	li	a3,1096
1000223c:	00e6e763          	bltu	a3,a4,1000224a <otp_per_chip_calib+0x246>
10002240:	20001737          	lui	a4,0x20001
10002244:	02070923          	sb	zero,50(a4) # 20001032 <rf_tx_power_offset>
10002248:	b53d                	j	10002076 <otp_per_chip_calib+0x72>
1000224a:	4ce00693          	li	a3,1230
1000224e:	00e6e863          	bltu	a3,a4,1000225e <otp_per_chip_calib+0x25a>
10002252:	20001737          	lui	a4,0x20001
10002256:	56fd                	li	a3,-1
10002258:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1000225c:	bd29                	j	10002076 <otp_per_chip_calib+0x72>
1000225e:	56500693          	li	a3,1381
10002262:	00e6e863          	bltu	a3,a4,10002272 <otp_per_chip_calib+0x26e>
10002266:	20001737          	lui	a4,0x20001
1000226a:	56f9                	li	a3,-2
1000226c:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002270:	b519                	j	10002076 <otp_per_chip_calib+0x72>
10002272:	60d00693          	li	a3,1549
10002276:	00e6e863          	bltu	a3,a4,10002286 <otp_per_chip_calib+0x282>
1000227a:	20001737          	lui	a4,0x20001
1000227e:	56f5                	li	a3,-3
10002280:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002284:	bbcd                	j	10002076 <otp_per_chip_calib+0x72>
10002286:	20001737          	lui	a4,0x20001
1000228a:	56f5                	li	a3,-3
1000228c:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
10002290:	b3dd                	j	10002076 <otp_per_chip_calib+0x72>
10002292:	200017b7          	lui	a5,0x20001
10002296:	4731                	li	a4,12
10002298:	02e78723          	sb	a4,46(a5) # 2000102e <rf_bg_vtrim>
1000229c:	420026b7          	lui	a3,0x42002
100022a0:	469c                	lw	a5,8(a3)
100022a2:	88000737          	lui	a4,0x88000
100022a6:	177d                	addi	a4,a4,-1 # 87ffffff <__StackTop+0x67ffbfff>
100022a8:	8ff9                	and	a5,a5,a4
100022aa:	60000737          	lui	a4,0x60000
100022ae:	8fd9                	or	a5,a5,a4
100022b0:	c69c                	sw	a5,8(a3)
100022b2:	b3c5                	j	10002092 <otp_per_chip_calib+0x8e>
100022b4:	200017b7          	lui	a5,0x20001
100022b8:	12c00713          	li	a4,300
100022bc:	02e79823          	sh	a4,48(a5) # 20001030 <rf_tgt_freq>
100022c0:	b3cd                	j	100020a2 <otp_per_chip_calib+0x9e>
100022c2:	00161793          	slli	a5,a2,0x1
100022c6:	97b2                	add	a5,a5,a2
100022c8:	078e                	slli	a5,a5,0x3
100022ca:	8f89                	sub	a5,a5,a0
100022cc:	4619                	li	a2,6
100022ce:	02c7e7b3          	rem	a5,a5,a2
100022d2:	0037a793          	slti	a5,a5,3
100022d6:	17fd                	addi	a5,a5,-1
100022d8:	b5fd                	j	100021c6 <otp_per_chip_calib+0x1c2>
100022da:	57e1                	li	a5,-8
100022dc:	07c1                	addi	a5,a5,16
100022de:	20001737          	lui	a4,0x20001
100022e2:	02f70523          	sb	a5,42(a4) # 2000102a <aon_rg_bg_vref_trim>
100022e6:	40a2                	lw	ra,8(sp)
100022e8:	4412                	lw	s0,4(sp)
100022ea:	4482                	lw	s1,0(sp)
100022ec:	0131                	addi	sp,sp,12
100022ee:	8082                	ret
100022f0:	479d                	li	a5,7
100022f2:	b7f5                	j	100022de <otp_per_chip_calib+0x2da>
100022f4:	200017b7          	lui	a5,0x20001
100022f8:	02078523          	sb	zero,42(a5) # 2000102a <aon_rg_bg_vref_trim>
100022fc:	b7ed                	j	100022e6 <otp_per_chip_calib+0x2e2>
	...

10002300 <memcpy>:
10002300:	832a                	mv	t1,a0
10002302:	ca09                	beqz	a2,10002314 <memcpy+0x14>
10002304:	00058383          	lb	t2,0(a1)
10002308:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
1000230c:	167d                	addi	a2,a2,-1
1000230e:	0305                	addi	t1,t1,1
10002310:	0585                	addi	a1,a1,1
10002312:	fa6d                	bnez	a2,10002304 <memcpy+0x4>
10002314:	8082                	ret
	...

10002318 <memset>:
10002318:	832a                	mv	t1,a0
1000231a:	c611                	beqz	a2,10002326 <memset+0xe>
1000231c:	00b30023          	sb	a1,0(t1)
10002320:	167d                	addi	a2,a2,-1
10002322:	0305                	addi	t1,t1,1
10002324:	fe65                	bnez	a2,1000231c <memset+0x4>
10002326:	8082                	ret
10002328:	0000                	unimp
1000232a:	0000                	unimp
1000232c:	0524                	addi	s1,sp,648
1000232e:	1000                	addi	s0,sp,32
10002330:	01dc                	addi	a5,sp,196
10002332:	1000                	addi	s0,sp,32
10002334:	022a                	slli	tp,tp,0xa
10002336:	1000                	addi	s0,sp,32
10002338:	0524                	addi	s1,sp,648
1000233a:	1000                	addi	s0,sp,32
1000233c:	0268                	addi	a0,sp,268
1000233e:	1000                	addi	s0,sp,32
10002340:	0524                	addi	s1,sp,648
10002342:	1000                	addi	s0,sp,32
10002344:	0524                	addi	s1,sp,648
10002346:	1000                	addi	s0,sp,32
10002348:	0524                	addi	s1,sp,648
1000234a:	1000                	addi	s0,sp,32
1000234c:	02e2                	slli	t0,t0,0x18
1000234e:	1000                	addi	s0,sp,32
10002350:	0524                	addi	s1,sp,648
10002352:	1000                	addi	s0,sp,32
10002354:	0524                	addi	s1,sp,648
10002356:	1000                	addi	s0,sp,32
10002358:	0524                	addi	s1,sp,648
1000235a:	1000                	addi	s0,sp,32
1000235c:	0524                	addi	s1,sp,648
1000235e:	1000                	addi	s0,sp,32
10002360:	0524                	addi	s1,sp,648
10002362:	1000                	addi	s0,sp,32
10002364:	0524                	addi	s1,sp,648
10002366:	1000                	addi	s0,sp,32
10002368:	0524                	addi	s1,sp,648
1000236a:	1000                	addi	s0,sp,32
1000236c:	0322                	slli	t1,t1,0x8
1000236e:	1000                	addi	s0,sp,32
10002370:	0524                	addi	s1,sp,648
10002372:	1000                	addi	s0,sp,32
10002374:	0524                	addi	s1,sp,648
10002376:	1000                	addi	s0,sp,32
10002378:	0524                	addi	s1,sp,648
1000237a:	1000                	addi	s0,sp,32
1000237c:	0524                	addi	s1,sp,648
1000237e:	1000                	addi	s0,sp,32
10002380:	0524                	addi	s1,sp,648
10002382:	1000                	addi	s0,sp,32
10002384:	0524                	addi	s1,sp,648
10002386:	1000                	addi	s0,sp,32
10002388:	0524                	addi	s1,sp,648
1000238a:	1000                	addi	s0,sp,32
1000238c:	0524                	addi	s1,sp,648
1000238e:	1000                	addi	s0,sp,32
10002390:	0524                	addi	s1,sp,648
10002392:	1000                	addi	s0,sp,32
10002394:	0524                	addi	s1,sp,648
10002396:	1000                	addi	s0,sp,32
10002398:	0524                	addi	s1,sp,648
1000239a:	1000                	addi	s0,sp,32
1000239c:	0524                	addi	s1,sp,648
1000239e:	1000                	addi	s0,sp,32
100023a0:	0524                	addi	s1,sp,648
100023a2:	1000                	addi	s0,sp,32
100023a4:	0524                	addi	s1,sp,648
100023a6:	1000                	addi	s0,sp,32
100023a8:	0524                	addi	s1,sp,648
100023aa:	1000                	addi	s0,sp,32
100023ac:	0362                	slli	t1,t1,0x18
100023ae:	1000                	addi	s0,sp,32
100023b0:	72617473          	.insn	4, 0x72617473
100023b4:	2074                	.insn	2, 0x2074
100023b6:	6732                	.insn	2, 0x6732
100023b8:	2034                	.insn	2, 0x2034
100023ba:	6164                	.insn	2, 0x6164
100023bc:	6174                	.insn	2, 0x6174
100023be:	7820                	.insn	2, 0x7820
100023c0:	6566                	.insn	2, 0x6566
100023c2:	2072                	.insn	2, 0x2072
100023c4:	6574                	.insn	2, 0x6574
100023c6:	745b7473          	.insn	4, 0x745b7473
100023ca:	5f78                	lw	a4,124(a4)
100023cc:	6f6e                	.insn	2, 0x6f6e
100023ce:	735f 706c 215d      	.insn	6, 0x215d706c735f
100023d4:	0000                	unimp
100023d6:	0000                	unimp
100023d8:	6150                	.insn	2, 0x6150
100023da:	74656b63          	bltu	a0,t1,10002b30 <__etext+0x53c>
100023de:	4420                	lw	s0,72(s0)
100023e0:	7461                	lui	s0,0xffff8
100023e2:	3a61                	jal	10001d7a <rf_dcoc_calib_iq_bq+0x8>
100023e4:	0020                	addi	s0,sp,8
100023e6:	0000                	unimp
100023e8:	3025                	jal	10001c10 <start_adc_cap+0x12>
100023ea:	5832                	lw	a6,44(sp)
100023ec:	0020                	addi	s0,sp,8
100023ee:	0000                	unimp
100023f0:	3130                	.insn	2, 0x3130
100023f2:	3332                	.insn	2, 0x3332
100023f4:	3534                	.insn	2, 0x3534
100023f6:	3736                	.insn	2, 0x3736
100023f8:	3938                	.insn	2, 0x3938
100023fa:	6261                	lui	tp,0x18
100023fc:	66656463          	bltu	a0,t1,10002a64 <__etext+0x470>
10002400:	0000                	unimp
10002402:	0000                	unimp
10002404:	3130                	.insn	2, 0x3130
10002406:	3332                	.insn	2, 0x3332
10002408:	3534                	.insn	2, 0x3534
1000240a:	3736                	.insn	2, 0x3736
1000240c:	3938                	.insn	2, 0x3938
1000240e:	4241                	li	tp,16
10002410:	46454443          	.insn	4, 0x46454443
10002414:	0000                	unimp
10002416:	0000                	unimp
10002418:	5245                	li	tp,-15
1000241a:	4f52                	lw	t5,20(sp)
1000241c:	0052                	c.slli	zero,0x14
1000241e:	0000                	unimp
10002420:	000a                	c.slli	zero,0x2
10002422:	0000                	unimp
10002424:	0be0                	addi	s0,sp,476
10002426:	1000                	addi	s0,sp,32
10002428:	0bee                	slli	s7,s7,0x1b
1000242a:	1000                	addi	s0,sp,32
1000242c:	0bee                	slli	s7,s7,0x1b
1000242e:	1000                	addi	s0,sp,32
10002430:	0bee                	slli	s7,s7,0x1b
10002432:	1000                	addi	s0,sp,32
10002434:	0bee                	slli	s7,s7,0x1b
10002436:	1000                	addi	s0,sp,32
10002438:	0bee                	slli	s7,s7,0x1b
1000243a:	1000                	addi	s0,sp,32
1000243c:	0bee                	slli	s7,s7,0x1b
1000243e:	1000                	addi	s0,sp,32
10002440:	0bee                	slli	s7,s7,0x1b
10002442:	1000                	addi	s0,sp,32
10002444:	0bee                	slli	s7,s7,0x1b
10002446:	1000                	addi	s0,sp,32
10002448:	0bee                	slli	s7,s7,0x1b
1000244a:	1000                	addi	s0,sp,32
1000244c:	0bee                	slli	s7,s7,0x1b
1000244e:	1000                	addi	s0,sp,32
10002450:	09e4                	addi	s1,sp,220
10002452:	1000                	addi	s0,sp,32
10002454:	09e4                	addi	s1,sp,220
10002456:	1000                	addi	s0,sp,32
10002458:	09e4                	addi	s1,sp,220
1000245a:	1000                	addi	s0,sp,32
1000245c:	09e4                	addi	s1,sp,220
1000245e:	1000                	addi	s0,sp,32
10002460:	09e4                	addi	s1,sp,220
10002462:	1000                	addi	s0,sp,32
10002464:	09e4                	addi	s1,sp,220
10002466:	1000                	addi	s0,sp,32
10002468:	09e4                	addi	s1,sp,220
1000246a:	1000                	addi	s0,sp,32
1000246c:	09e4                	addi	s1,sp,220
1000246e:	1000                	addi	s0,sp,32
10002470:	09e4                	addi	s1,sp,220
10002472:	1000                	addi	s0,sp,32
10002474:	09e4                	addi	s1,sp,220
10002476:	1000                	addi	s0,sp,32
10002478:	0bee                	slli	s7,s7,0x1b
1000247a:	1000                	addi	s0,sp,32
1000247c:	0bee                	slli	s7,s7,0x1b
1000247e:	1000                	addi	s0,sp,32
10002480:	0bee                	slli	s7,s7,0x1b
10002482:	1000                	addi	s0,sp,32
10002484:	0bee                	slli	s7,s7,0x1b
10002486:	1000                	addi	s0,sp,32
10002488:	0bee                	slli	s7,s7,0x1b
1000248a:	1000                	addi	s0,sp,32
1000248c:	0bee                	slli	s7,s7,0x1b
1000248e:	1000                	addi	s0,sp,32
10002490:	0bee                	slli	s7,s7,0x1b
10002492:	1000                	addi	s0,sp,32
10002494:	0bee                	slli	s7,s7,0x1b
10002496:	1000                	addi	s0,sp,32
10002498:	0bee                	slli	s7,s7,0x1b
1000249a:	1000                	addi	s0,sp,32
1000249c:	0bee                	slli	s7,s7,0x1b
1000249e:	1000                	addi	s0,sp,32
100024a0:	0bee                	slli	s7,s7,0x1b
100024a2:	1000                	addi	s0,sp,32
100024a4:	0bee                	slli	s7,s7,0x1b
100024a6:	1000                	addi	s0,sp,32
100024a8:	0bee                	slli	s7,s7,0x1b
100024aa:	1000                	addi	s0,sp,32
100024ac:	0bee                	slli	s7,s7,0x1b
100024ae:	1000                	addi	s0,sp,32
100024b0:	0bee                	slli	s7,s7,0x1b
100024b2:	1000                	addi	s0,sp,32
100024b4:	0bee                	slli	s7,s7,0x1b
100024b6:	1000                	addi	s0,sp,32
100024b8:	0bee                	slli	s7,s7,0x1b
100024ba:	1000                	addi	s0,sp,32
100024bc:	0bee                	slli	s7,s7,0x1b
100024be:	1000                	addi	s0,sp,32
100024c0:	0bee                	slli	s7,s7,0x1b
100024c2:	1000                	addi	s0,sp,32
100024c4:	0bee                	slli	s7,s7,0x1b
100024c6:	1000                	addi	s0,sp,32
100024c8:	0bee                	slli	s7,s7,0x1b
100024ca:	1000                	addi	s0,sp,32
100024cc:	0bee                	slli	s7,s7,0x1b
100024ce:	1000                	addi	s0,sp,32
100024d0:	0bee                	slli	s7,s7,0x1b
100024d2:	1000                	addi	s0,sp,32
100024d4:	0bee                	slli	s7,s7,0x1b
100024d6:	1000                	addi	s0,sp,32
100024d8:	0bee                	slli	s7,s7,0x1b
100024da:	1000                	addi	s0,sp,32
100024dc:	0bee                	slli	s7,s7,0x1b
100024de:	1000                	addi	s0,sp,32
100024e0:	0bee                	slli	s7,s7,0x1b
100024e2:	1000                	addi	s0,sp,32
100024e4:	0bee                	slli	s7,s7,0x1b
100024e6:	1000                	addi	s0,sp,32
100024e8:	0bee                	slli	s7,s7,0x1b
100024ea:	1000                	addi	s0,sp,32
100024ec:	0bee                	slli	s7,s7,0x1b
100024ee:	1000                	addi	s0,sp,32
100024f0:	0adc                	addi	a5,sp,340
100024f2:	1000                	addi	s0,sp,32
100024f4:	0bee                	slli	s7,s7,0x1b
100024f6:	1000                	addi	s0,sp,32
100024f8:	0bee                	slli	s7,s7,0x1b
100024fa:	1000                	addi	s0,sp,32
100024fc:	0bee                	slli	s7,s7,0x1b
100024fe:	1000                	addi	s0,sp,32
10002500:	0bee                	slli	s7,s7,0x1b
10002502:	1000                	addi	s0,sp,32
10002504:	0bee                	slli	s7,s7,0x1b
10002506:	1000                	addi	s0,sp,32
10002508:	0bee                	slli	s7,s7,0x1b
1000250a:	1000                	addi	s0,sp,32
1000250c:	0bee                	slli	s7,s7,0x1b
1000250e:	1000                	addi	s0,sp,32
10002510:	0bee                	slli	s7,s7,0x1b
10002512:	1000                	addi	s0,sp,32
10002514:	0bee                	slli	s7,s7,0x1b
10002516:	1000                	addi	s0,sp,32
10002518:	0bee                	slli	s7,s7,0x1b
1000251a:	1000                	addi	s0,sp,32
1000251c:	0a06                	slli	s4,s4,0x1
1000251e:	1000                	addi	s0,sp,32
10002520:	0a22                	slli	s4,s4,0x8
10002522:	1000                	addi	s0,sp,32
10002524:	0bee                	slli	s7,s7,0x1b
10002526:	1000                	addi	s0,sp,32
10002528:	0bee                	slli	s7,s7,0x1b
1000252a:	1000                	addi	s0,sp,32
1000252c:	0bee                	slli	s7,s7,0x1b
1000252e:	1000                	addi	s0,sp,32
10002530:	0bee                	slli	s7,s7,0x1b
10002532:	1000                	addi	s0,sp,32
10002534:	0bee                	slli	s7,s7,0x1b
10002536:	1000                	addi	s0,sp,32
10002538:	0bee                	slli	s7,s7,0x1b
1000253a:	1000                	addi	s0,sp,32
1000253c:	0bee                	slli	s7,s7,0x1b
1000253e:	1000                	addi	s0,sp,32
10002540:	09fc                	addi	a5,sp,220
10002542:	1000                	addi	s0,sp,32
10002544:	0bee                	slli	s7,s7,0x1b
10002546:	1000                	addi	s0,sp,32
10002548:	0bee                	slli	s7,s7,0x1b
1000254a:	1000                	addi	s0,sp,32
1000254c:	0bee                	slli	s7,s7,0x1b
1000254e:	1000                	addi	s0,sp,32
10002550:	0af0                	addi	a2,sp,348
10002552:	1000                	addi	s0,sp,32
10002554:	0bee                	slli	s7,s7,0x1b
10002556:	1000                	addi	s0,sp,32
10002558:	0bee                	slli	s7,s7,0x1b
1000255a:	1000                	addi	s0,sp,32
1000255c:	0a4e                	slli	s4,s4,0x13
1000255e:	1000                	addi	s0,sp,32
10002560:	0bee                	slli	s7,s7,0x1b
10002562:	1000                	addi	s0,sp,32
10002564:	0aa8                	addi	a0,sp,344
10002566:	1000                	addi	s0,sp,32
10002568:	0bee                	slli	s7,s7,0x1b
1000256a:	1000                	addi	s0,sp,32
1000256c:	0bee                	slli	s7,s7,0x1b
1000256e:	1000                	addi	s0,sp,32
10002570:	0af0                	addi	a2,sp,348
10002572:	1000                	addi	s0,sp,32
10002574:	0bee                	slli	s7,s7,0x1b
10002576:	1000                	addi	s0,sp,32
10002578:	0a22                	slli	s4,s4,0x8
1000257a:	1000                	addi	s0,sp,32

1000257c <freq_ratios>:
1000257c:	0101 0101 0201 0a04 3214 00fa               .........2..

10002588 <rf_pwr_lvl_map_0>:
10002588:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
10002598:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
100025a8:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
100025b8:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
100025c8:	1bcd 1c4d 1d4d 1e8e 1fce 1fce               ..M.M.......

100025d4 <rf_pwr_lvl_map_1>:
100025d4:	0c40 0c40 0c40 0c43 0c4a                    @.@.@.C.J.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	111c 1000 0000 0000 0000 0000 0000 0000     ................
2000001c:	111c 1000 0000 0000 0000 0000 0000 0000     ................
2000002c:	111c 1000 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 111c 1000 111c 1000 0570 2000     ............p.. 
2000004c:	111c 1000 111c 1000 111c 1000 111c 1000     ................
2000005c:	111c 1000 111c 1000 111c 1000 111c 1000     ................
2000006c:	111c 1000 111c 1000 111c 1000 111c 1000     ................
2000007c:	111c 1000 111c 1000 111c 1000 111c 1000     ................
2000008c:	111c 1000 111c 1000 111c 1000 111c 1000     ................
2000009c:	111c 1000 105e 1000 111c 1000 111c 1000     ....^...........
200000ac:	111c 1000 111c 1000 111c 1000 111c 1000     ................
200000bc:	111c 1000                                   ....

200000c0 <g_app_rf_pkt_buf>:
200000c0:	1542 5566 3344 1122 0102 0b06 78aa 049f     B.fUD3"......x..
200000d0:	0843 aa99 ccbb                               C......

200000d7 <is_rx>:
200000d7:	                                             .

200000d8 <rf_2g4_call_desc_list_rx>:
200000d8:	0000 0000 6000 0000 0108 2000 6000 0000     .....`..... .`..
200000e8:	0110 2000 6008 0000                         ... .`..

200000f0 <rf_2g4_call_desc_list_tx>:
200000f0:	0000 0000 6000 0000 0108 2000 6000 0000     .....`..... .`..
20000100:	0160 2000 6008 0000                         `.. .`..

20000108 <rf_2g4_common_desc_pll_delay>:
20000108:	0000 0000 5008 001e                         .....P..

20000110 <rf_call_desc_list_rx_process>:
20000110:	01f8 2000 6000 0000 01d0 2000 6000 0000     ... .`..... .`..
20000120:	0fb4 2000 6000 0000 0fc4 2000 6000 0000     ... .`..... .`..
20000130:	0208 2000 6000 0000 01e0 2000 6000 0000     ... .`..... .`..
20000140:	0000 0000 6000 0000 01d8 2000 6000 0000     .....`..... .`..
20000150:	0200 2000 6000 0000 01d0 2000 6008 0000     ... .`..... .`..

20000160 <rf_call_desc_list_tx_process>:
20000160:	01f8 2000 6000 0000 01d0 2000 6000 0000     ... .`..... .`..
20000170:	0fdc 2000 6000 0000 0218 2000 6000 0000     ... .`..... .`..
20000180:	0228 2000 6000 0000 0248 2000 6000 0000     (.. .`..H.. .`..
20000190:	01f0 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001a0:	0250 2000 6000 0000 0220 2000 6000 0000     P.. .`.. .. .`..
200001b0:	01e8 2000 6000 0000 0210 2000 6000 0000     ... .`..... .`..
200001c0:	01d8 2000 6000 0000 01d0 2000 6008 0000     ... .`..... .`..

200001d0 <rf_common_desc_empty>:
200001d0:	0000 0000 5008 0001                         .....P..

200001d8 <rf_common_desc_mdm_off>:
200001d8:	1000 4200 2008 0000                         ...B. ..

200001e0 <rf_common_desc_mdm_rxon>:
200001e0:	1000 4200 2008 000c                         ...B. ..

200001e8 <rf_common_desc_mdm_txoff>:
200001e8:	1000 4200 2008 0001                         ...B. ..

200001f0 <rf_common_desc_mdm_txon>:
200001f0:	1000 4200 2008 0003                         ...B. ..

200001f8 <rf_common_desc_resetmdm>:
200001f8:	0000 4200 2008 0006                         ...B. ..

20000200 <rf_common_desc_rf_off>:
20000200:	0084 4200 2008 0000                         ...B. ..

20000208 <rf_common_desc_rf_rxon>:
20000208:	0084 4200 2008 0001                         ...B. ..

20000210 <rf_common_desc_rf_tx_dac_off>:
20000210:	0084 4200 3048 0200                         ...BH0..

20000218 <rf_common_desc_rf_tx_dac_on>:
20000218:	0084 4200 3048 0202                         ...BH0..

20000220 <rf_common_desc_rf_tx_pa_off>:
20000220:	0084 4200 3048 0400                         ...BH0..

20000228 <rf_common_desc_rf_tx_pa_on>:
20000228:	0084 4200 3048 0404                         ...BH0..

20000230 <rf_common_desc_setfreq>:
20000230:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
20000240:	0000 0000 5008 0001                         .....P..

20000248 <rf_common_desc_tx_carrier>:
20000248:	0ff4 2000 1008 000f                         ... ....

20000250 <rf_common_desc_tx_end_delay>:
20000250:	0000 0000 5008 0005                         .....P..

20000258 <g_lp>:
20000258:	562b 0016                                   +V..

2000025c <rf_common_desc_mdm_txon_ext>:
2000025c:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
2000026c:	1027 4200 3048 8000                         '..BH0..

20000274 <rf_common_desc_pll_on_3>:
20000274:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
20000284:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
20000294:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200002a4:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
200002b4:	2018 4200 3040 0200 0230 2000 6008 0000     . .B@0..0.. .`..

200002c4 <rf_common_desc_rfpll_off>:
200002c4:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
200002d4:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
200002e4:	2004 4200 3040 0200 2004 4200 3040 fc80     . .B@0... .B@0..
200002f4:	2005 4200 3048 0100                         . .BH0..

200002fc <rf_common_desc_rfrx_off>:
200002fc:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
2000030c:	0300 4000 2000 0002 2010 4200 2080 0000     ...@. ... .B. ..
2000031c:	02c4 2000 6008 0000                         ... .`..

20000324 <rf_common_desc_rfrx_on>:
20000324:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000334:	2009 4200 3040 0701 0300 4000 2000 0001     . .B@0.....@. ..
20000344:	2010 4200 2088 01ff                         . .B. ..

2000034c <rf_common_desc_rftx_off>:
2000034c:	0105 4008 3040 1f05 0300 4000 2000 0002     ...@@0.....@. ..
2000035c:	02c4 2000 6008 0000                         ... .`..

20000364 <rf_common_desc_rftx_on>:
20000364:	2008 4200 3040 3f1e 0300 4000 2000 0003     . .B@0.?...@. ..
20000374:	20d2 4200 3048 0f03                         . .BH0..

2000037c <rf_common_desc_rx_setfreq>:
2000037c:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
2000038c:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
2000039c:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003ac:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003bc:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
200003cc:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
200003dc:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
200003ec:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
200003fc:	201c 4200 3040 1000 0274 2000 6008 0000     . .B@0..t.. .`..

2000040c <rf_common_desc_tx_setfreq>:
2000040c:	0000 0000 2020 1024 20dc 4200 3040 c0c0     ....  $.. .B@0..
2000041c:	20dd 4200 3040 0702 20dc 4200 3040 3c20     . .B@0... .B@0 <
2000042c:	20e4 4200 3040 1c14 20de 4200 3040 0400     . .B@0... .B@0..
2000043c:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
2000044c:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
2000045c:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
2000046c:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
2000047c:	2004 4200 2080 03ff 201c 4200 3040 1010     . .B. ... .B@0..
2000048c:	1027 4200 3040 8080 0274 2000 6008 0000     '..B@0..t.. .`..

2000049c <rf_desc_dcoc_calib_rx_off>:
2000049c:	01d8 2000 6000 0000 0200 2000 6000 0000     ... .`..... .`..
200004ac:	02fc 2000 6008 0000                         ... .`..

200004b4 <rf_desc_dcoc_calib_rx_on>:
200004b4:	037c 2000 6000 0000 0000 0000 5000 0032     |.. .`.......P2.
200004c4:	01f8 2000 6000 0000 0324 2000 6000 0000     ... .`..$.. .`..
200004d4:	1004 4200 2000 0001 0208 2000 6000 0000     ...B. ..... .`..
200004e4:	01e0 2000 6008 0000                         ... .`..

200004ec <unused_gpio_mask_parse_and_set>:
void unused_gpio_mask_parse_and_set(unsigned int m){
200004ec:	1171                	addi	sp,sp,-4
200004ee:	c022                	sw	s0,0(sp)
    t = GPIO_INOUT->GPIO_OE;
200004f0:	40010337          	lui	t1,0x40010
200004f4:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
    t = t & (~m);
200004f8:	fff54793          	not	a5,a0
200004fc:	8ff9                	and	a5,a5,a4
    GPIO_INOUT->GPIO_OE = t;
200004fe:	02f32823          	sw	a5,48(t1)
20000502:	20030313          	addi	t1,t1,512
        for(j=0; j<4; j++){
20000506:	4291                	li	t0,4
    for(i=0; i<6; i++){
20000508:	40010437          	lui	s0,0x40010
2000050c:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000510:	a025                	j	20000538 <unused_gpio_mask_parse_and_set+0x4c>
            m = m>>1;
20000512:	8105                	srli	a0,a0,0x1
            fclr = fclr<<8;
20000514:	0722                	slli	a4,a4,0x8
            fset = fset<<8;
20000516:	06a2                	slli	a3,a3,0x8
        for(j=0; j<4; j++){
20000518:	0785                	addi	a5,a5,1
2000051a:	00578a63          	beq	a5,t0,2000052e <unused_gpio_mask_parse_and_set+0x42>
            if(m&1){
2000051e:	00157593          	andi	a1,a0,1
20000522:	d9e5                	beqz	a1,20000512 <unused_gpio_mask_parse_and_set+0x26>
                t = t & (~fclr);
20000524:	fff74593          	not	a1,a4
20000528:	8e6d                	and	a2,a2,a1
                t = t | ( fset);
2000052a:	8e55                	or	a2,a2,a3
2000052c:	b7dd                	j	20000512 <unused_gpio_mask_parse_and_set+0x26>
        *(p+i) = t;
2000052e:	00c3a023          	sw	a2,0(t2)
    for(i=0; i<6; i++){
20000532:	0311                	addi	t1,t1,4
20000534:	00830b63          	beq	t1,s0,2000054a <unused_gpio_mask_parse_and_set+0x5e>
        t = *(p+i);
20000538:	839a                	mv	t2,t1
2000053a:	00032603          	lw	a2,0(t1)
        fset = UNUSED_GPIO_FUNC;
2000053e:	0a000693          	li	a3,160
        fclr = 0xff;
20000542:	0ff00713          	li	a4,255
        for(j=0; j<4; j++){
20000546:	4781                	li	a5,0
20000548:	bfd9                	j	2000051e <unused_gpio_mask_parse_and_set+0x32>
}
2000054a:	4402                	lw	s0,0(sp)
2000054c:	0111                	addi	sp,sp,4
2000054e:	8082                	ret

20000550 <delay_us>:

#ifdef OMW_EN_DEEP_SLEEP
__RAM_CODE_SECTION
#endif
void delay_us(uint32_t us)
{
20000550:	1171                	addi	sp,sp,-4
    volatile uint32_t cur_us = REG_RD(0x42000104);
20000552:	420007b7          	lui	a5,0x42000
20000556:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
2000055a:	c03e                	sw	a5,0(sp)
    while(REG_RD(0x42000104) - cur_us < us);
2000055c:	420006b7          	lui	a3,0x42000
20000560:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000564:	4702                	lw	a4,0(sp)
20000566:	8f99                	sub	a5,a5,a4
20000568:	fea7ece3          	bltu	a5,a0,20000560 <delay_us+0x10>
2000056c:	0111                	addi	sp,sp,4
2000056e:	8082                	ret

20000570 <RADIO_DMA_Handler>:
{
20000570:	fd810113          	addi	sp,sp,-40
20000574:	d206                	sw	ra,36(sp)
20000576:	d016                	sw	t0,32(sp)
20000578:	ce1a                	sw	t1,28(sp)
2000057a:	cc1e                	sw	t2,24(sp)
2000057c:	ca2a                	sw	a0,20(sp)
2000057e:	c82e                	sw	a1,16(sp)
20000580:	c632                	sw	a2,12(sp)
20000582:	c436                	sw	a3,8(sp)
20000584:	c23a                	sw	a4,4(sp)
20000586:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000588:	20d9                	jal	2000064e <RF_2G4_RADIO_Handler>
}
2000058a:	5092                	lw	ra,36(sp)
2000058c:	5282                	lw	t0,32(sp)
2000058e:	4372                	lw	t1,28(sp)
20000590:	43e2                	lw	t2,24(sp)
20000592:	4552                	lw	a0,20(sp)
20000594:	45c2                	lw	a1,16(sp)
20000596:	4632                	lw	a2,12(sp)
20000598:	46a2                	lw	a3,8(sp)
2000059a:	4712                	lw	a4,4(sp)
2000059c:	4782                	lw	a5,0(sp)
2000059e:	02810113          	addi	sp,sp,40
200005a2:	30200073          	mret
	...

200005c0 <trap_handler>:
200005c0:	30047573          	csrrci	a0,mstatus,8

200005c4 <__deadloop>:
200005c4:	a001                	j	200005c4 <__deadloop>
200005c6:	30200073          	mret

200005ca <omw_svc_2g4_mdf_whiten_desc>:
200005ca:	00359793          	slli	a5,a1,0x3
200005ce:	953e                	add	a0,a0,a5
200005d0:	00b67c63          	bgeu	a2,a1,200005e8 <omw_svc_2g4_mdf_whiten_desc+0x1e>
200005d4:	8082                	ret
200005d6:	0407e793          	ori	a5,a5,64
200005da:	c15c                	sw	a5,4(a0)
200005dc:	0521                	addi	a0,a0,8
200005de:	0585                	addi	a1,a1,1
200005e0:	0ff5f593          	zext.b	a1,a1
200005e4:	feb668e3          	bltu	a2,a1,200005d4 <omw_svc_2g4_mdf_whiten_desc+0xa>
200005e8:	415c                	lw	a5,4(a0)
200005ea:	fbf7f793          	andi	a5,a5,-65
200005ee:	f6e5                	bnez	a3,200005d6 <omw_svc_2g4_mdf_whiten_desc+0xc>
200005f0:	c15c                	sw	a5,4(a0)
200005f2:	b7ed                	j	200005dc <omw_svc_2g4_mdf_whiten_desc+0x12>

200005f4 <omw_svc_2g4_update_rx_to>:
200005f4:	200017b7          	lui	a5,0x20001
200005f8:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
200005fc:	0007a023          	sw	zero,0(a5)
20000600:	0542                	slli	a0,a0,0x10
20000602:	09056513          	ori	a0,a0,144
20000606:	c3c8                	sw	a0,4(a5)
20000608:	8082                	ret

2000060a <omw_svc_24g_is_txrx_idle>:
2000060a:	420007b7          	lui	a5,0x42000
2000060e:	43c8                	lw	a0,4(a5)
20000610:	8909                	andi	a0,a0,2
20000612:	8082                	ret

20000614 <dynamic_agc_info_get>:
20000614:	8921                	andi	a0,a0,8
20000616:	c505                	beqz	a0,2000063e <dynamic_agc_info_get+0x2a>
20000618:	420017b7          	lui	a5,0x42001
2000061c:	1007a783          	lw	a5,256(a5) # 42001100 <__StackTop+0x21ffd100>
20000620:	8b85                	andi	a5,a5,1
20000622:	e78d                	bnez	a5,2000064c <dynamic_agc_info_get+0x38>
20000624:	420017b7          	lui	a5,0x42001
20000628:	1ec7a683          	lw	a3,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
2000062c:	1007a703          	lw	a4,256(a5)
20000630:	00176713          	ori	a4,a4,1
20000634:	10e7a023          	sw	a4,256(a5)
20000638:	10d7a223          	sw	a3,260(a5)
2000063c:	8082                	ret
2000063e:	42001737          	lui	a4,0x42001
20000642:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
20000646:	9bf9                	andi	a5,a5,-2
20000648:	10f72023          	sw	a5,256(a4)
2000064c:	8082                	ret

2000064e <RF_2G4_RADIO_Handler>:
2000064e:	1131                	addi	sp,sp,-20
20000650:	c806                	sw	ra,16(sp)
20000652:	c622                	sw	s0,12(sp)
20000654:	c426                	sw	s1,8(sp)
20000656:	420007b7          	lui	a5,0x42000
2000065a:	4705                	li	a4,1
2000065c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000660:	20001737          	lui	a4,0x20001
20000664:	fa072423          	sw	zero,-88(a4) # 20000fa8 <rf_stop_desc>
20000668:	43c0                	lw	s0,4(a5)
2000066a:	01041793          	slli	a5,s0,0x10
2000066e:	83c1                	srli	a5,a5,0x10
20000670:	c23e                	sw	a5,4(sp)
20000672:	00847493          	andi	s1,s0,8
20000676:	00447793          	andi	a5,s0,4
2000067a:	c03e                	sw	a5,0(sp)
2000067c:	200007b7          	lui	a5,0x20000
20000680:	0d77c783          	lbu	a5,215(a5) # 200000d7 <is_rx>
20000684:	0ff7f793          	zext.b	a5,a5
20000688:	cbd5                	beqz	a5,2000073c <RF_2G4_RADIO_Handler+0xee>
2000068a:	200017b7          	lui	a5,0x20001
2000068e:	ed47c783          	lbu	a5,-300(a5) # 20000ed4 <is_sync>
20000692:	0ff7f793          	zext.b	a5,a5
20000696:	e3dd                	bnez	a5,2000073c <RF_2G4_RADIO_Handler+0xee>
20000698:	04049663          	bnez	s1,200006e4 <RF_2G4_RADIO_Handler+0x96>
2000069c:	42001737          	lui	a4,0x42001
200006a0:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200006a4:	0ff7f793          	zext.b	a5,a5
200006a8:	20001637          	lui	a2,0x20001
200006ac:	faf62623          	sw	a5,-84(a2) # 20000fac <rssi>
200006b0:	1ec74783          	lbu	a5,492(a4)
200006b4:	0ff7f793          	zext.b	a5,a5
200006b8:	200016b7          	lui	a3,0x20001
200006bc:	faf6a823          	sw	a5,-80(a3) # 20000fb0 <rx_gain>
200006c0:	00070023          	sb	zero,0(a4)
200006c4:	420007b7          	lui	a5,0x42000
200006c8:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200006cc:	200017b7          	lui	a5,0x20001
200006d0:	fa47c783          	lbu	a5,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
200006d4:	4705                	li	a4,1
200006d6:	0ae79263          	bne	a5,a4,2000077a <RF_2G4_RADIO_Handler+0x12c>
200006da:	200017b7          	lui	a5,0x20001
200006de:	fa078223          	sb	zero,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
200006e2:	a8c1                	j	200007b2 <RF_2G4_RADIO_Handler+0x164>
200006e4:	f0001097          	auipc	ra,0xf0001
200006e8:	e92080e7          	jalr	-366(ra) # 10001576 <omw_svc_24g_sync_end>
200006ec:	200017b7          	lui	a5,0x20001
200006f0:	4705                	li	a4,1
200006f2:	ece78a23          	sb	a4,-300(a5) # 20000ed4 <is_sync>
200006f6:	4792                	lw	a5,4(sp)
200006f8:	8b89                	andi	a5,a5,2
200006fa:	cbf5                	beqz	a5,200007ee <RF_2G4_RADIO_Handler+0x1a0>
200006fc:	42001737          	lui	a4,0x42001
20000700:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000704:	0ff7f793          	zext.b	a5,a5
20000708:	20001637          	lui	a2,0x20001
2000070c:	faf62623          	sw	a5,-84(a2) # 20000fac <rssi>
20000710:	1ec74783          	lbu	a5,492(a4)
20000714:	0ff7f793          	zext.b	a5,a5
20000718:	200016b7          	lui	a3,0x20001
2000071c:	faf6a823          	sw	a5,-80(a3) # 20000fb0 <rx_gain>
20000720:	00070023          	sb	zero,0(a4)
20000724:	420007b7          	lui	a5,0x42000
20000728:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
2000072c:	200017b7          	lui	a5,0x20001
20000730:	fa47c783          	lbu	a5,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
20000734:	4705                	li	a4,1
20000736:	04e79263          	bne	a5,a4,2000077a <RF_2G4_RADIO_Handler+0x12c>
2000073a:	a08d                	j	2000079c <RF_2G4_RADIO_Handler+0x14e>
2000073c:	42001737          	lui	a4,0x42001
20000740:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000744:	0ff7f793          	zext.b	a5,a5
20000748:	20001637          	lui	a2,0x20001
2000074c:	faf62623          	sw	a5,-84(a2) # 20000fac <rssi>
20000750:	1ec74783          	lbu	a5,492(a4)
20000754:	0ff7f793          	zext.b	a5,a5
20000758:	200016b7          	lui	a3,0x20001
2000075c:	faf6a823          	sw	a5,-80(a3) # 20000fb0 <rx_gain>
20000760:	00070023          	sb	zero,0(a4)
20000764:	420007b7          	lui	a5,0x42000
20000768:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
2000076c:	200017b7          	lui	a5,0x20001
20000770:	fa47c783          	lbu	a5,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
20000774:	4705                	li	a4,1
20000776:	02e78263          	beq	a5,a4,2000079a <RF_2G4_RADIO_Handler+0x14c>
2000077a:	4709                	li	a4,2
2000077c:	06e78e63          	beq	a5,a4,200007f8 <RF_2G4_RADIO_Handler+0x1aa>
20000780:	470d                	li	a4,3
20000782:	08e78963          	beq	a5,a4,20000814 <RF_2G4_RADIO_Handler+0x1c6>
20000786:	200017b7          	lui	a5,0x20001
2000078a:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
2000078e:	cbdd                	beqz	a5,20000844 <RF_2G4_RADIO_Handler+0x1f6>
20000790:	0c048263          	beqz	s1,20000854 <RF_2G4_RADIO_Handler+0x206>
20000794:	4782                	lw	a5,0(sp)
20000796:	efdd                	bnez	a5,20000854 <RF_2G4_RADIO_Handler+0x206>
20000798:	a07d                	j	20000846 <RF_2G4_RADIO_Handler+0x1f8>
2000079a:	d0a1                	beqz	s1,200006da <RF_2G4_RADIO_Handler+0x8c>
2000079c:	200017b7          	lui	a5,0x20001
200007a0:	fa078223          	sb	zero,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
200007a4:	200017b7          	lui	a5,0x20001
200007a8:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
200007ac:	4705                	li	a4,1
200007ae:	02e784a3          	sb	a4,41(a5)
200007b2:	200017b7          	lui	a5,0x20001
200007b6:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
200007ba:	02078423          	sb	zero,40(a5)
200007be:	200007b7          	lui	a5,0x20000
200007c2:	0d77c783          	lbu	a5,215(a5) # 200000d7 <is_rx>
200007c6:	0ff7f793          	zext.b	a5,a5
200007ca:	cbb1                	beqz	a5,2000081e <RF_2G4_RADIO_Handler+0x1d0>
200007cc:	200007b7          	lui	a5,0x20000
200007d0:	0c078ba3          	sb	zero,215(a5) # 200000d7 <is_rx>
200007d4:	01041513          	slli	a0,s0,0x10
200007d8:	8141                	srli	a0,a0,0x10
200007da:	3d2d                	jal	20000614 <dynamic_agc_info_get>
200007dc:	4505                	li	a0,1
200007de:	c481                	beqz	s1,200007e6 <RF_2G4_RADIO_Handler+0x198>
200007e0:	4782                	lw	a5,0(sp)
200007e2:	00f03533          	snez	a0,a5
200007e6:	f0001097          	auipc	ra,0xf0001
200007ea:	d8c080e7          	jalr	-628(ra) # 10001572 <omw_svc_24g_rx_end>
200007ee:	40c2                	lw	ra,16(sp)
200007f0:	4432                	lw	s0,12(sp)
200007f2:	44a2                	lw	s1,8(sp)
200007f4:	0151                	addi	sp,sp,20
200007f6:	8082                	ret
200007f8:	200017b7          	lui	a5,0x20001
200007fc:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
20000800:	c785                	beqz	a5,20000828 <RF_2G4_RADIO_Handler+0x1da>
20000802:	00048463          	beqz	s1,2000080a <RF_2G4_RADIO_Handler+0x1bc>
20000806:	4782                	lw	a5,0(sp)
20000808:	c38d                	beqz	a5,2000082a <RF_2G4_RADIO_Handler+0x1dc>
2000080a:	200017b7          	lui	a5,0x20001
2000080e:	fa078223          	sb	zero,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
20000812:	b745                	j	200007b2 <RF_2G4_RADIO_Handler+0x164>
20000814:	200017b7          	lui	a5,0x20001
20000818:	fa078223          	sb	zero,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
2000081c:	bf59                	j	200007b2 <RF_2G4_RADIO_Handler+0x164>
2000081e:	f0001097          	auipc	ra,0xf0001
20000822:	d56080e7          	jalr	-682(ra) # 10001574 <omw_svc_24g_tx_end>
20000826:	b7e1                	j	200007ee <RF_2G4_RADIO_Handler+0x1a0>
20000828:	d0ed                	beqz	s1,2000080a <RF_2G4_RADIO_Handler+0x1bc>
2000082a:	200017b7          	lui	a5,0x20001
2000082e:	470d                	li	a4,3
20000830:	fae78223          	sb	a4,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
20000834:	200017b7          	lui	a5,0x20001
20000838:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
2000083c:	4705                	li	a4,1
2000083e:	02e784a3          	sb	a4,41(a5)
20000842:	bfb5                	j	200007be <RF_2G4_RADIO_Handler+0x170>
20000844:	c881                	beqz	s1,20000854 <RF_2G4_RADIO_Handler+0x206>
20000846:	200017b7          	lui	a5,0x20001
2000084a:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
2000084e:	4705                	li	a4,1
20000850:	02e784a3          	sb	a4,41(a5)
20000854:	200017b7          	lui	a5,0x20001
20000858:	fa47c783          	lbu	a5,-92(a5) # 20000fa4 <rf_2g4_wait_ack>
2000085c:	f3ad                	bnez	a5,200007be <RF_2G4_RADIO_Handler+0x170>
2000085e:	bf91                	j	200007b2 <RF_2G4_RADIO_Handler+0x164>

20000860 <omw_svc_2g4_rx_data>:
20000860:	1151                	addi	sp,sp,-12
20000862:	c406                	sw	ra,8(sp)
20000864:	c222                	sw	s0,4(sp)
20000866:	c026                	sw	s1,0(sp)
20000868:	4405                	li	s0,1
2000086a:	20001737          	lui	a4,0x20001
2000086e:	edc70713          	addi	a4,a4,-292 # 20000edc <rf_2g4_mgr>
20000872:	02870423          	sb	s0,40(a4)
20000876:	20000737          	lui	a4,0x20000
2000087a:	0c870ba3          	sb	s0,215(a4) # 200000d7 <is_rx>
2000087e:	20001737          	lui	a4,0x20001
20000882:	ec070a23          	sb	zero,-300(a4) # 20000ed4 <is_sync>
20000886:	20001737          	lui	a4,0x20001
2000088a:	f2070713          	addi	a4,a4,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
2000088e:	cb08                	sw	a0,16(a4)
20000890:	00359793          	slli	a5,a1,0x3
20000894:	17fd                	addi	a5,a5,-1
20000896:	07c2                	slli	a5,a5,0x10
20000898:	01475583          	lhu	a1,20(a4)
2000089c:	8fcd                	or	a5,a5,a1
2000089e:	cb5c                	sw	a5,20(a4)
200008a0:	06c2                	slli	a3,a3,0x10
200008a2:	82c1                	srli	a3,a3,0x10
200008a4:	420004b7          	lui	s1,0x42000
200008a8:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
200008ac:	85b2                	mv	a1,a2
200008ae:	20000537          	lui	a0,0x20000
200008b2:	37c50513          	addi	a0,a0,892 # 2000037c <rf_common_desc_rx_setfreq>
200008b6:	2409                	jal	20000ab8 <RADIO_CommonDescInit_SetFreq>
200008b8:	20001737          	lui	a4,0x20001
200008bc:	200007b7          	lui	a5,0x20000
200008c0:	14878793          	addi	a5,a5,328 # 20000148 <rf_call_desc_list_rx_process+0x38>
200008c4:	faf72423          	sw	a5,-88(a4) # 20000fa8 <rf_stop_desc>
200008c8:	200007b7          	lui	a5,0x20000
200008cc:	0d878793          	addi	a5,a5,216 # 200000d8 <rf_2g4_call_desc_list_rx>
200008d0:	c4dc                	sw	a5,12(s1)
200008d2:	c080                	sw	s0,0(s1)
200008d4:	40a2                	lw	ra,8(sp)
200008d6:	4412                	lw	s0,4(sp)
200008d8:	4482                	lw	s1,0(sp)
200008da:	0131                	addi	sp,sp,12
200008dc:	8082                	ret

200008de <omw_svc_2g4_tx_data>:
200008de:	1151                	addi	sp,sp,-12
200008e0:	c406                	sw	ra,8(sp)
200008e2:	c222                	sw	s0,4(sp)
200008e4:	c026                	sw	s1,0(sp)
200008e6:	8436                	mv	s0,a3
200008e8:	4485                	li	s1,1
200008ea:	20001737          	lui	a4,0x20001
200008ee:	edc70713          	addi	a4,a4,-292 # 20000edc <rf_2g4_mgr>
200008f2:	02970423          	sb	s1,40(a4)
200008f6:	20000737          	lui	a4,0x20000
200008fa:	0c070ba3          	sb	zero,215(a4) # 200000d7 <is_rx>
200008fe:	20001737          	lui	a4,0x20001
20000902:	f6470713          	addi	a4,a4,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
20000906:	cb08                	sw	a0,16(a4)
20000908:	00359793          	slli	a5,a1,0x3
2000090c:	17fd                	addi	a5,a5,-1
2000090e:	07c2                	slli	a5,a5,0x10
20000910:	01475683          	lhu	a3,20(a4)
20000914:	8fd5                	or	a5,a5,a3
20000916:	cb5c                	sw	a5,20(a4)
20000918:	85b2                	mv	a1,a2
2000091a:	20000537          	lui	a0,0x20000
2000091e:	40c50513          	addi	a0,a0,1036 # 2000040c <rf_common_desc_tx_setfreq>
20000922:	2a59                	jal	20000ab8 <RADIO_CommonDescInit_SetFreq>
20000924:	20001737          	lui	a4,0x20001
20000928:	200007b7          	lui	a5,0x20000
2000092c:	1a878793          	addi	a5,a5,424 # 200001a8 <rf_call_desc_list_tx_process+0x48>
20000930:	faf72423          	sw	a5,-88(a4) # 20000fa8 <rf_stop_desc>
20000934:	0442                	slli	s0,s0,0x10
20000936:	8041                	srli	s0,s0,0x10
20000938:	420007b7          	lui	a5,0x42000
2000093c:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000940:	20000737          	lui	a4,0x20000
20000944:	0f070713          	addi	a4,a4,240 # 200000f0 <rf_2g4_call_desc_list_tx>
20000948:	c7d8                	sw	a4,12(a5)
2000094a:	c384                	sw	s1,0(a5)
2000094c:	2acd                	jal	20000b3e <calc_hp_offset_at_curr_temp>
2000094e:	40a2                	lw	ra,8(sp)
20000950:	4412                	lw	s0,4(sp)
20000952:	4482                	lw	s1,0(sp)
20000954:	0131                	addi	sp,sp,12
20000956:	8082                	ret

20000958 <omw_svc_2g4_en_whiten_tx>:
20000958:	1151                	addi	sp,sp,-12
2000095a:	c406                	sw	ra,8(sp)
2000095c:	86aa                	mv	a3,a0
2000095e:	200017b7          	lui	a5,0x20001
20000962:	ed27c603          	lbu	a2,-302(a5) # 20000ed2 <cur_whiten_desc_tx_ed>
20000966:	200017b7          	lui	a5,0x20001
2000096a:	ed37c583          	lbu	a1,-301(a5) # 20000ed3 <cur_whiten_desc_tx_st>
2000096e:	20001537          	lui	a0,0x20001
20000972:	f6450513          	addi	a0,a0,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
20000976:	3991                	jal	200005ca <omw_svc_2g4_mdf_whiten_desc>
20000978:	40a2                	lw	ra,8(sp)
2000097a:	0131                	addi	sp,sp,12
2000097c:	8082                	ret

2000097e <omw_svc_2g4_en_whiten_rx>:
2000097e:	1151                	addi	sp,sp,-12
20000980:	c406                	sw	ra,8(sp)
20000982:	86aa                	mv	a3,a0
20000984:	200017b7          	lui	a5,0x20001
20000988:	ed07c603          	lbu	a2,-304(a5) # 20000ed0 <cur_whiten_desc_rx_ed>
2000098c:	200017b7          	lui	a5,0x20001
20000990:	ed17c583          	lbu	a1,-303(a5) # 20000ed1 <cur_whiten_desc_rx_st>
20000994:	20001537          	lui	a0,0x20001
20000998:	f2050513          	addi	a0,a0,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
2000099c:	313d                	jal	200005ca <omw_svc_2g4_mdf_whiten_desc>
2000099e:	40a2                	lw	ra,8(sp)
200009a0:	0131                	addi	sp,sp,12
200009a2:	8082                	ret

200009a4 <omw_svc_2g4_set_idle>:
200009a4:	420007b7          	lui	a5,0x42000
200009a8:	4709                	li	a4,2
200009aa:	c398                	sw	a4,0(a5)
200009ac:	200017b7          	lui	a5,0x20001
200009b0:	fa87a503          	lw	a0,-88(a5) # 20000fa8 <rf_stop_desc>
200009b4:	cd19                	beqz	a0,200009d2 <omw_svc_2g4_set_idle+0x2e>
200009b6:	1151                	addi	sp,sp,-12
200009b8:	c406                	sw	ra,8(sp)
200009ba:	2aa1                	jal	20000b12 <start_await_dma>
200009bc:	200017b7          	lui	a5,0x20001
200009c0:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
200009c4:	02078423          	sb	zero,40(a5)
200009c8:	020784a3          	sb	zero,41(a5)
200009cc:	40a2                	lw	ra,8(sp)
200009ce:	0131                	addi	sp,sp,12
200009d0:	8082                	ret
200009d2:	200017b7          	lui	a5,0x20001
200009d6:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
200009da:	02078423          	sb	zero,40(a5)
200009de:	020784a3          	sb	zero,41(a5)
200009e2:	8082                	ret

200009e4 <RADIO_DescInit_Freq>:
200009e4:	1141                	addi	sp,sp,-16
200009e6:	c606                	sw	ra,12(sp)
200009e8:	c422                	sw	s0,8(sp)
200009ea:	c226                	sw	s1,4(sp)
200009ec:	84aa                	mv	s1,a0
200009ee:	00b5d713          	srli	a4,a1,0xb
200009f2:	06400793          	li	a5,100
200009f6:	02f707b3          	mul	a5,a4,a5
200009fa:	e399                	bnez	a5,20000a00 <RADIO_DescInit_Freq+0x1c>
200009fc:	3e800793          	li	a5,1000
20000a00:	7ff5f593          	andi	a1,a1,2047
20000a04:	02f58533          	mul	a0,a1,a5
20000a08:	670d                	lui	a4,0x3
20000a0a:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20000a0e:	02e54433          	div	s0,a0,a4
20000a12:	0c540413          	addi	s0,s0,197
20000a16:	0442                	slli	s0,s0,0x10
20000a18:	8041                	srli	s0,s0,0x10
20000a1a:	02f74733          	div	a4,a4,a5
20000a1e:	02e5e5b3          	rem	a1,a1,a4
20000a22:	02f585b3          	mul	a1,a1,a5
20000a26:	67d5                	lui	a5,0x15
20000a28:	55578793          	addi	a5,a5,1365 # 15555 <__RAM_SIZE+0x11555>
20000a2c:	02f585b3          	mul	a1,a1,a5
20000a30:	3e800793          	li	a5,1000
20000a34:	02f5c7b3          	div	a5,a1,a5
20000a38:	c03e                	sw	a5,0(sp)
20000a3a:	200007b7          	lui	a5,0x20000
20000a3e:	37c78793          	addi	a5,a5,892 # 2000037c <rf_common_desc_rx_setfreq>
20000a42:	04f48663          	beq	s1,a5,20000a8e <RADIO_DescInit_Freq+0xaa>
20000a46:	200017b7          	lui	a5,0x20001
20000a4a:	ede7c783          	lbu	a5,-290(a5) # 20000ede <rf_2g4_mgr+0x2>
20000a4e:	85be                	mv	a1,a5
20000a50:	4709                	li	a4,2
20000a52:	00f77363          	bgeu	a4,a5,20000a58 <RADIO_DescInit_Freq+0x74>
20000a56:	4589                	li	a1,2
20000a58:	7d000793          	li	a5,2000
20000a5c:	02f54533          	div	a0,a0,a5
20000a60:	0ff5f593          	zext.b	a1,a1
20000a64:	0ff57513          	zext.b	a0,a0
20000a68:	2a69                	jal	20000c02 <RF_OnChip_Cfg_KVCO_Cal_val>
20000a6a:	4681                	li	a3,0
20000a6c:	4601                	li	a2,0
20000a6e:	4701                	li	a4,0
20000a70:	01441793          	slli	a5,s0,0x14
20000a74:	4582                	lw	a1,0(sp)
20000a76:	8fcd                	or	a5,a5,a1
20000a78:	8f99                	sub	a5,a5,a4
20000a7a:	00d7d7b3          	srl	a5,a5,a3
20000a7e:	8fd1                	or	a5,a5,a2
20000a80:	c09c                	sw	a5,0(s1)
20000a82:	8526                	mv	a0,s1
20000a84:	40b2                	lw	ra,12(sp)
20000a86:	4422                	lw	s0,8(sp)
20000a88:	4492                	lw	s1,4(sp)
20000a8a:	0141                	addi	sp,sp,16
20000a8c:	8082                	ret
20000a8e:	200017b7          	lui	a5,0x20001
20000a92:	ede7c683          	lbu	a3,-290(a5) # 20000ede <rf_2g4_mgr+0x2>
20000a96:	4785                	li	a5,1
20000a98:	00f68963          	beq	a3,a5,20000aaa <RADIO_DescInit_Freq+0xc6>
20000a9c:	4685                	li	a3,1
20000a9e:	80000637          	lui	a2,0x80000
20000aa2:	6755                	lui	a4,0x15
20000aa4:	55570713          	addi	a4,a4,1365 # 15555 <__RAM_SIZE+0x11555>
20000aa8:	b7e1                	j	20000a70 <RADIO_DescInit_Freq+0x8c>
20000aaa:	80000637          	lui	a2,0x80000
20000aae:	0002b737          	lui	a4,0x2b
20000ab2:	aab70713          	addi	a4,a4,-1365 # 2aaab <__RAM_SIZE+0x26aab>
20000ab6:	bf6d                	j	20000a70 <RADIO_DescInit_Freq+0x8c>

20000ab8 <RADIO_CommonDescInit_SetFreq>:
20000ab8:	1151                	addi	sp,sp,-12
20000aba:	c406                	sw	ra,8(sp)
20000abc:	4601                	li	a2,0
20000abe:	371d                	jal	200009e4 <RADIO_DescInit_Freq>
20000ac0:	40a2                	lw	ra,8(sp)
20000ac2:	0131                	addi	sp,sp,12
20000ac4:	8082                	ret

20000ac6 <trigger_gpadc_temp_sampling>:
20000ac6:	1151                	addi	sp,sp,-12
20000ac8:	c406                	sw	ra,8(sp)
20000aca:	c222                	sw	s0,4(sp)
20000acc:	420027b7          	lui	a5,0x42002
20000ad0:	43d8                	lw	a4,4(a5)
20000ad2:	00176713          	ori	a4,a4,1
20000ad6:	c3d8                	sw	a4,4(a5)
20000ad8:	40040437          	lui	s0,0x40040
20000adc:	4709                	li	a4,2
20000ade:	c018                	sw	a4,0(s0)
20000ae0:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000ae4:	00176713          	ori	a4,a4,1
20000ae8:	0ee7a423          	sw	a4,232(a5)
20000aec:	08800793          	li	a5,136
20000af0:	c05c                	sw	a5,4(s0)
20000af2:	6791                	lui	a5,0x4
20000af4:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20000af6:	d03c                	sw	a5,96(s0)
20000af8:	50f00793          	li	a5,1295
20000afc:	d83c                	sw	a5,112(s0)
20000afe:	4511                	li	a0,4
20000b00:	3c81                	jal	20000550 <delay_us>
20000b02:	800047b7          	lui	a5,0x80004
20000b06:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20000b08:	d03c                	sw	a5,96(s0)
20000b0a:	40a2                	lw	ra,8(sp)
20000b0c:	4412                	lw	s0,4(sp)
20000b0e:	0131                	addi	sp,sp,12
20000b10:	8082                	ret

20000b12 <start_await_dma>:
20000b12:	420007b7          	lui	a5,0x42000
20000b16:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20000b1a:	c7c8                	sw	a0,12(a5)
20000b1c:	4705                	li	a4,1
20000b1e:	c398                	sw	a4,0(a5)
20000b20:	42000737          	lui	a4,0x42000
20000b24:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20000b28:	0ff7f793          	zext.b	a5,a5
20000b2c:	dfe5                	beqz	a5,20000b24 <start_await_dma+0x12>
20000b2e:	420007b7          	lui	a5,0x42000
20000b32:	4705                	li	a4,1
20000b34:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000b38:	06e78023          	sb	a4,96(a5)
20000b3c:	8082                	ret

20000b3e <calc_hp_offset_at_curr_temp>:
20000b3e:	1151                	addi	sp,sp,-12
20000b40:	c406                	sw	ra,8(sp)
20000b42:	200017b7          	lui	a5,0x20001
20000b46:	ff87a783          	lw	a5,-8(a5) # 20000ff8 <aon_tick.0>
20000b4a:	cb99                	beqz	a5,20000b60 <calc_hp_offset_at_curr_temp+0x22>
20000b4c:	40000737          	lui	a4,0x40000
20000b50:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20000b54:	8f1d                	sub	a4,a4,a5
20000b56:	000287b7          	lui	a5,0x28
20000b5a:	17ed                	addi	a5,a5,-5 # 27ffb <__RAM_SIZE+0x23ffb>
20000b5c:	08e7f263          	bgeu	a5,a4,20000be0 <calc_hp_offset_at_curr_temp+0xa2>
20000b60:	379d                	jal	20000ac6 <trigger_gpadc_temp_sampling>
20000b62:	4529                	li	a0,10
20000b64:	32f5                	jal	20000550 <delay_us>
20000b66:	400407b7          	lui	a5,0x40040
20000b6a:	57f4                	lw	a3,108(a5)
20000b6c:	200017b7          	lui	a5,0x20001
20000b70:	0107d783          	lhu	a5,16(a5) # 20001010 <gpadc_temp_norm>
20000b74:	3ff7f793          	andi	a5,a5,1023
20000b78:	8e9d                	sub	a3,a3,a5
20000b7a:	41f6d613          	srai	a2,a3,0x1f
20000b7e:	00767793          	andi	a5,a2,7
20000b82:	97b6                	add	a5,a5,a3
20000b84:	878d                	srai	a5,a5,0x3
20000b86:	00d64733          	xor	a4,a2,a3
20000b8a:	8f11                	sub	a4,a4,a2
20000b8c:	8b11                	andi	a4,a4,4
20000b8e:	c319                	beqz	a4,20000b94 <calc_hp_offset_at_curr_temp+0x56>
20000b90:	00166713          	ori	a4,a2,1
20000b94:	973e                	add	a4,a4,a5
20000b96:	00171793          	slli	a5,a4,0x1
20000b9a:	97ba                	add	a5,a5,a4
20000b9c:	078e                	slli	a5,a5,0x3
20000b9e:	97ba                	add	a5,a5,a4
20000ba0:	4629                	li	a2,10
20000ba2:	02c7c6b3          	div	a3,a5,a2
20000ba6:	41f7d593          	srai	a1,a5,0x1f
20000baa:	00f5c733          	xor	a4,a1,a5
20000bae:	8f0d                	sub	a4,a4,a1
20000bb0:	02c76733          	rem	a4,a4,a2
20000bb4:	4591                	li	a1,4
20000bb6:	4601                	li	a2,0
20000bb8:	00e5d663          	bge	a1,a4,20000bc4 <calc_hp_offset_at_curr_temp+0x86>
20000bbc:	41f7d613          	srai	a2,a5,0x1f
20000bc0:	00166613          	ori	a2,a2,1
20000bc4:	00c687b3          	add	a5,a3,a2
20000bc8:	20001737          	lui	a4,0x20001
20000bcc:	00f72623          	sw	a5,12(a4) # 2000100c <g_hp_offset>
20000bd0:	400007b7          	lui	a5,0x40000
20000bd4:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
20000bd8:	200017b7          	lui	a5,0x20001
20000bdc:	fee7ac23          	sw	a4,-8(a5) # 20000ff8 <aon_tick.0>
20000be0:	420027b7          	lui	a5,0x42002
20000be4:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000be8:	9b79                	andi	a4,a4,-2
20000bea:	0ee7a423          	sw	a4,232(a5)
20000bee:	40040737          	lui	a4,0x40040
20000bf2:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
20000bf6:	43d8                	lw	a4,4(a5)
20000bf8:	9b79                	andi	a4,a4,-2
20000bfa:	c3d8                	sw	a4,4(a5)
20000bfc:	40a2                	lw	ra,8(sp)
20000bfe:	0131                	addi	sp,sp,12
20000c00:	8082                	ret

20000c02 <RF_OnChip_Cfg_KVCO_Cal_val>:
20000c02:	1171                	addi	sp,sp,-4
20000c04:	6785                	lui	a5,0x1
20000c06:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
20000c0a:	00f11023          	sh	a5,0(sp)
20000c0e:	4789                	li	a5,2
20000c10:	00f10123          	sb	a5,2(sp)
20000c14:	005c                	addi	a5,sp,4
20000c16:	97ae                	add	a5,a5,a1
20000c18:	ffc78303          	lb	t1,-4(a5)
20000c1c:	47c9                	li	a5,18
20000c1e:	06a7e063          	bltu	a5,a0,20000c7e <RF_OnChip_Cfg_KVCO_Cal_val+0x7c>
20000c22:	47a1                	li	a5,8
20000c24:	4281                	li	t0,0
20000c26:	00a7e863          	bltu	a5,a0,20000c36 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000c2a:	00131793          	slli	a5,t1,0x1
20000c2e:	01879313          	slli	t1,a5,0x18
20000c32:	41835313          	srai	t1,t1,0x18
20000c36:	420016b7          	lui	a3,0x42001
20000c3a:	5290                	lw	a2,32(a3)
20000c3c:	77c1                	lui	a5,0xffff0
20000c3e:	8e7d                	and	a2,a2,a5
20000c40:	00129713          	slli	a4,t0,0x1
20000c44:	005707b3          	add	a5,a4,t0
20000c48:	20001737          	lui	a4,0x20001
20000c4c:	00070713          	mv	a4,a4
20000c50:	973e                	add	a4,a4,a5
20000c52:	972e                	add	a4,a4,a1
20000c54:	00074783          	lbu	a5,0(a4) # 20001000 <g_hp>
20000c58:	20001737          	lui	a4,0x20001
20000c5c:	00c72703          	lw	a4,12(a4) # 2000100c <g_hp_offset>
20000c60:	97ba                	add	a5,a5,a4
20000c62:	979a                	add	a5,a5,t1
20000c64:	20000737          	lui	a4,0x20000
20000c68:	25870713          	addi	a4,a4,600 # 20000258 <g_lp>
20000c6c:	95ba                	add	a1,a1,a4
20000c6e:	0005c703          	lbu	a4,0(a1)
20000c72:	0722                	slli	a4,a4,0x8
20000c74:	8fd9                	or	a5,a5,a4
20000c76:	8fd1                	or	a5,a5,a2
20000c78:	d29c                	sw	a5,32(a3)
20000c7a:	0111                	addi	sp,sp,4
20000c7c:	8082                	ret
20000c7e:	03900793          	li	a5,57
20000c82:	02a7f463          	bgeu	a5,a0,20000caa <RF_OnChip_Cfg_KVCO_Cal_val+0xa8>
20000c86:	04400793          	li	a5,68
20000c8a:	00a7f863          	bgeu	a5,a0,20000c9a <RF_OnChip_Cfg_KVCO_Cal_val+0x98>
20000c8e:	00131793          	slli	a5,t1,0x1
20000c92:	01879313          	slli	t1,a5,0x18
20000c96:	41835313          	srai	t1,t1,0x18
20000c9a:	406007b3          	neg	a5,t1
20000c9e:	01879313          	slli	t1,a5,0x18
20000ca2:	41835313          	srai	t1,t1,0x18
20000ca6:	4289                	li	t0,2
20000ca8:	b779                	j	20000c36 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000caa:	1539                	addi	a0,a0,-18
20000cac:	0ff57513          	zext.b	a0,a0
20000cb0:	47b9                	li	a5,14
20000cb2:	00a7f963          	bgeu	a5,a0,20000cc4 <RF_OnChip_Cfg_KVCO_Cal_val+0xc2>
20000cb6:	47ed                	li	a5,27
20000cb8:	4301                	li	t1,0
20000cba:	4285                	li	t0,1
20000cbc:	f6a7fde3          	bgeu	a5,a0,20000c36 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000cc0:	4289                	li	t0,2
20000cc2:	bf95                	j	20000c36 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000cc4:	4301                	li	t1,0
20000cc6:	4281                	li	t0,0
20000cc8:	b7bd                	j	20000c36 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>

20000cca <RF_OnChip_Corner_Cal_Cfg>:
20000cca:	1151                	addi	sp,sp,-12
20000ccc:	c406                	sw	ra,8(sp)
20000cce:	2aa5                	jal	20000e46 <otp_per_chip_apply>
20000cd0:	40a2                	lw	ra,8(sp)
20000cd2:	0131                	addi	sp,sp,12
20000cd4:	8082                	ret

20000cd6 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20000cd6:	200017b7          	lui	a5,0x20001
20000cda:	ffc7c783          	lbu	a5,-4(a5) # 20000ffc <cur_bw>
20000cde:	00a78663          	beq	a5,a0,20000cea <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20000ce2:	200017b7          	lui	a5,0x20001
20000ce6:	fea78e23          	sb	a0,-4(a5) # 20000ffc <cur_bw>
20000cea:	8082                	ret

20000cec <RF_OnChip_DCOC_Cal_Cfg>:
20000cec:	200017b7          	lui	a5,0x20001
20000cf0:	577d                	li	a4,-1
20000cf2:	fee78e23          	sb	a4,-4(a5) # 20000ffc <cur_bw>
20000cf6:	20001637          	lui	a2,0x20001
20000cfa:	01460613          	addi	a2,a2,20 # 20001014 <rf_rx_abb_bq_dcoc>
20000cfe:	420026b7          	lui	a3,0x42002
20000d02:	02068693          	addi	a3,a3,32 # 42002020 <__StackTop+0x21ffe020>
20000d06:	4701                	li	a4,0
20000d08:	45a5                	li	a1,9
20000d0a:	00065783          	lhu	a5,0(a2)
20000d0e:	0792                	slli	a5,a5,0x4
20000d10:	97ba                	add	a5,a5,a4
20000d12:	c29c                	sw	a5,0(a3)
20000d14:	0705                	addi	a4,a4,1
20000d16:	0609                	addi	a2,a2,2
20000d18:	0691                	addi	a3,a3,4
20000d1a:	feb718e3          	bne	a4,a1,20000d0a <RF_OnChip_DCOC_Cal_Cfg+0x1e>
20000d1e:	8082                	ret

20000d20 <RF_OnChip_RC_Cal_Cfg>:
20000d20:	8082                	ret

20000d22 <RF_OnChip_KVCO_Cal_Cfg>:
20000d22:	8082                	ret

20000d24 <RF_OnChip_Base_Init>:
20000d24:	420027b7          	lui	a5,0x42002
20000d28:	4798                	lw	a4,8(a5)
20000d2a:	fc077713          	andi	a4,a4,-64
20000d2e:	01e76713          	ori	a4,a4,30
20000d32:	c798                	sw	a4,8(a5)
20000d34:	4fd8                	lw	a4,28(a5)
20000d36:	81f77713          	andi	a4,a4,-2017
20000d3a:	78076713          	ori	a4,a4,1920
20000d3e:	cfd8                	sw	a4,28(a5)
20000d40:	420016b7          	lui	a3,0x42001
20000d44:	5298                	lw	a4,32(a3)
20000d46:	ff010637          	lui	a2,0xff010
20000d4a:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
20000d4c:	8f71                	and	a4,a4,a2
20000d4e:	00160637          	lui	a2,0x160
20000d52:	8f51                	or	a4,a4,a2
20000d54:	d298                	sw	a4,32(a3)
20000d56:	43d8                	lw	a4,4(a5)
20000d58:	20076713          	ori	a4,a4,512
20000d5c:	c3d8                	sw	a4,4(a5)
20000d5e:	40000737          	lui	a4,0x40000
20000d62:	4605                	li	a2,1
20000d64:	30c72023          	sw	a2,768(a4) # 40000300 <__StackTop+0x1fffc300>
20000d68:	43d8                	lw	a4,4(a5)
20000d6a:	08076713          	ori	a4,a4,128
20000d6e:	c3d8                	sw	a4,4(a5)
20000d70:	400805b7          	lui	a1,0x40080
20000d74:	1105a703          	lw	a4,272(a1) # 40080110 <__StackTop+0x2007c110>
20000d78:	ff040637          	lui	a2,0xff040
20000d7c:	161d                	addi	a2,a2,-25 # ff03ffe7 <__StackTop+0xdf03bfe7>
20000d7e:	8f71                	and	a4,a4,a2
20000d80:	00d00637          	lui	a2,0xd00
20000d84:	8f51                	or	a4,a4,a2
20000d86:	10e5a823          	sw	a4,272(a1)
20000d8a:	0e07a703          	lw	a4,224(a5) # 420020e0 <__StackTop+0x21ffe0e0>
20000d8e:	1c076713          	ori	a4,a4,448
20000d92:	0ee7a023          	sw	a4,224(a5)
20000d96:	0d47a703          	lw	a4,212(a5)
20000d9a:	6605                	lui	a2,0x1
20000d9c:	80060613          	addi	a2,a2,-2048 # 800 <__STACK_SIZE+0x500>
20000da0:	8f51                	or	a4,a4,a2
20000da2:	0ce7aa23          	sw	a4,212(a5)
20000da6:	07500713          	li	a4,117
20000daa:	10e6ac23          	sw	a4,280(a3) # 42001118 <__StackTop+0x21ffd118>
20000dae:	57b8                	lw	a4,104(a5)
20000db0:	9b41                	andi	a4,a4,-16
20000db2:	00476713          	ori	a4,a4,4
20000db6:	d7b8                	sw	a4,104(a5)
20000db8:	57f8                	lw	a4,108(a5)
20000dba:	9b41                	andi	a4,a4,-16
20000dbc:	00776713          	ori	a4,a4,7
20000dc0:	d7f8                	sw	a4,108(a5)
20000dc2:	5bb8                	lw	a4,112(a5)
20000dc4:	9b41                	andi	a4,a4,-16
20000dc6:	00776713          	ori	a4,a4,7
20000dca:	dbb8                	sw	a4,112(a5)
20000dcc:	5bf8                	lw	a4,116(a5)
20000dce:	9b41                	andi	a4,a4,-16
20000dd0:	00776713          	ori	a4,a4,7
20000dd4:	dbf8                	sw	a4,116(a5)
20000dd6:	5fb8                	lw	a4,120(a5)
20000dd8:	9b41                	andi	a4,a4,-16
20000dda:	00776713          	ori	a4,a4,7
20000dde:	dfb8                	sw	a4,120(a5)
20000de0:	5ff4                	lw	a3,124(a5)
20000de2:	777d                	lui	a4,0xfffff
20000de4:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20000de8:	8ef9                	and	a3,a3,a4
20000dea:	2006e693          	ori	a3,a3,512
20000dee:	dff4                	sw	a3,124(a5)
20000df0:	0807a683          	lw	a3,128(a5)
20000df4:	8ef9                	and	a3,a3,a4
20000df6:	2006e693          	ori	a3,a3,512
20000dfa:	08d7a023          	sw	a3,128(a5)
20000dfe:	0847a683          	lw	a3,132(a5)
20000e02:	8ef9                	and	a3,a3,a4
20000e04:	2006e693          	ori	a3,a3,512
20000e08:	08d7a223          	sw	a3,132(a5)
20000e0c:	0887a683          	lw	a3,136(a5)
20000e10:	8f75                	and	a4,a4,a3
20000e12:	20076713          	ori	a4,a4,512
20000e16:	08e7a423          	sw	a4,136(a5)
20000e1a:	0c87a703          	lw	a4,200(a5)
20000e1e:	8ff77713          	andi	a4,a4,-1793
20000e22:	20076713          	ori	a4,a4,512
20000e26:	0ce7a423          	sw	a4,200(a5)
20000e2a:	0ac7a703          	lw	a4,172(a5)
20000e2e:	eff77713          	andi	a4,a4,-257
20000e32:	0ae7a623          	sw	a4,172(a5)
20000e36:	8082                	ret

20000e38 <RF_OnChip_Cali_Cfg>:
20000e38:	1151                	addi	sp,sp,-12
20000e3a:	c406                	sw	ra,8(sp)
20000e3c:	3579                	jal	20000cca <RF_OnChip_Corner_Cal_Cfg>
20000e3e:	357d                	jal	20000cec <RF_OnChip_DCOC_Cal_Cfg>
20000e40:	40a2                	lw	ra,8(sp)
20000e42:	0131                	addi	sp,sp,12
20000e44:	8082                	ret

20000e46 <otp_per_chip_apply>:
20000e46:	40080637          	lui	a2,0x40080
20000e4a:	10462703          	lw	a4,260(a2) # 40080104 <__StackTop+0x2007c104>
20000e4e:	fffc27b7          	lui	a5,0xfffc2
20000e52:	079d                	addi	a5,a5,7 # fffc2007 <__StackTop+0xdffbe007>
20000e54:	8f7d                	and	a4,a4,a5
20000e56:	200017b7          	lui	a5,0x20001
20000e5a:	02d7c783          	lbu	a5,45(a5) # 2000102d <rf_aon_dig_core_vc>
20000e5e:	078e                	slli	a5,a5,0x3
20000e60:	200016b7          	lui	a3,0x20001
20000e64:	02b6c683          	lbu	a3,43(a3) # 2000102b <rf_aon_adda_vc>
20000e68:	06a2                	slli	a3,a3,0x8
20000e6a:	8fd5                	or	a5,a5,a3
20000e6c:	200016b7          	lui	a3,0x20001
20000e70:	02a6c683          	lbu	a3,42(a3) # 2000102a <aon_rg_bg_vref_trim>
20000e74:	06ba                	slli	a3,a3,0xe
20000e76:	8fd5                	or	a5,a5,a3
20000e78:	8fd9                	or	a5,a5,a4
20000e7a:	10f62223          	sw	a5,260(a2)
20000e7e:	42002637          	lui	a2,0x42002
20000e82:	460c                	lw	a1,8(a2)
20000e84:	800807b7          	lui	a5,0x80080
20000e88:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20000e8c:	8dfd                	and	a1,a1,a5
20000e8e:	200017b7          	lui	a5,0x20001
20000e92:	02f7c683          	lbu	a3,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
20000e96:	00168713          	addi	a4,a3,1
20000e9a:	200017b7          	lui	a5,0x20001
20000e9e:	02e7c783          	lbu	a5,46(a5) # 2000102e <rf_bg_vtrim>
20000ea2:	07ee                	slli	a5,a5,0x1b
20000ea4:	069e                	slli	a3,a3,0x7
20000ea6:	8fd5                	or	a5,a5,a3
20000ea8:	01371693          	slli	a3,a4,0x13
20000eac:	8fd5                	or	a5,a5,a3
20000eae:	075e                	slli	a4,a4,0x17
20000eb0:	8fd9                	or	a5,a5,a4
20000eb2:	8fcd                	or	a5,a5,a1
20000eb4:	c61c                	sw	a5,8(a2)
20000eb6:	8082                	ret
