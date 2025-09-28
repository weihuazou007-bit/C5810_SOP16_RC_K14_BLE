
.//Obj/24g_data_xfer_slp.elf:     file format elf32-littleriscv


Disassembly of section .text:

1f800000 <reset_handler>:
1f800000:	00000093          	li	ra,0
1f800004:	8106                	mv	sp,ra
1f800006:	8186                	mv	gp,ra
1f800008:	8206                	mv	tp,ra
1f80000a:	8286                	mv	t0,ra
1f80000c:	8306                	mv	t1,ra
1f80000e:	8386                	mv	t2,ra
1f800010:	8406                	mv	s0,ra
1f800012:	8486                	mv	s1,ra
1f800014:	8506                	mv	a0,ra
1f800016:	8586                	mv	a1,ra
1f800018:	8606                	mv	a2,ra
1f80001a:	8686                	mv	a3,ra
1f80001c:	8706                	mv	a4,ra
1f80001e:	8786                	mv	a5,ra
1f800020:	00800517          	auipc	a0,0x800
1f800024:	6a050513          	addi	a0,a0,1696 # 200006c0 <trap_handler>
1f800028:	00356513          	ori	a0,a0,3
1f80002c:	30551073          	csrw	mtvec,a0
1f800030:	00800517          	auipc	a0,0x800
1f800034:	fd050513          	addi	a0,a0,-48 # 20000000 <__VECTOR_TABLE>
1f800038:	30751073          	csrw	mtvt,a0
1f80003c:	00804117          	auipc	sp,0x804
1f800040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
1f800044:	34011073          	csrw	mscratch,sp
1f800048:	6ca010ef          	jal	1f801712 <sys_entry>

1f80004c <__exit>:
1f80004c:	a001                	j	1f80004c <__exit>

1f80004e <app_check_sum>:
    0x0C, 0xAA,                 // 长度，类型   
    0x78, 0x9F, 0x04, 0x43, 0x08,0x99, 0xAA ,0xBB,0xCC,0xDD,0xEE// 第13位开始数据
};
//CRC: 1 byte
uint8_t app_check_sum(uint8_t *buf, int len) // 获取校验和
{
1f80004e:	86aa                	mv	a3,a0
    uint8_t i;
    uint8_t sum = 0;

    for (i = 0; i < len; i++)
1f800050:	02b05163          	blez	a1,1f800072 <app_check_sum+0x24>
    uint8_t sum = 0;
1f800054:	4501                	li	a0,0
    for (i = 0; i < len; i++)
1f800056:	4781                	li	a5,0
    {
        sum += buf[i]; // sum=sum+buf[i];
1f800058:	00f68733          	add	a4,a3,a5
1f80005c:	00074703          	lbu	a4,0(a4)
1f800060:	953a                	add	a0,a0,a4
1f800062:	0ff57513          	zext.b	a0,a0
    for (i = 0; i < len; i++)
1f800066:	0785                	addi	a5,a5,1
1f800068:	0ff7f793          	zext.b	a5,a5
1f80006c:	feb7c6e3          	blt	a5,a1,1f800058 <app_check_sum+0xa>
1f800070:	8082                	ret
    uint8_t sum = 0;
1f800072:	4501                	li	a0,0
    }
    return (sum);
}
1f800074:	8082                	ret

1f800076 <app_tx_packet_fixed_frames>:

    return 0; //not wakeup fully
}
void app_tx_packet_fixed_frames(void)
{
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER1] = APP_PKT_HEADER1;
1f800076:	20000737          	lui	a4,0x20000
1f80007a:	0d870713          	addi	a4,a4,216 # 200000d8 <g_app_rf_pkt_buf>
1f80007e:	05500793          	li	a5,85
1f800082:	00f706a3          	sb	a5,13(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER2] = APP_PKT_HEADER2;
1f800086:	faa00793          	li	a5,-86
1f80008a:	00f70723          	sb	a5,14(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR3] = REG_RD(ROLLING_CODE_ADDR4);
1f80008e:	1f8047b7          	lui	a5,0x1f804
1f800092:	f177c683          	lbu	a3,-233(a5) # 1f803f17 <__etext+0x133f>
1f800096:	f187c603          	lbu	a2,-232(a5)
1f80009a:	f197c603          	lbu	a2,-231(a5)
1f80009e:	f1a7c603          	lbu	a2,-230(a5)
1f8000a2:	00d707a3          	sb	a3,15(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR2] = REG_RD(ROLLING_CODE_ADDR3);
1f8000a6:	f167d683          	lhu	a3,-234(a5)
1f8000aa:	f187d603          	lhu	a2,-232(a5)
1f8000ae:	00d70823          	sb	a3,16(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR1] = REG_RD(ROLLING_CODE_ADDR2);
1f8000b2:	f157c683          	lbu	a3,-235(a5)
1f8000b6:	f167c603          	lbu	a2,-234(a5)
1f8000ba:	f177c603          	lbu	a2,-233(a5)
1f8000be:	f187c603          	lbu	a2,-232(a5)
1f8000c2:	00d708a3          	sb	a3,17(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR0] = REG_RD(ROLLING_CODE_ADDR1);
1f8000c6:	f147a783          	lw	a5,-236(a5)
1f8000ca:	00f70923          	sb	a5,18(a4)
}
1f8000ce:	8082                	ret

1f8000d0 <test_tx_packet>:

void test_tx_packet(void)
{
1f8000d0:	1161                	addi	sp,sp,-8
1f8000d2:	c206                	sw	ra,4(sp)
1f8000d4:	c022                	sw	s0,0(sp)
    app_tx_packet_fixed_frames();
1f8000d6:	3745                	jal	1f800076 <app_tx_packet_fixed_frames>
    switch (g_key_scan_value.value)
1f8000d8:	200017b7          	lui	a5,0x20001
1f8000dc:	27c7a783          	lw	a5,636(a5) # 2000127c <g_key_scan_value>
1f8000e0:	08000713          	li	a4,128
1f8000e4:	3ee78963          	beq	a5,a4,1f8004d6 <test_tx_packet+0x406>
1f8000e8:	06f76563          	bltu	a4,a5,1f800152 <test_tx_packet+0x82>
1f8000ec:	02000713          	li	a4,32
1f8000f0:	00f76e63          	bltu	a4,a5,1f80010c <test_tx_packet+0x3c>
1f8000f4:	14078563          	beqz	a5,1f80023e <test_tx_packet+0x16e>
1f8000f8:	14f76363          	bltu	a4,a5,1f80023e <test_tx_packet+0x16e>
1f8000fc:	078a                	slli	a5,a5,0x2
1f8000fe:	1f803737          	lui	a4,0x1f803
1f800102:	8dc70713          	addi	a4,a4,-1828 # 1f8028dc <memset+0x14>
1f800106:	97ba                	add	a5,a5,a4
1f800108:	439c                	lw	a5,0(a5)
1f80010a:	8782                	jr	a5
1f80010c:	04000713          	li	a4,64
1f800110:	12e79763          	bne	a5,a4,1f80023e <test_tx_packet+0x16e>
            g_app_seq_num++;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S7://组1开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1对码键值
1f800114:	200017b7          	lui	a5,0x20001
1f800118:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80011c:	09500713          	li	a4,149
1f800120:	32f77c63          	bgeu	a4,a5,1f800458 <test_tx_packet+0x388>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_MATCH_ID;
1f800124:	200007b7          	lui	a5,0x20000
1f800128:	fc600713          	li	a4,-58
1f80012c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800130:	20001737          	lui	a4,0x20001
1f800134:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800138:	0785                	addi	a5,a5,1
1f80013a:	26f70823          	sb	a5,624(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_1;//组1开
1f80013e:	4785                	li	a5,1
1f800140:	20001737          	lui	a4,0x20001
1f800144:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800148:	20000737          	lui	a4,0x20000
1f80014c:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800150:	a0fd                	j	1f80023e <test_tx_packet+0x16e>
    switch (g_key_scan_value.value)
1f800152:	80078713          	addi	a4,a5,-2048
1f800156:	32070163          	beqz	a4,1f800478 <test_tx_packet+0x3a8>
1f80015a:	6705                	lui	a4,0x1
1f80015c:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
1f800160:	04f76d63          	bltu	a4,a5,1f8001ba <test_tx_packet+0xea>
1f800164:	20000713          	li	a4,512
1f800168:	46e78563          	beq	a5,a4,1f8005d2 <test_tx_packet+0x502>
1f80016c:	40000713          	li	a4,1024
1f800170:	4ce78063          	beq	a5,a4,1f800630 <test_tx_packet+0x560>
1f800174:	10000713          	li	a4,256
1f800178:	0ce79363          	bne	a5,a4,1f80023e <test_tx_packet+0x16e>
        }
        group_temp = LED_CMD_GROUP_2;//组2关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S9://组3开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3对码键值
1f80017c:	200017b7          	lui	a5,0x20001
1f800180:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f800184:	09500713          	li	a4,149
1f800188:	40f77563          	bgeu	a4,a5,1f800592 <test_tx_packet+0x4c2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_MATCH_ID;
1f80018c:	200007b7          	lui	a5,0x20000
1f800190:	fca00713          	li	a4,-54
1f800194:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800198:	20001737          	lui	a4,0x20001
1f80019c:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8001a0:	0785                	addi	a5,a5,1
1f8001a2:	26f70823          	sb	a5,624(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_3;//组3开
1f8001a6:	478d                	li	a5,3
1f8001a8:	20001737          	lui	a4,0x20001
1f8001ac:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8001b0:	20000737          	lui	a4,0x20000
1f8001b4:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f8001b8:	a059                	j	1f80023e <test_tx_packet+0x16e>
    switch (g_key_scan_value.value)
1f8001ba:	6705                	lui	a4,0x1
1f8001bc:	36e78c63          	beq	a5,a4,1f800534 <test_tx_packet+0x464>
1f8001c0:	6709                	lui	a4,0x2
1f8001c2:	06e79e63          	bne	a5,a4,1f80023e <test_tx_packet+0x16e>
    case KEY_S14://组3关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3清码键值
1f8001c6:	200017b7          	lui	a5,0x20001
1f8001ca:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f8001ce:	09500713          	li	a4,149
1f8001d2:	3ef77063          	bgeu	a4,a5,1f8005b2 <test_tx_packet+0x4e2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_CLEAR_ID;
1f8001d6:	200007b7          	lui	a5,0x20000
1f8001da:	fcb00713          	li	a4,-53
1f8001de:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8001e2:	20001737          	lui	a4,0x20001
1f8001e6:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8001ea:	0785                	addi	a5,a5,1
1f8001ec:	26f70823          	sb	a5,624(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
            g_app_seq_num++;
        }
        group_temp = LED_CMD_GROUP_3;//组3关
1f8001f0:	478d                	li	a5,3
1f8001f2:	20001737          	lui	a4,0x20001
1f8001f6:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8001fa:	20000737          	lui	a4,0x20000
1f8001fe:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800202:	a835                	j	1f80023e <test_tx_packet+0x16e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) // 20ms*150=3s-对码键值
1f800204:	200017b7          	lui	a5,0x20001
1f800208:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80020c:	09500713          	li	a4,149
1f800210:	06f77063          	bgeu	a4,a5,1f800270 <test_tx_packet+0x1a0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_MATCH_ID;
1f800214:	200007b7          	lui	a5,0x20000
1f800218:	fc000713          	li	a4,-64
1f80021c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800220:	20001737          	lui	a4,0x20001
1f800224:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800228:	0785                	addi	a5,a5,1
1f80022a:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_ALL;//总开的组号控制
1f80022e:	200017b7          	lui	a5,0x20001
1f800232:	260788a3          	sb	zero,625(a5) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800236:	200007b7          	lui	a5,0x20000
1f80023a:	0e0785a3          	sb	zero,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;

    default:
        break;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_CNT] = g_key_scan_value.pressed_cnt; // 按键按下次数
1f80023e:	20000437          	lui	s0,0x20000
1f800242:	0d840413          	addi	s0,s0,216 # 200000d8 <g_app_rf_pkt_buf>
1f800246:	200017b7          	lui	a5,0x20001
1f80024a:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80024e:	00f40aa3          	sb	a5,21(s0)
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列号
1f800252:	200017b7          	lui	a5,0x20001
1f800256:	2707c783          	lbu	a5,624(a5) # 20001270 <g_app_seq_num>
1f80025a:	00f40b23          	sb	a5,22(s0)
    //计算校验和
    g_app_rf_pkt_buf[RF_PKT_ID_CHKSUM] = app_check_sum(g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf) - 1);
1f80025e:	45dd                	li	a1,23
1f800260:	8522                	mv	a0,s0
1f800262:	33f5                	jal	1f80004e <app_check_sum>
1f800264:	00a40ba3          	sb	a0,23(s0)
}
1f800268:	4092                	lw	ra,4(sp)
1f80026a:	4402                	lw	s0,0(sp)
1f80026c:	0121                	addi	sp,sp,8
1f80026e:	8082                	ret
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-开灯键值
1f800270:	4709                	li	a4,2
1f800272:	fae79ee3          	bne	a5,a4,1f80022e <test_tx_packet+0x15e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_ON;
1f800276:	200007b7          	lui	a5,0x20000
1f80027a:	0e078623          	sb	zero,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80027e:	20001737          	lui	a4,0x20001
1f800282:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800286:	0785                	addi	a5,a5,1
1f800288:	26f70823          	sb	a5,624(a4)
1f80028c:	b74d                	j	1f80022e <test_tx_packet+0x15e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-清码键值
1f80028e:	200017b7          	lui	a5,0x20001
1f800292:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f800296:	09500713          	li	a4,149
1f80029a:	02f77863          	bgeu	a4,a5,1f8002ca <test_tx_packet+0x1fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_CLEAR_ID;
1f80029e:	200007b7          	lui	a5,0x20000
1f8002a2:	fc100713          	li	a4,-63
1f8002a6:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002aa:	20001737          	lui	a4,0x20001
1f8002ae:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8002b2:	0785                	addi	a5,a5,1
1f8002b4:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_ALL;//总关的组号控制
1f8002b8:	200017b7          	lui	a5,0x20001
1f8002bc:	260788a3          	sb	zero,625(a5) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8002c0:	200007b7          	lui	a5,0x20000
1f8002c4:	0e0785a3          	sb	zero,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f8002c8:	bf9d                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-关灯键值
1f8002ca:	4709                	li	a4,2
1f8002cc:	fee796e3          	bne	a5,a4,1f8002b8 <test_tx_packet+0x1e8>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_OFF;
1f8002d0:	200007b7          	lui	a5,0x20000
1f8002d4:	4705                	li	a4,1
1f8002d6:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002da:	20001737          	lui	a4,0x20001
1f8002de:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8002e2:	0785                	addi	a5,a5,1
1f8002e4:	26f70823          	sb	a5,624(a4)
1f8002e8:	bfc1                	j	1f8002b8 <test_tx_packet+0x1e8>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f8002ea:	200017b7          	lui	a5,0x20001
1f8002ee:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f8002f2:	09500713          	li	a4,149
1f8002f6:	02f77863          	bgeu	a4,a5,1f800326 <test_tx_packet+0x256>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_LONG;
1f8002fa:	200007b7          	lui	a5,0x20000
1f8002fe:	04200713          	li	a4,66
1f800302:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800306:	20001737          	lui	a4,0x20001
1f80030a:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f80030e:	0785                	addi	a5,a5,1
1f800310:	26f70823          	sb	a5,624(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800314:	200017b7          	lui	a5,0x20001
1f800318:	2717c703          	lbu	a4,625(a5) # 20001271 <group_temp>
1f80031c:	200007b7          	lui	a5,0x20000
1f800320:	0ee785a3          	sb	a4,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800324:	bf29                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f800326:	4709                	li	a4,2
1f800328:	fee796e3          	bne	a5,a4,1f800314 <test_tx_packet+0x244>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_SHORT;
1f80032c:	200007b7          	lui	a5,0x20000
1f800330:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800334:	20001737          	lui	a4,0x20001
1f800338:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f80033c:	0785                	addi	a5,a5,1
1f80033e:	26f70823          	sb	a5,624(a4)
1f800342:	bfc9                	j	1f800314 <test_tx_packet+0x244>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f800344:	200017b7          	lui	a5,0x20001
1f800348:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80034c:	09500713          	li	a4,149
1f800350:	02f77863          	bgeu	a4,a5,1f800380 <test_tx_packet+0x2b0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_LONG;
1f800354:	200007b7          	lui	a5,0x20000
1f800358:	04500713          	li	a4,69
1f80035c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800360:	20001737          	lui	a4,0x20001
1f800364:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800368:	0785                	addi	a5,a5,1
1f80036a:	26f70823          	sb	a5,624(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80036e:	200017b7          	lui	a5,0x20001
1f800372:	2717c703          	lbu	a4,625(a5) # 20001271 <group_temp>
1f800376:	200007b7          	lui	a5,0x20000
1f80037a:	0ee785a3          	sb	a4,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f80037e:	b5c1                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f800380:	4709                	li	a4,2
1f800382:	fee796e3          	bne	a5,a4,1f80036e <test_tx_packet+0x29e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_SHORT;
1f800386:	200007b7          	lui	a5,0x20000
1f80038a:	4715                	li	a4,5
1f80038c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800390:	20001737          	lui	a4,0x20001
1f800394:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800398:	0785                	addi	a5,a5,1
1f80039a:	26f70823          	sb	a5,624(a4)
1f80039e:	bfc1                	j	1f80036e <test_tx_packet+0x29e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f8003a0:	200017b7          	lui	a5,0x20001
1f8003a4:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f8003a8:	09500713          	li	a4,149
1f8003ac:	02f77863          	bgeu	a4,a5,1f8003dc <test_tx_packet+0x30c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_LONG;
1f8003b0:	200007b7          	lui	a5,0x20000
1f8003b4:	04400713          	li	a4,68
1f8003b8:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003bc:	20001737          	lui	a4,0x20001
1f8003c0:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8003c4:	0785                	addi	a5,a5,1
1f8003c6:	26f70823          	sb	a5,624(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8003ca:	200017b7          	lui	a5,0x20001
1f8003ce:	2717c703          	lbu	a4,625(a5) # 20001271 <group_temp>
1f8003d2:	200007b7          	lui	a5,0x20000
1f8003d6:	0ee785a3          	sb	a4,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f8003da:	b595                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f8003dc:	4709                	li	a4,2
1f8003de:	fee796e3          	bne	a5,a4,1f8003ca <test_tx_packet+0x2fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_SHORT;
1f8003e2:	200007b7          	lui	a5,0x20000
1f8003e6:	4711                	li	a4,4
1f8003e8:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003ec:	20001737          	lui	a4,0x20001
1f8003f0:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8003f4:	0785                	addi	a5,a5,1
1f8003f6:	26f70823          	sb	a5,624(a4)
1f8003fa:	bfc1                	j	1f8003ca <test_tx_packet+0x2fa>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS)
1f8003fc:	200017b7          	lui	a5,0x20001
1f800400:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f800404:	09500713          	li	a4,149
1f800408:	02f77863          	bgeu	a4,a5,1f800438 <test_tx_packet+0x368>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_LONG;
1f80040c:	200007b7          	lui	a5,0x20000
1f800410:	04300713          	li	a4,67
1f800414:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800418:	20001737          	lui	a4,0x20001
1f80041c:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800420:	0785                	addi	a5,a5,1
1f800422:	26f70823          	sb	a5,624(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800426:	200017b7          	lui	a5,0x20001
1f80042a:	2717c703          	lbu	a4,625(a5) # 20001271 <group_temp>
1f80042e:	200007b7          	lui	a5,0x20000
1f800432:	0ee785a3          	sb	a4,235(a5) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800436:	b521                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS)
1f800438:	4709                	li	a4,2
1f80043a:	fee796e3          	bne	a5,a4,1f800426 <test_tx_packet+0x356>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
1f80043e:	200007b7          	lui	a5,0x20000
1f800442:	470d                	li	a4,3
1f800444:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800448:	20001737          	lui	a4,0x20001
1f80044c:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800450:	0785                	addi	a5,a5,1
1f800452:	26f70823          	sb	a5,624(a4)
1f800456:	bfc1                	j	1f800426 <test_tx_packet+0x356>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
1f800458:	4709                	li	a4,2
1f80045a:	cee792e3          	bne	a5,a4,1f80013e <test_tx_packet+0x6e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
1f80045e:	200007b7          	lui	a5,0x20000
1f800462:	4719                	li	a4,6
1f800464:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800468:	20001737          	lui	a4,0x20001
1f80046c:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800470:	0785                	addi	a5,a5,1
1f800472:	26f70823          	sb	a5,624(a4)
1f800476:	b1e1                	j	1f80013e <test_tx_packet+0x6e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1清码键值
1f800478:	200017b7          	lui	a5,0x20001
1f80047c:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f800480:	09500713          	li	a4,149
1f800484:	02f77963          	bgeu	a4,a5,1f8004b6 <test_tx_packet+0x3e6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_CLEAR_ID;
1f800488:	200007b7          	lui	a5,0x20000
1f80048c:	fc700713          	li	a4,-57
1f800490:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800494:	20001737          	lui	a4,0x20001
1f800498:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f80049c:	0785                	addi	a5,a5,1
1f80049e:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_1;//组1关
1f8004a2:	4785                	li	a5,1
1f8004a4:	20001737          	lui	a4,0x20001
1f8004a8:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8004ac:	20000737          	lui	a4,0x20000
1f8004b0:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;  
1f8004b4:	b369                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1关键值
1f8004b6:	4709                	li	a4,2
1f8004b8:	fee795e3          	bne	a5,a4,1f8004a2 <test_tx_packet+0x3d2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_OFF;
1f8004bc:	200007b7          	lui	a5,0x20000
1f8004c0:	471d                	li	a4,7
1f8004c2:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004c6:	20001737          	lui	a4,0x20001
1f8004ca:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8004ce:	0785                	addi	a5,a5,1
1f8004d0:	26f70823          	sb	a5,624(a4)
1f8004d4:	b7f9                	j	1f8004a2 <test_tx_packet+0x3d2>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
1f8004d6:	200017b7          	lui	a5,0x20001
1f8004da:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f8004de:	09500713          	li	a4,149
1f8004e2:	02f77963          	bgeu	a4,a5,1f800514 <test_tx_packet+0x444>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
1f8004e6:	200007b7          	lui	a5,0x20000
1f8004ea:	fc800713          	li	a4,-56
1f8004ee:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004f2:	20001737          	lui	a4,0x20001
1f8004f6:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8004fa:	0785                	addi	a5,a5,1
1f8004fc:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_2;//组2开
1f800500:	4789                	li	a5,2
1f800502:	20001737          	lui	a4,0x20001
1f800506:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80050a:	20000737          	lui	a4,0x20000
1f80050e:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800512:	b335                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
1f800514:	4709                	li	a4,2
1f800516:	fee795e3          	bne	a5,a4,1f800500 <test_tx_packet+0x430>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
1f80051a:	200007b7          	lui	a5,0x20000
1f80051e:	4721                	li	a4,8
1f800520:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800524:	20001737          	lui	a4,0x20001
1f800528:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f80052c:	0785                	addi	a5,a5,1
1f80052e:	26f70823          	sb	a5,624(a4)
1f800532:	b7f9                	j	1f800500 <test_tx_packet+0x430>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
1f800534:	200017b7          	lui	a5,0x20001
1f800538:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80053c:	09500713          	li	a4,149
1f800540:	02f77963          	bgeu	a4,a5,1f800572 <test_tx_packet+0x4a2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
1f800544:	200007b7          	lui	a5,0x20000
1f800548:	fc900713          	li	a4,-55
1f80054c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800550:	20001737          	lui	a4,0x20001
1f800554:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800558:	0785                	addi	a5,a5,1
1f80055a:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_2;//组2关
1f80055e:	4789                	li	a5,2
1f800560:	20001737          	lui	a4,0x20001
1f800564:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800568:	20000737          	lui	a4,0x20000
1f80056c:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f800570:	b1f9                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
1f800572:	4709                	li	a4,2
1f800574:	fee795e3          	bne	a5,a4,1f80055e <test_tx_packet+0x48e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
1f800578:	200007b7          	lui	a5,0x20000
1f80057c:	4725                	li	a4,9
1f80057e:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800582:	20001737          	lui	a4,0x20001
1f800586:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f80058a:	0785                	addi	a5,a5,1
1f80058c:	26f70823          	sb	a5,624(a4)
1f800590:	b7f9                	j	1f80055e <test_tx_packet+0x48e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
1f800592:	4709                	li	a4,2
1f800594:	c0e799e3          	bne	a5,a4,1f8001a6 <test_tx_packet+0xd6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
1f800598:	200007b7          	lui	a5,0x20000
1f80059c:	4729                	li	a4,10
1f80059e:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005a2:	20001737          	lui	a4,0x20001
1f8005a6:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8005aa:	0785                	addi	a5,a5,1
1f8005ac:	26f70823          	sb	a5,624(a4)
1f8005b0:	bedd                	j	1f8001a6 <test_tx_packet+0xd6>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
1f8005b2:	4709                	li	a4,2
1f8005b4:	c2e79ee3          	bne	a5,a4,1f8001f0 <test_tx_packet+0x120>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
1f8005b8:	200007b7          	lui	a5,0x20000
1f8005bc:	472d                	li	a4,11
1f8005be:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005c2:	20001737          	lui	a4,0x20001
1f8005c6:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8005ca:	0785                	addi	a5,a5,1
1f8005cc:	26f70823          	sb	a5,624(a4)
1f8005d0:	b105                	j	1f8001f0 <test_tx_packet+0x120>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
1f8005d2:	200017b7          	lui	a5,0x20001
1f8005d6:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f8005da:	09500713          	li	a4,149
1f8005de:	02f77963          	bgeu	a4,a5,1f800610 <test_tx_packet+0x540>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
1f8005e2:	200007b7          	lui	a5,0x20000
1f8005e6:	fcc00713          	li	a4,-52
1f8005ea:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005ee:	20001737          	lui	a4,0x20001
1f8005f2:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f8005f6:	0785                	addi	a5,a5,1
1f8005f8:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_4;//组4开
1f8005fc:	4791                	li	a5,4
1f8005fe:	20001737          	lui	a4,0x20001
1f800602:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800606:	20000737          	lui	a4,0x20000
1f80060a:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f80060e:	b905                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
1f800610:	4709                	li	a4,2
1f800612:	fee795e3          	bne	a5,a4,1f8005fc <test_tx_packet+0x52c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
1f800616:	200007b7          	lui	a5,0x20000
1f80061a:	4731                	li	a4,12
1f80061c:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800620:	20001737          	lui	a4,0x20001
1f800624:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800628:	0785                	addi	a5,a5,1
1f80062a:	26f70823          	sb	a5,624(a4)
1f80062e:	b7f9                	j	1f8005fc <test_tx_packet+0x52c>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
1f800630:	200017b7          	lui	a5,0x20001
1f800634:	2847d783          	lhu	a5,644(a5) # 20001284 <g_key_scan_value+0x8>
1f800638:	09500713          	li	a4,149
1f80063c:	02f77963          	bgeu	a4,a5,1f80066e <test_tx_packet+0x59e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
1f800640:	200007b7          	lui	a5,0x20000
1f800644:	fcd00713          	li	a4,-51
1f800648:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80064c:	20001737          	lui	a4,0x20001
1f800650:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800654:	0785                	addi	a5,a5,1
1f800656:	26f70823          	sb	a5,624(a4)
        group_temp = LED_CMD_GROUP_4;//组4关    
1f80065a:	4791                	li	a5,4
1f80065c:	20001737          	lui	a4,0x20001
1f800660:	26f708a3          	sb	a5,625(a4) # 20001271 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800664:	20000737          	lui	a4,0x20000
1f800668:	0ef705a3          	sb	a5,235(a4) # 200000eb <g_app_rf_pkt_buf+0x13>
        break;
1f80066c:	bec9                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
1f80066e:	4709                	li	a4,2
1f800670:	fee795e3          	bne	a5,a4,1f80065a <test_tx_packet+0x58a>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
1f800674:	200007b7          	lui	a5,0x20000
1f800678:	4735                	li	a4,13
1f80067a:	0ee78623          	sb	a4,236(a5) # 200000ec <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80067e:	20001737          	lui	a4,0x20001
1f800682:	27074783          	lbu	a5,624(a4) # 20001270 <g_app_seq_num>
1f800686:	0785                	addi	a5,a5,1
1f800688:	26f70823          	sb	a5,624(a4)
1f80068c:	b7f9                	j	1f80065a <test_tx_packet+0x58a>

1f80068e <main>:

int main(void)
{
1f80068e:	7139                	addi	sp,sp,-64
1f800690:	de06                	sw	ra,60(sp)
1f800692:	dc22                	sw	s0,56(sp)
1f800694:	da26                	sw	s1,52(sp)
    omw_dbg_init();
1f800696:	06b000ef          	jal	1f800f00 <omw_dbg_init>
    omw_rf_init();
1f80069a:	502010ef          	jal	1f801b9c <omw_rf_init>

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
1f80069e:	03200613          	li	a2,50
1f8006a2:	4581                	li	a1,0
1f8006a4:	00210513          	addi	a0,sp,2
1f8006a8:	220020ef          	jal	1f8028c8 <memset>
1f8006ac:	02600793          	li	a5,38
1f8006b0:	00f11023          	sh	a5,0(sp)
1f8006b4:	4405                	li	s0,1
1f8006b6:	008101a3          	sb	s0,3(sp)
1f8006ba:	8e89c7b7          	lui	a5,0x8e89c
1f8006be:	ed678793          	addi	a5,a5,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
1f8006c2:	c23e                	sw	a5,4(sp)
1f8006c4:	4791                	li	a5,4
1f8006c6:	00f10623          	sb	a5,12(sp)
1f8006ca:	05000793          	li	a5,80
1f8006ce:	00f10723          	sb	a5,14(sp)
1f8006d2:	02500793          	li	a5,37
1f8006d6:	00f10823          	sb	a5,16(sp)
1f8006da:	00810923          	sb	s0,18(sp)
1f8006de:	478d                	li	a5,3
1f8006e0:	00f109a3          	sb	a5,19(sp)
1f8006e4:	005557b7          	lui	a5,0x555
1f8006e8:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
1f8006ec:	ca3e                	sw	a5,20(sp)
1f8006ee:	010007b7          	lui	a5,0x1000
1f8006f2:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
1f8006f6:	cc3e                	sw	a5,24(sp)
1f8006f8:	47e1                	li	a5,24
1f8006fa:	00f11f23          	sh	a5,30(sp)
		
    };
    /**BLE广播信道为37，38，39
	 *对应的channel为38，62，116
	  以tx_data为例：omw_svc_2g4_tx_data()**/
    omw_svc_2g4_init(&tmp_rf_cfg);
1f8006fe:	850a                	mv	a0,sp
1f800700:	42a010ef          	jal	1f801b2a <omw_svc_2g4_init>

    omw_rf_set_tx_power(10);   // 0 dbm, int: -25 ~ 12
1f800704:	4529                	li	a0,10
1f800706:	48a010ef          	jal	1f801b90 <omw_rf_set_tx_power>

    RF_2G4_PrepareStart();
1f80070a:	130010ef          	jal	1f80183a <RF_2G4_PrepareStart>
    RF_2G4_UpdateDesc_TxPkt();
1f80070e:	2c8010ef          	jal	1f8019d6 <RF_2G4_UpdateDesc_TxPkt>
    RF_2G4_UpdateDesc_RxPkt();
1f800712:	380010ef          	jal	1f801a92 <RF_2G4_UpdateDesc_RxPkt>

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;
1f800716:	400807b7          	lui	a5,0x40080
1f80071a:	07a00713          	li	a4,122
1f80071e:	00e78023          	sb	a4,0(a5) # 40080000 <__StackTop+0x2007c000>

    omw_svc_2g4_en_whiten_tx(1);
1f800722:	8522                	mv	a0,s0
1f800724:	00800097          	auipc	ra,0x800
1f800728:	322080e7          	jalr	802(ra) # 20000a46 <omw_svc_2g4_en_whiten_tx>
    omw_svc_2g4_en_whiten_rx(1);
1f80072c:	8522                	mv	a0,s0
1f80072e:	00800097          	auipc	ra,0x800
1f800732:	33e080e7          	jalr	830(ra) # 20000a6c <omw_svc_2g4_en_whiten_rx>
    hc_gpio_init();
1f800736:	033000ef          	jal	1f800f68 <hc_gpio_init>
	hc_Timer_init();
1f80073a:	0fd000ef          	jal	1f801036 <hc_Timer_init>
    omw_sleep_set_sleep_len(SLEEP_ELAPSE);
1f80073e:	557d                	li	a0,-1
1f800740:	00801097          	auipc	ra,0x801
1f800744:	8ca080e7          	jalr	-1846(ra) # 2000100a <omw_sleep_set_sleep_len>
    omw_svc_2g4_set_idle(); // 2.4G进入idle模式
1f800748:	00800097          	auipc	ra,0x800
1f80074c:	34a080e7          	jalr	842(ra) # 20000a92 <omw_svc_2g4_set_idle>
	omw_wdt_en(ENABLE);
1f800750:	8522                	mv	a0,s0
1f800752:	339000ef          	jal	1f80128a <omw_wdt_en>

    tx_ble_adv_data_buf[2] = REG_RD(ROLLING_CODE_ADDR6);
1f800756:	1f8047b7          	lui	a5,0x1f804
1f80075a:	f197c683          	lbu	a3,-231(a5) # 1f803f19 <__etext+0x1341>
1f80075e:	f1a7c703          	lbu	a4,-230(a5)
1f800762:	f1b7c703          	lbu	a4,-229(a5)
1f800766:	f1c7c703          	lbu	a4,-228(a5)
1f80076a:	20000737          	lui	a4,0x20000
1f80076e:	0c070713          	addi	a4,a4,192 # 200000c0 <tx_ble_adv_data_buf>
1f800772:	00d70123          	sb	a3,2(a4)
	tx_ble_adv_data_buf[3] = REG_RD(ROLLING_CODE_ADDR5);
1f800776:	f187a683          	lw	a3,-232(a5)
1f80077a:	00d701a3          	sb	a3,3(a4)
	tx_ble_adv_data_buf[4] = REG_RD(ROLLING_CODE_ADDR4);
1f80077e:	f177c683          	lbu	a3,-233(a5)
1f800782:	f187c603          	lbu	a2,-232(a5)
1f800786:	f197c603          	lbu	a2,-231(a5)
1f80078a:	f1a7c603          	lbu	a2,-230(a5)
1f80078e:	00d70223          	sb	a3,4(a4)
	tx_ble_adv_data_buf[5] = REG_RD(ROLLING_CODE_ADDR3);
1f800792:	f167d683          	lhu	a3,-234(a5)
1f800796:	f187d603          	lhu	a2,-232(a5)
1f80079a:	00d702a3          	sb	a3,5(a4)
	tx_ble_adv_data_buf[6] = REG_RD(ROLLING_CODE_ADDR2);
1f80079e:	f157c683          	lbu	a3,-235(a5)
1f8007a2:	f167c603          	lbu	a2,-234(a5)
1f8007a6:	f177c603          	lbu	a2,-233(a5)
1f8007aa:	f187c603          	lbu	a2,-232(a5)
1f8007ae:	00d70323          	sb	a3,6(a4)
	tx_ble_adv_data_buf[7] = REG_RD(ROLLING_CODE_ADDR1);
1f8007b2:	f147a783          	lw	a5,-236(a5)
1f8007b6:	00f703a3          	sb	a5,7(a4)
1f8007ba:	a811                	j	1f8007ce <main+0x140>
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
#else // 芯片亮灯（正逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN15, LOW);
1f8007bc:	4581                	li	a1,0
1f8007be:	453d                	li	a0,15
1f8007c0:	2c41                	jal	1f800a50 <omw_gpio_set_output>
                omw_sleep_goto_sleep();
1f8007c2:	56f000ef          	jal	1f801530 <omw_sleep_goto_sleep>
				omw_svc_2g4_set_idle(); // 2.4G进入idle模式
1f8007c6:	00800097          	auipc	ra,0x800
1f8007ca:	2cc080e7          	jalr	716(ra) # 20000a92 <omw_svc_2g4_set_idle>
        omw_wdt_feed(WDT_FEED_TIME); //喂狗
1f8007ce:	1f400513          	li	a0,500
1f8007d2:	29b000ef          	jal	1f80126c <omw_wdt_feed>
        omw_timer_it_en(TIMER0, ENABLE);
1f8007d6:	4585                	li	a1,1
1f8007d8:	4501                	li	a0,0
1f8007da:	26f5                	jal	1f800bc6 <omw_timer_it_en>
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
1f8007dc:	200017b7          	lui	a5,0x20001
1f8007e0:	2737c783          	lbu	a5,627(a5) # 20001273 <Key_status>
1f8007e4:	d7ed                	beqz	a5,1f8007ce <main+0x140>
            Key_status = 0;
1f8007e6:	200017b7          	lui	a5,0x20001
1f8007ea:	260789a3          	sb	zero,627(a5) # 20001273 <Key_status>
            key_scan();
1f8007ee:	0c3000ef          	jal	1f8010b0 <key_scan>
            if (key_is_pressed())
1f8007f2:	267000ef          	jal	1f801258 <key_is_pressed>
1f8007f6:	d179                	beqz	a0,1f8007bc <main+0x12e>
                omw_gpio_set_output(OMW_GPIO_PIN15, HIGH); 
1f8007f8:	4585                	li	a1,1
1f8007fa:	453d                	li	a0,15
1f8007fc:	2c91                	jal	1f800a50 <omw_gpio_set_output>
                omw_timer_it_en(TIMER0, DISABLE);
1f8007fe:	4581                	li	a1,0
1f800800:	4501                	li	a0,0
1f800802:	26d1                	jal	1f800bc6 <omw_timer_it_en>
                test_tx_packet();
1f800804:	30f1                	jal	1f8000d0 <test_tx_packet>
                printf("Packet Data: ");
1f800806:	1f803537          	lui	a0,0x1f803
1f80080a:	96050513          	addi	a0,a0,-1696 # 1f802960 <memset+0x98>
1f80080e:	2f3d                	jal	1f800f4c <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f800810:	20000437          	lui	s0,0x20000
1f800814:	0d840413          	addi	s0,s0,216 # 200000d8 <g_app_rf_pkt_buf>
1f800818:	01840493          	addi	s1,s0,24
                    printf("%02X ", g_app_rf_pkt_buf[i]); // 打印为两位十六进制
1f80081c:	00044583          	lbu	a1,0(s0)
1f800820:	1f803537          	lui	a0,0x1f803
1f800824:	97050513          	addi	a0,a0,-1680 # 1f802970 <memset+0xa8>
1f800828:	2715                	jal	1f800f4c <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f80082a:	0405                	addi	s0,s0,1
1f80082c:	fe9418e3          	bne	s0,s1,1f80081c <main+0x18e>
                printf("\n");
1f800830:	4529                	li	a0,10
1f800832:	2dfd                	jal	1f800f30 <putchar>
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
1f800834:	02600693          	li	a3,38
1f800838:	03e00613          	li	a2,62
1f80083c:	45e1                	li	a1,24
1f80083e:	20000537          	lui	a0,0x20000
1f800842:	0d850513          	addi	a0,a0,216 # 200000d8 <g_app_rf_pkt_buf>
1f800846:	00800097          	auipc	ra,0x800
1f80084a:	186080e7          	jalr	390(ra) # 200009cc <omw_svc_2g4_tx_data>
                while (rf_2g4_mgr.status_WTR == 1)
1f80084e:	200017b7          	lui	a5,0x20001
1f800852:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
1f800856:	0287c703          	lbu	a4,40(a5)
1f80085a:	4785                	li	a5,1
1f80085c:	f6f719e3          	bne	a4,a5,1f8007ce <main+0x140>
1f800860:	200017b7          	lui	a5,0x20001
1f800864:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
1f800868:	4685                	li	a3,1
  \brief   Wait For Interrupt
  \details Wait For Interrupt is a hint instruction that suspends execution until one of a number of events occurs.
 */
__ALWAYS_STATIC_INLINE void __WFI(void)
{
    __ASM volatile("wfi");
1f80086a:	10500073          	wfi
1f80086e:	0287c703          	lbu	a4,40(a5)
1f800872:	f4d71ee3          	bne	a4,a3,1f8007ce <main+0x140>
1f800876:	bfd5                	j	1f80086a <main+0x1dc>

1f800878 <switch_uart_clk_src>:

omw_uart_it_rx_info  uart_it_rx_info[OMW_MAX_UART_NUM] = {{0}};

void switch_uart_clk_src(uint32_t new_clk_val)
{
    uint32_t  clk_val = *(volatile uint32_t *)CLK_SWITCH_ADDR;
1f800878:	400006b7          	lui	a3,0x40000
1f80087c:	52dc                	lw	a5,36(a3)

    clk_val &= (~UART_CLK_SEL_MSK);
1f80087e:	777d                	lui	a4,0xfffff
1f800880:	3ff70713          	addi	a4,a4,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1f800884:	8ff9                	and	a5,a5,a4
    clk_val |= (new_clk_val << UART_CLK_SEL_BIT_POS);
1f800886:	052a                	slli	a0,a0,0xa
1f800888:	8d5d                	or	a0,a0,a5

    *(volatile uint32_t *)CLK_SWITCH_ADDR = clk_val;
1f80088a:	d2c8                	sw	a0,36(a3)
}
1f80088c:	8082                	ret

1f80088e <wait_uart_not_busy>:

void wait_uart_not_busy(uint32_t * uart_base_addr)
{
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    while(uart_cfg_addr[OMW_UART_USR] & 0x1)
1f80088e:	5d7c                	lw	a5,124(a0)
1f800890:	8b85                	andi	a5,a5,1
1f800892:	c791                	beqz	a5,1f80089e <wait_uart_not_busy+0x10>
    {
        if (uart_cfg_addr[OMW_UART_LSR] & 0x1)
1f800894:	495c                	lw	a5,20(a0)
1f800896:	8b85                	andi	a5,a5,1
1f800898:	dbfd                	beqz	a5,1f80088e <wait_uart_not_busy>
        {
            uart_cfg_addr[OMW_UART_RBR];
1f80089a:	411c                	lw	a5,0(a0)
1f80089c:	bfcd                	j	1f80088e <wait_uart_not_busy>
        }
    }
}
1f80089e:	8082                	ret

1f8008a0 <omw_uart_set_baudrate>:
{
	SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = uart_clk;
}

void omw_uart_set_baudrate(uint32_t * uart_base_addr, uint32_t cfg_val)
{
1f8008a0:	1151                	addi	sp,sp,-12
1f8008a2:	c406                	sw	ra,8(sp)
1f8008a4:	c222                	sw	s0,4(sp)
1f8008a6:	c026                	sw	s1,0(sp)
1f8008a8:	842a                	mv	s0,a0
1f8008aa:	84ae                	mv	s1,a1
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    wait_uart_not_busy(uart_base_addr);
1f8008ac:	37cd                	jal	1f80088e <wait_uart_not_busy>

    //not busy
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_SET_DLAB;
1f8008ae:	445c                	lw	a5,12(s0)
1f8008b0:	0807e793          	ori	a5,a5,128
1f8008b4:	c45c                	sw	a5,12(s0)

    /* DLL and DLH is lower 8-bits and higher 8-bits of cfg_val.*/
    uart_cfg_addr[OMW_UART_DLL] = cfg_val & 0xff;
1f8008b6:	0ff4f793          	zext.b	a5,s1
1f8008ba:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = (cfg_val >> 8) & 0xff;
1f8008bc:	0084d793          	srli	a5,s1,0x8
1f8008c0:	0ff7f793          	zext.b	a5,a5
1f8008c4:	c05c                	sw	a5,4(s0)

    uart_cfg_addr[OMW_UART_DLF] = ((cfg_val >> 16) & 0xF);
1f8008c6:	0104d793          	srli	a5,s1,0x10
1f8008ca:	8bbd                	andi	a5,a5,15
1f8008cc:	0cf42023          	sw	a5,192(s0)

    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_SET_DLAB);
1f8008d0:	445c                	lw	a5,12(s0)
1f8008d2:	f7f7f793          	andi	a5,a5,-129
1f8008d6:	c45c                	sw	a5,12(s0)

    if ((cfg_val >> 24) != 0xFF)
1f8008d8:	0184d513          	srli	a0,s1,0x18
1f8008dc:	0ff00793          	li	a5,255
1f8008e0:	00f51763          	bne	a0,a5,1f8008ee <omw_uart_set_baudrate+0x4e>
    {
        switch_uart_clk_src(cfg_val >> 24);
    }
}
1f8008e4:	40a2                	lw	ra,8(sp)
1f8008e6:	4412                	lw	s0,4(sp)
1f8008e8:	4482                	lw	s1,0(sp)
1f8008ea:	0131                	addi	sp,sp,12
1f8008ec:	8082                	ret
        switch_uart_clk_src(cfg_val >> 24);
1f8008ee:	3769                	jal	1f800878 <switch_uart_clk_src>
}
1f8008f0:	bfd5                	j	1f8008e4 <omw_uart_set_baudrate+0x44>

1f8008f2 <omw_uart_init>:

void omw_uart_init(uint32_t * uart_base_addr, uint32_t baudrate, uint32_t rx_it_mode)
{
1f8008f2:	1121                	addi	sp,sp,-24
1f8008f4:	ca06                	sw	ra,20(sp)
1f8008f6:	c822                	sw	s0,16(sp)
1f8008f8:	c626                	sw	s1,12(sp)
1f8008fa:	842a                	mv	s0,a0
1f8008fc:	84ae                	mv	s1,a1
1f8008fe:	c232                	sw	a2,4(sp)
    volatile uint32_t * uart_cfg_addr = uart_base_addr;
    int divisor = ((omw_get_uart_clk() / baudrate) >> 4) | (0xFF << 24);
1f800900:	2771                	jal	1f80108c <omw_get_uart_clk>
1f800902:	02955533          	divu	a0,a0,s1
1f800906:	00455793          	srli	a5,a0,0x4
1f80090a:	c03e                	sw	a5,0(sp)
	int divf = ((((omw_get_uart_clk()<<4) / baudrate)+ 0xF)>>4)&0xF;
1f80090c:	2741                	jal	1f80108c <omw_get_uart_clk>
1f80090e:	00451793          	slli	a5,a0,0x4
1f800912:	0297d7b3          	divu	a5,a5,s1
1f800916:	07bd                	addi	a5,a5,15
    divisor |= divf<<16;
1f800918:	07b2                	slli	a5,a5,0xc
1f80091a:	000f0737          	lui	a4,0xf0
1f80091e:	00e7f5b3          	and	a1,a5,a4
    uint8_t uart_idx = (OMW_UART1 == uart_base_addr);
1f800922:	beffe737          	lui	a4,0xbeffe
1f800926:	9722                	add	a4,a4,s0
1f800928:	00173713          	seqz	a4,a4

    RESET_UART(uart_idx);
1f80092c:	0729                	addi	a4,a4,10 # beffe00a <__StackTop+0x9effa00a>
1f80092e:	4785                	li	a5,1
1f800930:	00e797b3          	sll	a5,a5,a4
1f800934:	40000737          	lui	a4,0x40000
1f800938:	c71c                	sw	a5,8(a4)
1f80093a:	c402                	sw	zero,8(sp)
1f80093c:	4722                	lw	a4,8(sp)
1f80093e:	47a5                	li	a5,9
1f800940:	00e7c963          	blt	a5,a4,1f800952 <omw_uart_init+0x60>
1f800944:	873e                	mv	a4,a5
1f800946:	47a2                	lw	a5,8(sp)
1f800948:	0785                	addi	a5,a5,1
1f80094a:	c43e                	sw	a5,8(sp)
1f80094c:	47a2                	lw	a5,8(sp)
1f80094e:	fef75ce3          	bge	a4,a5,1f800946 <omw_uart_init+0x54>
1f800952:	400007b7          	lui	a5,0x40000
1f800956:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>

    //make uart device in idle state before starting to config
    uart_cfg_addr[OMW_UART_LCR] = 0x83;
1f80095a:	08300793          	li	a5,131
1f80095e:	c45c                	sw	a5,12(s0)
    uart_cfg_addr[OMW_UART_DLL] = 0x1;
1f800960:	4785                	li	a5,1
1f800962:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = 0x0;
1f800964:	00042223          	sw	zero,4(s0)
    uart_cfg_addr[OMW_UART_FCR] = 0x1;
1f800968:	c41c                	sw	a5,8(s0)

    /////////////////start config//////////////////
    omw_uart_set_baudrate(uart_base_addr, divisor);
1f80096a:	4782                	lw	a5,0(sp)
1f80096c:	8fcd                	or	a5,a5,a1
1f80096e:	ff0005b7          	lui	a1,0xff000
1f800972:	8ddd                	or	a1,a1,a5
1f800974:	8522                	mv	a0,s0
1f800976:	372d                	jal	1f8008a0 <omw_uart_set_baudrate>

    //SetParity: NONE
    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_PARITY_ENABLE);
1f800978:	445c                	lw	a5,12(s0)
1f80097a:	9bdd                	andi	a5,a5,-9
1f80097c:	c45c                	sw	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_WORD_SIZE_8;
1f80097e:	445c                	lw	a5,12(s0)
1f800980:	0037e793          	ori	a5,a5,3
1f800984:	c45c                	sw	a5,12(s0)

    //SetStopBit: LCR_STOP_BIT_1
    uart_cfg_addr[OMW_UART_LCR] &= OMW_LCR_STOP_BIT1;
1f800986:	445c                	lw	a5,12(s0)
1f800988:	0fb7f793          	andi	a5,a5,251
1f80098c:	c45c                	sw	a5,12(s0)

    if (!rx_it_mode)
1f80098e:	4792                	lw	a5,4(sp)
1f800990:	ef99                	bnez	a5,1f8009ae <omw_uart_init+0xbc>
    {
        //SetRXMode: Query mode
        uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_RDA_INT_ENABLE);
1f800992:	405c                	lw	a5,4(s0)
1f800994:	9bf9                	andi	a5,a5,-2
1f800996:	c05c                	sw	a5,4(s0)
        //SetRXMode: INT mode
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
    }

    //SetTXMode: Query mode
    uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_THRE_INT_ENABLE);
1f800998:	405c                	lw	a5,4(s0)
1f80099a:	9bf5                	andi	a5,a5,-3
1f80099c:	c05c                	sw	a5,4(s0)

    //SetFIFOMode
    uart_cfg_addr[OMW_UART_FCR] =  ((UART_RCV_TRI<<6)  | 1);
1f80099e:	04100793          	li	a5,65
1f8009a2:	c41c                	sw	a5,8(s0)
}
1f8009a4:	40d2                	lw	ra,20(sp)
1f8009a6:	4442                	lw	s0,16(sp)
1f8009a8:	44b2                	lw	s1,12(sp)
1f8009aa:	0161                	addi	sp,sp,24
1f8009ac:	8082                	ret
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
1f8009ae:	405c                	lw	a5,4(s0)
1f8009b0:	0017e793          	ori	a5,a5,1
1f8009b4:	c05c                	sw	a5,4(s0)
1f8009b6:	b7cd                	j	1f800998 <omw_uart_init+0xa6>

1f8009b8 <omw_uart_send>:

    #ifdef OMW_HAS_SCH
    __disable_irq();
    #endif

    while (pos < len)
1f8009b8:	ce11                	beqz	a2,1f8009d4 <omw_uart_send+0x1c>
1f8009ba:	872e                	mv	a4,a1
1f8009bc:	00c586b3          	add	a3,a1,a2
    {
        while (!(uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_TRANS_EMPTY));
1f8009c0:	495c                	lw	a5,20(a0)
1f8009c2:	0207f793          	andi	a5,a5,32
1f8009c6:	dfed                	beqz	a5,1f8009c0 <omw_uart_send+0x8>

        uart_cfg_addr[OMW_UART_THR] = ptmp[pos++];
1f8009c8:	00074783          	lbu	a5,0(a4) # 40000000 <__StackTop+0x1fffc000>
1f8009cc:	c11c                	sw	a5,0(a0)
    while (pos < len)
1f8009ce:	0705                	addi	a4,a4,1
1f8009d0:	fed718e3          	bne	a4,a3,1f8009c0 <omw_uart_send+0x8>
    }

    #ifdef OMW_HAS_SCH
    __enable_irq();
    #endif
}
1f8009d4:	8082                	ret

1f8009d6 <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
1f8009d6:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1f8009da:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1f8009dc:	9971                	andi	a0,a0,-4
1f8009de:	400107b7          	lui	a5,0x40010
1f8009e2:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
1f8009e6:	953e                	add	a0,a0,a5
1f8009e8:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1f8009ea:	0ff00793          	li	a5,255
1f8009ee:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
1f8009f2:	fff7c793          	not	a5,a5
1f8009f6:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
1f8009f8:	00e595b3          	sll	a1,a1,a4
1f8009fc:	8ddd                	or	a1,a1,a5

    *(pcfg + wof) = rv;
1f8009fe:	c10c                	sw	a1,0(a0)

}
1f800a00:	8082                	ret

1f800a02 <omw_gpio_init>:
}



void omw_gpio_init(OMW_ENUM_GPIO_PIN pin,OMW_ENUM_GPIO_MODE mode,OMW_ENUM_GPIO_DRIVE_STRENTH drive_strenth)
{
1f800a02:	1171                	addi	sp,sp,-4
1f800a04:	c006                	sw	ra,0(sp)
    uint32_t cfg = mode + (drive_strenth<<3);
1f800a06:	060e                	slli	a2,a2,0x3
    omw_gpio_set_func(pin, cfg);
1f800a08:	95b2                	add	a1,a1,a2
1f800a0a:	37f1                	jal	1f8009d6 <omw_gpio_set_func>
}
1f800a0c:	4082                	lw	ra,0(sp)
1f800a0e:	0111                	addi	sp,sp,4
1f800a10:	8082                	ret

1f800a12 <omw_gpio_read_input_data>:

uint8_t omw_gpio_read_input_data(OMW_ENUM_GPIO_PIN pin)
{
    uint8_t bitstatus = 0x00;
	uint32_t flag = (0x01 << pin);
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f800a12:	400107b7          	lui	a5,0x40010
1f800a16:	5398                	lw	a4,32(a5)
	uint32_t flag = (0x01 << pin);
1f800a18:	4785                	li	a5,1
1f800a1a:	00a79533          	sll	a0,a5,a0
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f800a1e:	8d79                	and	a0,a0,a4
    else
    {
        bitstatus = RESET;
    }
  return bitstatus;
}
1f800a20:	00a03533          	snez	a0,a0
1f800a24:	8082                	ret

1f800a26 <omw_gpio_set_output_en>:
}


void omw_gpio_set_output_en(OMW_ENUM_GPIO_PIN pin,FunctionalState state)
{
	if(state != DISABLE)
1f800a26:	c991                	beqz	a1,1f800a3a <omw_gpio_set_output_en+0x14>
		GPIO_INOUT ->GPIO_OE |= (ENABLE <<pin);
1f800a28:	40010737          	lui	a4,0x40010
1f800a2c:	5b14                	lw	a3,48(a4)
1f800a2e:	4785                	li	a5,1
1f800a30:	00a797b3          	sll	a5,a5,a0
1f800a34:	8fd5                	or	a5,a5,a3
1f800a36:	db1c                	sw	a5,48(a4)
1f800a38:	8082                	ret
	else
		GPIO_INOUT ->GPIO_OE &= ~(ENABLE <<pin);
1f800a3a:	40010737          	lui	a4,0x40010
1f800a3e:	5b14                	lw	a3,48(a4)
1f800a40:	4785                	li	a5,1
1f800a42:	00a797b3          	sll	a5,a5,a0
1f800a46:	fff7c793          	not	a5,a5
1f800a4a:	8ff5                	and	a5,a5,a3
1f800a4c:	db1c                	sw	a5,48(a4)
}
1f800a4e:	8082                	ret

1f800a50 <omw_gpio_set_output>:

void omw_gpio_set_output(OMW_ENUM_GPIO_PIN pin, lineStatus flag)
{
	if(flag == LOW)
1f800a50:	ed81                	bnez	a1,1f800a68 <omw_gpio_set_output+0x18>
		
        GPIO_INOUT ->GPIO_O &= ~(HIGH <<pin);
1f800a52:	40010737          	lui	a4,0x40010
1f800a56:	4334                	lw	a3,64(a4)
1f800a58:	4785                	li	a5,1
1f800a5a:	00a79533          	sll	a0,a5,a0
1f800a5e:	fff54513          	not	a0,a0
1f800a62:	8d75                	and	a0,a0,a3
1f800a64:	c328                	sw	a0,64(a4)
1f800a66:	8082                	ret
	else if (flag == HIGH)
1f800a68:	4785                	li	a5,1
1f800a6a:	00f58663          	beq	a1,a5,1f800a76 <omw_gpio_set_output+0x26>
    {
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
    }
    else if (flag == TOGGLE)
1f800a6e:	4789                	li	a5,2
1f800a70:	00f58b63          	beq	a1,a5,1f800a86 <omw_gpio_set_output+0x36>
    {
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
    }		
}
1f800a74:	8082                	ret
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
1f800a76:	40010737          	lui	a4,0x40010
1f800a7a:	4334                	lw	a3,64(a4)
1f800a7c:	00a797b3          	sll	a5,a5,a0
1f800a80:	8fd5                	or	a5,a5,a3
1f800a82:	c33c                	sw	a5,64(a4)
1f800a84:	8082                	ret
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
1f800a86:	40010737          	lui	a4,0x40010
1f800a8a:	4334                	lw	a3,64(a4)
1f800a8c:	4785                	li	a5,1
1f800a8e:	00a797b3          	sll	a5,a5,a0
1f800a92:	8fb5                	xor	a5,a5,a3
1f800a94:	c33c                	sw	a5,64(a4)
}
1f800a96:	8082                	ret

1f800a98 <omw_timer_struct_init>:

}

void omw_timer_struct_init(TIMER_InitTypeDef *timer_struct)
{
  timer_struct->timer_pwm_en = OMW_TIMER_PWM_DISABLE;
1f800a98:	00050023          	sb	zero,0(a0)
  timer_struct->timer_pwm0n100_en = OMW_TIMER_PWM0N100_DISABLE;
1f800a9c:	000500a3          	sb	zero,1(a0)
  timer_struct->timer_mode = OMW_TIMER_MODE_FREE_RUNNING;
1f800aa0:	00050123          	sb	zero,2(a0)
  timer_struct->timer_loadcount = 0xffff;
1f800aa4:	57fd                	li	a5,-1
1f800aa6:	00f51223          	sh	a5,4(a0)
  timer_struct->timer_loadcount2= 0xffff;
1f800aaa:	00f51323          	sh	a5,6(a0)
  timer_struct->timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;
1f800aae:	00051423          	sh	zero,8(a0)
  timer_struct->timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;
1f800ab2:	00052623          	sw	zero,12(a0)
}
1f800ab6:	8082                	ret

1f800ab8 <omw_timer_en>:


void omw_timer_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{

	if (NEWSTATE != DISABLE)
1f800ab8:	cd91                	beqz	a1,1f800ad4 <omw_timer_en+0x1c>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1f800aba:	00251793          	slli	a5,a0,0x2
1f800abe:	97aa                	add	a5,a5,a0
1f800ac0:	078a                	slli	a5,a5,0x2
1f800ac2:	41008737          	lui	a4,0x41008
1f800ac6:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800ac8:	97ba                	add	a5,a5,a4
1f800aca:	4398                	lw	a4,0(a5)
1f800acc:	00176713          	ori	a4,a4,1
1f800ad0:	c398                	sw	a4,0(a5)
1f800ad2:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE ;
1f800ad4:	00251793          	slli	a5,a0,0x2
1f800ad8:	97aa                	add	a5,a5,a0
1f800ada:	078a                	slli	a5,a5,0x2
1f800adc:	41008737          	lui	a4,0x41008
1f800ae0:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800ae2:	97ba                	add	a5,a5,a4
1f800ae4:	4398                	lw	a4,0(a5)
1f800ae6:	9b79                	andi	a4,a4,-2
1f800ae8:	c398                	sw	a4,0(a5)
  }
	
}
1f800aea:	8082                	ret

1f800aec <omw_timer_init>:
{
1f800aec:	1151                	addi	sp,sp,-12
1f800aee:	c406                	sw	ra,8(sp)
1f800af0:	c222                	sw	s0,4(sp)
1f800af2:	c026                	sw	s1,0(sp)
1f800af4:	842a                	mv	s0,a0
1f800af6:	84ae                	mv	s1,a1
  omw_timer_en(TIMERx,DISABLE);
1f800af8:	4581                	li	a1,0
1f800afa:	3f7d                	jal	1f800ab8 <omw_timer_en>
  uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1f800afc:	400006b7          	lui	a3,0x40000
1f800b00:	5a98                	lw	a4,48(a3)
  clk &= ~(0x3 << (TIMERx * 2));
1f800b02:	00141613          	slli	a2,s0,0x1
1f800b06:	478d                	li	a5,3
1f800b08:	00c797b3          	sll	a5,a5,a2
1f800b0c:	fff7c793          	not	a5,a5
1f800b10:	8ff9                	and	a5,a5,a4
  clk |= (timer_struct->timer_clk << (TIMERx * 2));
1f800b12:	0084d703          	lhu	a4,8(s1)
1f800b16:	00c71733          	sll	a4,a4,a2
1f800b1a:	8fd9                	or	a5,a5,a4
1f800b1c:	07c2                	slli	a5,a5,0x10
1f800b1e:	83c1                	srli	a5,a5,0x10
  *(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1f800b20:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
  if(timer_struct->timer_clk == OMW_TIMER_CLK_SEL_PLL48M)
1f800b24:	0084d703          	lhu	a4,8(s1)
1f800b28:	4789                	li	a5,2
1f800b2a:	06f70563          	beq	a4,a5,1f800b94 <omw_timer_init+0xa8>
  uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1f800b2e:	40000637          	lui	a2,0x40000
1f800b32:	5a54                	lw	a3,52(a2)
  divide &= ~(0xf << (TIMERx * 4));
1f800b34:	00241713          	slli	a4,s0,0x2
1f800b38:	47bd                	li	a5,15
1f800b3a:	00e797b3          	sll	a5,a5,a4
1f800b3e:	fff7c793          	not	a5,a5
1f800b42:	8ff5                	and	a5,a5,a3
  divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
1f800b44:	44d4                	lw	a3,12(s1)
1f800b46:	00e696b3          	sll	a3,a3,a4
1f800b4a:	8fd5                	or	a5,a5,a3
  *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1f800b4c:	da5c                	sw	a5,52(a2)
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800b4e:	943a                	add	s0,s0,a4
1f800b50:	040a                	slli	s0,s0,0x2
1f800b52:	410085b7          	lui	a1,0x41008
1f800b56:	00858693          	addi	a3,a1,8 # 41008008 <__StackTop+0x21004008>
1f800b5a:	96a2                	add	a3,a3,s0
1f800b5c:	0006c603          	lbu	a2,0(a3)
  tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
1f800b60:	0004c783          	lbu	a5,0(s1)
1f800b64:	0014c503          	lbu	a0,1(s1)
1f800b68:	8fc9                	or	a5,a5,a0
1f800b6a:	0024c503          	lbu	a0,2(s1)
1f800b6e:	8fc9                	or	a5,a5,a0
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800b70:	8fd1                	or	a5,a5,a2
1f800b72:	00f68023          	sb	a5,0(a3)
  *(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1f800b76:	942e                	add	s0,s0,a1
1f800b78:	0044d783          	lhu	a5,4(s1)
1f800b7c:	00f41023          	sh	a5,0(s0)
  if(timer_struct->timer_pwm_en == OMW_TIMER_PWM_ENABLE) 
1f800b80:	0004c683          	lbu	a3,0(s1)
1f800b84:	47a1                	li	a5,8
1f800b86:	02f68863          	beq	a3,a5,1f800bb6 <omw_timer_init+0xca>
}
1f800b8a:	40a2                	lw	ra,8(sp)
1f800b8c:	4412                	lw	s0,4(sp)
1f800b8e:	4482                	lw	s1,0(sp)
1f800b90:	0131                	addi	sp,sp,12
1f800b92:	8082                	ret
	  *(volatile uint8_t*)(0x42002000) |= 2;
1f800b94:	42002737          	lui	a4,0x42002
1f800b98:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
1f800b9c:	0027e793          	ori	a5,a5,2
1f800ba0:	00f70023          	sb	a5,0(a4)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) &= ~(0X37 << 4);
1f800ba4:	52d8                	lw	a4,36(a3)
1f800ba6:	c8f77713          	andi	a4,a4,-881
1f800baa:	d2d8                	sw	a4,36(a3)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) |= (0X23 << 4);
1f800bac:	52d8                	lw	a4,36(a3)
1f800bae:	23076713          	ori	a4,a4,560
1f800bb2:	d2d8                	sw	a4,36(a3)
1f800bb4:	bfad                	j	1f800b2e <omw_timer_init+0x42>
      *(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
1f800bb6:	0b058793          	addi	a5,a1,176
1f800bba:	973e                	add	a4,a4,a5
1f800bbc:	0064d783          	lhu	a5,6(s1)
1f800bc0:	00f71023          	sh	a5,0(a4)
}
1f800bc4:	b7d9                	j	1f800b8a <omw_timer_init+0x9e>

1f800bc6 <omw_timer_it_en>:


void omw_timer_it_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{
    
  if (NEWSTATE != DISABLE)
1f800bc6:	cd89                	beqz	a1,1f800be0 <omw_timer_it_en+0x1a>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(OMW_TIMER_INTR_DISABLE);
1f800bc8:	00251793          	slli	a5,a0,0x2
1f800bcc:	97aa                	add	a5,a5,a0
1f800bce:	078a                	slli	a5,a5,0x2
1f800bd0:	41008737          	lui	a4,0x41008
1f800bd4:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800bd6:	97ba                	add	a5,a5,a4
1f800bd8:	4398                	lw	a4,0(a5)
1f800bda:	9b6d                	andi	a4,a4,-5
1f800bdc:	c398                	sw	a4,0(a5)
1f800bde:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (OMW_TIMER_INTR_DISABLE) ;
1f800be0:	00251793          	slli	a5,a0,0x2
1f800be4:	97aa                	add	a5,a5,a0
1f800be6:	078a                	slli	a5,a5,0x2
1f800be8:	41008737          	lui	a4,0x41008
1f800bec:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800bee:	97ba                	add	a5,a5,a4
1f800bf0:	4398                	lw	a4,0(a5)
1f800bf2:	00476713          	ori	a4,a4,4
1f800bf6:	c398                	sw	a4,0(a5)
  }
}
1f800bf8:	8082                	ret

1f800bfa <omw_timer_it_clr>:
  return bitstatus;
}

void omw_timer_it_clr(void)
{
	*(volatile uint8_t*)(TIMER_BASE + 0xA4);
1f800bfa:	410087b7          	lui	a5,0x41008
1f800bfe:	0a47c783          	lbu	a5,164(a5) # 410080a4 <__StackTop+0x210040a4>
}
1f800c02:	8082                	ret

1f800c04 <print_string_to_buf>:

#endif

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
1f800c04:	02d05a63          	blez	a3,1f800c38 <print_string_to_buf+0x34>
1f800c08:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1f800c0a:	0c700313          	li	t1,199
1f800c0e:	0005c703          	lbu	a4,0(a1)
1f800c12:	02e36363          	bltu	t1,a4,1f800c38 <print_string_to_buf+0x34>
		{
			return;
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1f800c16:	00f602b3          	add	t0,a2,a5
1f800c1a:	0002c283          	lbu	t0,0(t0)
1f800c1e:	972a                	add	a4,a4,a0
1f800c20:	00570023          	sb	t0,0(a4)

		*uartSndBufUseLen = *uartSndBufUseLen+1;
1f800c24:	0005c703          	lbu	a4,0(a1)
1f800c28:	0705                	addi	a4,a4,1
1f800c2a:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1f800c2e:	0785                	addi	a5,a5,1
1f800c30:	0ff7f793          	zext.b	a5,a5
1f800c34:	fcd7cde3          	blt	a5,a3,1f800c0e <print_string_to_buf+0xa>
	}
}
1f800c38:	8082                	ret

1f800c3a <omw_dbg_print_string_raw>:

void omw_dbg_print_string_raw(const char *format, va_list vaArgP)
{
1f800c3a:	f0410113          	addi	sp,sp,-252
1f800c3e:	dd86                	sw	ra,248(sp)
1f800c40:	dba2                	sw	s0,244(sp)
1f800c42:	d9a6                	sw	s1,240(sp)
1f800c44:	c02a                	sw	a0,0(sp)
1f800c46:	c22e                	sw	a1,4(sp)
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
1f800c48:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
1f800c4c:	c402                	sw	zero,8(sp)

    while(*format)
1f800c4e:	a471                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>

        format += ulIdx;

        if(*format == '%')
        {
            format++;
1f800c50:	00140613          	addi	a2,s0,1

            // Set the digit count to zero, and the fill character to space
            // (i.e. to the defaults).
            ulCount = 0;
            cFill = ' ';
1f800c54:	02000313          	li	t1,32
            ulCount = 0;
1f800c58:	4401                	li	s0,0

        again:
           switch(*format++)
1f800c5a:	05500593          	li	a1,85
1f800c5e:	00160513          	addi	a0,a2,1 # 40000001 <__StackTop+0x1fffc001>
1f800c62:	00064703          	lbu	a4,0(a2)
1f800c66:	fdb70793          	addi	a5,a4,-37
1f800c6a:	0ff7f693          	zext.b	a3,a5
1f800c6e:	22d5e063          	bltu	a1,a3,1f800e8e <omw_dbg_print_string_raw+0x254>
1f800c72:	00269793          	slli	a5,a3,0x2
1f800c76:	1f8036b7          	lui	a3,0x1f803
1f800c7a:	9a868693          	addi	a3,a3,-1624 # 1f8029a8 <memset+0xe0>
1f800c7e:	97b6                	add	a5,a5,a3
1f800c80:	439c                	lw	a5,0(a5)
1f800c82:	8782                	jr	a5
                case '6':
                case '7':
                case '8':
                case '9':
                {
                    if((format[-1] == '0') && (ulCount == 0))
1f800c84:	03000793          	li	a5,48
1f800c88:	00f70c63          	beq	a4,a5,1f800ca0 <omw_dbg_print_string_raw+0x66>
                    {
                        cFill = '0';
                    }

                    ulCount *= 10;
1f800c8c:	00241793          	slli	a5,s0,0x2
1f800c90:	97a2                	add	a5,a5,s0
1f800c92:	0786                	slli	a5,a5,0x1
1f800c94:	fd078793          	addi	a5,a5,-48
                    ulCount += format[-1] - '0';
1f800c98:	00f70433          	add	s0,a4,a5
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800c9c:	862a                	mv	a2,a0
1f800c9e:	b7c1                	j	1f800c5e <omw_dbg_print_string_raw+0x24>
                    if((format[-1] == '0') && (ulCount == 0))
1f800ca0:	f475                	bnez	s0,1f800c8c <omw_dbg_print_string_raw+0x52>
                        cFill = '0';
1f800ca2:	833a                	mv	t1,a4
1f800ca4:	b7e5                	j	1f800c8c <omw_dbg_print_string_raw+0x52>
                    goto again;
                }

                case 'c':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ca6:	c02a                	sw	a0,0(sp)
1f800ca8:	4792                	lw	a5,4(sp)
1f800caa:	00478413          	addi	s0,a5,4
1f800cae:	439c                	lw	a5,0(a5)
1f800cb0:	d7be                	sw	a5,236(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1f800cb2:	4685                	li	a3,1
1f800cb4:	11f0                	addi	a2,sp,236
1f800cb6:	01310593          	addi	a1,sp,19
1f800cba:	0848                	addi	a0,sp,20
1f800cbc:	37a1                	jal	1f800c04 <print_string_to_buf>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800cbe:	c222                	sw	s0,4(sp)
                    break;
1f800cc0:	ac29                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>
                }

                case 'd':
                case 'z':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800cc2:	c02a                	sw	a0,0(sp)
1f800cc4:	4712                	lw	a4,4(sp)
1f800cc6:	00470793          	addi	a5,a4,4
1f800cca:	430c                	lw	a1,0(a4)
                    ulPos = 0;

                    if((long)ulValue < 0)
1f800ccc:	0005c663          	bltz	a1,1f800cd8 <omw_dbg_print_string_raw+0x9e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800cd0:	d7ae                	sw	a1,236(sp)
1f800cd2:	c23e                	sw	a5,4(sp)
                    else
                    {
                        ulNeg = 0;
                    }

                    ulBase = 10;
1f800cd4:	4729                	li	a4,10
1f800cd6:	a049                	j	1f800d58 <omw_dbg_print_string_raw+0x11e>
                        ulValue = -(long)ulValue;
1f800cd8:	40b005b3          	neg	a1,a1
1f800cdc:	d7ae                	sw	a1,236(sp)
                    ulNeg = 0;
                     HexFormat='x';

        convert:
                    for(ulIdx = 1;
                        (((ulIdx * ulBase) <= ulValue) &&
1f800cde:	4625                	li	a2,9
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ce0:	c23e                	sw	a5,4(sp)
                        ulNeg = 1;
1f800ce2:	4685                	li	a3,1
                    ulBase = 10;
1f800ce4:	4729                	li	a4,10
                    for(ulIdx = 1;
1f800ce6:	87b6                	mv	a5,a3
                        (((ulIdx * ulBase) <= ulValue) &&
1f800ce8:	06b66c63          	bltu	a2,a1,1f800d60 <omw_dbg_print_string_raw+0x126>
1f800cec:	a0c1                	j	1f800dac <omw_dbg_print_string_raw+0x172>
                    pcStr = va_arg(vaArgP, char *);
1f800cee:	c02a                	sw	a0,0(sp)
1f800cf0:	4792                	lw	a5,4(sp)
1f800cf2:	00478713          	addi	a4,a5,4
1f800cf6:	c63a                	sw	a4,12(sp)
1f800cf8:	4390                	lw	a2,0(a5)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800cfa:	00064783          	lbu	a5,0(a2)
1f800cfe:	c3b9                	beqz	a5,1f800d44 <omw_dbg_print_string_raw+0x10a>
1f800d00:	4481                	li	s1,0
1f800d02:	0485                	addi	s1,s1,1
1f800d04:	009607b3          	add	a5,a2,s1
1f800d08:	0007c783          	lbu	a5,0(a5)
1f800d0c:	fbfd                	bnez	a5,1f800d02 <omw_dbg_print_string_raw+0xc8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
1f800d0e:	86a6                	mv	a3,s1
1f800d10:	01310593          	addi	a1,sp,19
1f800d14:	0848                	addi	a0,sp,20
1f800d16:	35fd                	jal	1f800c04 <print_string_to_buf>
                    pcStr = va_arg(vaArgP, char *);
1f800d18:	47b2                	lw	a5,12(sp)
1f800d1a:	c23e                	sw	a5,4(sp)
                    if(ulCount > ulIdx)
1f800d1c:	1a84ff63          	bgeu	s1,s0,1f800eda <omw_dbg_print_string_raw+0x2a0>
                        ulCount -= ulIdx;
1f800d20:	147d                	addi	s0,s0,-1
                        while(ulCount--)
1f800d22:	8c05                	sub	s0,s0,s1
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
1f800d24:	4685                	li	a3,1
1f800d26:	1f803637          	lui	a2,0x1f803
1f800d2a:	96c60613          	addi	a2,a2,-1684 # 1f80296c <memset+0xa4>
1f800d2e:	01310593          	addi	a1,sp,19
1f800d32:	0848                	addi	a0,sp,20
1f800d34:	3dc1                	jal	1f800c04 <print_string_to_buf>
                        while(ulCount--)
1f800d36:	147d                	addi	s0,s0,-1
1f800d38:	57fd                	li	a5,-1
1f800d3a:	fef415e3          	bne	s0,a5,1f800d24 <omw_dbg_print_string_raw+0xea>
                    pcStr = va_arg(vaArgP, char *);
1f800d3e:	47b2                	lw	a5,12(sp)
1f800d40:	c23e                	sw	a5,4(sp)
1f800d42:	aa61                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800d44:	4481                	li	s1,0
1f800d46:	b7e1                	j	1f800d0e <omw_dbg_print_string_raw+0xd4>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800d48:	c02a                	sw	a0,0(sp)
1f800d4a:	4712                	lw	a4,4(sp)
1f800d4c:	431c                	lw	a5,0(a4)
1f800d4e:	d7be                	sw	a5,236(sp)
1f800d50:	00470793          	addi	a5,a4,4
1f800d54:	c23e                	sw	a5,4(sp)
                    ulBase = 10;
1f800d56:	4729                	li	a4,10
                        (((ulIdx * ulBase) <= ulValue) &&
1f800d58:	55be                	lw	a1,236(sp)
1f800d5a:	16e5e163          	bltu	a1,a4,1f800ebc <omw_dbg_print_string_raw+0x282>
1f800d5e:	4681                	li	a3,0
1f800d60:	87ba                	mv	a5,a4
                    for(ulIdx = 1;
1f800d62:	4505                	li	a0,1
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
1f800d64:	02e7d633          	divu	a2,a5,a4
                        (((ulIdx * ulBase) <= ulValue) &&
1f800d68:	04a61063          	bne	a2,a0,1f800da8 <omw_dbg_print_string_raw+0x16e>
                        ulIdx *= ulBase, ulCount--)
1f800d6c:	147d                	addi	s0,s0,-1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800d6e:	02e78633          	mul	a2,a5,a4
1f800d72:	853e                	mv	a0,a5
1f800d74:	02c5eb63          	bltu	a1,a2,1f800daa <omw_dbg_print_string_raw+0x170>
1f800d78:	87b2                	mv	a5,a2
1f800d7a:	b7ed                	j	1f800d64 <omw_dbg_print_string_raw+0x12a>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800d7c:	c02a                	sw	a0,0(sp)
1f800d7e:	4692                	lw	a3,4(sp)
1f800d80:	429c                	lw	a5,0(a3)
1f800d82:	d7be                	sw	a5,236(sp)
1f800d84:	00468793          	addi	a5,a3,4
1f800d88:	c23e                	sw	a5,4(sp)
                    HexFormat='X';
1f800d8a:	c43a                	sw	a4,8(sp)
                    ulBase = 16;
1f800d8c:	4741                	li	a4,16
                    goto convert;
1f800d8e:	b7e9                	j	1f800d58 <omw_dbg_print_string_raw+0x11e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800d90:	c02a                	sw	a0,0(sp)
1f800d92:	4712                	lw	a4,4(sp)
1f800d94:	431c                	lw	a5,0(a4)
1f800d96:	d7be                	sw	a5,236(sp)
1f800d98:	00470793          	addi	a5,a4,4
1f800d9c:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
1f800d9e:	07800793          	li	a5,120
1f800da2:	c43e                	sw	a5,8(sp)
                    ulBase = 16;
1f800da4:	4741                	li	a4,16
1f800da6:	bf4d                	j	1f800d58 <omw_dbg_print_string_raw+0x11e>
1f800da8:	87aa                	mv	a5,a0
                    {
                    }

                    if(ulNeg)
1f800daa:	c29d                	beqz	a3,1f800dd0 <omw_dbg_print_string_raw+0x196>
                    {
                        ulCount--;
1f800dac:	fff40693          	addi	a3,s0,-1
                    }

                    if(ulNeg && (cFill == '0'))
1f800db0:	03000613          	li	a2,48
1f800db4:	00c30863          	beq	t1,a2,1f800dc4 <omw_dbg_print_string_raw+0x18a>
                    {
                        pcBuf[ulPos++] = '-';
                        ulNeg = 0;
                    }

                    if((ulCount > 1) && (ulCount < 16))
1f800db8:	1475                	addi	s0,s0,-3
1f800dba:	4635                	li	a2,13
1f800dbc:	06867963          	bgeu	a2,s0,1f800e2e <omw_dbg_print_string_raw+0x1f4>
1f800dc0:	4601                	li	a2,0
1f800dc2:	a82d                	j	1f800dfc <omw_dbg_print_string_raw+0x1c2>
                        pcBuf[ulPos++] = '-';
1f800dc4:	02d00613          	li	a2,45
1f800dc8:	0cc10e23          	sb	a2,220(sp)
                        ulCount--;
1f800dcc:	8436                	mv	s0,a3
                        pcBuf[ulPos++] = '-';
1f800dce:	4685                	li	a3,1
                    if((ulCount > 1) && (ulCount < 16))
1f800dd0:	ffe40613          	addi	a2,s0,-2
1f800dd4:	4535                	li	a0,13
1f800dd6:	02c56d63          	bltu	a0,a2,1f800e10 <omw_dbg_print_string_raw+0x1d6>
1f800dda:	4281                	li	t0,0
                    {
                        for(ulCount--; ulCount; ulCount--)
1f800ddc:	09f0                	addi	a2,sp,220
1f800dde:	9636                	add	a2,a2,a3
1f800de0:	0db10513          	addi	a0,sp,219
1f800de4:	9536                	add	a0,a0,a3
1f800de6:	9522                	add	a0,a0,s0
                        {
                            pcBuf[ulPos++] = cFill;
1f800de8:	00660023          	sb	t1,0(a2)
                        for(ulCount--; ulCount; ulCount--)
1f800dec:	0605                	addi	a2,a2,1
1f800dee:	fea61de3          	bne	a2,a0,1f800de8 <omw_dbg_print_string_raw+0x1ae>
1f800df2:	00868633          	add	a2,a3,s0
1f800df6:	167d                	addi	a2,a2,-1
                        }
                    }

                    if(ulNeg)
1f800df8:	02028f63          	beqz	t0,1f800e36 <omw_dbg_print_string_raw+0x1fc>
                    {
                        pcBuf[ulPos++] = '-';
1f800dfc:	00160693          	addi	a3,a2,1
1f800e00:	0e060613          	addi	a2,a2,224
1f800e04:	0808                	addi	a0,sp,16
1f800e06:	962a                	add	a2,a2,a0
1f800e08:	02d00513          	li	a0,45
1f800e0c:	fea60623          	sb	a0,-20(a2)
                    }

                    for(; ulIdx; ulIdx /= ulBase)
1f800e10:	c3b5                	beqz	a5,1f800e74 <omw_dbg_print_string_raw+0x23a>
1f800e12:	0685                	addi	a3,a3,1
                    {
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800e14:	07800313          	li	t1,120
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800e18:	1f8032b7          	lui	t0,0x1f803
1f800e1c:	98c28293          	addi	t0,t0,-1652 # 1f80298c <memset+0xc4>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800e20:	1f8033b7          	lui	t2,0x1f803
1f800e24:	97838393          	addi	t2,t2,-1672 # 1f802978 <memset+0xb0>
1f800e28:	09e8                	addi	a0,sp,220
1f800e2a:	4422                	lw	s0,8(sp)
1f800e2c:	a815                	j	1f800e60 <omw_dbg_print_string_raw+0x226>
                        ulCount--;
1f800e2e:	8436                	mv	s0,a3
                    if((ulCount > 1) && (ulCount < 16))
1f800e30:	4285                	li	t0,1
1f800e32:	4681                	li	a3,0
1f800e34:	b765                	j	1f800ddc <omw_dbg_print_string_raw+0x1a2>
1f800e36:	86b2                	mv	a3,a2
1f800e38:	bfe1                	j	1f800e10 <omw_dbg_print_string_raw+0x1d6>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800e3a:	02f5d633          	divu	a2,a1,a5
1f800e3e:	02e67633          	remu	a2,a2,a4
1f800e42:	961e                	add	a2,a2,t2
1f800e44:	00064483          	lbu	s1,0(a2)
1f800e48:	00d50633          	add	a2,a0,a3
1f800e4c:	fe960fa3          	sb	s1,-1(a2)
                    for(; ulIdx; ulIdx /= ulBase)
1f800e50:	02e7d4b3          	divu	s1,a5,a4
1f800e54:	00168613          	addi	a2,a3,1
1f800e58:	00e7ee63          	bltu	a5,a4,1f800e74 <omw_dbg_print_string_raw+0x23a>
1f800e5c:	86b2                	mv	a3,a2
1f800e5e:	87a6                	mv	a5,s1
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800e60:	fc640de3          	beq	s0,t1,1f800e3a <omw_dbg_print_string_raw+0x200>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800e64:	02f5d633          	divu	a2,a1,a5
1f800e68:	02e67633          	remu	a2,a2,a4
1f800e6c:	9616                	add	a2,a2,t0
1f800e6e:	00064483          	lbu	s1,0(a2)
1f800e72:	bfd9                	j	1f800e48 <omw_dbg_print_string_raw+0x20e>
                    }

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
1f800e74:	09f0                	addi	a2,sp,220
1f800e76:	01310593          	addi	a1,sp,19
1f800e7a:	0848                	addi	a0,sp,20
1f800e7c:	3361                	jal	1f800c04 <print_string_to_buf>
                    break;
1f800e7e:	a8b1                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>
                }

                case '%':
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1f800e80:	c02a                	sw	a0,0(sp)
1f800e82:	4685                	li	a3,1
1f800e84:	01310593          	addi	a1,sp,19
1f800e88:	0848                	addi	a0,sp,20
1f800e8a:	3bad                	jal	1f800c04 <print_string_to_buf>
                    break;
1f800e8c:	a0b9                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>
                    goto again;
                }

                default:
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
1f800e8e:	c02a                	sw	a0,0(sp)
1f800e90:	4695                	li	a3,5
1f800e92:	1f803637          	lui	a2,0x1f803
1f800e96:	9a060613          	addi	a2,a2,-1632 # 1f8029a0 <memset+0xd8>
1f800e9a:	01310593          	addi	a1,sp,19
1f800e9e:	0848                	addi	a0,sp,20
1f800ea0:	3395                	jal	1f800c04 <print_string_to_buf>
                    break;
1f800ea2:	a825                	j	1f800eda <omw_dbg_print_string_raw+0x2a0>
        }//if
    }//while

    // Send packet
#if defined(DEBUG_STRING_NO_PROTOCOL) || defined(FUNCTION_CONTROL_DEBUG_PRINTF_ONLY_ENABLE)
    omw_uart_send(OMW_LOG_UART, uart_tx_buff, uart_tx_local_ptr);
1f800ea4:	01314603          	lbu	a2,19(sp)
1f800ea8:	084c                	addi	a1,sp,20
1f800eaa:	41001537          	lui	a0,0x41001
1f800eae:	3629                	jal	1f8009b8 <omw_uart_send>
#else
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}
1f800eb0:	50ee                	lw	ra,248(sp)
1f800eb2:	545e                	lw	s0,244(sp)
1f800eb4:	54ce                	lw	s1,240(sp)
1f800eb6:	0fc10113          	addi	sp,sp,252
1f800eba:	8082                	ret
                    for(ulIdx = 1;
1f800ebc:	4785                	li	a5,1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800ebe:	4681                	li	a3,0
1f800ec0:	bf01                	j	1f800dd0 <omw_dbg_print_string_raw+0x196>
        if(ulIdx>0)
1f800ec2:	d80687e3          	beqz	a3,1f800c50 <omw_dbg_print_string_raw+0x16>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1f800ec6:	4602                	lw	a2,0(sp)
1f800ec8:	01310593          	addi	a1,sp,19
1f800ecc:	0848                	addi	a0,sp,20
1f800ece:	3b1d                	jal	1f800c04 <print_string_to_buf>
        if(*format == '%')
1f800ed0:	02500793          	li	a5,37
1f800ed4:	d6f48ee3          	beq	s1,a5,1f800c50 <omw_dbg_print_string_raw+0x16>
        format += ulIdx;
1f800ed8:	c022                	sw	s0,0(sp)
    while(*format)
1f800eda:	4402                	lw	s0,0(sp)
1f800edc:	00044703          	lbu	a4,0(s0)
1f800ee0:	d371                	beqz	a4,1f800ea4 <omw_dbg_print_string_raw+0x26a>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800ee2:	02500613          	li	a2,37
1f800ee6:	4681                	li	a3,0
1f800ee8:	87b2                	mv	a5,a2
1f800eea:	d6c703e3          	beq	a4,a2,1f800c50 <omw_dbg_print_string_raw+0x16>
1f800eee:	0685                	addi	a3,a3,1
1f800ef0:	0405                	addi	s0,s0,1
1f800ef2:	00044483          	lbu	s1,0(s0)
1f800ef6:	fcf486e3          	beq	s1,a5,1f800ec2 <omw_dbg_print_string_raw+0x288>
1f800efa:	f8f5                	bnez	s1,1f800eee <omw_dbg_print_string_raw+0x2b4>
        if(ulIdx>0)
1f800efc:	def1                	beqz	a3,1f800ed8 <omw_dbg_print_string_raw+0x29e>
1f800efe:	b7e1                	j	1f800ec6 <omw_dbg_print_string_raw+0x28c>

1f800f00 <omw_dbg_init>:

void omw_dbg_init(void)
{
1f800f00:	1171                	addi	sp,sp,-4
1f800f02:	c006                	sw	ra,0(sp)
    //de-init uart gpio
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, 0);
1f800f04:	4581                	li	a1,0
1f800f06:	4551                	li	a0,20
1f800f08:	34f9                	jal	1f8009d6 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, 0);
1f800f0a:	4581                	li	a1,0
1f800f0c:	4555                	li	a0,21
1f800f0e:	34e1                	jal	1f8009d6 <omw_gpio_set_func>

    omw_uart_init(OMW_LOG_UART, OMW_LOG_UART_BAUDRATE, 0);
1f800f10:	4601                	li	a2,0
1f800f12:	65f1                	lui	a1,0x1c
1f800f14:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
1f800f18:	41001537          	lui	a0,0x41001
1f800f1c:	3ad9                	jal	1f8008f2 <omw_uart_init>
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
1f800f1e:	45e9                	li	a1,26
1f800f20:	4551                	li	a0,20
1f800f22:	3c55                	jal	1f8009d6 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
1f800f24:	45e9                	li	a1,26
1f800f26:	4555                	li	a0,21
1f800f28:	347d                	jal	1f8009d6 <omw_gpio_set_func>
}
1f800f2a:	4082                	lw	ra,0(sp)
1f800f2c:	0111                	addi	sp,sp,4
1f800f2e:	8082                	ret

1f800f30 <putchar>:

    return (c - 1);
}

int putchar(int ch)
{
1f800f30:	1161                	addi	sp,sp,-8
1f800f32:	c206                	sw	ra,4(sp)
    int8_t u8_ch = ch;
1f800f34:	00a101a3          	sb	a0,3(sp)
    omw_uart_send(OMW_LOG_UART, &u8_ch, 1);
1f800f38:	4605                	li	a2,1
1f800f3a:	00310593          	addi	a1,sp,3
1f800f3e:	41001537          	lui	a0,0x41001
1f800f42:	3c9d                	jal	1f8009b8 <omw_uart_send>

    return 0;
}
1f800f44:	4501                	li	a0,0
1f800f46:	4092                	lw	ra,4(sp)
1f800f48:	0121                	addi	sp,sp,8
1f800f4a:	8082                	ret

1f800f4c <printf>:

    return 0;
}

int printf(const char *format, ...)
{
1f800f4c:	1111                	addi	sp,sp,-28
1f800f4e:	c206                	sw	ra,4(sp)
1f800f50:	c42e                	sw	a1,8(sp)
1f800f52:	c632                	sw	a2,12(sp)
1f800f54:	c836                	sw	a3,16(sp)
1f800f56:	ca3a                	sw	a4,20(sp)
1f800f58:	cc3e                	sw	a5,24(sp)
	va_list ap;

	va_start(ap, format);
1f800f5a:	002c                	addi	a1,sp,8
1f800f5c:	c02e                	sw	a1,0(sp)

    omw_dbg_print_string_raw(format, ap);
1f800f5e:	39f1                	jal	1f800c3a <omw_dbg_print_string_raw>

    va_end(ap);

    return 0;
}
1f800f60:	4501                	li	a0,0
1f800f62:	4092                	lw	ra,4(sp)
1f800f64:	0171                	addi	sp,sp,28
1f800f66:	8082                	ret

1f800f68 <hc_gpio_init>:
#define NVIC_SetPriority(IRQn, priority) csi_vic_set_prio(IRQn, priority)

uint8_t Key_num[4] = {0};

void hc_gpio_init(void)
{
1f800f68:	1171                	addi	sp,sp,-4
1f800f6a:	c006                	sw	ra,0(sp)
	omw_gpio_init(OMW_GPIO_PIN5, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);

#else // 芯片
//设置列IO的输出使能，10，11，12，14
omw_gpio_init(OMW_GPIO_PIN10,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO10推挽输出：状态floating，output使能，默认输出低	
1f800f6c:	460d                	li	a2,3
1f800f6e:	4581                	li	a1,0
1f800f70:	4529                	li	a0,10
1f800f72:	3c41                	jal	1f800a02 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN10,ENABLE);
1f800f74:	4585                	li	a1,1
1f800f76:	4529                	li	a0,10
1f800f78:	347d                	jal	1f800a26 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800f7a:	4581                	li	a1,0
1f800f7c:	4529                	li	a0,10
1f800f7e:	3cc9                	jal	1f800a50 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN11,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO11推挽输出：状态floating，output使能，默认输出低	
1f800f80:	460d                	li	a2,3
1f800f82:	4581                	li	a1,0
1f800f84:	452d                	li	a0,11
1f800f86:	3cb5                	jal	1f800a02 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN11,ENABLE);
1f800f88:	4585                	li	a1,1
1f800f8a:	452d                	li	a0,11
1f800f8c:	3c69                	jal	1f800a26 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800f8e:	4581                	li	a1,0
1f800f90:	452d                	li	a0,11
1f800f92:	3c7d                	jal	1f800a50 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN12,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO12推挽输出：状态floating，output使能，默认输出低	
1f800f94:	460d                	li	a2,3
1f800f96:	4581                	li	a1,0
1f800f98:	4531                	li	a0,12
1f800f9a:	34a5                	jal	1f800a02 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN12,ENABLE);
1f800f9c:	4585                	li	a1,1
1f800f9e:	4531                	li	a0,12
1f800fa0:	3459                	jal	1f800a26 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800fa2:	4581                	li	a1,0
1f800fa4:	4531                	li	a0,12
1f800fa6:	346d                	jal	1f800a50 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN14,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO14推挽输出：状态floating，output使能，默认输出低	
1f800fa8:	460d                	li	a2,3
1f800faa:	4581                	li	a1,0
1f800fac:	4539                	li	a0,14
1f800fae:	3c91                	jal	1f800a02 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN14,ENABLE);
1f800fb0:	4585                	li	a1,1
1f800fb2:	4539                	li	a0,14
1f800fb4:	3c8d                	jal	1f800a26 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800fb6:	4581                	li	a1,0
1f800fb8:	4539                	li	a0,14
1f800fba:	3c59                	jal	1f800a50 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN15,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO15推挽输出：状态floating，output使能，默认输出低	
1f800fbc:	460d                	li	a2,3
1f800fbe:	4581                	li	a1,0
1f800fc0:	453d                	li	a0,15
1f800fc2:	3481                	jal	1f800a02 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN15,ENABLE);
1f800fc4:	4585                	li	a1,1
1f800fc6:	453d                	li	a0,15
1f800fc8:	3cb9                	jal	1f800a26 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN15,LOW);
1f800fca:	4581                	li	a1,0
1f800fcc:	453d                	li	a0,15
1f800fce:	3449                	jal	1f800a50 <omw_gpio_set_output>
	// 使能LED的IO
	// 设置0、1、2为输入上拉高电平
	omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800fd0:	4601                	li	a2,0
1f800fd2:	02000593          	li	a1,32
1f800fd6:	4501                	li	a0,0
1f800fd8:	342d                	jal	1f800a02 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800fda:	4601                	li	a2,0
1f800fdc:	02000593          	li	a1,32
1f800fe0:	4505                	li	a0,1
1f800fe2:	3405                	jal	1f800a02 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800fe4:	4601                	li	a2,0
1f800fe6:	02000593          	li	a1,32
1f800fea:	4509                	li	a0,2
1f800fec:	3c19                	jal	1f800a02 <omw_gpio_init>
#endif
}
1f800fee:	4082                	lw	ra,0(sp)
1f800ff0:	0111                	addi	sp,sp,4
1f800ff2:	8082                	ret

1f800ff4 <hc_irq_init>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1f800ff4:	e08007b7          	lui	a5,0xe0800
1f800ff8:	43dc                	lw	a5,4(a5)
1f800ffa:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800ffc:	8bbd                	andi	a5,a5,15
1f800ffe:	4621                	li	a2,8
1f801000:	8e1d                	sub	a2,a2,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f801002:	e08016b7          	lui	a3,0xe0801
1f801006:	0a36c783          	lbu	a5,163(a3) # e08010a3 <__StackTop+0xc07fd0a3>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f80100a:	0ff00713          	li	a4,255
1f80100e:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f801012:	fff74713          	not	a4,a4
1f801016:	8ff9                	and	a5,a5,a4
1f801018:	4711                	li	a4,4
1f80101a:	00c71733          	sll	a4,a4,a2
1f80101e:	8fd9                	or	a5,a5,a4
1f801020:	0ff7f793          	zext.b	a5,a5
1f801024:	0af681a3          	sb	a5,163(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1f801028:	0a16c783          	lbu	a5,161(a3)
1f80102c:	0017e793          	ori	a5,a5,1
1f801030:	0af680a3          	sb	a5,161(a3)

void hc_irq_init(void)
{
	NVIC_SetPriority(TIMER0_IRQn,IRQ_CRITICAL_PRIORITY);
	NVIC_EnableIRQ(TIMER0_IRQn);								//总中断开启  
}
1f801034:	8082                	ret

1f801036 <hc_Timer_init>:

void hc_Timer_init(void)
{
1f801036:	1121                	addi	sp,sp,-24
1f801038:	ca06                	sw	ra,20(sp)
1f80103a:	c822                	sw	s0,16(sp)
	num_timer1 = 0;
1f80103c:	200017b7          	lui	a5,0x20001
1f801040:	26078aa3          	sb	zero,629(a5) # 20001275 <num_timer1>
	num_timer2 = 0;
1f801044:	200017b7          	lui	a5,0x20001
1f801048:	26078a23          	sb	zero,628(a5) # 20001274 <num_timer2>
	
	hc_irq_init();
1f80104c:	3765                	jal	1f800ff4 <hc_irq_init>
		
	TIMER_InitTypeDef timer_struct_0;
	omw_timer_struct_init(&timer_struct_0);
1f80104e:	850a                	mv	a0,sp
1f801050:	34a1                	jal	1f800a98 <omw_timer_struct_init>
	timer_struct_0.timer_mode = OMW_TIMER_MODE_USER_DEFINED;	//自由定义count数值，free_mode模式下，计数器数值最大为65535
1f801052:	4789                	li	a5,2
1f801054:	00f10123          	sb	a5,2(sp)
	timer_struct_0.timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;	//时钟分频，默认二分频
1f801058:	c602                	sw	zero,12(sp)
	timer_struct_0.timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;		//时钟选择
1f80105a:	00011423          	sh	zero,8(sp)
	timer_struct_0.timer_loadcount = 6000;						//定义count数值，当前设定下以12M时钟计数自减,0.5ms进入中断一次
1f80105e:	6785                	lui	a5,0x1
1f801060:	77078793          	addi	a5,a5,1904 # 1770 <__STACK_SIZE+0x1470>
1f801064:	00f11223          	sh	a5,4(sp)
	timer_struct_0.timer_pwm_en = OMW_TIMER_PWM_DISABLE;		//PWM使能位
1f801068:	00010023          	sb	zero,0(sp)
	omw_timer_en(TIMER0,DISABLE);
1f80106c:	4581                	li	a1,0
1f80106e:	4501                	li	a0,0
1f801070:	34a1                	jal	1f800ab8 <omw_timer_en>
	omw_timer_init(TIMER0,&timer_struct_0);
1f801072:	858a                	mv	a1,sp
1f801074:	4501                	li	a0,0
1f801076:	3c9d                	jal	1f800aec <omw_timer_init>
	omw_timer_it_en(TIMER0,ENABLE);
1f801078:	4585                	li	a1,1
1f80107a:	4501                	li	a0,0
1f80107c:	36a9                	jal	1f800bc6 <omw_timer_it_en>
	omw_timer_en(TIMER0,ENABLE);
1f80107e:	4585                	li	a1,1
1f801080:	4501                	li	a0,0
1f801082:	3c1d                	jal	1f800ab8 <omw_timer_en>
}
1f801084:	40d2                	lw	ra,20(sp)
1f801086:	4442                	lw	s0,16(sp)
1f801088:	0161                	addi	sp,sp,24
1f80108a:	8082                	ret

1f80108c <omw_get_uart_clk>:

uint8_t  uart_irq_id[OMW_MAX_UART_NUM] = {UART0_IRQn, UART1_IRQn};

uint32_t omw_get_uart_clk()
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1f80108c:	400007b7          	lui	a5,0x40000
1f801090:	53dc                	lw	a5,36(a5)
1f801092:	83a9                	srli	a5,a5,0xa
1f801094:	8b8d                	andi	a5,a5,3
1f801096:	4709                	li	a4,2
    {
        return 48000000;
    }
    else
    {
        return 24000000;
1f801098:	016e3537          	lui	a0,0x16e3
1f80109c:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1f8010a0:	00e78363          	beq	a5,a4,1f8010a6 <omw_get_uart_clk+0x1a>
    }
}
1f8010a4:	8082                	ret
        return 48000000;
1f8010a6:	02dc7537          	lui	a0,0x2dc7
1f8010aa:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
1f8010ae:	8082                	ret

1f8010b0 <key_scan>:
// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
1f8010b0:	1151                	addi	sp,sp,-12
1f8010b2:	c406                	sw	ra,8(sp)
1f8010b4:	c222                	sw	s0,4(sp)
1f8010b6:	c026                	sw	s1,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN10, HIGH);
1f8010b8:	4585                	li	a1,1
1f8010ba:	4529                	li	a0,10
1f8010bc:	3a51                	jal	1f800a50 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN11, HIGH);
1f8010be:	4585                	li	a1,1
1f8010c0:	452d                	li	a0,11
1f8010c2:	3279                	jal	1f800a50 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN12, HIGH);
1f8010c4:	4585                	li	a1,1
1f8010c6:	4531                	li	a0,12
1f8010c8:	3261                	jal	1f800a50 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN14, HIGH);
1f8010ca:	4585                	li	a1,1
1f8010cc:	4539                	li	a0,14
1f8010ce:	3249                	jal	1f800a50 <omw_gpio_set_output>
    if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f8010d0:	4501                	li	a0,0
1f8010d2:	3281                	jal	1f800a12 <omw_gpio_read_input_data>
1f8010d4:	84aa                	mv	s1,a0
1f8010d6:	00153413          	seqz	s0,a0
1f8010da:	0432                	slli	s0,s0,0xc
    if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f8010dc:	4505                	li	a0,1
1f8010de:	3a15                	jal	1f800a12 <omw_gpio_read_input_data>
1f8010e0:	ed0d                	bnez	a0,1f80111a <key_scan+0x6a>
        key_value |= KEY_S14;
1f8010e2:	6709                	lui	a4,0x2
1f8010e4:	8f41                	or	a4,a4,s0
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f8010e6:	20001637          	lui	a2,0x20001
1f8010ea:	27862783          	lw	a5,632(a2) # 20001278 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f8010ee:	200016b7          	lui	a3,0x20001
1f8010f2:	27c68693          	addi	a3,a3,636 # 2000127c <g_key_scan_value>
1f8010f6:	c29c                	sw	a5,0(a3)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f8010f8:	00f745b3          	xor	a1,a4,a5
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f8010fc:	c2cc                	sw	a1,4(a3)
    last_key_value_temp = key_value_temp;
1f8010fe:	26e62c23          	sw	a4,632(a2)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f801102:	02f70f63          	beq	a4,a5,1f801140 <key_scan+0x90>
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
1f801106:	4701                	li	a4,0
1f801108:	200017b7          	lui	a5,0x20001
1f80110c:	28e79223          	sh	a4,644(a5) # 20001284 <g_key_scan_value+0x8>
    }
}
1f801110:	40a2                	lw	ra,8(sp)
1f801112:	4412                	lw	s0,4(sp)
1f801114:	4482                	lw	s1,0(sp)
1f801116:	0131                	addi	sp,sp,12
1f801118:	8082                	ret
    if (key_value == KEY_NONE)
1f80111a:	ec8d                	bnez	s1,1f801154 <key_scan+0xa4>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f80111c:	200016b7          	lui	a3,0x20001
1f801120:	2786a783          	lw	a5,632(a3) # 20001278 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f801124:	20001737          	lui	a4,0x20001
1f801128:	27c70713          	addi	a4,a4,636 # 2000127c <g_key_scan_value>
1f80112c:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f80112e:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f801132:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f801134:	2686ac23          	sw	s0,632(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f801138:	00878663          	beq	a5,s0,1f801144 <key_scan+0x94>
        g_key_scan_value.pressed_cnt = 0;
1f80113c:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f80113e:	f469                	bnez	s0,1f801108 <key_scan+0x58>
        g_key_scan_value.pressed_cnt = 0;
1f801140:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f801142:	d3f9                	beqz	a5,1f801108 <key_scan+0x58>
        g_key_scan_value.pressed_cnt++;
1f801144:	200017b7          	lui	a5,0x20001
1f801148:	2847d703          	lhu	a4,644(a5) # 20001284 <g_key_scan_value+0x8>
1f80114c:	0705                	addi	a4,a4,1
1f80114e:	0742                	slli	a4,a4,0x10
1f801150:	8341                	srli	a4,a4,0x10
1f801152:	bf5d                	j	1f801108 <key_scan+0x58>
        omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f801154:	4581                	li	a1,0
1f801156:	4529                	li	a0,10
1f801158:	38e5                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f80115a:	4585                	li	a1,1
1f80115c:	452d                	li	a0,11
1f80115e:	38cd                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f801160:	4585                	li	a1,1
1f801162:	4531                	li	a0,12
1f801164:	30f5                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f801166:	4585                	li	a1,1
1f801168:	4539                	li	a0,14
1f80116a:	30dd                	jal	1f800a50 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f80116c:	4501                	li	a0,0
1f80116e:	3055                	jal	1f800a12 <omw_gpio_read_input_data>
1f801170:	00153413          	seqz	s0,a0
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f801174:	4505                	li	a0,1
1f801176:	3871                	jal	1f800a12 <omw_gpio_read_input_data>
1f801178:	e119                	bnez	a0,1f80117e <key_scan+0xce>
            key_value |= KEY_S5;
1f80117a:	01046413          	ori	s0,s0,16
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f80117e:	4509                	li	a0,2
1f801180:	3849                	jal	1f800a12 <omw_gpio_read_input_data>
1f801182:	e119                	bnez	a0,1f801188 <key_scan+0xd8>
            key_value |= KEY_S9;
1f801184:	10046413          	ori	s0,s0,256
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f801188:	4585                	li	a1,1
1f80118a:	4529                	li	a0,10
1f80118c:	30d1                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f80118e:	4581                	li	a1,0
1f801190:	452d                	li	a0,11
1f801192:	387d                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f801194:	4585                	li	a1,1
1f801196:	4531                	li	a0,12
1f801198:	3865                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f80119a:	4585                	li	a1,1
1f80119c:	4539                	li	a0,14
1f80119e:	384d                	jal	1f800a50 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f8011a0:	4501                	li	a0,0
1f8011a2:	3885                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011a4:	e119                	bnez	a0,1f8011aa <key_scan+0xfa>
            key_value |= KEY_S2;
1f8011a6:	00246413          	ori	s0,s0,2
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f8011aa:	4505                	li	a0,1
1f8011ac:	309d                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011ae:	e119                	bnez	a0,1f8011b4 <key_scan+0x104>
            key_value |= KEY_S6;
1f8011b0:	02046413          	ori	s0,s0,32
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f8011b4:	4509                	li	a0,2
1f8011b6:	38b1                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011b8:	e119                	bnez	a0,1f8011be <key_scan+0x10e>
            key_value |= KEY_S10;
1f8011ba:	20046413          	ori	s0,s0,512
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f8011be:	4585                	li	a1,1
1f8011c0:	4529                	li	a0,10
1f8011c2:	3079                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f8011c4:	4585                	li	a1,1
1f8011c6:	452d                	li	a0,11
1f8011c8:	3061                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f8011ca:	4581                	li	a1,0
1f8011cc:	4531                	li	a0,12
1f8011ce:	3049                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f8011d0:	4585                	li	a1,1
1f8011d2:	4539                	li	a0,14
1f8011d4:	38b5                	jal	1f800a50 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f8011d6:	4501                	li	a0,0
1f8011d8:	382d                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011da:	e119                	bnez	a0,1f8011e0 <key_scan+0x130>
            key_value |= KEY_S3;
1f8011dc:	00446413          	ori	s0,s0,4
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f8011e0:	4505                	li	a0,1
1f8011e2:	3805                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011e4:	e119                	bnez	a0,1f8011ea <key_scan+0x13a>
            key_value |= KEY_S7;
1f8011e6:	04046413          	ori	s0,s0,64
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f8011ea:	4509                	li	a0,2
1f8011ec:	301d                	jal	1f800a12 <omw_gpio_read_input_data>
1f8011ee:	e119                	bnez	a0,1f8011f4 <key_scan+0x144>
            key_value |= KEY_S11;
1f8011f0:	40046413          	ori	s0,s0,1024
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f8011f4:	4585                	li	a1,1
1f8011f6:	4529                	li	a0,10
1f8011f8:	38a1                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f8011fa:	4585                	li	a1,1
1f8011fc:	452d                	li	a0,11
1f8011fe:	3889                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f801200:	4585                	li	a1,1
1f801202:	4531                	li	a0,12
1f801204:	30b1                	jal	1f800a50 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f801206:	4581                	li	a1,0
1f801208:	4539                	li	a0,14
1f80120a:	3099                	jal	1f800a50 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f80120c:	4501                	li	a0,0
1f80120e:	805ff0ef          	jal	1f800a12 <omw_gpio_read_input_data>
1f801212:	e119                	bnez	a0,1f801218 <key_scan+0x168>
            key_value |= KEY_S4;
1f801214:	00846413          	ori	s0,s0,8
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f801218:	4505                	li	a0,1
1f80121a:	ff8ff0ef          	jal	1f800a12 <omw_gpio_read_input_data>
1f80121e:	e119                	bnez	a0,1f801224 <key_scan+0x174>
            key_value |= KEY_S8;
1f801220:	08046413          	ori	s0,s0,128
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f801224:	4509                	li	a0,2
1f801226:	fecff0ef          	jal	1f800a12 <omw_gpio_read_input_data>
1f80122a:	e511                	bnez	a0,1f801236 <key_scan+0x186>
            key_value |= KEY_S12;
1f80122c:	6785                	lui	a5,0x1
1f80122e:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f801232:	8c5d                	or	s0,s0,a5
1f801234:	b5e5                	j	1f80111c <key_scan+0x6c>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f801236:	200016b7          	lui	a3,0x20001
1f80123a:	2786a783          	lw	a5,632(a3) # 20001278 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f80123e:	20001737          	lui	a4,0x20001
1f801242:	27c70713          	addi	a4,a4,636 # 2000127c <g_key_scan_value>
1f801246:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f801248:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f80124c:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f80124e:	2686ac23          	sw	s0,632(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f801252:	ee8795e3          	bne	a5,s0,1f80113c <key_scan+0x8c>
1f801256:	b5ed                	j	1f801140 <key_scan+0x90>

1f801258 <key_is_pressed>:



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
1f801258:	200017b7          	lui	a5,0x20001
1f80125c:	27c78793          	addi	a5,a5,636 # 2000127c <g_key_scan_value>
1f801260:	4388                	lw	a0,0(a5)
1f801262:	43dc                	lw	a5,4(a5)
1f801264:	8d5d                	or	a0,a0,a5
    {
        return 1;
    }
    return 0;
}
1f801266:	00a03533          	snez	a0,a0
1f80126a:	8082                	ret

1f80126c <omw_wdt_feed>:
#include "omw_wdt.h"
//#include "math.h"

void omw_wdt_feed(uint16_t ms)
{
	uint16_t time = (32000 - ms)/125;
1f80126c:	67a1                	lui	a5,0x8
1f80126e:	d0078793          	addi	a5,a5,-768 # 7d00 <__RAM_SIZE+0x3d00>
1f801272:	8f89                	sub	a5,a5,a0
1f801274:	07d00713          	li	a4,125
1f801278:	02e7c7b3          	div	a5,a5,a4
//	uint16_t time = 256-ceil(ms/125);
	SYS_CTRL->WDT_SET = time;
1f80127c:	0ff7f793          	zext.b	a5,a5
1f801280:	40000737          	lui	a4,0x40000
1f801284:	10f70023          	sb	a5,256(a4) # 40000100 <__StackTop+0x1fffc100>
}
1f801288:	8082                	ret

1f80128a <omw_wdt_en>:


void omw_wdt_en(FunctionalState NEWSTATE)
{
//	assert_param(IS_FUNCTIONAL_STATE(NEWSTATE));
	if(NEWSTATE != DISABLE)
1f80128a:	c911                	beqz	a0,1f80129e <omw_wdt_en+0x14>
		SYS_CTRL->WDT_CFG |= ENABLE;
1f80128c:	40000737          	lui	a4,0x40000
1f801290:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
1f801294:	0017e793          	ori	a5,a5,1
1f801298:	10f70223          	sb	a5,260(a4)
1f80129c:	8082                	ret
	else
		SYS_CTRL->WDT_CFG &= ~ENABLE;
1f80129e:	40000737          	lui	a4,0x40000
1f8012a2:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
1f8012a6:	0fe7f793          	andi	a5,a5,254
1f8012aa:	10f70223          	sb	a5,260(a4)
}
1f8012ae:	8082                	ret

1f8012b0 <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f8012b0:	1f803737          	lui	a4,0x1f803
1f8012b4:	bc470713          	addi	a4,a4,-1084 # 1f802bc4 <__copy_table_start__>
1f8012b8:	1f8037b7          	lui	a5,0x1f803
1f8012bc:	bd078793          	addi	a5,a5,-1072 # 1f802bd0 <__copy_table_end__>
1f8012c0:	86ba                	mv	a3,a4
1f8012c2:	853e                	mv	a0,a5
1f8012c4:	04f76563          	bltu	a4,a5,1f80130e <ram_init+0x5e>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f8012c8:	1f803737          	lui	a4,0x1f803
1f8012cc:	bd070713          	addi	a4,a4,-1072 # 1f802bd0 <__copy_table_end__>
1f8012d0:	1f8037b7          	lui	a5,0x1f803
1f8012d4:	bd878793          	addi	a5,a5,-1064 # 1f802bd8 <__etext>
1f8012d8:	06f77063          	bgeu	a4,a5,1f801338 <ram_init+0x88>
1f8012dc:	86ba                	mv	a3,a4
1f8012de:	1f8035b7          	lui	a1,0x1f803
1f8012e2:	bd758593          	addi	a1,a1,-1065 # 1f802bd7 <__copy_table_end__+0x7>
1f8012e6:	8d99                	sub	a1,a1,a4
1f8012e8:	99e1                	andi	a1,a1,-8
1f8012ea:	05a1                	addi	a1,a1,8
1f8012ec:	95ba                	add	a1,a1,a4
1f8012ee:	a089                	j	1f801330 <ram_init+0x80>
            pTable->dest[i] = pTable->src[i];
1f8012f0:	00279613          	slli	a2,a5,0x2
1f8012f4:	4298                	lw	a4,0(a3)
1f8012f6:	9732                	add	a4,a4,a2
1f8012f8:	430c                	lw	a1,0(a4)
1f8012fa:	42d8                	lw	a4,4(a3)
1f8012fc:	9732                	add	a4,a4,a2
1f8012fe:	c30c                	sw	a1,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801300:	0785                	addi	a5,a5,1
1f801302:	4698                	lw	a4,8(a3)
1f801304:	fee7e6e3          	bltu	a5,a4,1f8012f0 <ram_init+0x40>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f801308:	06b1                	addi	a3,a3,12
1f80130a:	faa6ffe3          	bgeu	a3,a0,1f8012c8 <ram_init+0x18>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f80130e:	4698                	lw	a4,8(a3)
1f801310:	4781                	li	a5,0
1f801312:	ff79                	bnez	a4,1f8012f0 <ram_init+0x40>
1f801314:	bfd5                	j	1f801308 <ram_init+0x58>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
1f801316:	4298                	lw	a4,0(a3)
1f801318:	00279613          	slli	a2,a5,0x2
1f80131c:	9732                	add	a4,a4,a2
1f80131e:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801322:	0785                	addi	a5,a5,1
1f801324:	42d8                	lw	a4,4(a3)
1f801326:	fee7e8e3          	bltu	a5,a4,1f801316 <ram_init+0x66>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f80132a:	06a1                	addi	a3,a3,8
1f80132c:	00b68663          	beq	a3,a1,1f801338 <ram_init+0x88>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801330:	42d8                	lw	a4,4(a3)
1f801332:	4781                	li	a5,0
1f801334:	f36d                	bnez	a4,1f801316 <ram_init+0x66>
1f801336:	bfd5                	j	1f80132a <ram_init+0x7a>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
1f801338:	8082                	ret

1f80133a <SystemInit>:

void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
1f80133a:	1161                	addi	sp,sp,-8
1f80133c:	c206                	sw	ra,4(sp)
1f80133e:	c022                	sw	s0,0(sp)
    EN_RTC();
1f801340:	40080437          	lui	s0,0x40080
1f801344:	4785                	li	a5,1
1f801346:	c83c                	sw	a5,80(s0)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
1f801348:	42000737          	lui	a4,0x42000
1f80134c:	6785                	lui	a5,0x1
1f80134e:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1f801352:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>

    #ifndef OMW_ON_FPGA
    #ifndef OMW_MCU_ONLY
    PMU_OnChip_Init();
1f801356:	26d000ef          	jal	1f801dc2 <PMU_OnChip_Init>
    #endif
    #endif

	#ifdef OMW_EN_DEEP_SLEEP
    #ifndef OMW_OTP_ROM_TEST
    AON_CTRL->AON_CTRL0 = 0x7A;
1f80135a:	07a00793          	li	a5,122
1f80135e:	00f40023          	sb	a5,0(s0) # 40080000 <__StackTop+0x2007c000>
    #else
    AON_CTRL->AON_CTRL0 = 0xFA;
    #endif
    AON_CTRL->GOSLEEP   = 0;
1f801362:	04040423          	sb	zero,72(s0)

    #ifdef OMW_EN_FORCE_SLEEP
    force_sleep_wakeup_check();
    #endif

    (void)omw_sleep_clr_wkup_rec();
1f801366:	2a59                	jal	1f8014fc <omw_sleep_clr_wkup_rec>
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
1f801368:	400007b7          	lui	a5,0x40000
1f80136c:	53d8                	lw	a4,36(a5)
1f80136e:	22076713          	ori	a4,a4,544
1f801372:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
1f801374:	53d8                	lw	a4,36(a5)
1f801376:	fffd06b7          	lui	a3,0xfffd0
1f80137a:	16fd                	addi	a3,a3,-1 # fffcffff <__StackTop+0xdffcbfff>
1f80137c:	8f75                	and	a4,a4,a3
1f80137e:	66c1                	lui	a3,0x10
1f801380:	8f55                	or	a4,a4,a3
1f801382:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
1f801384:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // int t = *(volatile int *)(0x40000024);
    // t = t + (0x02<<18);
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
1f801388:	00c72537          	lui	a0,0xc72
1f80138c:	3f850513          	addi	a0,a0,1016 # c723f8 <__ROM_SIZE+0xc323f8>
1f801390:	007ff097          	auipc	ra,0x7ff
1f801394:	20a080e7          	jalr	522(ra) # 2000059a <unused_gpio_mask_parse_and_set>
    #endif
}
1f801398:	4092                	lw	ra,4(sp)
1f80139a:	4402                	lw	s0,0(sp)
1f80139c:	0121                	addi	sp,sp,8
1f80139e:	8082                	ret

1f8013a0 <TIMER0_Handler>:
    RF_2G4_RADIO_Handler();
}
#endif

ATTRIBUTE_ISR void  TIMER0_Handler(void)
{
1f8013a0:	fd810113          	addi	sp,sp,-40
1f8013a4:	d206                	sw	ra,36(sp)
1f8013a6:	d016                	sw	t0,32(sp)
1f8013a8:	ce1a                	sw	t1,28(sp)
1f8013aa:	cc1e                	sw	t2,24(sp)
1f8013ac:	ca2a                	sw	a0,20(sp)
1f8013ae:	c82e                	sw	a1,16(sp)
1f8013b0:	c632                	sw	a2,12(sp)
1f8013b2:	c436                	sw	a3,8(sp)
1f8013b4:	c23a                	sw	a4,4(sp)
1f8013b6:	c03e                	sw	a5,0(sp)
    omw_timer_it_clr();
1f8013b8:	843ff0ef          	jal	1f800bfa <omw_timer_it_clr>
	num_timer1++;
1f8013bc:	200017b7          	lui	a5,0x20001
1f8013c0:	2757c703          	lbu	a4,629(a5) # 20001275 <num_timer1>
1f8013c4:	0705                	addi	a4,a4,1
1f8013c6:	0ff77713          	zext.b	a4,a4
1f8013ca:	26e78aa3          	sb	a4,629(a5)
	num_timer2++;
1f8013ce:	200016b7          	lui	a3,0x20001
1f8013d2:	2746c783          	lbu	a5,628(a3) # 20001274 <num_timer2>
1f8013d6:	0785                	addi	a5,a5,1
1f8013d8:	0ff7f793          	zext.b	a5,a5
1f8013dc:	26f68a23          	sb	a5,628(a3)
	if (num_timer1>=20) {
1f8013e0:	46cd                	li	a3,19
1f8013e2:	00e6fb63          	bgeu	a3,a4,1f8013f8 <TIMER0_Handler+0x58>
		num_timer1 = 0;
1f8013e6:	20001737          	lui	a4,0x20001
1f8013ea:	26070aa3          	sb	zero,629(a4) # 20001275 <num_timer1>
		Key_status = 1;
1f8013ee:	20001737          	lui	a4,0x20001
1f8013f2:	4685                	li	a3,1
1f8013f4:	26d709a3          	sb	a3,627(a4) # 20001273 <Key_status>
	}
	
	if (num_timer2>=20) {
1f8013f8:	474d                	li	a4,19
1f8013fa:	00f77b63          	bgeu	a4,a5,1f801410 <TIMER0_Handler+0x70>
		num_timer2 = 0;
1f8013fe:	200017b7          	lui	a5,0x20001
1f801402:	26078a23          	sb	zero,628(a5) # 20001274 <num_timer2>
		Sleep_flg = 1;
1f801406:	200017b7          	lui	a5,0x20001
1f80140a:	4705                	li	a4,1
1f80140c:	26e78923          	sb	a4,626(a5) # 20001272 <Sleep_flg>
	}
}
1f801410:	5092                	lw	ra,36(sp)
1f801412:	5282                	lw	t0,32(sp)
1f801414:	4372                	lw	t1,28(sp)
1f801416:	43e2                	lw	t2,24(sp)
1f801418:	4552                	lw	a0,20(sp)
1f80141a:	45c2                	lw	a1,16(sp)
1f80141c:	4632                	lw	a2,12(sp)
1f80141e:	46a2                	lw	a3,8(sp)
1f801420:	4712                	lw	a4,4(sp)
1f801422:	4782                	lw	a5,0(sp)
1f801424:	02810113          	addi	sp,sp,40
1f801428:	30200073          	mret

1f80142c <t1001_sleep_restore_uart_reg_info>:
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
    }
}

void t1001_sleep_restore_uart_reg_info(uint32_t * uart, uint32_t * save_buf)
{
1f80142c:	1141                	addi	sp,sp,-16
1f80142e:	c606                	sw	ra,12(sp)
1f801430:	c422                	sw	s0,8(sp)
1f801432:	c226                	sw	s1,4(sp)
1f801434:	c02a                	sw	a0,0(sp)
1f801436:	84ae                	mv	s1,a1
    volatile uint32_t * uart_reg_base = (volatile uint32_t *)uart;

    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f801438:	4401                	li	s0,0
1f80143a:	a01d                	j	1f801460 <t1001_sleep_restore_uart_reg_info+0x34>
    {
        if (i == IER_DLL)
        {
            wait_uart_not_busy(uart);
1f80143c:	4502                	lw	a0,0(sp)
1f80143e:	c50ff0ef          	jal	1f80088e <wait_uart_not_busy>

            uart_reg_base[OMW_UART_LCR] |= 0x80; //LCR_DLAB
1f801442:	4702                	lw	a4,0(sp)
1f801444:	475c                	lw	a5,12(a4)
1f801446:	0807e793          	ori	a5,a5,128
1f80144a:	c75c                	sw	a5,12(a4)
        }

        uart_reg_base[uart_addr_idx_list[i]] = save_buf[i];
1f80144c:	200007b7          	lui	a5,0x20000
1f801450:	0f97c783          	lbu	a5,249(a5) # 200000f9 <uart_addr_idx_list+0x5>
1f801454:	078a                	slli	a5,a5,0x2
1f801456:	97ba                	add	a5,a5,a4
1f801458:	4098                	lw	a4,0(s1)
1f80145a:	c398                	sw	a4,0(a5)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f80145c:	0405                	addi	s0,s0,1
1f80145e:	0491                	addi	s1,s1,4
        if (i == IER_DLL)
1f801460:	4795                	li	a5,5
1f801462:	fcf40de3          	beq	s0,a5,1f80143c <t1001_sleep_restore_uart_reg_info+0x10>
        uart_reg_base[uart_addr_idx_list[i]] = save_buf[i];
1f801466:	200007b7          	lui	a5,0x20000
1f80146a:	0f478793          	addi	a5,a5,244 # 200000f4 <uart_addr_idx_list>
1f80146e:	97a2                	add	a5,a5,s0
1f801470:	0007c783          	lbu	a5,0(a5)
1f801474:	078a                	slli	a5,a5,0x2
1f801476:	4702                	lw	a4,0(sp)
1f801478:	97ba                	add	a5,a5,a4
1f80147a:	4098                	lw	a4,0(s1)
1f80147c:	c398                	sw	a4,0(a5)

        if (i == IER_DLF)
1f80147e:	479d                	li	a5,7
1f801480:	fcf41ee3          	bne	s0,a5,1f80145c <t1001_sleep_restore_uart_reg_info+0x30>
        {
            uart_reg_base[OMW_UART_LCR] &= (~0x80); //LCR_DLAB
1f801484:	4702                	lw	a4,0(sp)
1f801486:	475c                	lw	a5,12(a4)
1f801488:	f7f7f793          	andi	a5,a5,-129
1f80148c:	c75c                	sw	a5,12(a4)
        }
    }
}
1f80148e:	40b2                	lw	ra,12(sp)
1f801490:	4422                	lw	s0,8(sp)
1f801492:	4492                	lw	s1,4(sp)
1f801494:	0141                	addi	sp,sp,16
1f801496:	8082                	ret

1f801498 <t1001_cfg_wakeup_gpio>:

#define MAX_GPIO_NR  24
uint32_t   unused_gpio_mask_when_sleep;

void t1001_cfg_wakeup_gpio(uint32_t gpio_mask, uint8_t is_n_wakeup)
{
1f801498:	1131                	addi	sp,sp,-20
1f80149a:	c806                	sw	ra,16(sp)
1f80149c:	c622                	sw	s0,12(sp)
1f80149e:	c426                	sw	s1,8(sp)
1f8014a0:	84aa                	mv	s1,a0
1f8014a2:	c22e                	sw	a1,4(sp)
    unused_gpio_mask_when_sleep &= ~gpio_mask;
1f8014a4:	20001737          	lui	a4,0x20001
1f8014a8:	fff54793          	not	a5,a0
1f8014ac:	28872683          	lw	a3,648(a4) # 20001288 <unused_gpio_mask_when_sleep>
1f8014b0:	8ff5                	and	a5,a5,a3
1f8014b2:	28f72423          	sw	a5,648(a4)

    for (int i = 0; i < MAX_GPIO_NR; i++)
1f8014b6:	0015b793          	seqz	a5,a1
1f8014ba:	0796                	slli	a5,a5,0x5
1f8014bc:	02078793          	addi	a5,a5,32
1f8014c0:	c03e                	sw	a5,0(sp)
1f8014c2:	4401                	li	s0,0
1f8014c4:	a029                	j	1f8014ce <t1001_cfg_wakeup_gpio+0x36>
1f8014c6:	0405                	addi	s0,s0,1
1f8014c8:	47e1                	li	a5,24
1f8014ca:	00f40b63          	beq	s0,a5,1f8014e0 <t1001_cfg_wakeup_gpio+0x48>
    {
        if ((gpio_mask >> i) & 0x1)
1f8014ce:	0084d7b3          	srl	a5,s1,s0
1f8014d2:	8b85                	andi	a5,a5,1
1f8014d4:	dbed                	beqz	a5,1f8014c6 <t1001_cfg_wakeup_gpio+0x2e>
        {
            uint32_t func_val = is_n_wakeup ? 0x20 : 0x40;
            //TODO: if has remap, need to cfg remap regs
            omw_gpio_set_func(i, func_val);
1f8014d6:	4582                	lw	a1,0(sp)
1f8014d8:	8522                	mv	a0,s0
1f8014da:	cfcff0ef          	jal	1f8009d6 <omw_gpio_set_func>
1f8014de:	b7e5                	j	1f8014c6 <t1001_cfg_wakeup_gpio+0x2e>
        }
    }

    /* Setup the Wakeup Source */
    if (!is_n_wakeup)
1f8014e0:	4792                	lw	a5,4(sp)
1f8014e2:	eb89                	bnez	a5,1f8014f4 <t1001_cfg_wakeup_gpio+0x5c>
    {
        AON_CTRL->WAKEUP_CTRL0 = gpio_mask;
1f8014e4:	400807b7          	lui	a5,0x40080
1f8014e8:	cb84                	sw	s1,16(a5)
    }
    else
    {
        AON_CTRL->WAKEUP_CTRL1 = gpio_mask;
    }
}
1f8014ea:	40c2                	lw	ra,16(sp)
1f8014ec:	4432                	lw	s0,12(sp)
1f8014ee:	44a2                	lw	s1,8(sp)
1f8014f0:	0151                	addi	sp,sp,20
1f8014f2:	8082                	ret
        AON_CTRL->WAKEUP_CTRL1 = gpio_mask;
1f8014f4:	400807b7          	lui	a5,0x40080
1f8014f8:	cbc4                	sw	s1,20(a5)
}
1f8014fa:	bfc5                	j	1f8014ea <t1001_cfg_wakeup_gpio+0x52>

1f8014fc <omw_sleep_clr_wkup_rec>:

}

uint32_t omw_sleep_clr_wkup_rec()
{
    uint32_t  w_rec = AON_CTRL->WAKEUP_RECORD;
1f8014fc:	400807b7          	lui	a5,0x40080
1f801500:	4fc8                	lw	a0,28(a5)

    if (w_rec)
1f801502:	c515                	beqz	a0,1f80152e <omw_sleep_clr_wkup_rec+0x32>
{
1f801504:	1171                	addi	sp,sp,-4
    {
        AON_CTRL->WAKEUP_CLEAR = w_rec;
1f801506:	cf88                	sw	a0,24(a5)
        for (volatile int i = 0; i < 500; i++);
1f801508:	c002                	sw	zero,0(sp)
1f80150a:	4702                	lw	a4,0(sp)
1f80150c:	1f300793          	li	a5,499
1f801510:	00e7c963          	blt	a5,a4,1f801522 <omw_sleep_clr_wkup_rec+0x26>
1f801514:	873e                	mv	a4,a5
1f801516:	4782                	lw	a5,0(sp)
1f801518:	0785                	addi	a5,a5,1 # 40080001 <__StackTop+0x2007c001>
1f80151a:	c03e                	sw	a5,0(sp)
1f80151c:	4782                	lw	a5,0(sp)
1f80151e:	fef75ce3          	bge	a4,a5,1f801516 <omw_sleep_clr_wkup_rec+0x1a>
        AON_CTRL->WAKEUP_CLEAR = 0;
1f801522:	400807b7          	lui	a5,0x40080
1f801526:	0007ac23          	sw	zero,24(a5) # 40080018 <__StackTop+0x2007c018>
    }

    return w_rec;
}
1f80152a:	0111                	addi	sp,sp,4
1f80152c:	8082                	ret
1f80152e:	8082                	ret

1f801530 <omw_sleep_goto_sleep>:
#ifdef CONFIG_OTP_PROGRAM
extern uint8_t has_otp;
#endif

uint32_t omw_sleep_goto_sleep()
{
1f801530:	f6c10113          	addi	sp,sp,-148
1f801534:	c906                	sw	ra,144(sp)
1f801536:	c722                	sw	s0,140(sp)
1f801538:	c526                	sw	s1,136(sp)
    #ifdef CONFIG_FLASH_PROGRAM
    has_flash = CONFIG_FLASH_PROGRAM;
1f80153a:	4405                	li	s0,1
1f80153c:	200017b7          	lui	a5,0x20001
1f801540:	40878223          	sb	s0,1028(a5) # 20001404 <has_flash>
    gpio_vdd_pin1 = OMW_FLASH_VDDIO_PIN1;
1f801544:	57fd                	li	a5,-1
1f801546:	20000737          	lui	a4,0x20000
1f80154a:	56f70623          	sb	a5,1388(a4) # 2000056c <gpio_vdd_pin1>
    gpio_vdd_pin2 = OMW_FLASH_VDDIO_PIN2;
1f80154e:	20000737          	lui	a4,0x20000
1f801552:	56f706a3          	sb	a5,1389(a4) # 2000056d <gpio_vdd_pin2>
    #endif

    #ifdef CONFIG_OTP_PROGRAM
    has_otp = CONFIG_OTP_PROGRAM;
1f801556:	200017b7          	lui	a5,0x20001
1f80155a:	408782a3          	sb	s0,1029(a5) # 20001405 <has_otp>
    g_save_buf = reg_save_buf;
1f80155e:	200014b7          	lui	s1,0x20001
1f801562:	103c                	addi	a5,sp,40
1f801564:	28f4ac23          	sw	a5,664(s1) # 20001298 <g_save_buf>
    unused_gpio_mask_when_sleep = OMW_WHEN_SLEEP_GPIO_MASK;
1f801568:	20001737          	lui	a4,0x20001
1f80156c:	010007b7          	lui	a5,0x1000
1f801570:	17e1                	addi	a5,a5,-8 # fffff8 <__ROM_SIZE+0xfbfff8>
1f801572:	28f72423          	sw	a5,648(a4) # 20001288 <unused_gpio_mask_when_sleep>
        t1001_cfg_wakeup_gpio(gpioWakeBitMask, 0);
1f801576:	4581                	li	a1,0
1f801578:	4501                	li	a0,0
1f80157a:	3f39                	jal	1f801498 <t1001_cfg_wakeup_gpio>
        t1001_cfg_wakeup_gpio(gpionWakeBitMask, 1);
1f80157c:	85a2                	mv	a1,s0
1f80157e:	451d                	li	a0,7
1f801580:	3f21                	jal	1f801498 <t1001_cfg_wakeup_gpio>
    uart0_save_buf = uart0_save_buf_lc;
1f801582:	200017b7          	lui	a5,0x20001
1f801586:	0038                	addi	a4,sp,8
1f801588:	28e7aa23          	sw	a4,660(a5) # 20001294 <uart0_save_buf>
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f80158c:	1f803437          	lui	s0,0x1f803
1f801590:	b0040413          	addi	s0,s0,-1280 # 1f802b00 <addr_list>
1f801594:	2984a703          	lw	a4,664(s1)
1f801598:	06040493          	addi	s1,s0,96
        g_save_buf[i] = *(uint32_t *)addr_list[i];
1f80159c:	87a2                	mv	a5,s0
1f80159e:	4394                	lw	a3,0(a5)
1f8015a0:	4294                	lw	a3,0(a3)
1f8015a2:	c314                	sw	a3,0(a4)
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f8015a4:	0791                	addi	a5,a5,4
1f8015a6:	0711                	addi	a4,a4,4
1f8015a8:	fe979be3          	bne	a5,s1,1f80159e <omw_sleep_goto_sleep+0x6e>
1f8015ac:	003c                	addi	a5,sp,8
1f8015ae:	c23e                	sw	a5,4(sp)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f8015b0:	c002                	sw	zero,0(sp)
        if (i == IER_DLL)
1f8015b2:	4795                	li	a5,5
1f8015b4:	4702                	lw	a4,0(sp)
1f8015b6:	0ef70163          	beq	a4,a5,1f801698 <omw_sleep_goto_sleep+0x168>
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
1f8015ba:	200007b7          	lui	a5,0x20000
1f8015be:	0f478793          	addi	a5,a5,244 # 200000f4 <uart_addr_idx_list>
1f8015c2:	4682                	lw	a3,0(sp)
1f8015c4:	97b6                	add	a5,a5,a3
1f8015c6:	0007c783          	lbu	a5,0(a5)
1f8015ca:	078a                	slli	a5,a5,0x2
1f8015cc:	41001737          	lui	a4,0x41001
1f8015d0:	97ba                	add	a5,a5,a4
1f8015d2:	439c                	lw	a5,0(a5)
1f8015d4:	4712                	lw	a4,4(sp)
1f8015d6:	c31c                	sw	a5,0(a4)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f8015d8:	0685                	addi	a3,a3,1
1f8015da:	c036                	sw	a3,0(sp)
1f8015dc:	00470793          	addi	a5,a4,4 # 41001004 <__StackTop+0x20ffd004>
1f8015e0:	c23e                	sw	a5,4(sp)
1f8015e2:	47a1                	li	a5,8
1f8015e4:	fcf697e3          	bne	a3,a5,1f8015b2 <omw_sleep_goto_sleep+0x82>
	Timer_load_Count = *(volatile uint32_t *)(0x41008000);	//计数寄存器保存
1f8015e8:	410087b7          	lui	a5,0x41008
1f8015ec:	4398                	lw	a4,0(a5)
1f8015ee:	200017b7          	lui	a5,0x20001
1f8015f2:	28e7a623          	sw	a4,652(a5) # 2000128c <Timer_load_Count>
	omw_timer_en(TIMER0,DISABLE);
1f8015f6:	4581                	li	a1,0
1f8015f8:	4501                	li	a0,0
1f8015fa:	cbeff0ef          	jal	1f800ab8 <omw_timer_en>
	omw_timer_it_en(TIMER0,DISABLE);
1f8015fe:	4581                	li	a1,0
1f801600:	4501                	li	a0,0
1f801602:	dc4ff0ef          	jal	1f800bc6 <omw_timer_it_en>
	omw_timer_it_clr();
1f801606:	df4ff0ef          	jal	1f800bfa <omw_timer_it_clr>
    AON_CTRL->CPU_RST_CLR = 0x3ff;
1f80160a:	400807b7          	lui	a5,0x40080
1f80160e:	3ff00713          	li	a4,1023
1f801612:	08e79223          	sh	a4,132(a5) # 40080084 <__StackTop+0x2007c084>
    AON_CTRL->WAKEUP_CLEAR = 0x1000000;
1f801616:	01000737          	lui	a4,0x1000
1f80161a:	cf98                	sw	a4,24(a5)
    T1001_ChipSleepCriticalWork();
1f80161c:	00800097          	auipc	ra,0x800
1f801620:	a06080e7          	jalr	-1530(ra) # 20001022 <T1001_ChipSleepCriticalWork>
    __ASM volatile("csrc mstatus, 8");
1f801624:	30047073          	csrci	mstatus,8
    t1001_sleep_restore_uart_reg_info(OMW_UART0, uart0_save_buf);
1f801628:	200017b7          	lui	a5,0x20001
1f80162c:	2947a583          	lw	a1,660(a5) # 20001294 <uart0_save_buf>
1f801630:	41001537          	lui	a0,0x41001
1f801634:	3be5                	jal	1f80142c <t1001_sleep_restore_uart_reg_info>
        *(uint32_t *)addr_list[i] = g_save_buf[i];
1f801636:	200017b7          	lui	a5,0x20001
1f80163a:	2987a783          	lw	a5,664(a5) # 20001298 <g_save_buf>
1f80163e:	4394                	lw	a3,0(a5)
1f801640:	4018                	lw	a4,0(s0)
1f801642:	c314                	sw	a3,0(a4)
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f801644:	0411                	addi	s0,s0,4
1f801646:	0791                	addi	a5,a5,4
1f801648:	fe941be3          	bne	s0,s1,1f80163e <omw_sleep_goto_sleep+0x10e>
	*(volatile uint32_t *)(0x41008000) = Timer_load_Count;
1f80164c:	200017b7          	lui	a5,0x20001
1f801650:	28c7a703          	lw	a4,652(a5) # 2000128c <Timer_load_Count>
1f801654:	410087b7          	lui	a5,0x41008
1f801658:	c398                	sw	a4,0(a5)
	omw_timer_it_clr();
1f80165a:	da0ff0ef          	jal	1f800bfa <omw_timer_it_clr>
	omw_timer_en(TIMER0,ENABLE);
1f80165e:	4585                	li	a1,1
1f801660:	4501                	li	a0,0
1f801662:	c56ff0ef          	jal	1f800ab8 <omw_timer_en>
	omw_timer_it_en(TIMER0,ENABLE);
1f801666:	4585                	li	a1,1
1f801668:	4501                	li	a0,0
1f80166a:	d5cff0ef          	jal	1f800bc6 <omw_timer_it_en>
    sleep_wakeup_reason = AON_CTRL->CPU_RST_RCD;
1f80166e:	400807b7          	lui	a5,0x40080
1f801672:	0807d683          	lhu	a3,128(a5) # 40080080 <__StackTop+0x2007c080>
1f801676:	20001737          	lui	a4,0x20001
1f80167a:	28d72823          	sw	a3,656(a4) # 20001290 <sleep_wakeup_reason>
    AON_CTRL->CPU_RST_CLR = 0x3ff;
1f80167e:	3ff00713          	li	a4,1023
1f801682:	08e79223          	sh	a4,132(a5)
    __ASM volatile("csrs mstatus, 8");
1f801686:	30046073          	csrsi	mstatus,8
    #endif

    T1001_InternalSleep(OMW_GPIO_WAKEUP_MASK, OMW_GPIO_nWAKEUP_MASK);

    return AON_CTRL->WAKEUP_RECORD;
1f80168a:	4fc8                	lw	a0,28(a5)
}
1f80168c:	40ca                	lw	ra,144(sp)
1f80168e:	443a                	lw	s0,140(sp)
1f801690:	44aa                	lw	s1,136(sp)
1f801692:	09410113          	addi	sp,sp,148
1f801696:	8082                	ret
            wait_uart_not_busy(uart);
1f801698:	41001537          	lui	a0,0x41001
1f80169c:	9f2ff0ef          	jal	1f80088e <wait_uart_not_busy>
            uart_reg_base[OMW_UART_LCR] |= 0x80; //LCR_DLAB
1f8016a0:	41001737          	lui	a4,0x41001
1f8016a4:	475c                	lw	a5,12(a4)
1f8016a6:	0807e793          	ori	a5,a5,128
1f8016aa:	c75c                	sw	a5,12(a4)
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
1f8016ac:	200007b7          	lui	a5,0x20000
1f8016b0:	0f478793          	addi	a5,a5,244 # 200000f4 <uart_addr_idx_list>
1f8016b4:	4682                	lw	a3,0(sp)
1f8016b6:	97b6                	add	a5,a5,a3
1f8016b8:	0007c783          	lbu	a5,0(a5)
1f8016bc:	078a                	slli	a5,a5,0x2
1f8016be:	97ba                	add	a5,a5,a4
1f8016c0:	439c                	lw	a5,0(a5)
1f8016c2:	4712                	lw	a4,4(sp)
1f8016c4:	c31c                	sw	a5,0(a4)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f8016c6:	00168793          	addi	a5,a3,1
1f8016ca:	c03e                	sw	a5,0(sp)
1f8016cc:	00470793          	addi	a5,a4,4 # 41001004 <__StackTop+0x20ffd004>
1f8016d0:	c23e                	sw	a5,4(sp)
1f8016d2:	b5c5                	j	1f8015b2 <omw_sleep_goto_sleep+0x82>

1f8016d4 <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
1f8016d4:	300477f3          	csrrci	a5,mstatus,8

    while(1);
1f8016d8:	a001                	j	1f8016d8 <Default_Handler+0x4>

1f8016da <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
1f8016da:	e0800737          	lui	a4,0xe0800
1f8016de:	435c                	lw	a5,4(a4)
1f8016e0:	83d1                	srli	a5,a5,0x14
1f8016e2:	8bf9                	andi	a5,a5,30
1f8016e4:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
1f8016e8:	4701                	li	a4,0
1f8016ea:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
1f8016ee:	6585                	lui	a1,0x1
1f8016f0:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
1f8016f2:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
1f8016f6:	00271793          	slli	a5,a4,0x2
1f8016fa:	97aa                	add	a5,a5,a0
1f8016fc:	97ae                	add	a5,a5,a1
1f8016fe:	00d78023          	sb	a3,0(a5)
        CLIC->CLICINT[i].IE = 0;
1f801702:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
1f801706:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
1f80170a:	0705                	addi	a4,a4,1
1f80170c:	fec715e3          	bne	a4,a2,1f8016f6 <clic_init+0x1c>
}
1f801710:	8082                	ret

1f801712 <sys_entry>:
{
1f801712:	1171                	addi	sp,sp,-4
1f801714:	c006                	sw	ra,0(sp)
    ram_init();
1f801716:	3e69                	jal	1f8012b0 <ram_init>
    clic_init();
1f801718:	37c9                	jal	1f8016da <clic_init>
    SystemInit();
1f80171a:	3105                	jal	1f80133a <SystemInit>
    GLOBAL_INT_START();
1f80171c:	300467f3          	csrrsi	a5,mstatus,8
    main();
1f801720:	f6ffe0ef          	jal	1f80068e <main>
}
1f801724:	4082                	lw	ra,0(sp)
1f801726:	0111                	addi	sp,sp,4
1f801728:	8082                	ret

1f80172a <RF_2G4_DescInit_Mode>:
1f80172a:	200017b7          	lui	a5,0x20001
1f80172e:	32e7c703          	lbu	a4,814(a5) # 2000132e <rf_2g4_thld+0x2>
1f801732:	420027b7          	lui	a5,0x42002
1f801736:	0c07a683          	lw	a3,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f80173a:	07f6f693          	andi	a3,a3,127
1f80173e:	0cd7a023          	sw	a3,192(a5)
1f801742:	0cc7a683          	lw	a3,204(a5)
1f801746:	ffd00637          	lui	a2,0xffd00
1f80174a:	167d                	addi	a2,a2,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f80174c:	8ef1                	and	a3,a3,a2
1f80174e:	0cd7a623          	sw	a3,204(a5)
1f801752:	0cc7a683          	lw	a3,204(a5)
1f801756:	00100637          	lui	a2,0x100
1f80175a:	8ed1                	or	a3,a3,a2
1f80175c:	0cd7a623          	sw	a3,204(a5)
1f801760:	0cc7a683          	lw	a3,204(a5)
1f801764:	cff6f693          	andi	a3,a3,-769
1f801768:	0cd7a623          	sw	a3,204(a5)
1f80176c:	0cc7a683          	lw	a3,204(a5)
1f801770:	1006e693          	ori	a3,a3,256
1f801774:	0cd7a623          	sw	a3,204(a5)
1f801778:	420017b7          	lui	a5,0x42001
1f80177c:	53f4                	lw	a3,100(a5)
1f80177e:	0607a223          	sw	zero,100(a5) # 42001064 <__StackTop+0x21ffd064>
1f801782:	200017b7          	lui	a5,0x20001
1f801786:	2aa7c783          	lbu	a5,682(a5) # 200012aa <rf_2g4_mgr+0x2>
1f80178a:	cf9d                	beqz	a5,1f8017c8 <RF_2G4_DescInit_Mode+0x9e>
1f80178c:	4685                	li	a3,1
1f80178e:	04d78563          	beq	a5,a3,1f8017d8 <RF_2G4_DescInit_Mode+0xae>
1f801792:	08000793          	li	a5,128
1f801796:	46c5                	li	a3,17
1f801798:	42001637          	lui	a2,0x42001
1f80179c:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
1f8017a0:	c10c                	sw	a1,0(a0)
1f8017a2:	06c2                	slli	a3,a3,0x10
1f8017a4:	6589                	lui	a1,0x2
1f8017a6:	8ecd                	or	a3,a3,a1
1f8017a8:	c154                	sw	a3,4(a0)
1f8017aa:	08c60693          	addi	a3,a2,140
1f8017ae:	c514                	sw	a3,8(a0)
1f8017b0:	0742                	slli	a4,a4,0x10
1f8017b2:	8f4d                	or	a4,a4,a1
1f8017b4:	c558                	sw	a4,12(a0)
1f8017b6:	05060613          	addi	a2,a2,80
1f8017ba:	c910                	sw	a2,16(a0)
1f8017bc:	07c2                	slli	a5,a5,0x10
1f8017be:	8fcd                	or	a5,a5,a1
1f8017c0:	0087e793          	ori	a5,a5,8
1f8017c4:	c95c                	sw	a5,20(a0)
1f8017c6:	8082                	ret
1f8017c8:	200017b7          	lui	a5,0x20001
1f8017cc:	32c7c703          	lbu	a4,812(a5) # 2000132c <rf_2g4_thld>
1f8017d0:	08000793          	li	a5,128
1f8017d4:	4685                	li	a3,1
1f8017d6:	b7c9                	j	1f801798 <RF_2G4_DescInit_Mode+0x6e>
1f8017d8:	420027b7          	lui	a5,0x42002
1f8017dc:	0c07a703          	lw	a4,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f8017e0:	08076713          	ori	a4,a4,128
1f8017e4:	0ce7a023          	sw	a4,192(a5)
1f8017e8:	0cc7a703          	lw	a4,204(a5)
1f8017ec:	ffd006b7          	lui	a3,0xffd00
1f8017f0:	16fd                	addi	a3,a3,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f8017f2:	8f75                	and	a4,a4,a3
1f8017f4:	0ce7a623          	sw	a4,204(a5)
1f8017f8:	0cc7a703          	lw	a4,204(a5)
1f8017fc:	002006b7          	lui	a3,0x200
1f801800:	8f55                	or	a4,a4,a3
1f801802:	0ce7a623          	sw	a4,204(a5)
1f801806:	0cc7a703          	lw	a4,204(a5)
1f80180a:	cff77713          	andi	a4,a4,-769
1f80180e:	0ce7a623          	sw	a4,204(a5)
1f801812:	0cc7a703          	lw	a4,204(a5)
1f801816:	20076713          	ori	a4,a4,512
1f80181a:	0ce7a623          	sw	a4,204(a5)
1f80181e:	42001737          	lui	a4,0x42001
1f801822:	537c                	lw	a5,100(a4)
1f801824:	0017e793          	ori	a5,a5,1
1f801828:	d37c                	sw	a5,100(a4)
1f80182a:	200017b7          	lui	a5,0x20001
1f80182e:	32d7c703          	lbu	a4,813(a5) # 2000132d <rf_2g4_thld+0x1>
1f801832:	08400793          	li	a5,132
1f801836:	468d                	li	a3,3
1f801838:	b785                	j	1f801798 <RF_2G4_DescInit_Mode+0x6e>

1f80183a <RF_2G4_PrepareStart>:
1f80183a:	1151                	addi	sp,sp,-12
1f80183c:	c406                	sw	ra,8(sp)
1f80183e:	c222                	sw	s0,4(sp)
1f801840:	c026                	sw	s1,0(sp)
1f801842:	20001437          	lui	s0,0x20001
1f801846:	2a840413          	addi	s0,s0,680 # 200012a8 <rf_2g4_mgr>
1f80184a:	00244703          	lbu	a4,2(s0)
1f80184e:	1f8037b7          	lui	a5,0x1f803
1f801852:	b6078793          	addi	a5,a5,-1184 # 1f802b60 <freq_ratios>
1f801856:	97ba                	add	a5,a5,a4
1f801858:	0007c483          	lbu	s1,0(a5)
1f80185c:	00249793          	slli	a5,s1,0x2
1f801860:	97a6                	add	a5,a5,s1
1f801862:	07c2                	slli	a5,a5,0x10
1f801864:	6715                	lui	a4,0x5
1f801866:	8fd9                	or	a5,a5,a4
1f801868:	0087e793          	ori	a5,a5,8
1f80186c:	20000737          	lui	a4,0x20000
1f801870:	26f72e23          	sw	a5,636(a4) # 2000027c <rf_common_desc_tx_end_delay+0x4>
1f801874:	4058                	lw	a4,4(s0)
1f801876:	420007b7          	lui	a5,0x42000
1f80187a:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
1f80187e:	01344703          	lbu	a4,19(s0)
1f801882:	cfd8                	sw	a4,28(a5)
1f801884:	4858                	lw	a4,20(s0)
1f801886:	d398                	sw	a4,32(a5)
1f801888:	4c18                	lw	a4,24(s0)
1f80188a:	d3d8                	sw	a4,36(a5)
1f80188c:	01044703          	lbu	a4,16(s0)
1f801890:	00e79a23          	sh	a4,20(a5)
1f801894:	00045583          	lhu	a1,0(s0)
1f801898:	20000537          	lui	a0,0x20000
1f80189c:	43450513          	addi	a0,a0,1076 # 20000434 <rf_common_desc_tx_setfreq>
1f8018a0:	007ff097          	auipc	ra,0x7ff
1f8018a4:	306080e7          	jalr	774(ra) # 20000ba6 <RADIO_CommonDescInit_SetFreq>
1f8018a8:	00045583          	lhu	a1,0(s0)
1f8018ac:	20000537          	lui	a0,0x20000
1f8018b0:	3a450513          	addi	a0,a0,932 # 200003a4 <rf_common_desc_rx_setfreq>
1f8018b4:	007ff097          	auipc	ra,0x7ff
1f8018b8:	2f2080e7          	jalr	754(ra) # 20000ba6 <RADIO_CommonDescInit_SetFreq>
1f8018bc:	20001537          	lui	a0,0x20001
1f8018c0:	3a850513          	addi	a0,a0,936 # 200013a8 <rf_common_desc_modem_tx>
1f8018c4:	359d                	jal	1f80172a <RF_2G4_DescInit_Mode>
1f8018c6:	20001537          	lui	a0,0x20001
1f8018ca:	39050513          	addi	a0,a0,912 # 20001390 <rf_common_desc_modem_rx>
1f8018ce:	3db1                	jal	1f80172a <RF_2G4_DescInit_Mode>
1f8018d0:	4785                	li	a5,1
1f8018d2:	0a97f563          	bgeu	a5,s1,1f80197c <RF_2G4_PrepareStart+0x142>
1f8018d6:	0ff48713          	addi	a4,s1,255
1f8018da:	420017b7          	lui	a5,0x42001
1f8018de:	06e79823          	sh	a4,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f8018e2:	420007b7          	lui	a5,0x42000
1f8018e6:	4705                	li	a4,1
1f8018e8:	0ce787a3          	sb	a4,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f8018ec:	67c1                	lui	a5,0x10
1f8018ee:	94be                	add	s1,s1,a5
1f8018f0:	420006b7          	lui	a3,0x42000
1f8018f4:	cee4                	sw	s1,92(a3)
1f8018f6:	200007b7          	lui	a5,0x20000
1f8018fa:	13078793          	addi	a5,a5,304 # 20000130 <rf_2g4_common_desc_pll_delay>
1f8018fe:	0047d703          	lhu	a4,4(a5)
1f801902:	001e0637          	lui	a2,0x1e0
1f801906:	8f51                	or	a4,a4,a2
1f801908:	c3d8                	sw	a4,4(a5)
1f80190a:	20000737          	lui	a4,0x20000
1f80190e:	200017b7          	lui	a5,0x20001
1f801912:	33078793          	addi	a5,a5,816 # 20001330 <rf_2g4_tx_pkt_desc>
1f801916:	1cf72023          	sw	a5,448(a4) # 200001c0 <rf_call_desc_list_tx_process+0x38>
1f80191a:	20000737          	lui	a4,0x20000
1f80191e:	200017b7          	lui	a5,0x20001
1f801922:	2ec78793          	addi	a5,a5,748 # 200012ec <rf_2g4_rx_pkt_desc>
1f801926:	16f72423          	sw	a5,360(a4) # 20000168 <rf_call_desc_list_rx_process+0x30>
1f80192a:	4ebc                	lw	a5,88(a3)
1f80192c:	83a1                	srli	a5,a5,0x8
1f80192e:	8b85                	andi	a5,a5,1
1f801930:	20001737          	lui	a4,0x20001
1f801934:	2ac74703          	lbu	a4,684(a4) # 200012ac <rf_2g4_mgr+0x4>
1f801938:	8b05                	andi	a4,a4,1
1f80193a:	05500693          	li	a3,85
1f80193e:	04e78863          	beq	a5,a4,1f80198e <RF_2G4_PrepareStart+0x154>
1f801942:	200017b7          	lui	a5,0x20001
1f801946:	2ab7c703          	lbu	a4,683(a5) # 200012ab <rf_2g4_mgr+0x3>
1f80194a:	cb19                	beqz	a4,1f801960 <RF_2G4_PrepareStart+0x126>
1f80194c:	200017b7          	lui	a5,0x20001
1f801950:	2dc78793          	addi	a5,a5,732 # 200012dc <rf_2g4_preamble>
1f801954:	973e                	add	a4,a4,a5
1f801956:	00d78023          	sb	a3,0(a5)
1f80195a:	0785                	addi	a5,a5,1
1f80195c:	fee79de3          	bne	a5,a4,1f801956 <RF_2G4_PrepareStart+0x11c>
1f801960:	200017b7          	lui	a5,0x20001
1f801964:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
1f801968:	4705                	li	a4,1
1f80196a:	02e78423          	sb	a4,40(a5)
1f80196e:	020784a3          	sb	zero,41(a5)
1f801972:	40a2                	lw	ra,8(sp)
1f801974:	4412                	lw	s0,4(sp)
1f801976:	4482                	lw	s1,0(sp)
1f801978:	0131                	addi	sp,sp,12
1f80197a:	8082                	ret
1f80197c:	420017b7          	lui	a5,0x42001
1f801980:	06079823          	sh	zero,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f801984:	420007b7          	lui	a5,0x42000
1f801988:	0c0787a3          	sb	zero,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f80198c:	b785                	j	1f8018ec <RF_2G4_PrepareStart+0xb2>
1f80198e:	0aa00693          	li	a3,170
1f801992:	bf45                	j	1f801942 <RF_2G4_PrepareStart+0x108>

1f801994 <RF_2G4_UpdateDesc_TxCommon>:
1f801994:	20001537          	lui	a0,0x20001
1f801998:	33050513          	addi	a0,a0,816 # 20001330 <rf_2g4_tx_pkt_desc>
1f80199c:	200017b7          	lui	a5,0x20001
1f8019a0:	2dc78793          	addi	a5,a5,732 # 200012dc <rf_2g4_preamble>
1f8019a4:	c11c                	sw	a5,0(a0)
1f8019a6:	200016b7          	lui	a3,0x20001
1f8019aa:	2a868693          	addi	a3,a3,680 # 200012a8 <rf_2g4_mgr>
1f8019ae:	0036c703          	lbu	a4,3(a3)
1f8019b2:	070e                	slli	a4,a4,0x3
1f8019b4:	177d                	addi	a4,a4,-1
1f8019b6:	0742                	slli	a4,a4,0x10
1f8019b8:	6605                	lui	a2,0x1
1f8019ba:	8f51                	or	a4,a4,a2
1f8019bc:	c158                	sw	a4,4(a0)
1f8019be:	00468793          	addi	a5,a3,4
1f8019c2:	c51c                	sw	a5,8(a0)
1f8019c4:	00c6c783          	lbu	a5,12(a3)
1f8019c8:	078e                	slli	a5,a5,0x3
1f8019ca:	17fd                	addi	a5,a5,-1
1f8019cc:	07c2                	slli	a5,a5,0x10
1f8019ce:	8fd1                	or	a5,a5,a2
1f8019d0:	c55c                	sw	a5,12(a0)
1f8019d2:	0521                	addi	a0,a0,8
1f8019d4:	8082                	ret

1f8019d6 <RF_2G4_UpdateDesc_TxPkt>:
1f8019d6:	1141                	addi	sp,sp,-16
1f8019d8:	c606                	sw	ra,12(sp)
1f8019da:	c422                	sw	s0,8(sp)
1f8019dc:	c226                	sw	s1,4(sp)
1f8019de:	200017b7          	lui	a5,0x20001
1f8019e2:	2b77c403          	lbu	s0,695(a5) # 200012b7 <rf_2g4_mgr+0xf>
1f8019e6:	00803433          	snez	s0,s0
1f8019ea:	041a                	slli	s0,s0,0x6
1f8019ec:	200017b7          	lui	a5,0x20001
1f8019f0:	2ba7c783          	lbu	a5,698(a5) # 200012ba <rf_2g4_mgr+0x12>
1f8019f4:	ebbd                	bnez	a5,1f801a6a <RF_2G4_UpdateDesc_TxPkt+0x94>
1f8019f6:	c002                	sw	zero,0(sp)
1f8019f8:	4481                	li	s1,0
1f8019fa:	3f69                	jal	1f801994 <RF_2G4_UpdateDesc_TxCommon>
1f8019fc:	200016b7          	lui	a3,0x20001
1f801a00:	2a868693          	addi	a3,a3,680 # 200012a8 <rf_2g4_mgr>
1f801a04:	01c6d583          	lhu	a1,28(a3)
1f801a08:	01e6d783          	lhu	a5,30(a3)
1f801a0c:	8f8d                	sub	a5,a5,a1
1f801a0e:	07c2                	slli	a5,a5,0x10
1f801a10:	83c1                	srli	a5,a5,0x10
1f801a12:	00850713          	addi	a4,a0,8
1f801a16:	20001637          	lui	a2,0x20001
1f801a1a:	33060613          	addi	a2,a2,816 # 20001330 <rf_2g4_tx_pkt_desc>
1f801a1e:	8f11                	sub	a4,a4,a2
1f801a20:	870d                	srai	a4,a4,0x3
1f801a22:	0ff77713          	zext.b	a4,a4
1f801a26:	20001637          	lui	a2,0x20001
1f801a2a:	28e60fa3          	sb	a4,671(a2) # 2000129f <cur_whiten_desc_tx_st>
1f801a2e:	20001637          	lui	a2,0x20001
1f801a32:	2a462603          	lw	a2,676(a2) # 200012a4 <rf_2g4_fifo>
1f801a36:	962e                	add	a2,a2,a1
1f801a38:	c510                	sw	a2,8(a0)
1f801a3a:	078e                	slli	a5,a5,0x3
1f801a3c:	17fd                	addi	a5,a5,-1
1f801a3e:	07c2                	slli	a5,a5,0x10
1f801a40:	0116c683          	lbu	a3,17(a3)
1f801a44:	8cd5                	or	s1,s1,a3
1f801a46:	8cdd                	or	s1,s1,a5
1f801a48:	8c45                	or	s0,s0,s1
1f801a4a:	4782                	lw	a5,0(sp)
1f801a4c:	8c5d                	or	s0,s0,a5
1f801a4e:	6785                	lui	a5,0x1
1f801a50:	8c5d                	or	s0,s0,a5
1f801a52:	200017b7          	lui	a5,0x20001
1f801a56:	28e78f23          	sb	a4,670(a5) # 2000129e <cur_whiten_desc_tx_ed>
1f801a5a:	00846413          	ori	s0,s0,8
1f801a5e:	c540                	sw	s0,12(a0)
1f801a60:	40b2                	lw	ra,12(sp)
1f801a62:	4422                	lw	s0,8(sp)
1f801a64:	4492                	lw	s1,4(sp)
1f801a66:	0141                	addi	sp,sp,16
1f801a68:	8082                	ret
1f801a6a:	47c1                	li	a5,16
1f801a6c:	c03e                	sw	a5,0(sp)
1f801a6e:	02000493          	li	s1,32
1f801a72:	b761                	j	1f8019fa <RF_2G4_UpdateDesc_TxPkt+0x24>

1f801a74 <RF_2G4_UpdateDesc_RxCommon>:
1f801a74:	200017b7          	lui	a5,0x20001
1f801a78:	2ec78793          	addi	a5,a5,748 # 200012ec <rf_2g4_rx_pkt_desc>
1f801a7c:	0007a023          	sw	zero,0(a5)
1f801a80:	0542                	slli	a0,a0,0x10
1f801a82:	09056513          	ori	a0,a0,144
1f801a86:	c3c8                	sw	a0,4(a5)
1f801a88:	6711                	lui	a4,0x4
1f801a8a:	c7d8                	sw	a4,12(a5)
1f801a8c:	01078513          	addi	a0,a5,16
1f801a90:	8082                	ret

1f801a92 <RF_2G4_UpdateDesc_RxPkt>:
1f801a92:	1131                	addi	sp,sp,-20
1f801a94:	c806                	sw	ra,16(sp)
1f801a96:	c622                	sw	s0,12(sp)
1f801a98:	c426                	sw	s1,8(sp)
1f801a9a:	200017b7          	lui	a5,0x20001
1f801a9e:	2b77c403          	lbu	s0,695(a5) # 200012b7 <rf_2g4_mgr+0xf>
1f801aa2:	00803433          	snez	s0,s0
1f801aa6:	041a                	slli	s0,s0,0x6
1f801aa8:	200017b7          	lui	a5,0x20001
1f801aac:	2ba7c783          	lbu	a5,698(a5) # 200012ba <rf_2g4_mgr+0x12>
1f801ab0:	e7bd                	bnez	a5,1f801b1e <RF_2G4_UpdateDesc_RxPkt+0x8c>
1f801ab2:	c202                	sw	zero,4(sp)
1f801ab4:	c002                	sw	zero,0(sp)
1f801ab6:	200014b7          	lui	s1,0x20001
1f801aba:	2a848493          	addi	s1,s1,680 # 200012a8 <rf_2g4_mgr>
1f801abe:	44c8                	lw	a0,12(s1)
1f801ac0:	8121                	srli	a0,a0,0x8
1f801ac2:	0542                	slli	a0,a0,0x10
1f801ac4:	8141                	srli	a0,a0,0x10
1f801ac6:	377d                	jal	1f801a74 <RF_2G4_UpdateDesc_RxCommon>
1f801ac8:	20001737          	lui	a4,0x20001
1f801acc:	2ec70713          	addi	a4,a4,748 # 200012ec <rf_2g4_rx_pkt_desc>
1f801ad0:	40e50733          	sub	a4,a0,a4
1f801ad4:	870d                	srai	a4,a4,0x3
1f801ad6:	0ff77713          	zext.b	a4,a4
1f801ada:	200017b7          	lui	a5,0x20001
1f801ade:	28e78ea3          	sb	a4,669(a5) # 2000129d <cur_whiten_desc_rx_st>
1f801ae2:	200017b7          	lui	a5,0x20001
1f801ae6:	2a47a783          	lw	a5,676(a5) # 200012a4 <rf_2g4_fifo>
1f801aea:	c11c                	sw	a5,0(a0)
1f801aec:	01e4d783          	lhu	a5,30(s1)
1f801af0:	078e                	slli	a5,a5,0x3
1f801af2:	17fd                	addi	a5,a5,-1
1f801af4:	07c2                	slli	a5,a5,0x10
1f801af6:	0114c683          	lbu	a3,17(s1)
1f801afa:	8fd5                	or	a5,a5,a3
1f801afc:	8c5d                	or	s0,s0,a5
1f801afe:	4792                	lw	a5,4(sp)
1f801b00:	8c5d                	or	s0,s0,a5
1f801b02:	4782                	lw	a5,0(sp)
1f801b04:	8c5d                	or	s0,s0,a5
1f801b06:	200017b7          	lui	a5,0x20001
1f801b0a:	28e78e23          	sb	a4,668(a5) # 2000129c <cur_whiten_desc_rx_ed>
1f801b0e:	00846413          	ori	s0,s0,8
1f801b12:	c140                	sw	s0,4(a0)
1f801b14:	40c2                	lw	ra,16(sp)
1f801b16:	4432                	lw	s0,12(sp)
1f801b18:	44a2                	lw	s1,8(sp)
1f801b1a:	0151                	addi	sp,sp,20
1f801b1c:	8082                	ret
1f801b1e:	47c1                	li	a5,16
1f801b20:	c23e                	sw	a5,4(sp)
1f801b22:	02000793          	li	a5,32
1f801b26:	c03e                	sw	a5,0(sp)
1f801b28:	b779                	j	1f801ab6 <RF_2G4_UpdateDesc_RxPkt+0x24>

1f801b2a <omw_svc_2g4_init>:
1f801b2a:	1151                	addi	sp,sp,-12
1f801b2c:	c406                	sw	ra,8(sp)
1f801b2e:	85aa                	mv	a1,a0
1f801b30:	200017b7          	lui	a5,0x20001
1f801b34:	32c78793          	addi	a5,a5,812 # 2000132c <rf_2g4_thld>
1f801b38:	4709                	li	a4,2
1f801b3a:	00e78023          	sb	a4,0(a5)
1f801b3e:	00e780a3          	sb	a4,1(a5)
1f801b42:	00e78123          	sb	a4,2(a5)
1f801b46:	00e781a3          	sb	a4,3(a5)
1f801b4a:	200017b7          	lui	a5,0x20001
1f801b4e:	38078793          	addi	a5,a5,896 # 20001380 <rf_common_desc_coded_recal>
1f801b52:	6755                	lui	a4,0x15
1f801b54:	c3d8                	sw	a4,4(a5)
1f801b56:	0721                	addi	a4,a4,8 # 15008 <__RAM_SIZE+0x11008>
1f801b58:	c7d8                	sw	a4,12(a5)
1f801b5a:	03400613          	li	a2,52
1f801b5e:	20001537          	lui	a0,0x20001
1f801b62:	2a850513          	addi	a0,a0,680 # 200012a8 <rf_2g4_mgr>
1f801b66:	54b000ef          	jal	1f8028b0 <memcpy>
1f801b6a:	20000737          	lui	a4,0x20000
1f801b6e:	200007b7          	lui	a5,0x20000
1f801b72:	43478793          	addi	a5,a5,1076 # 20000434 <rf_common_desc_tx_setfreq>
1f801b76:	10f72c23          	sw	a5,280(a4) # 20000118 <rf_2g4_call_desc_list_tx>
1f801b7a:	20000737          	lui	a4,0x20000
1f801b7e:	200007b7          	lui	a5,0x20000
1f801b82:	3a478793          	addi	a5,a5,932 # 200003a4 <rf_common_desc_rx_setfreq>
1f801b86:	10f72023          	sw	a5,256(a4) # 20000100 <rf_2g4_call_desc_list_rx>
1f801b8a:	40a2                	lw	ra,8(sp)
1f801b8c:	0131                	addi	sp,sp,12
1f801b8e:	8082                	ret

1f801b90 <omw_rf_set_tx_power>:
1f801b90:	1151                	addi	sp,sp,-12
1f801b92:	c406                	sw	ra,8(sp)
1f801b94:	2225                	jal	1f801cbc <omw_rf_set_tx_pwr_lvl>
1f801b96:	40a2                	lw	ra,8(sp)
1f801b98:	0131                	addi	sp,sp,12
1f801b9a:	8082                	ret

1f801b9c <omw_rf_init>:
1f801b9c:	1151                	addi	sp,sp,-12
1f801b9e:	c406                	sw	ra,8(sp)
1f801ba0:	420006b7          	lui	a3,0x42000
1f801ba4:	6605                	lui	a2,0x1
1f801ba6:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
1f801baa:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1f801bae:	478d                	li	a5,3
1f801bb0:	06f68023          	sb	a5,96(a3)
1f801bb4:	e08007b7          	lui	a5,0xe0800
1f801bb8:	43d8                	lw	a4,4(a5)
1f801bba:	8355                	srli	a4,a4,0x15
1f801bbc:	00f77793          	andi	a5,a4,15
1f801bc0:	4721                	li	a4,8
1f801bc2:	8f1d                	sub	a4,a4,a5
1f801bc4:	e08015b7          	lui	a1,0xe0801
1f801bc8:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
1f801bcc:	0ff7f513          	zext.b	a0,a5
1f801bd0:	0ff00793          	li	a5,255
1f801bd4:	00e797b3          	sll	a5,a5,a4
1f801bd8:	fff7c793          	not	a5,a5
1f801bdc:	8fe9                	and	a5,a5,a0
1f801bde:	4511                	li	a0,4
1f801be0:	00e51733          	sll	a4,a0,a4
1f801be4:	8fd9                	or	a5,a5,a4
1f801be6:	0ff7f793          	zext.b	a5,a5
1f801bea:	04f585a3          	sb	a5,75(a1)
1f801bee:	0495c783          	lbu	a5,73(a1)
1f801bf2:	0ff7f793          	zext.b	a5,a5
1f801bf6:	0017e793          	ori	a5,a5,1
1f801bfa:	04f584a3          	sb	a5,73(a1)
1f801bfe:	02f00713          	li	a4,47
1f801c02:	0ce6a623          	sw	a4,204(a3)
1f801c06:	77fd                	lui	a5,0xfffff
1f801c08:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
1f801c0c:	00f69423          	sh	a5,8(a3)
1f801c10:	420017b7          	lui	a5,0x42001
1f801c14:	30160613          	addi	a2,a2,769
1f801c18:	db90                	sw	a2,48(a5)
1f801c1a:	0ca68723          	sb	a0,206(a3)
1f801c1e:	02c00713          	li	a4,44
1f801c22:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1f801c26:	2421                	jal	1f801e2e <RF_OnChip_Init>
1f801c28:	200007b7          	lui	a5,0x20000
1f801c2c:	18878793          	addi	a5,a5,392 # 20000188 <rf_call_desc_list_tx_process>
1f801c30:	20000737          	lui	a4,0x20000
1f801c34:	28470713          	addi	a4,a4,644 # 20000284 <rf_common_desc_mdm_txon_ext>
1f801c38:	db98                	sw	a4,48(a5)
1f801c3a:	20000737          	lui	a4,0x20000
1f801c3e:	38c70713          	addi	a4,a4,908 # 2000038c <rf_common_desc_rftx_on>
1f801c42:	c798                	sw	a4,8(a5)
1f801c44:	20000737          	lui	a4,0x20000
1f801c48:	37470713          	addi	a4,a4,884 # 20000374 <rf_common_desc_rftx_off>
1f801c4c:	d7b8                	sw	a4,104(a5)
1f801c4e:	200007b7          	lui	a5,0x20000
1f801c52:	13878793          	addi	a5,a5,312 # 20000138 <rf_call_desc_list_rx_process>
1f801c56:	20000737          	lui	a4,0x20000
1f801c5a:	34c70713          	addi	a4,a4,844 # 2000034c <rf_common_desc_rfrx_on>
1f801c5e:	c798                	sw	a4,8(a5)
1f801c60:	20000737          	lui	a4,0x20000
1f801c64:	32470713          	addi	a4,a4,804 # 20000324 <rf_common_desc_rfrx_off>
1f801c68:	c7b8                	sw	a4,72(a5)
1f801c6a:	40a2                	lw	ra,8(sp)
1f801c6c:	0131                	addi	sp,sp,12
1f801c6e:	8082                	ret

1f801c70 <RF_OnChip_KVCO_CAL_Trig>:
1f801c70:	420027b7          	lui	a5,0x42002
1f801c74:	0cc7a703          	lw	a4,204(a5) # 420020cc <__StackTop+0x21ffe0cc>
1f801c78:	100006b7          	lui	a3,0x10000
1f801c7c:	8f55                	or	a4,a4,a3
1f801c7e:	0ce7a623          	sw	a4,204(a5)
1f801c82:	0cc7a703          	lw	a4,204(a5)
1f801c86:	f00006b7          	lui	a3,0xf0000
1f801c8a:	16fd                	addi	a3,a3,-1 # efffffff <__StackTop+0xcfffbfff>
1f801c8c:	8f75                	and	a4,a4,a3
1f801c8e:	0ce7a623          	sw	a4,204(a5)
1f801c92:	4705                	li	a4,1
1f801c94:	cf98                	sw	a4,24(a5)
1f801c96:	4715                	li	a4,5
1f801c98:	cf98                	sw	a4,24(a5)
1f801c9a:	8082                	ret

1f801c9c <RF_BT_update_rfpll_off_bit1_val>:
1f801c9c:	20000737          	lui	a4,0x20000
1f801ca0:	2ec70713          	addi	a4,a4,748 # 200002ec <rf_common_desc_rfpll_off>
1f801ca4:	535c                	lw	a5,36(a4)
1f801ca6:	ff0106b7          	lui	a3,0xff010
1f801caa:	16fd                	addi	a3,a3,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801cac:	8ff5                	and	a5,a5,a3
1f801cae:	0506                	slli	a0,a0,0x1
1f801cb0:	0ff57513          	zext.b	a0,a0
1f801cb4:	0542                	slli	a0,a0,0x10
1f801cb6:	8d5d                	or	a0,a0,a5
1f801cb8:	d348                	sw	a0,36(a4)
1f801cba:	8082                	ret

1f801cbc <omw_rf_set_tx_pwr_lvl>:
1f801cbc:	01950713          	addi	a4,a0,25
1f801cc0:	02500793          	li	a5,37
1f801cc4:	0ee7ed63          	bltu	a5,a4,1f801dbe <omw_rf_set_tx_pwr_lvl+0x102>
1f801cc8:	200017b7          	lui	a5,0x20001
1f801ccc:	3fe78783          	lb	a5,1022(a5) # 200013fe <rf_tx_power_offset>
1f801cd0:	953e                	add	a0,a0,a5
1f801cd2:	579d                	li	a5,-25
1f801cd4:	00f55363          	bge	a0,a5,1f801cda <omw_rf_set_tx_pwr_lvl+0x1e>
1f801cd8:	551d                	li	a0,-25
1f801cda:	200017b7          	lui	a5,0x20001
1f801cde:	3fb7c683          	lbu	a3,1019(a5) # 200013fb <rf_rg_ldo_sx_vc>
1f801ce2:	01968593          	addi	a1,a3,25
1f801ce6:	0ff5f593          	zext.b	a1,a1
1f801cea:	47b1                	li	a5,12
1f801cec:	00a7d363          	bge	a5,a0,1f801cf2 <omw_rf_set_tx_pwr_lvl+0x36>
1f801cf0:	4531                	li	a0,12
1f801cf2:	01950793          	addi	a5,a0,25
1f801cf6:	0ff7f793          	zext.b	a5,a5
1f801cfa:	02000713          	li	a4,32
1f801cfe:	4601                	li	a2,0
1f801d00:	00f77d63          	bgeu	a4,a5,1f801d1a <omw_rf_set_tx_pwr_lvl+0x5e>
1f801d04:	fdf78713          	addi	a4,a5,-33
1f801d08:	00171613          	slli	a2,a4,0x1
1f801d0c:	1f803737          	lui	a4,0x1f803
1f801d10:	bb870713          	addi	a4,a4,-1096 # 1f802bb8 <rf_pwr_lvl_map_1>
1f801d14:	9732                	add	a4,a4,a2
1f801d16:	00075603          	lhu	a2,0(a4)
1f801d1a:	00561713          	slli	a4,a2,0x5
1f801d1e:	80077713          	andi	a4,a4,-2048
1f801d22:	03f67613          	andi	a2,a2,63
1f801d26:	8e59                	or	a2,a2,a4
1f801d28:	00168713          	addi	a4,a3,1
1f801d2c:	072e                	slli	a4,a4,0xb
1f801d2e:	06be                	slli	a3,a3,0xf
1f801d30:	8ecd                	or	a3,a3,a1
1f801d32:	8ed9                	or	a3,a3,a4
1f801d34:	00c68733          	add	a4,a3,a2
1f801d38:	00179693          	slli	a3,a5,0x1
1f801d3c:	1f8037b7          	lui	a5,0x1f803
1f801d40:	b6c78793          	addi	a5,a5,-1172 # 1f802b6c <rf_pwr_lvl_map_0>
1f801d44:	97b6                	add	a5,a5,a3
1f801d46:	0007d783          	lhu	a5,0(a5)
1f801d4a:	420026b7          	lui	a3,0x42002
1f801d4e:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
1f801d52:	03f7f613          	andi	a2,a5,63
1f801d56:	fffc0537          	lui	a0,0xfffc0
1f801d5a:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
1f801d5e:	8de9                	and	a1,a1,a0
1f801d60:	8e4d                	or	a2,a2,a1
1f801d62:	0796                	slli	a5,a5,0x5
1f801d64:	8007f793          	andi	a5,a5,-2048
1f801d68:	8fd1                	or	a5,a5,a2
1f801d6a:	08f6a623          	sw	a5,140(a3)
1f801d6e:	469c                	lw	a5,8(a3)
1f801d70:	fff80637          	lui	a2,0xfff80
1f801d74:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
1f801d78:	8ff1                	and	a5,a5,a2
1f801d7a:	8fd9                	or	a5,a5,a4
1f801d7c:	c69c                	sw	a5,8(a3)
1f801d7e:	200007b7          	lui	a5,0x20000
1f801d82:	43478793          	addi	a5,a5,1076 # 20000434 <rf_common_desc_tx_setfreq>
1f801d86:	00b75693          	srli	a3,a4,0xb
1f801d8a:	8abd                	andi	a3,a3,15
1f801d8c:	06ce                	slli	a3,a3,0x13
1f801d8e:	5bcc                	lw	a1,52(a5)
1f801d90:	ff010637          	lui	a2,0xff010
1f801d94:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801d96:	8df1                	and	a1,a1,a2
1f801d98:	8ecd                	or	a3,a3,a1
1f801d9a:	dbd4                	sw	a3,52(a5)
1f801d9c:	00f75693          	srli	a3,a4,0xf
1f801da0:	8a85                	andi	a3,a3,1
1f801da2:	06de                	slli	a3,a3,0x17
1f801da4:	5fcc                	lw	a1,60(a5)
1f801da6:	8df1                	and	a1,a1,a2
1f801da8:	8ecd                	or	a3,a3,a1
1f801daa:	dfd4                	sw	a3,60(a5)
1f801dac:	000706b7          	lui	a3,0x70
1f801db0:	8f75                	and	a4,a4,a3
1f801db2:	43f4                	lw	a3,68(a5)
1f801db4:	8e75                	and	a2,a2,a3
1f801db6:	8f51                	or	a4,a4,a2
1f801db8:	c3f8                	sw	a4,68(a5)
1f801dba:	4501                	li	a0,0
1f801dbc:	8082                	ret
1f801dbe:	557d                	li	a0,-1
1f801dc0:	8082                	ret

1f801dc2 <PMU_OnChip_Init>:
1f801dc2:	1151                	addi	sp,sp,-12
1f801dc4:	c406                	sw	ra,8(sp)
1f801dc6:	2fc5                	jal	1f8025b6 <otp_per_chip_calib>
1f801dc8:	400807b7          	lui	a5,0x40080
1f801dcc:	6725                	lui	a4,0x9
1f801dce:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
1f801dd2:	d3b8                	sw	a4,96(a5)
1f801dd4:	6719                	lui	a4,0x6
1f801dd6:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
1f801dda:	10e7a623          	sw	a4,268(a5) # 4008010c <__StackTop+0x2007c10c>
1f801dde:	670d                	lui	a4,0x3
1f801de0:	08270713          	addi	a4,a4,130 # 3082 <__STACK_SIZE+0x2d82>
1f801de4:	10e7a223          	sw	a4,260(a5)
1f801de8:	1087a703          	lw	a4,264(a5)
1f801dec:	f7f77713          	andi	a4,a4,-129
1f801df0:	10e7a423          	sw	a4,264(a5)
1f801df4:	11020737          	lui	a4,0x11020
1f801df8:	177d                	addi	a4,a4,-1 # 1101ffff <__ROM_SIZE+0x10fdffff>
1f801dfa:	c798                	sw	a4,8(a5)
1f801dfc:	40a2                	lw	ra,8(sp)
1f801dfe:	0131                	addi	sp,sp,12
1f801e00:	8082                	ret

1f801e02 <Radio_OnChip_Set_Freq_Sw>:
1f801e02:	4719                	li	a4,6
1f801e04:	02e547b3          	div	a5,a0,a4
1f801e08:	0c878793          	addi	a5,a5,200
1f801e0c:	07d2                	slli	a5,a5,0x14
1f801e0e:	02e57533          	remu	a0,a0,a4
1f801e12:	0002b737          	lui	a4,0x2b
1f801e16:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
1f801e1a:	02e50533          	mul	a0,a0,a4
1f801e1e:	8fc9                	or	a5,a5,a0
1f801e20:	80000737          	lui	a4,0x80000
1f801e24:	8fd9                	or	a5,a5,a4
1f801e26:	42001737          	lui	a4,0x42001
1f801e2a:	d35c                	sw	a5,36(a4)
1f801e2c:	8082                	ret

1f801e2e <RF_OnChip_Init>:
1f801e2e:	fd810113          	addi	sp,sp,-40
1f801e32:	d206                	sw	ra,36(sp)
1f801e34:	d022                	sw	s0,32(sp)
1f801e36:	ce26                	sw	s1,28(sp)
1f801e38:	4505                	li	a0,1
1f801e3a:	358d                	jal	1f801c9c <RF_BT_update_rfpll_off_bit1_val>
1f801e3c:	007ff097          	auipc	ra,0x7ff
1f801e40:	fd6080e7          	jalr	-42(ra) # 20000e12 <RF_OnChip_Base_Init>
1f801e44:	200017b7          	lui	a5,0x20001
1f801e48:	3fb7c603          	lbu	a2,1019(a5) # 200013fb <rf_rg_ldo_sx_vc>
1f801e4c:	200004b7          	lui	s1,0x20000
1f801e50:	38c48593          	addi	a1,s1,908 # 2000038c <rf_common_desc_rftx_on>
1f801e54:	41d8                	lw	a4,4(a1)
1f801e56:	ff0107b7          	lui	a5,0xff010
1f801e5a:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801e5c:	8f7d                	and	a4,a4,a5
1f801e5e:	01960693          	addi	a3,a2,25
1f801e62:	0ff6f693          	zext.b	a3,a3
1f801e66:	06c2                	slli	a3,a3,0x10
1f801e68:	8f55                	or	a4,a4,a3
1f801e6a:	c1d8                	sw	a4,4(a1)
1f801e6c:	200006b7          	lui	a3,0x20000
1f801e70:	37468693          	addi	a3,a3,884 # 20000374 <rf_common_desc_rftx_off>
1f801e74:	42d8                	lw	a4,4(a3)
1f801e76:	8f7d                	and	a4,a4,a5
1f801e78:	200015b7          	lui	a1,0x20001
1f801e7c:	3f75c583          	lbu	a1,1015(a1) # 200013f7 <rf_aon_adda_vc>
1f801e80:	05c2                	slli	a1,a1,0x10
1f801e82:	8f4d                	or	a4,a4,a1
1f801e84:	c2d8                	sw	a4,4(a3)
1f801e86:	20000737          	lui	a4,0x20000
1f801e8a:	43470413          	addi	s0,a4,1076 # 20000434 <rf_common_desc_tx_setfreq>
1f801e8e:	4478                	lw	a4,76(s0)
1f801e90:	8f7d                	and	a4,a4,a5
1f801e92:	200016b7          	lui	a3,0x20001
1f801e96:	3f86c683          	lbu	a3,1016(a3) # 200013f8 <rf_aon_adda_vc_tx>
1f801e9a:	06c2                	slli	a3,a3,0x10
1f801e9c:	8f55                	or	a4,a4,a3
1f801e9e:	c478                	sw	a4,76(s0)
1f801ea0:	5858                	lw	a4,52(s0)
1f801ea2:	8f7d                	and	a4,a4,a5
1f801ea4:	00160693          	addi	a3,a2,1
1f801ea8:	0ff6f693          	zext.b	a3,a3
1f801eac:	06ce                	slli	a3,a3,0x13
1f801eae:	8f55                	or	a4,a4,a3
1f801eb0:	d858                	sw	a4,52(s0)
1f801eb2:	01761513          	slli	a0,a2,0x17
1f801eb6:	00ff0337          	lui	t1,0xff0
1f801eba:	00657533          	and	a0,a0,t1
1f801ebe:	5c58                	lw	a4,60(s0)
1f801ec0:	8f7d                	and	a4,a4,a5
1f801ec2:	8f49                	or	a4,a4,a0
1f801ec4:	dc58                	sw	a4,60(s0)
1f801ec6:	00165593          	srli	a1,a2,0x1
1f801eca:	05c2                	slli	a1,a1,0x10
1f801ecc:	4078                	lw	a4,68(s0)
1f801ece:	8f7d                	and	a4,a4,a5
1f801ed0:	8f4d                	or	a4,a4,a1
1f801ed2:	c078                	sw	a4,68(s0)
1f801ed4:	fff60713          	addi	a4,a2,-1
1f801ed8:	0ff77713          	zext.b	a4,a4
1f801edc:	200002b7          	lui	t0,0x20000
1f801ee0:	3a428293          	addi	t0,t0,932 # 200003a4 <rf_common_desc_rx_setfreq>
1f801ee4:	0342a683          	lw	a3,52(t0)
1f801ee8:	8efd                	and	a3,a3,a5
1f801eea:	01371393          	slli	t2,a4,0x13
1f801eee:	0076e6b3          	or	a3,a3,t2
1f801ef2:	02d2aa23          	sw	a3,52(t0)
1f801ef6:	03c2a683          	lw	a3,60(t0)
1f801efa:	8efd                	and	a3,a3,a5
1f801efc:	01771393          	slli	t2,a4,0x17
1f801f00:	0063f3b3          	and	t2,t2,t1
1f801f04:	0076e6b3          	or	a3,a3,t2
1f801f08:	02d2ae23          	sw	a3,60(t0)
1f801f0c:	0442a683          	lw	a3,68(t0)
1f801f10:	00f6f3b3          	and	t2,a3,a5
1f801f14:	00175693          	srli	a3,a4,0x1
1f801f18:	06c2                	slli	a3,a3,0x10
1f801f1a:	00d3e6b3          	or	a3,t2,a3
1f801f1e:	04d2a223          	sw	a3,68(t0)
1f801f22:	ffe60713          	addi	a4,a2,-2
1f801f26:	0ff77713          	zext.b	a4,a4
1f801f2a:	200006b7          	lui	a3,0x20000
1f801f2e:	34c68693          	addi	a3,a3,844 # 2000034c <rf_common_desc_rfrx_on>
1f801f32:	46d0                	lw	a2,12(a3)
1f801f34:	8e7d                	and	a2,a2,a5
1f801f36:	01771293          	slli	t0,a4,0x17
1f801f3a:	0062f333          	and	t1,t0,t1
1f801f3e:	00666333          	or	t1,a2,t1
1f801f42:	0066a623          	sw	t1,12(a3)
1f801f46:	4ad0                	lw	a2,20(a3)
1f801f48:	8e7d                	and	a2,a2,a5
1f801f4a:	8305                	srli	a4,a4,0x1
1f801f4c:	0742                	slli	a4,a4,0x10
1f801f4e:	8f51                	or	a4,a4,a2
1f801f50:	cad8                	sw	a4,20(a3)
1f801f52:	20000737          	lui	a4,0x20000
1f801f56:	32470713          	addi	a4,a4,804 # 20000324 <rf_common_desc_rfrx_off>
1f801f5a:	4354                	lw	a3,4(a4)
1f801f5c:	8efd                	and	a3,a3,a5
1f801f5e:	8d55                	or	a0,a0,a3
1f801f60:	c348                	sw	a0,4(a4)
1f801f62:	4754                	lw	a3,12(a4)
1f801f64:	8ff5                	and	a5,a5,a3
1f801f66:	8ddd                	or	a1,a1,a5
1f801f68:	c74c                	sw	a1,12(a4)
1f801f6a:	21e1                	jal	1f802432 <rf_dcoc_calib>
1f801f6c:	6785                	lui	a5,0x1
1f801f6e:	50878793          	addi	a5,a5,1288 # 1508 <__STACK_SIZE+0x1208>
1f801f72:	00f11c23          	sh	a5,24(sp)
1f801f76:	02200793          	li	a5,34
1f801f7a:	00f10d23          	sb	a5,26(sp)
1f801f7e:	420027b7          	lui	a5,0x42002
1f801f82:	20200713          	li	a4,514
1f801f86:	cbd8                	sw	a4,20(a5)
1f801f88:	400006b7          	lui	a3,0x40000
1f801f8c:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1f801f90:	7701                	lui	a4,0xfffe0
1f801f92:	8ff9                	and	a5,a5,a4
1f801f94:	6741                	lui	a4,0x10
1f801f96:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
1f801f9a:	8fd9                	or	a5,a5,a4
1f801f9c:	18f6a223          	sw	a5,388(a3)
1f801fa0:	8660b7b7          	lui	a5,0x8660b
1f801fa4:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801fa8:	c01c                	sw	a5,0(s0)
1f801faa:	20000737          	lui	a4,0x20000
1f801fae:	43470513          	addi	a0,a4,1076 # 20000434 <rf_common_desc_tx_setfreq>
1f801fb2:	007ff097          	auipc	ra,0x7ff
1f801fb6:	c4e080e7          	jalr	-946(ra) # 20000c00 <start_await_dma>
1f801fba:	38c48513          	addi	a0,s1,908
1f801fbe:	007ff097          	auipc	ra,0x7ff
1f801fc2:	c42080e7          	jalr	-958(ra) # 20000c00 <start_await_dma>
1f801fc6:	083c                	addi	a5,sp,24
1f801fc8:	c03e                	sw	a5,0(sp)
1f801fca:	200017b7          	lui	a5,0x20001
1f801fce:	3cc78793          	addi	a5,a5,972 # 200013cc <g_hp>
1f801fd2:	c23e                	sw	a5,4(sp)
1f801fd4:	6785                	lui	a5,0x1
1f801fd6:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f801fda:	ca3e                	sw	a5,20(sp)
1f801fdc:	4782                	lw	a5,0(sp)
1f801fde:	0007c503          	lbu	a0,0(a5)
1f801fe2:	3505                	jal	1f801e02 <Radio_OnChip_Set_Freq_Sw>
1f801fe4:	42002437          	lui	s0,0x42002
1f801fe8:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1f801fec:	4785                	li	a5,1
1f801fee:	cc1c                	sw	a5,24(s0)
1f801ff0:	470d                	li	a4,3
1f801ff2:	cc18                	sw	a4,24(s0)
1f801ff4:	cc1c                	sw	a5,24(s0)
1f801ff6:	0c800513          	li	a0,200
1f801ffa:	007fe097          	auipc	ra,0x7fe
1f801ffe:	604080e7          	jalr	1540(ra) # 200005fe <delay_us>
1f802002:	4c5c                	lw	a5,28(s0)
1f802004:	0002c737          	lui	a4,0x2c
1f802008:	8fd9                	or	a5,a5,a4
1f80200a:	cc5c                	sw	a5,28(s0)
1f80200c:	6725                	lui	a4,0x9
1f80200e:	80270793          	addi	a5,a4,-2046 # 8802 <__RAM_SIZE+0x4802>
1f802012:	0cf42a23          	sw	a5,212(s0)
1f802016:	400004b7          	lui	s1,0x40000
1f80201a:	1844a783          	lw	a5,388(s1) # 40000184 <__StackTop+0x1fffc184>
1f80201e:	7741                	lui	a4,0xffff0
1f802020:	8ff9                	and	a5,a5,a4
1f802022:	19c7e793          	ori	a5,a5,412
1f802026:	18f4a223          	sw	a5,388(s1)
1f80202a:	3199                	jal	1f801c70 <RF_OnChip_KVCO_CAL_Trig>
1f80202c:	4c5c                	lw	a5,28(s0)
1f80202e:	83b9                	srli	a5,a5,0xe
1f802030:	8b8d                	andi	a5,a5,3
1f802032:	46d2                	lw	a3,20(sp)
1f802034:	00f695b3          	sll	a1,a3,a5
1f802038:	47e1                	li	a5,24
1f80203a:	c42e                	sw	a1,8(sp)
1f80203c:	02f5d7b3          	divu	a5,a1,a5
1f802040:	03278693          	addi	a3,a5,50
1f802044:	c636                	sw	a3,12(sp)
1f802046:	8536                	mv	a0,a3
1f802048:	007fe097          	auipc	ra,0x7fe
1f80204c:	5b6080e7          	jalr	1462(ra) # 200005fe <delay_us>
1f802050:	0f042603          	lw	a2,240(s0)
1f802054:	c832                	sw	a2,16(sp)
1f802056:	1844a783          	lw	a5,388(s1)
1f80205a:	7741                	lui	a4,0xffff0
1f80205c:	8ff9                	and	a5,a5,a4
1f80205e:	2647e793          	ori	a5,a5,612
1f802062:	18f4a223          	sw	a5,388(s1)
1f802066:	3129                	jal	1f801c70 <RF_OnChip_KVCO_CAL_Trig>
1f802068:	4532                	lw	a0,12(sp)
1f80206a:	007fe097          	auipc	ra,0x7fe
1f80206e:	594080e7          	jalr	1428(ra) # 200005fe <delay_us>
1f802072:	0f042783          	lw	a5,240(s0)
1f802076:	1844a703          	lw	a4,388(s1)
1f80207a:	76c1                	lui	a3,0xffff0
1f80207c:	8f75                	and	a4,a4,a3
1f80207e:	20076713          	ori	a4,a4,512
1f802082:	18e4a223          	sw	a4,388(s1)
1f802086:	4c58                	lw	a4,28(s0)
1f802088:	7681                	lui	a3,0xfffe0
1f80208a:	16fd                	addi	a3,a3,-1 # fffdffff <__StackTop+0xdffdbfff>
1f80208c:	8f75                	and	a4,a4,a3
1f80208e:	cc58                	sw	a4,28(s0)
1f802090:	6725                	lui	a4,0x9
1f802092:	81970713          	addi	a4,a4,-2023 # 8819 <__RAM_SIZE+0x4819>
1f802096:	0ce42a23          	sw	a4,212(s0)
1f80209a:	00200737          	lui	a4,0x200
1f80209e:	177d                	addi	a4,a4,-1 # 1fffff <__ROM_SIZE+0x1bffff>
1f8020a0:	8ff9                	and	a5,a5,a4
1f8020a2:	4642                	lw	a2,16(sp)
1f8020a4:	8f71                	and	a4,a4,a2
1f8020a6:	8f99                	sub	a5,a5,a4
1f8020a8:	00179713          	slli	a4,a5,0x1
1f8020ac:	97ba                	add	a5,a5,a4
1f8020ae:	0786                	slli	a5,a5,0x1
1f8020b0:	45a2                	lw	a1,8(sp)
1f8020b2:	00559713          	slli	a4,a1,0x5
1f8020b6:	8f0d                	sub	a4,a4,a1
1f8020b8:	070a                	slli	a4,a4,0x2
1f8020ba:	972e                	add	a4,a4,a1
1f8020bc:	02f75733          	divu	a4,a4,a5
1f8020c0:	46a9                	li	a3,10
1f8020c2:	02d77633          	remu	a2,a4,a3
1f8020c6:	00563613          	sltiu	a2,a2,5
1f8020ca:	00164613          	xori	a2,a2,1
1f8020ce:	02d75733          	divu	a4,a4,a3
1f8020d2:	0705                	addi	a4,a4,1
1f8020d4:	9732                	add	a4,a4,a2
1f8020d6:	4512                	lw	a0,4(sp)
1f8020d8:	00e50123          	sb	a4,2(a0)
1f8020dc:	0fa00713          	li	a4,250
1f8020e0:	02e58733          	mul	a4,a1,a4
1f8020e4:	02f75733          	divu	a4,a4,a5
1f8020e8:	02d75633          	divu	a2,a4,a3
1f8020ec:	060d                	addi	a2,a2,3
1f8020ee:	02d77733          	remu	a4,a4,a3
1f8020f2:	00573713          	sltiu	a4,a4,5
1f8020f6:	00174713          	xori	a4,a4,1
1f8020fa:	9732                	add	a4,a4,a2
1f8020fc:	00e50023          	sb	a4,0(a0)
1f802100:	1f400713          	li	a4,500
1f802104:	02e58733          	mul	a4,a1,a4
1f802108:	02f757b3          	divu	a5,a4,a5
1f80210c:	02d7f733          	remu	a4,a5,a3
1f802110:	00573713          	sltiu	a4,a4,5
1f802114:	00174713          	xori	a4,a4,1
1f802118:	02d7d7b3          	divu	a5,a5,a3
1f80211c:	0799                	addi	a5,a5,6
1f80211e:	97ba                	add	a5,a5,a4
1f802120:	00f500a3          	sb	a5,1(a0)
1f802124:	4782                	lw	a5,0(sp)
1f802126:	0785                	addi	a5,a5,1
1f802128:	c03e                	sw	a5,0(sp)
1f80212a:	00350793          	addi	a5,a0,3
1f80212e:	c23e                	sw	a5,4(sp)
1f802130:	20001737          	lui	a4,0x20001
1f802134:	3d570713          	addi	a4,a4,981 # 200013d5 <g_hp+0x9>
1f802138:	eae792e3          	bne	a5,a4,1f801fdc <RF_OnChip_Init+0x1ae>
1f80213c:	20000537          	lui	a0,0x20000
1f802140:	37450513          	addi	a0,a0,884 # 20000374 <rf_common_desc_rftx_off>
1f802144:	007ff097          	auipc	ra,0x7ff
1f802148:	abc080e7          	jalr	-1348(ra) # 20000c00 <start_await_dma>
1f80214c:	40000737          	lui	a4,0x40000
1f802150:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
1f802154:	7681                	lui	a3,0xfffe0
1f802156:	8ff5                	and	a5,a5,a3
1f802158:	2007e793          	ori	a5,a5,512
1f80215c:	18f72223          	sw	a5,388(a4)
1f802160:	00042a23          	sw	zero,20(s0)
1f802164:	007ff097          	auipc	ra,0x7ff
1f802168:	a50080e7          	jalr	-1456(ra) # 20000bb4 <trigger_gpadc_temp_sampling>
1f80216c:	4529                	li	a0,10
1f80216e:	007fe097          	auipc	ra,0x7fe
1f802172:	490080e7          	jalr	1168(ra) # 200005fe <delay_us>
1f802176:	40040737          	lui	a4,0x40040
1f80217a:	5774                	lw	a3,108(a4)
1f80217c:	200017b7          	lui	a5,0x20001
1f802180:	3cd79e23          	sh	a3,988(a5) # 200013dc <gpadc_temp_norm>
1f802184:	0e842783          	lw	a5,232(s0)
1f802188:	9bf9                	andi	a5,a5,-2
1f80218a:	0ef42423          	sw	a5,232(s0)
1f80218e:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
1f802192:	405c                	lw	a5,4(s0)
1f802194:	9bf9                	andi	a5,a5,-2
1f802196:	c05c                	sw	a5,4(s0)
1f802198:	007ff097          	auipc	ra,0x7ff
1f80219c:	d8e080e7          	jalr	-626(ra) # 20000f26 <RF_OnChip_Cali_Cfg>
1f8021a0:	4501                	li	a0,0
1f8021a2:	3e29                	jal	1f801cbc <omw_rf_set_tx_pwr_lvl>
1f8021a4:	5092                	lw	ra,36(sp)
1f8021a6:	5402                	lw	s0,32(sp)
1f8021a8:	44f2                	lw	s1,28(sp)
1f8021aa:	02810113          	addi	sp,sp,40
1f8021ae:	8082                	ret

1f8021b0 <start_adc_cap>:
1f8021b0:	1161                	addi	sp,sp,-8
1f8021b2:	400007b7          	lui	a5,0x40000
1f8021b6:	4705                	li	a4,1
1f8021b8:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f8021bc:	420007b7          	lui	a5,0x42000
1f8021c0:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f8021c4:	c23e                	sw	a5,4(sp)
1f8021c6:	42000637          	lui	a2,0x42000
1f8021ca:	46cd                	li	a3,19
1f8021cc:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f8021d0:	4712                	lw	a4,4(sp)
1f8021d2:	8f99                	sub	a5,a5,a4
1f8021d4:	fef6fce3          	bgeu	a3,a5,1f8021cc <start_adc_cap+0x1c>
1f8021d8:	400007b7          	lui	a5,0x40000
1f8021dc:	470d                	li	a4,3
1f8021de:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f8021e2:	420007b7          	lui	a5,0x42000
1f8021e6:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f8021ea:	c03e                	sw	a5,0(sp)
1f8021ec:	42000637          	lui	a2,0x42000
1f8021f0:	46cd                	li	a3,19
1f8021f2:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f8021f6:	4702                	lw	a4,0(sp)
1f8021f8:	8f99                	sub	a5,a5,a4
1f8021fa:	fef6fce3          	bgeu	a3,a5,1f8021f2 <start_adc_cap+0x42>
1f8021fe:	400007b7          	lui	a5,0x40000
1f802202:	4705                	li	a4,1
1f802204:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f802208:	40000737          	lui	a4,0x40000
1f80220c:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
1f802210:	8b9d                	andi	a5,a5,7
1f802212:	ffed                	bnez	a5,1f80220c <start_adc_cap+0x5c>
1f802214:	40000737          	lui	a4,0x40000
1f802218:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
1f80221c:	000907b7          	lui	a5,0x90
1f802220:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
1f802222:	16f72823          	sw	a5,368(a4)
1f802226:	0121                	addi	sp,sp,8
1f802228:	8082                	ret

1f80222a <get_dc_info_iq>:
1f80222a:	fcc10113          	addi	sp,sp,-52
1f80222e:	d806                	sw	ra,48(sp)
1f802230:	d622                	sw	s0,44(sp)
1f802232:	d426                	sw	s1,40(sp)
1f802234:	200007b7          	lui	a5,0x20000
1f802238:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
1f80223c:	0047a303          	lw	t1,4(a5)
1f802240:	4788                	lw	a0,8(a5)
1f802242:	47cc                	lw	a1,12(a5)
1f802244:	4b90                	lw	a2,16(a5)
1f802246:	4bd4                	lw	a3,20(a5)
1f802248:	4f98                	lw	a4,24(a5)
1f80224a:	4fdc                	lw	a5,28(a5)
1f80224c:	c416                	sw	t0,8(sp)
1f80224e:	c61a                	sw	t1,12(sp)
1f802250:	c82a                	sw	a0,16(sp)
1f802252:	ca2e                	sw	a1,20(sp)
1f802254:	cc32                	sw	a2,24(sp)
1f802256:	ce36                	sw	a3,28(sp)
1f802258:	d03a                	sw	a4,32(sp)
1f80225a:	d23e                	sw	a5,36(sp)
1f80225c:	400007b7          	lui	a5,0x40000
1f802260:	00110737          	lui	a4,0x110
1f802264:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
1f802268:	01090737          	lui	a4,0x1090
1f80226c:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
1f80226e:	16e7a823          	sw	a4,368(a5)
1f802272:	53d8                	lw	a4,36(a5)
1f802274:	6689                	lui	a3,0x2
1f802276:	8f55                	or	a4,a4,a3
1f802278:	d3d8                	sw	a4,36(a5)
1f80227a:	47a1                	li	a5,8
1f80227c:	c23e                	sw	a5,4(sp)
1f80227e:	4401                	li	s0,0
1f802280:	4481                	li	s1,0
1f802282:	200007b7          	lui	a5,0x20000
1f802286:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
1f80228a:	c03e                	sw	a5,0(sp)
1f80228c:	a82d                	j	1f8022c6 <get_dc_info_iq+0x9c>
1f80228e:	943a                	add	s0,s0,a4
1f802290:	0691                	addi	a3,a3,4 # 2004 <__STACK_SIZE+0x1d04>
1f802292:	4782                	lw	a5,0(sp)
1f802294:	02f68563          	beq	a3,a5,1f8022be <get_dc_info_iq+0x94>
1f802298:	429c                	lw	a5,0(a3)
1f80229a:	00a7d713          	srli	a4,a5,0xa
1f80229e:	3ff77613          	andi	a2,a4,1023
1f8022a2:	20077713          	andi	a4,a4,512
1f8022a6:	c319                	beqz	a4,1f8022ac <get_dc_info_iq+0x82>
1f8022a8:	c0060613          	addi	a2,a2,-1024
1f8022ac:	94b2                	add	s1,s1,a2
1f8022ae:	3ff7f713          	andi	a4,a5,1023
1f8022b2:	2007f793          	andi	a5,a5,512
1f8022b6:	dfe1                	beqz	a5,1f80228e <get_dc_info_iq+0x64>
1f8022b8:	c0070713          	addi	a4,a4,-1024
1f8022bc:	bfc9                	j	1f80228e <get_dc_info_iq+0x64>
1f8022be:	4792                	lw	a5,4(sp)
1f8022c0:	17fd                	addi	a5,a5,-1
1f8022c2:	c23e                	sw	a5,4(sp)
1f8022c4:	c789                	beqz	a5,1f8022ce <get_dc_info_iq+0xa4>
1f8022c6:	35ed                	jal	1f8021b0 <start_adc_cap>
1f8022c8:	200006b7          	lui	a3,0x20000
1f8022cc:	b7f1                	j	1f802298 <get_dc_info_iq+0x6e>
1f8022ce:	200007b7          	lui	a5,0x20000
1f8022d2:	42b2                	lw	t0,12(sp)
1f8022d4:	4342                	lw	t1,16(sp)
1f8022d6:	4552                	lw	a0,20(sp)
1f8022d8:	45e2                	lw	a1,24(sp)
1f8022da:	4672                	lw	a2,28(sp)
1f8022dc:	5682                	lw	a3,32(sp)
1f8022de:	5712                	lw	a4,36(sp)
1f8022e0:	43a2                	lw	t2,8(sp)
1f8022e2:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
1f8022e6:	0057a223          	sw	t0,4(a5)
1f8022ea:	0067a423          	sw	t1,8(a5)
1f8022ee:	c7c8                	sw	a0,12(a5)
1f8022f0:	cb8c                	sw	a1,16(a5)
1f8022f2:	cbd0                	sw	a2,20(a5)
1f8022f4:	cf94                	sw	a3,24(a5)
1f8022f6:	cfd8                	sw	a4,28(a5)
1f8022f8:	41f4d513          	srai	a0,s1,0x1f
1f8022fc:	0ff57513          	zext.b	a0,a0
1f802300:	9526                	add	a0,a0,s1
1f802302:	8521                	srai	a0,a0,0x8
1f802304:	0542                	slli	a0,a0,0x10
1f802306:	41f45793          	srai	a5,s0,0x1f
1f80230a:	0ff7f793          	zext.b	a5,a5
1f80230e:	97a2                	add	a5,a5,s0
1f802310:	87a1                	srai	a5,a5,0x8
1f802312:	07c2                	slli	a5,a5,0x10
1f802314:	83c1                	srli	a5,a5,0x10
1f802316:	8d5d                	or	a0,a0,a5
1f802318:	50c2                	lw	ra,48(sp)
1f80231a:	5432                	lw	s0,44(sp)
1f80231c:	54a2                	lw	s1,40(sp)
1f80231e:	03410113          	addi	sp,sp,52
1f802322:	8082                	ret

1f802324 <rf_dcoc_calib_iq_bq>:
1f802324:	1101                	addi	sp,sp,-32
1f802326:	ce06                	sw	ra,28(sp)
1f802328:	cc22                	sw	s0,24(sp)
1f80232a:	ca26                	sw	s1,20(sp)
1f80232c:	108017b7          	lui	a5,0x10801
1f802330:	81078793          	addi	a5,a5,-2032 # 10800810 <__ROM_SIZE+0x107c0810>
1f802334:	8f89                	sub	a5,a5,a0
1f802336:	078a                	slli	a5,a5,0x2
1f802338:	c83e                	sw	a5,16(sp)
1f80233a:	0512                	slli	a0,a0,0x4
1f80233c:	08800793          	li	a5,136
1f802340:	40a78533          	sub	a0,a5,a0
1f802344:	420017b7          	lui	a5,0x42001
1f802348:	10a7a223          	sw	a0,260(a5) # 42001104 <__StackTop+0x21ffd104>
1f80234c:	3df9                	jal	1f80222a <get_dc_info_iq>
1f80234e:	41055493          	srai	s1,a0,0x10
1f802352:	01051413          	slli	s0,a0,0x10
1f802356:	8441                	srai	s0,s0,0x10
1f802358:	0c000793          	li	a5,192
1f80235c:	c23e                	sw	a5,4(sp)
1f80235e:	fc000793          	li	a5,-64
1f802362:	c03e                	sw	a5,0(sp)
1f802364:	02905163          	blez	s1,1f802386 <rf_dcoc_calib_iq_bq+0x62>
1f802368:	0c000793          	li	a5,192
1f80236c:	c63e                	sw	a5,12(sp)
1f80236e:	fc000793          	li	a5,-64
1f802372:	c43e                	sw	a5,8(sp)
1f802374:	00805e63          	blez	s0,1f802390 <rf_dcoc_calib_iq_bq+0x6c>
1f802378:	04d1                	addi	s1,s1,20
1f80237a:	0294b493          	sltiu	s1,s1,41
1f80237e:	0451                	addi	s0,s0,20
1f802380:	02943413          	sltiu	s0,s0,41
1f802384:	a0b1                	j	1f8023d0 <rf_dcoc_calib_iq_bq+0xac>
1f802386:	04000793          	li	a5,64
1f80238a:	c23e                	sw	a5,4(sp)
1f80238c:	c03e                	sw	a5,0(sp)
1f80238e:	bfe9                	j	1f802368 <rf_dcoc_calib_iq_bq+0x44>
1f802390:	04000793          	li	a5,64
1f802394:	c63e                	sw	a5,12(sp)
1f802396:	c43e                	sw	a5,8(sp)
1f802398:	b7c5                	j	1f802378 <rf_dcoc_calib_iq_bq+0x54>
1f80239a:	46c2                	lw	a3,16(sp)
1f80239c:	429c                	lw	a5,0(a3)
1f80239e:	fff01737          	lui	a4,0xfff01
1f8023a2:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
1f8023a4:	8f7d                	and	a4,a4,a5
1f8023a6:	4792                	lw	a5,4(sp)
1f8023a8:	07b2                	slli	a5,a5,0xc
1f8023aa:	8fd9                	or	a5,a5,a4
1f8023ac:	c29c                	sw	a5,0(a3)
1f8023ae:	ec0d                	bnez	s0,1f8023e8 <rf_dcoc_calib_iq_bq+0xc4>
1f8023b0:	a01d                	j	1f8023d6 <rf_dcoc_calib_iq_bq+0xb2>
1f8023b2:	4592                	lw	a1,4(sp)
1f8023b4:	95b6                	add	a1,a1,a3
1f8023b6:	c22e                	sw	a1,4(sp)
1f8023b8:	c036                	sw	a3,0(sp)
1f8023ba:	a8b9                	j	1f802418 <rf_dcoc_calib_iq_bq+0xf4>
1f8023bc:	46b2                	lw	a3,12(sp)
1f8023be:	96b2                	add	a3,a3,a2
1f8023c0:	c636                	sw	a3,12(sp)
1f8023c2:	c432                	sw	a2,8(sp)
1f8023c4:	0751                	addi	a4,a4,20
1f8023c6:	02973493          	sltiu	s1,a4,41
1f8023ca:	07d1                	addi	a5,a5,20
1f8023cc:	0297b413          	sltiu	s0,a5,41
1f8023d0:	d4e9                	beqz	s1,1f80239a <rf_dcoc_calib_iq_bq+0x76>
1f8023d2:	04041b63          	bnez	s0,1f802428 <rf_dcoc_calib_iq_bq+0x104>
1f8023d6:	46c2                	lw	a3,16(sp)
1f8023d8:	429c                	lw	a5,0(a3)
1f8023da:	777d                	lui	a4,0xfffff
1f8023dc:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
1f8023de:	8f7d                	and	a4,a4,a5
1f8023e0:	47b2                	lw	a5,12(sp)
1f8023e2:	0792                	slli	a5,a5,0x4
1f8023e4:	8fd9                	or	a5,a5,a4
1f8023e6:	c29c                	sw	a5,0(a3)
1f8023e8:	3589                	jal	1f80222a <get_dc_info_iq>
1f8023ea:	41055713          	srai	a4,a0,0x10
1f8023ee:	01051793          	slli	a5,a0,0x10
1f8023f2:	87c1                	srai	a5,a5,0x10
1f8023f4:	4602                	lw	a2,0(sp)
1f8023f6:	40165693          	srai	a3,a2,0x1
1f8023fa:	02c68763          	beq	a3,a2,1f802428 <rf_dcoc_calib_iq_bq+0x104>
1f8023fe:	45a2                	lw	a1,8(sp)
1f802400:	4015d613          	srai	a2,a1,0x1
1f802404:	02b60263          	beq	a2,a1,1f802428 <rf_dcoc_calib_iq_bq+0x104>
1f802408:	00049863          	bnez	s1,1f802418 <rf_dcoc_calib_iq_bq+0xf4>
1f80240c:	fa0743e3          	bltz	a4,1f8023b2 <rf_dcoc_calib_iq_bq+0x8e>
1f802410:	4592                	lw	a1,4(sp)
1f802412:	8d95                	sub	a1,a1,a3
1f802414:	c22e                	sw	a1,4(sp)
1f802416:	c036                	sw	a3,0(sp)
1f802418:	f455                	bnez	s0,1f8023c4 <rf_dcoc_calib_iq_bq+0xa0>
1f80241a:	fa07c1e3          	bltz	a5,1f8023bc <rf_dcoc_calib_iq_bq+0x98>
1f80241e:	46b2                	lw	a3,12(sp)
1f802420:	8e91                	sub	a3,a3,a2
1f802422:	c636                	sw	a3,12(sp)
1f802424:	c432                	sw	a2,8(sp)
1f802426:	bf79                	j	1f8023c4 <rf_dcoc_calib_iq_bq+0xa0>
1f802428:	40f2                	lw	ra,28(sp)
1f80242a:	4462                	lw	s0,24(sp)
1f80242c:	44d2                	lw	s1,20(sp)
1f80242e:	6105                	addi	sp,sp,32
1f802430:	8082                	ret

1f802432 <rf_dcoc_calib>:
1f802432:	1151                	addi	sp,sp,-12
1f802434:	c406                	sw	ra,8(sp)
1f802436:	c222                	sw	s0,4(sp)
1f802438:	c026                	sw	s1,0(sp)
1f80243a:	20000737          	lui	a4,0x20000
1f80243e:	8660b7b7          	lui	a5,0x8660b
1f802442:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f802446:	3af72223          	sw	a5,932(a4) # 200003a4 <rf_common_desc_rx_setfreq>
1f80244a:	20000537          	lui	a0,0x20000
1f80244e:	4dc50513          	addi	a0,a0,1244 # 200004dc <rf_desc_dcoc_calib_rx_on>
1f802452:	007fe097          	auipc	ra,0x7fe
1f802456:	7ae080e7          	jalr	1966(ra) # 20000c00 <start_await_dma>
1f80245a:	42002737          	lui	a4,0x42002
1f80245e:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
1f802462:	f40006b7          	lui	a3,0xf4000
1f802466:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
1f802468:	8ff5                	and	a5,a5,a3
1f80246a:	080006b7          	lui	a3,0x8000
1f80246e:	8fd5                	or	a5,a5,a3
1f802470:	0cf72223          	sw	a5,196(a4)
1f802474:	420016b7          	lui	a3,0x42001
1f802478:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
1f80247c:	0017e793          	ori	a5,a5,1
1f802480:	10f6a023          	sw	a5,256(a3)
1f802484:	0c072783          	lw	a5,192(a4)
1f802488:	9bbd                	andi	a5,a5,-17
1f80248a:	0cf72023          	sw	a5,192(a4)
1f80248e:	4401                	li	s0,0
1f802490:	44a5                	li	s1,9
1f802492:	0ff47513          	zext.b	a0,s0
1f802496:	3579                	jal	1f802324 <rf_dcoc_calib_iq_bq>
1f802498:	0405                	addi	s0,s0,1
1f80249a:	fe941ce3          	bne	s0,s1,1f802492 <rf_dcoc_calib+0x60>
1f80249e:	200016b7          	lui	a3,0x20001
1f8024a2:	3e068693          	addi	a3,a3,992 # 200013e0 <rf_rx_abb_bq_dcoc>
1f8024a6:	420027b7          	lui	a5,0x42002
1f8024aa:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
1f8024ae:	42002637          	lui	a2,0x42002
1f8024b2:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
1f8024b6:	4398                	lw	a4,0(a5)
1f8024b8:	8311                	srli	a4,a4,0x4
1f8024ba:	00e69023          	sh	a4,0(a3)
1f8024be:	0791                	addi	a5,a5,4
1f8024c0:	0689                	addi	a3,a3,2
1f8024c2:	fec79ae3          	bne	a5,a2,1f8024b6 <rf_dcoc_calib+0x84>
1f8024c6:	42002737          	lui	a4,0x42002
1f8024ca:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1f8024ce:	0107e793          	ori	a5,a5,16
1f8024d2:	0cf72023          	sw	a5,192(a4)
1f8024d6:	42001737          	lui	a4,0x42001
1f8024da:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
1f8024de:	9bf9                	andi	a5,a5,-2
1f8024e0:	10f72023          	sw	a5,256(a4)
1f8024e4:	20000537          	lui	a0,0x20000
1f8024e8:	4c450513          	addi	a0,a0,1220 # 200004c4 <rf_desc_dcoc_calib_rx_off>
1f8024ec:	007fe097          	auipc	ra,0x7fe
1f8024f0:	714080e7          	jalr	1812(ra) # 20000c00 <start_await_dma>
1f8024f4:	40a2                	lw	ra,8(sp)
1f8024f6:	4412                	lw	s0,4(sp)
1f8024f8:	4482                	lw	s1,0(sp)
1f8024fa:	0131                	addi	sp,sp,12
1f8024fc:	8082                	ret

1f8024fe <omw_clkcal_poll_corner>:
1f8024fe:	1151                	addi	sp,sp,-12
1f802500:	c406                	sw	ra,8(sp)
1f802502:	c222                	sw	s0,4(sp)
1f802504:	c026                	sw	s1,0(sp)
1f802506:	40000437          	lui	s0,0x40000
1f80250a:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f80250e:	0fe7f793          	andi	a5,a5,254
1f802512:	06f40823          	sb	a5,112(s0)
1f802516:	6785                	lui	a5,0x1
1f802518:	07a1                	addi	a5,a5,8 # 1008 <__STACK_SIZE+0xd08>
1f80251a:	06f41a23          	sh	a5,116(s0)
1f80251e:	47a9                	li	a5,10
1f802520:	dc3c                	sw	a5,120(s0)
1f802522:	07044783          	lbu	a5,112(s0)
1f802526:	0ff7f793          	zext.b	a5,a5
1f80252a:	0027e793          	ori	a5,a5,2
1f80252e:	06f40823          	sb	a5,112(s0)
1f802532:	06400513          	li	a0,100
1f802536:	007fe097          	auipc	ra,0x7fe
1f80253a:	0c8080e7          	jalr	200(ra) # 200005fe <delay_us>
1f80253e:	07044783          	lbu	a5,112(s0)
1f802542:	0fd7f793          	andi	a5,a5,253
1f802546:	06f40823          	sb	a5,112(s0)
1f80254a:	06400513          	li	a0,100
1f80254e:	007fe097          	auipc	ra,0x7fe
1f802552:	0b0080e7          	jalr	176(ra) # 200005fe <delay_us>
1f802556:	583c                	lw	a5,112(s0)
1f802558:	0017e793          	ori	a5,a5,1
1f80255c:	d83c                	sw	a5,112(s0)
1f80255e:	40000737          	lui	a4,0x40000
1f802562:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
1f802566:	8bc1                	andi	a5,a5,16
1f802568:	dfed                	beqz	a5,1f802562 <omw_clkcal_poll_corner+0x64>
1f80256a:	40000437          	lui	s0,0x40000
1f80256e:	5c64                	lw	s1,124(s0)
1f802570:	583c                	lw	a5,112(s0)
1f802572:	9bf9                	andi	a5,a5,-2
1f802574:	d83c                	sw	a5,112(s0)
1f802576:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f80257a:	0ff7f793          	zext.b	a5,a5
1f80257e:	0027e793          	ori	a5,a5,2
1f802582:	06f40823          	sb	a5,112(s0)
1f802586:	06400513          	li	a0,100
1f80258a:	007fe097          	auipc	ra,0x7fe
1f80258e:	074080e7          	jalr	116(ra) # 200005fe <delay_us>
1f802592:	07044783          	lbu	a5,112(s0)
1f802596:	0fd7f793          	andi	a5,a5,253
1f80259a:	06f40823          	sb	a5,112(s0)
1f80259e:	06400513          	li	a0,100
1f8025a2:	007fe097          	auipc	ra,0x7fe
1f8025a6:	05c080e7          	jalr	92(ra) # 200005fe <delay_us>
1f8025aa:	8526                	mv	a0,s1
1f8025ac:	40a2                	lw	ra,8(sp)
1f8025ae:	4412                	lw	s0,4(sp)
1f8025b0:	4482                	lw	s1,0(sp)
1f8025b2:	0131                	addi	sp,sp,12
1f8025b4:	8082                	ret

1f8025b6 <otp_per_chip_calib>:
1f8025b6:	1151                	addi	sp,sp,-12
1f8025b8:	c406                	sw	ra,8(sp)
1f8025ba:	c222                	sw	s0,4(sp)
1f8025bc:	c026                	sw	s1,0(sp)
1f8025be:	1f804737          	lui	a4,0x1f804
1f8025c2:	f3074783          	lbu	a5,-208(a4) # 1f803f30 <__etext+0x1358>
1f8025c6:	0ff7f793          	zext.b	a5,a5
1f8025ca:	200016b7          	lui	a3,0x20001
1f8025ce:	3ef68d23          	sb	a5,1018(a3) # 200013fa <rf_bg_vtrim>
1f8025d2:	f3274603          	lbu	a2,-206(a4)
1f8025d6:	200016b7          	lui	a3,0x20001
1f8025da:	3ec68b23          	sb	a2,1014(a3) # 200013f6 <aon_rg_bg_vref_trim>
1f8025de:	f3475603          	lhu	a2,-204(a4)
1f8025e2:	200016b7          	lui	a3,0x20001
1f8025e6:	3ec69923          	sh	a2,1010(a3) # 200013f2 <aon_rco24m_cc>
1f8025ea:	f3675603          	lhu	a2,-202(a4)
1f8025ee:	200016b7          	lui	a3,0x20001
1f8025f2:	3ec69a23          	sh	a2,1012(a3) # 200013f4 <aon_rco32k_cc>
1f8025f6:	f3875603          	lhu	a2,-200(a4)
1f8025fa:	200016b7          	lui	a3,0x20001
1f8025fe:	3ec69e23          	sh	a2,1020(a3) # 200013fc <rf_tgt_freq>
1f802602:	f6475703          	lhu	a4,-156(a4)
1f802606:	0742                	slli	a4,a4,0x10
1f802608:	8341                	srli	a4,a4,0x10
1f80260a:	66c1                	lui	a3,0x10
1f80260c:	16fd                	addi	a3,a3,-1 # ffff <__RAM_SIZE+0xbfff>
1f80260e:	00d70d63          	beq	a4,a3,1f802628 <otp_per_chip_calib+0x72>
1f802612:	0752                	slli	a4,a4,0x14
1f802614:	8351                	srli	a4,a4,0x14
1f802616:	30800693          	li	a3,776
1f80261a:	1ae6e463          	bltu	a3,a4,1f8027c2 <otp_per_chip_calib+0x20c>
1f80261e:	20001737          	lui	a4,0x20001
1f802622:	468d                	li	a3,3
1f802624:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f802628:	0ff00713          	li	a4,255
1f80262c:	20e78c63          	beq	a5,a4,1f802844 <otp_per_chip_calib+0x28e>
1f802630:	42002637          	lui	a2,0x42002
1f802634:	4618                	lw	a4,8(a2)
1f802636:	880006b7          	lui	a3,0x88000
1f80263a:	16fd                	addi	a3,a3,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f80263c:	8f75                	and	a4,a4,a3
1f80263e:	07ee                	slli	a5,a5,0x1b
1f802640:	8fd9                	or	a5,a5,a4
1f802642:	c61c                	sw	a5,8(a2)
1f802644:	200017b7          	lui	a5,0x20001
1f802648:	3fc7d703          	lhu	a4,1020(a5) # 200013fc <rf_tgt_freq>
1f80264c:	67c1                	lui	a5,0x10
1f80264e:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1f802650:	20f70b63          	beq	a4,a5,1f802866 <otp_per_chip_calib+0x2b0>
1f802654:	42002437          	lui	s0,0x42002
1f802658:	4044                	lw	s1,4(s0)
1f80265a:	445c                	lw	a5,12(s0)
1f80265c:	1007e793          	ori	a5,a5,256
1f802660:	c45c                	sw	a5,12(s0)
1f802662:	405c                	lw	a5,4(s0)
1f802664:	01c7e793          	ori	a5,a5,28
1f802668:	c05c                	sw	a5,4(s0)
1f80266a:	405c                	lw	a5,4(s0)
1f80266c:	2007e793          	ori	a5,a5,512
1f802670:	c05c                	sw	a5,4(s0)
1f802672:	441c                	lw	a5,8(s0)
1f802674:	87f7f793          	andi	a5,a5,-1921
1f802678:	2807e793          	ori	a5,a5,640
1f80267c:	c41c                	sw	a5,8(s0)
1f80267e:	3541                	jal	1f8024fe <omw_clkcal_poll_corner>
1f802680:	445c                	lw	a5,12(s0)
1f802682:	eff7f793          	andi	a5,a5,-257
1f802686:	c45c                	sw	a5,12(s0)
1f802688:	c044                	sw	s1,4(s0)
1f80268a:	200017b7          	lui	a5,0x20001
1f80268e:	3fc7d783          	lhu	a5,1020(a5) # 200013fc <rf_tgt_freq>
1f802692:	0003b6b7          	lui	a3,0x3b
1f802696:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
1f80269a:	02a6e733          	rem	a4,a3,a0
1f80269e:	01f55613          	srli	a2,a0,0x1f
1f8026a2:	962a                	add	a2,a2,a0
1f8026a4:	8605                	srai	a2,a2,0x1
1f8026a6:	00c72733          	slt	a4,a4,a2
1f8026aa:	00174713          	xori	a4,a4,1
1f8026ae:	02a6c6b3          	div	a3,a3,a0
1f8026b2:	9736                	add	a4,a4,a3
1f8026b4:	40e78533          	sub	a0,a5,a4
1f8026b8:	46e1                	li	a3,24
1f8026ba:	02d54633          	div	a2,a0,a3
1f8026be:	41f55593          	srai	a1,a0,0x1f
1f8026c2:	00a5c733          	xor	a4,a1,a0
1f8026c6:	8f0d                	sub	a4,a4,a1
1f8026c8:	02d76733          	rem	a4,a4,a3
1f8026cc:	46ad                	li	a3,11
1f8026ce:	4781                	li	a5,0
1f8026d0:	00e6d463          	bge	a3,a4,1f8026d8 <otp_per_chip_calib+0x122>
1f8026d4:	0015e793          	ori	a5,a1,1
1f8026d8:	963e                	add	a2,a2,a5
1f8026da:	0ff67793          	zext.b	a5,a2
1f8026de:	00578713          	addi	a4,a5,5
1f8026e2:	0ff77713          	zext.b	a4,a4
1f8026e6:	0f000593          	li	a1,240
1f8026ea:	4681                	li	a3,0
1f8026ec:	00e5e963          	bltu	a1,a4,1f8026fe <otp_per_chip_calib+0x148>
1f8026f0:	86ba                	mv	a3,a4
1f8026f2:	45bd                	li	a1,15
1f8026f4:	00e5f363          	bgeu	a1,a4,1f8026fa <otp_per_chip_calib+0x144>
1f8026f8:	46bd                	li	a3,15
1f8026fa:	0ff6f693          	zext.b	a3,a3
1f8026fe:	20001737          	lui	a4,0x20001
1f802702:	3ed70da3          	sb	a3,1019(a4) # 200013fb <rf_rg_ldo_sx_vc>
1f802706:	00260713          	addi	a4,a2,2 # 42002002 <__StackTop+0x21ffe002>
1f80270a:	0706                	slli	a4,a4,0x1
1f80270c:	0ff77713          	zext.b	a4,a4
1f802710:	0f000593          	li	a1,240
1f802714:	4681                	li	a3,0
1f802716:	00e5e963          	bltu	a1,a4,1f802728 <otp_per_chip_calib+0x172>
1f80271a:	86ba                	mv	a3,a4
1f80271c:	45fd                	li	a1,31
1f80271e:	00e5f363          	bgeu	a1,a4,1f802724 <otp_per_chip_calib+0x16e>
1f802722:	46fd                	li	a3,31
1f802724:	0ff6f693          	zext.b	a3,a3
1f802728:	20001737          	lui	a4,0x20001
1f80272c:	3ed70ca3          	sb	a3,1017(a4) # 200013f9 <rf_aon_dig_core_vc>
1f802730:	0786                	slli	a5,a5,0x1
1f802732:	0795                	addi	a5,a5,5
1f802734:	20001737          	lui	a4,0x20001
1f802738:	3ef70ba3          	sb	a5,1015(a4) # 200013f7 <rf_aon_adda_vc>
1f80273c:	00860793          	addi	a5,a2,8
1f802740:	0786                	slli	a5,a5,0x1
1f802742:	20001737          	lui	a4,0x20001
1f802746:	3ef70c23          	sb	a5,1016(a4) # 200013f8 <rf_aon_adda_vc_tx>
1f80274a:	200017b7          	lui	a5,0x20001
1f80274e:	3fa7c703          	lbu	a4,1018(a5) # 200013fa <rf_bg_vtrim>
1f802752:	8b3d                	andi	a4,a4,15
1f802754:	00261793          	slli	a5,a2,0x2
1f802758:	40f607b3          	sub	a5,a2,a5
1f80275c:	078e                	slli	a5,a5,0x3
1f80275e:	97aa                	add	a5,a5,a0
1f802760:	4699                	li	a3,6
1f802762:	02d7c6b3          	div	a3,a5,a3
1f802766:	1007c763          	bltz	a5,1f802874 <otp_per_chip_calib+0x2be>
1f80276a:	4619                	li	a2,6
1f80276c:	02c7e7b3          	rem	a5,a5,a2
1f802770:	0037a793          	slti	a5,a5,3
1f802774:	0017c793          	xori	a5,a5,1
1f802778:	97b6                	add	a5,a5,a3
1f80277a:	973e                	add	a4,a4,a5
1f80277c:	46bd                	li	a3,15
1f80277e:	00e6d363          	bge	a3,a4,1f802784 <otp_per_chip_calib+0x1ce>
1f802782:	473d                	li	a4,15
1f802784:	fff74693          	not	a3,a4
1f802788:	86fd                	srai	a3,a3,0x1f
1f80278a:	8f75                	and	a4,a4,a3
1f80278c:	200016b7          	lui	a3,0x20001
1f802790:	3ee68d23          	sb	a4,1018(a3) # 200013fa <rf_bg_vtrim>
1f802794:	20001737          	lui	a4,0x20001
1f802798:	3f674703          	lbu	a4,1014(a4) # 200013f6 <aon_rg_bg_vref_trim>
1f80279c:	0ff00693          	li	a3,255
1f8027a0:	10d70363          	beq	a4,a3,1f8028a6 <otp_per_chip_calib+0x2f0>
1f8027a4:	8b3d                	andi	a4,a4,15
1f8027a6:	469d                	li	a3,7
1f8027a8:	00e6d363          	bge	a3,a4,1f8027ae <otp_per_chip_calib+0x1f8>
1f8027ac:	1741                	addi	a4,a4,-16
1f8027ae:	97ba                	add	a5,a5,a4
1f8027b0:	5761                	li	a4,-8
1f8027b2:	0ce7cd63          	blt	a5,a4,1f80288c <otp_per_chip_calib+0x2d6>
1f8027b6:	471d                	li	a4,7
1f8027b8:	0ef74563          	blt	a4,a5,1f8028a2 <otp_per_chip_calib+0x2ec>
1f8027bc:	0c07da63          	bgez	a5,1f802890 <otp_per_chip_calib+0x2da>
1f8027c0:	a0f9                	j	1f80288e <otp_per_chip_calib+0x2d8>
1f8027c2:	36700693          	li	a3,871
1f8027c6:	00e6e863          	bltu	a3,a4,1f8027d6 <otp_per_chip_calib+0x220>
1f8027ca:	20001737          	lui	a4,0x20001
1f8027ce:	4689                	li	a3,2
1f8027d0:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f8027d4:	bd91                	j	1f802628 <otp_per_chip_calib+0x72>
1f8027d6:	3d100693          	li	a3,977
1f8027da:	00e6e863          	bltu	a3,a4,1f8027ea <otp_per_chip_calib+0x234>
1f8027de:	20001737          	lui	a4,0x20001
1f8027e2:	4685                	li	a3,1
1f8027e4:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f8027e8:	b581                	j	1f802628 <otp_per_chip_calib+0x72>
1f8027ea:	44800693          	li	a3,1096
1f8027ee:	00e6e763          	bltu	a3,a4,1f8027fc <otp_per_chip_calib+0x246>
1f8027f2:	20001737          	lui	a4,0x20001
1f8027f6:	3e070f23          	sb	zero,1022(a4) # 200013fe <rf_tx_power_offset>
1f8027fa:	b53d                	j	1f802628 <otp_per_chip_calib+0x72>
1f8027fc:	4ce00693          	li	a3,1230
1f802800:	00e6e863          	bltu	a3,a4,1f802810 <otp_per_chip_calib+0x25a>
1f802804:	20001737          	lui	a4,0x20001
1f802808:	56fd                	li	a3,-1
1f80280a:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f80280e:	bd29                	j	1f802628 <otp_per_chip_calib+0x72>
1f802810:	56500693          	li	a3,1381
1f802814:	00e6e863          	bltu	a3,a4,1f802824 <otp_per_chip_calib+0x26e>
1f802818:	20001737          	lui	a4,0x20001
1f80281c:	56f9                	li	a3,-2
1f80281e:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f802822:	b519                	j	1f802628 <otp_per_chip_calib+0x72>
1f802824:	60d00693          	li	a3,1549
1f802828:	00e6e863          	bltu	a3,a4,1f802838 <otp_per_chip_calib+0x282>
1f80282c:	20001737          	lui	a4,0x20001
1f802830:	56f5                	li	a3,-3
1f802832:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f802836:	bbcd                	j	1f802628 <otp_per_chip_calib+0x72>
1f802838:	20001737          	lui	a4,0x20001
1f80283c:	56f5                	li	a3,-3
1f80283e:	3ed70f23          	sb	a3,1022(a4) # 200013fe <rf_tx_power_offset>
1f802842:	b3dd                	j	1f802628 <otp_per_chip_calib+0x72>
1f802844:	200017b7          	lui	a5,0x20001
1f802848:	4731                	li	a4,12
1f80284a:	3ee78d23          	sb	a4,1018(a5) # 200013fa <rf_bg_vtrim>
1f80284e:	420026b7          	lui	a3,0x42002
1f802852:	469c                	lw	a5,8(a3)
1f802854:	88000737          	lui	a4,0x88000
1f802858:	177d                	addi	a4,a4,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f80285a:	8ff9                	and	a5,a5,a4
1f80285c:	60000737          	lui	a4,0x60000
1f802860:	8fd9                	or	a5,a5,a4
1f802862:	c69c                	sw	a5,8(a3)
1f802864:	b3c5                	j	1f802644 <otp_per_chip_calib+0x8e>
1f802866:	200017b7          	lui	a5,0x20001
1f80286a:	12c00713          	li	a4,300
1f80286e:	3ee79e23          	sh	a4,1020(a5) # 200013fc <rf_tgt_freq>
1f802872:	b3cd                	j	1f802654 <otp_per_chip_calib+0x9e>
1f802874:	00161793          	slli	a5,a2,0x1
1f802878:	97b2                	add	a5,a5,a2
1f80287a:	078e                	slli	a5,a5,0x3
1f80287c:	8f89                	sub	a5,a5,a0
1f80287e:	4619                	li	a2,6
1f802880:	02c7e7b3          	rem	a5,a5,a2
1f802884:	0037a793          	slti	a5,a5,3
1f802888:	17fd                	addi	a5,a5,-1
1f80288a:	b5fd                	j	1f802778 <otp_per_chip_calib+0x1c2>
1f80288c:	57e1                	li	a5,-8
1f80288e:	07c1                	addi	a5,a5,16
1f802890:	20001737          	lui	a4,0x20001
1f802894:	3ef70b23          	sb	a5,1014(a4) # 200013f6 <aon_rg_bg_vref_trim>
1f802898:	40a2                	lw	ra,8(sp)
1f80289a:	4412                	lw	s0,4(sp)
1f80289c:	4482                	lw	s1,0(sp)
1f80289e:	0131                	addi	sp,sp,12
1f8028a0:	8082                	ret
1f8028a2:	479d                	li	a5,7
1f8028a4:	b7f5                	j	1f802890 <otp_per_chip_calib+0x2da>
1f8028a6:	200017b7          	lui	a5,0x20001
1f8028aa:	3e078b23          	sb	zero,1014(a5) # 200013f6 <aon_rg_bg_vref_trim>
1f8028ae:	b7ed                	j	1f802898 <otp_per_chip_calib+0x2e2>

1f8028b0 <memcpy>:
1f8028b0:	832a                	mv	t1,a0
1f8028b2:	ca09                	beqz	a2,1f8028c4 <memcpy+0x14>
1f8028b4:	00058383          	lb	t2,0(a1)
1f8028b8:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
1f8028bc:	167d                	addi	a2,a2,-1
1f8028be:	0305                	addi	t1,t1,1
1f8028c0:	0585                	addi	a1,a1,1
1f8028c2:	fa6d                	bnez	a2,1f8028b4 <memcpy+0x4>
1f8028c4:	8082                	ret
	...

1f8028c8 <memset>:
1f8028c8:	832a                	mv	t1,a0
1f8028ca:	c611                	beqz	a2,1f8028d6 <memset+0xe>
1f8028cc:	00b30023          	sb	a1,0(t1)
1f8028d0:	167d                	addi	a2,a2,-1
1f8028d2:	0305                	addi	t1,t1,1
1f8028d4:	fe65                	bnez	a2,1f8028cc <memset+0x4>
1f8028d6:	8082                	ret
1f8028d8:	0000                	unimp
1f8028da:	0000                	unimp
1f8028dc:	023e                	slli	tp,tp,0xf
1f8028de:	1f80                	addi	s0,sp,1008
1f8028e0:	0204                	addi	s1,sp,256
1f8028e2:	1f80                	addi	s0,sp,1008
1f8028e4:	028e                	slli	t0,t0,0x3
1f8028e6:	1f80                	addi	s0,sp,1008
1f8028e8:	023e                	slli	tp,tp,0xf
1f8028ea:	1f80                	addi	s0,sp,1008
1f8028ec:	02ea                	slli	t0,t0,0x1a
1f8028ee:	1f80                	addi	s0,sp,1008
1f8028f0:	023e                	slli	tp,tp,0xf
1f8028f2:	1f80                	addi	s0,sp,1008
1f8028f4:	023e                	slli	tp,tp,0xf
1f8028f6:	1f80                	addi	s0,sp,1008
1f8028f8:	023e                	slli	tp,tp,0xf
1f8028fa:	1f80                	addi	s0,sp,1008
1f8028fc:	0344                	addi	s1,sp,388
1f8028fe:	1f80                	addi	s0,sp,1008
1f802900:	023e                	slli	tp,tp,0xf
1f802902:	1f80                	addi	s0,sp,1008
1f802904:	023e                	slli	tp,tp,0xf
1f802906:	1f80                	addi	s0,sp,1008
1f802908:	023e                	slli	tp,tp,0xf
1f80290a:	1f80                	addi	s0,sp,1008
1f80290c:	023e                	slli	tp,tp,0xf
1f80290e:	1f80                	addi	s0,sp,1008
1f802910:	023e                	slli	tp,tp,0xf
1f802912:	1f80                	addi	s0,sp,1008
1f802914:	023e                	slli	tp,tp,0xf
1f802916:	1f80                	addi	s0,sp,1008
1f802918:	023e                	slli	tp,tp,0xf
1f80291a:	1f80                	addi	s0,sp,1008
1f80291c:	03a0                	addi	s0,sp,456
1f80291e:	1f80                	addi	s0,sp,1008
1f802920:	023e                	slli	tp,tp,0xf
1f802922:	1f80                	addi	s0,sp,1008
1f802924:	023e                	slli	tp,tp,0xf
1f802926:	1f80                	addi	s0,sp,1008
1f802928:	023e                	slli	tp,tp,0xf
1f80292a:	1f80                	addi	s0,sp,1008
1f80292c:	023e                	slli	tp,tp,0xf
1f80292e:	1f80                	addi	s0,sp,1008
1f802930:	023e                	slli	tp,tp,0xf
1f802932:	1f80                	addi	s0,sp,1008
1f802934:	023e                	slli	tp,tp,0xf
1f802936:	1f80                	addi	s0,sp,1008
1f802938:	023e                	slli	tp,tp,0xf
1f80293a:	1f80                	addi	s0,sp,1008
1f80293c:	023e                	slli	tp,tp,0xf
1f80293e:	1f80                	addi	s0,sp,1008
1f802940:	023e                	slli	tp,tp,0xf
1f802942:	1f80                	addi	s0,sp,1008
1f802944:	023e                	slli	tp,tp,0xf
1f802946:	1f80                	addi	s0,sp,1008
1f802948:	023e                	slli	tp,tp,0xf
1f80294a:	1f80                	addi	s0,sp,1008
1f80294c:	023e                	slli	tp,tp,0xf
1f80294e:	1f80                	addi	s0,sp,1008
1f802950:	023e                	slli	tp,tp,0xf
1f802952:	1f80                	addi	s0,sp,1008
1f802954:	023e                	slli	tp,tp,0xf
1f802956:	1f80                	addi	s0,sp,1008
1f802958:	023e                	slli	tp,tp,0xf
1f80295a:	1f80                	addi	s0,sp,1008
1f80295c:	03fc                	addi	a5,sp,460
1f80295e:	1f80                	addi	s0,sp,1008
1f802960:	6150                	.insn	2, 0x6150
1f802962:	74656b63          	bltu	a0,t1,1f8030b8 <__etext+0x4e0>
1f802966:	4420                	lw	s0,72(s0)
1f802968:	7461                	lui	s0,0xffff8
1f80296a:	3a61                	jal	1f802302 <get_dc_info_iq+0xd8>
1f80296c:	0020                	addi	s0,sp,8
1f80296e:	0000                	unimp
1f802970:	3025                	jal	1f802198 <RF_OnChip_Init+0x36a>
1f802972:	5832                	lw	a6,44(sp)
1f802974:	0020                	addi	s0,sp,8
1f802976:	0000                	unimp
1f802978:	3130                	.insn	2, 0x3130
1f80297a:	3332                	.insn	2, 0x3332
1f80297c:	3534                	.insn	2, 0x3534
1f80297e:	3736                	.insn	2, 0x3736
1f802980:	3938                	.insn	2, 0x3938
1f802982:	6261                	lui	tp,0x18
1f802984:	66656463          	bltu	a0,t1,1f802fec <__etext+0x414>
1f802988:	0000                	unimp
1f80298a:	0000                	unimp
1f80298c:	3130                	.insn	2, 0x3130
1f80298e:	3332                	.insn	2, 0x3332
1f802990:	3534                	.insn	2, 0x3534
1f802992:	3736                	.insn	2, 0x3736
1f802994:	3938                	.insn	2, 0x3938
1f802996:	4241                	li	tp,16
1f802998:	46454443          	.insn	4, 0x46454443
1f80299c:	0000                	unimp
1f80299e:	0000                	unimp
1f8029a0:	5245                	li	tp,-15
1f8029a2:	4f52                	lw	t5,20(sp)
1f8029a4:	0052                	c.slli	zero,0x14
1f8029a6:	0000                	unimp
1f8029a8:	0e80                	addi	s0,sp,848
1f8029aa:	1f80                	addi	s0,sp,1008
1f8029ac:	0e8e                	slli	t4,t4,0x3
1f8029ae:	1f80                	addi	s0,sp,1008
1f8029b0:	0e8e                	slli	t4,t4,0x3
1f8029b2:	1f80                	addi	s0,sp,1008
1f8029b4:	0e8e                	slli	t4,t4,0x3
1f8029b6:	1f80                	addi	s0,sp,1008
1f8029b8:	0e8e                	slli	t4,t4,0x3
1f8029ba:	1f80                	addi	s0,sp,1008
1f8029bc:	0e8e                	slli	t4,t4,0x3
1f8029be:	1f80                	addi	s0,sp,1008
1f8029c0:	0e8e                	slli	t4,t4,0x3
1f8029c2:	1f80                	addi	s0,sp,1008
1f8029c4:	0e8e                	slli	t4,t4,0x3
1f8029c6:	1f80                	addi	s0,sp,1008
1f8029c8:	0e8e                	slli	t4,t4,0x3
1f8029ca:	1f80                	addi	s0,sp,1008
1f8029cc:	0e8e                	slli	t4,t4,0x3
1f8029ce:	1f80                	addi	s0,sp,1008
1f8029d0:	0e8e                	slli	t4,t4,0x3
1f8029d2:	1f80                	addi	s0,sp,1008
1f8029d4:	0c84                	addi	s1,sp,592
1f8029d6:	1f80                	addi	s0,sp,1008
1f8029d8:	0c84                	addi	s1,sp,592
1f8029da:	1f80                	addi	s0,sp,1008
1f8029dc:	0c84                	addi	s1,sp,592
1f8029de:	1f80                	addi	s0,sp,1008
1f8029e0:	0c84                	addi	s1,sp,592
1f8029e2:	1f80                	addi	s0,sp,1008
1f8029e4:	0c84                	addi	s1,sp,592
1f8029e6:	1f80                	addi	s0,sp,1008
1f8029e8:	0c84                	addi	s1,sp,592
1f8029ea:	1f80                	addi	s0,sp,1008
1f8029ec:	0c84                	addi	s1,sp,592
1f8029ee:	1f80                	addi	s0,sp,1008
1f8029f0:	0c84                	addi	s1,sp,592
1f8029f2:	1f80                	addi	s0,sp,1008
1f8029f4:	0c84                	addi	s1,sp,592
1f8029f6:	1f80                	addi	s0,sp,1008
1f8029f8:	0c84                	addi	s1,sp,592
1f8029fa:	1f80                	addi	s0,sp,1008
1f8029fc:	0e8e                	slli	t4,t4,0x3
1f8029fe:	1f80                	addi	s0,sp,1008
1f802a00:	0e8e                	slli	t4,t4,0x3
1f802a02:	1f80                	addi	s0,sp,1008
1f802a04:	0e8e                	slli	t4,t4,0x3
1f802a06:	1f80                	addi	s0,sp,1008
1f802a08:	0e8e                	slli	t4,t4,0x3
1f802a0a:	1f80                	addi	s0,sp,1008
1f802a0c:	0e8e                	slli	t4,t4,0x3
1f802a0e:	1f80                	addi	s0,sp,1008
1f802a10:	0e8e                	slli	t4,t4,0x3
1f802a12:	1f80                	addi	s0,sp,1008
1f802a14:	0e8e                	slli	t4,t4,0x3
1f802a16:	1f80                	addi	s0,sp,1008
1f802a18:	0e8e                	slli	t4,t4,0x3
1f802a1a:	1f80                	addi	s0,sp,1008
1f802a1c:	0e8e                	slli	t4,t4,0x3
1f802a1e:	1f80                	addi	s0,sp,1008
1f802a20:	0e8e                	slli	t4,t4,0x3
1f802a22:	1f80                	addi	s0,sp,1008
1f802a24:	0e8e                	slli	t4,t4,0x3
1f802a26:	1f80                	addi	s0,sp,1008
1f802a28:	0e8e                	slli	t4,t4,0x3
1f802a2a:	1f80                	addi	s0,sp,1008
1f802a2c:	0e8e                	slli	t4,t4,0x3
1f802a2e:	1f80                	addi	s0,sp,1008
1f802a30:	0e8e                	slli	t4,t4,0x3
1f802a32:	1f80                	addi	s0,sp,1008
1f802a34:	0e8e                	slli	t4,t4,0x3
1f802a36:	1f80                	addi	s0,sp,1008
1f802a38:	0e8e                	slli	t4,t4,0x3
1f802a3a:	1f80                	addi	s0,sp,1008
1f802a3c:	0e8e                	slli	t4,t4,0x3
1f802a3e:	1f80                	addi	s0,sp,1008
1f802a40:	0e8e                	slli	t4,t4,0x3
1f802a42:	1f80                	addi	s0,sp,1008
1f802a44:	0e8e                	slli	t4,t4,0x3
1f802a46:	1f80                	addi	s0,sp,1008
1f802a48:	0e8e                	slli	t4,t4,0x3
1f802a4a:	1f80                	addi	s0,sp,1008
1f802a4c:	0e8e                	slli	t4,t4,0x3
1f802a4e:	1f80                	addi	s0,sp,1008
1f802a50:	0e8e                	slli	t4,t4,0x3
1f802a52:	1f80                	addi	s0,sp,1008
1f802a54:	0e8e                	slli	t4,t4,0x3
1f802a56:	1f80                	addi	s0,sp,1008
1f802a58:	0e8e                	slli	t4,t4,0x3
1f802a5a:	1f80                	addi	s0,sp,1008
1f802a5c:	0e8e                	slli	t4,t4,0x3
1f802a5e:	1f80                	addi	s0,sp,1008
1f802a60:	0e8e                	slli	t4,t4,0x3
1f802a62:	1f80                	addi	s0,sp,1008
1f802a64:	0e8e                	slli	t4,t4,0x3
1f802a66:	1f80                	addi	s0,sp,1008
1f802a68:	0e8e                	slli	t4,t4,0x3
1f802a6a:	1f80                	addi	s0,sp,1008
1f802a6c:	0e8e                	slli	t4,t4,0x3
1f802a6e:	1f80                	addi	s0,sp,1008
1f802a70:	0e8e                	slli	t4,t4,0x3
1f802a72:	1f80                	addi	s0,sp,1008
1f802a74:	0d7c                	addi	a5,sp,668
1f802a76:	1f80                	addi	s0,sp,1008
1f802a78:	0e8e                	slli	t4,t4,0x3
1f802a7a:	1f80                	addi	s0,sp,1008
1f802a7c:	0e8e                	slli	t4,t4,0x3
1f802a7e:	1f80                	addi	s0,sp,1008
1f802a80:	0e8e                	slli	t4,t4,0x3
1f802a82:	1f80                	addi	s0,sp,1008
1f802a84:	0e8e                	slli	t4,t4,0x3
1f802a86:	1f80                	addi	s0,sp,1008
1f802a88:	0e8e                	slli	t4,t4,0x3
1f802a8a:	1f80                	addi	s0,sp,1008
1f802a8c:	0e8e                	slli	t4,t4,0x3
1f802a8e:	1f80                	addi	s0,sp,1008
1f802a90:	0e8e                	slli	t4,t4,0x3
1f802a92:	1f80                	addi	s0,sp,1008
1f802a94:	0e8e                	slli	t4,t4,0x3
1f802a96:	1f80                	addi	s0,sp,1008
1f802a98:	0e8e                	slli	t4,t4,0x3
1f802a9a:	1f80                	addi	s0,sp,1008
1f802a9c:	0e8e                	slli	t4,t4,0x3
1f802a9e:	1f80                	addi	s0,sp,1008
1f802aa0:	0ca6                	slli	s9,s9,0x9
1f802aa2:	1f80                	addi	s0,sp,1008
1f802aa4:	0cc2                	slli	s9,s9,0x10
1f802aa6:	1f80                	addi	s0,sp,1008
1f802aa8:	0e8e                	slli	t4,t4,0x3
1f802aaa:	1f80                	addi	s0,sp,1008
1f802aac:	0e8e                	slli	t4,t4,0x3
1f802aae:	1f80                	addi	s0,sp,1008
1f802ab0:	0e8e                	slli	t4,t4,0x3
1f802ab2:	1f80                	addi	s0,sp,1008
1f802ab4:	0e8e                	slli	t4,t4,0x3
1f802ab6:	1f80                	addi	s0,sp,1008
1f802ab8:	0e8e                	slli	t4,t4,0x3
1f802aba:	1f80                	addi	s0,sp,1008
1f802abc:	0e8e                	slli	t4,t4,0x3
1f802abe:	1f80                	addi	s0,sp,1008
1f802ac0:	0e8e                	slli	t4,t4,0x3
1f802ac2:	1f80                	addi	s0,sp,1008
1f802ac4:	0c9c                	addi	a5,sp,592
1f802ac6:	1f80                	addi	s0,sp,1008
1f802ac8:	0e8e                	slli	t4,t4,0x3
1f802aca:	1f80                	addi	s0,sp,1008
1f802acc:	0e8e                	slli	t4,t4,0x3
1f802ace:	1f80                	addi	s0,sp,1008
1f802ad0:	0e8e                	slli	t4,t4,0x3
1f802ad2:	1f80                	addi	s0,sp,1008
1f802ad4:	0d90                	addi	a2,sp,720
1f802ad6:	1f80                	addi	s0,sp,1008
1f802ad8:	0e8e                	slli	t4,t4,0x3
1f802ada:	1f80                	addi	s0,sp,1008
1f802adc:	0e8e                	slli	t4,t4,0x3
1f802ade:	1f80                	addi	s0,sp,1008
1f802ae0:	0cee                	slli	s9,s9,0x1b
1f802ae2:	1f80                	addi	s0,sp,1008
1f802ae4:	0e8e                	slli	t4,t4,0x3
1f802ae6:	1f80                	addi	s0,sp,1008
1f802ae8:	0d48                	addi	a0,sp,660
1f802aea:	1f80                	addi	s0,sp,1008
1f802aec:	0e8e                	slli	t4,t4,0x3
1f802aee:	1f80                	addi	s0,sp,1008
1f802af0:	0e8e                	slli	t4,t4,0x3
1f802af2:	1f80                	addi	s0,sp,1008
1f802af4:	0d90                	addi	a2,sp,720
1f802af6:	1f80                	addi	s0,sp,1008
1f802af8:	0e8e                	slli	t4,t4,0x3
1f802afa:	1f80                	addi	s0,sp,1008
1f802afc:	0cc2                	slli	s9,s9,0x10
1f802afe:	1f80                	addi	s0,sp,1008

1f802b00 <addr_list>:
1f802b00:	1060 e080 10a0 e080 0200 4001 0204 4001     `..........@...@
1f802b10:	0208 4001 020c 4001 0210 4001 0214 4001     ...@...@...@...@
1f802b20:	0300 4001 0304 4001 0010 4001 0030 4001     ...@...@...@0..@
1f802b30:	0040 4001 0170 4001 0180 4001 0190 4001     @..@p..@...@...@
1f802b40:	01a0 4001 0140 4001 8008 4100 80b0 4100     ...@@..@...A...A
1f802b50:	0024 4000 0030 4000 0034 4000 2000 4200     $..@0..@4..@. .B

1f802b60 <freq_ratios>:
1f802b60:	0101 0101 0201 0a04 3214 00fa               .........2..

1f802b6c <rf_pwr_lvl_map_0>:
1f802b6c:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
1f802b7c:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
1f802b8c:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
1f802b9c:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
1f802bac:	1bcd 1c4d 1d4d 1e8e 1fce 1fce               ..M.M.......

1f802bb8 <rf_pwr_lvl_map_1>:
1f802bb8:	0c40 0c40 0c40 0c43 0c4a                    @.@.@.C.J.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	16d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000001c:	16d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000002c:	16d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 16d4 1f80 16d4 1f80 061e 2000     ............... 
2000004c:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
2000005c:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
2000006c:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
2000007c:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
2000008c:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
2000009c:	16d4 1f80 13a0 1f80 16d4 1f80 16d4 1f80     ................
200000ac:	16d4 1f80 16d4 1f80 16d4 1f80 16d4 1f80     ................
200000bc:	16d4 1f80                                   ....

200000c0 <tx_ble_adv_data_buf>:
200000c0:	1542 5566 3344 1122 0102 0c06 78aa 049f     B.fUD3"......x..
200000d0:	0843 aa99 ccbb eedd                         C.......

200000d8 <g_app_rf_pkt_buf>:
200000d8:	1642 5566 3344 1122 0102 0c06 78aa 049f     B.fUD3"......x..
200000e8:	0843 aa99 ccbb eedd                         C.......

200000f0 <otp_init>:
200000f0:	0102 0000                                   ....

200000f4 <uart_addr_idx_list>:
200000f4:	3303 0402 0001 3001                         .3.....0

200000fc <is_rx>:
200000fc:	0001 0000                                   ....

20000100 <rf_2g4_call_desc_list_rx>:
20000100:	0000 0000 6000 0000 0130 2000 6000 0000     .....`..0.. .`..
20000110:	0138 2000 6008 0000                         8.. .`..

20000118 <rf_2g4_call_desc_list_tx>:
20000118:	0000 0000 6000 0000 0130 2000 6000 0000     .....`..0.. .`..
20000128:	0188 2000 6008 0000                         ... .`..

20000130 <rf_2g4_common_desc_pll_delay>:
20000130:	0000 0000 5008 001e                         .....P..

20000138 <rf_call_desc_list_rx_process>:
20000138:	0220 2000 6000 0000 01f8 2000 6000 0000      .. .`..... .`..
20000148:	1380 2000 6000 0000 1390 2000 6000 0000     ... .`..... .`..
20000158:	0230 2000 6000 0000 0208 2000 6000 0000     0.. .`..... .`..
20000168:	0000 0000 6000 0000 0200 2000 6000 0000     .....`..... .`..
20000178:	0228 2000 6000 0000 01f8 2000 6008 0000     (.. .`..... .`..

20000188 <rf_call_desc_list_tx_process>:
20000188:	0220 2000 6000 0000 01f8 2000 6000 0000      .. .`..... .`..
20000198:	13a8 2000 6000 0000 0240 2000 6000 0000     ... .`..@.. .`..
200001a8:	0250 2000 6000 0000 0270 2000 6000 0000     P.. .`..p.. .`..
200001b8:	0218 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001c8:	0278 2000 6000 0000 0248 2000 6000 0000     x.. .`..H.. .`..
200001d8:	0210 2000 6000 0000 0238 2000 6000 0000     ... .`..8.. .`..
200001e8:	0200 2000 6000 0000 01f8 2000 6008 0000     ... .`..... .`..

200001f8 <rf_common_desc_empty>:
200001f8:	0000 0000 5008 0001                         .....P..

20000200 <rf_common_desc_mdm_off>:
20000200:	1000 4200 2008 0000                         ...B. ..

20000208 <rf_common_desc_mdm_rxon>:
20000208:	1000 4200 2008 000c                         ...B. ..

20000210 <rf_common_desc_mdm_txoff>:
20000210:	1000 4200 2008 0001                         ...B. ..

20000218 <rf_common_desc_mdm_txon>:
20000218:	1000 4200 2008 0003                         ...B. ..

20000220 <rf_common_desc_resetmdm>:
20000220:	0000 4200 2008 0006                         ...B. ..

20000228 <rf_common_desc_rf_off>:
20000228:	0084 4200 2008 0000                         ...B. ..

20000230 <rf_common_desc_rf_rxon>:
20000230:	0084 4200 2008 0001                         ...B. ..

20000238 <rf_common_desc_rf_tx_dac_off>:
20000238:	0084 4200 3048 0200                         ...BH0..

20000240 <rf_common_desc_rf_tx_dac_on>:
20000240:	0084 4200 3048 0202                         ...BH0..

20000248 <rf_common_desc_rf_tx_pa_off>:
20000248:	0084 4200 3048 0400                         ...BH0..

20000250 <rf_common_desc_rf_tx_pa_on>:
20000250:	0084 4200 3048 0404                         ...BH0..

20000258 <rf_common_desc_setfreq>:
20000258:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
20000268:	0000 0000 5008 0001                         .....P..

20000270 <rf_common_desc_tx_carrier>:
20000270:	13c0 2000 1008 000f                         ... ....

20000278 <rf_common_desc_tx_end_delay>:
20000278:	0000 0000 5008 0005                         .....P..

20000280 <g_lp>:
20000280:	562b 0016                                   +V..

20000284 <rf_common_desc_mdm_txon_ext>:
20000284:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
20000294:	1027 4200 3048 8000                         '..BH0..

2000029c <rf_common_desc_pll_on_3>:
2000029c:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
200002ac:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200002bc:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200002cc:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
200002dc:	2018 4200 3040 0200 0258 2000 6008 0000     . .B@0..X.. .`..

200002ec <rf_common_desc_rfpll_off>:
200002ec:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
200002fc:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
2000030c:	2004 4200 3040 0200 2004 4200 3040 fc80     . .B@0... .B@0..
2000031c:	2005 4200 3048 0100                         . .BH0..

20000324 <rf_common_desc_rfrx_off>:
20000324:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
20000334:	0300 4000 2000 0002 2010 4200 2080 0000     ...@. ... .B. ..
20000344:	02ec 2000 6008 0000                         ... .`..

2000034c <rf_common_desc_rfrx_on>:
2000034c:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
2000035c:	2009 4200 3040 0701 0300 4000 2000 0001     . .B@0.....@. ..
2000036c:	2010 4200 2088 01ff                         . .B. ..

20000374 <rf_common_desc_rftx_off>:
20000374:	0105 4008 3040 1f05 0300 4000 2000 0002     ...@@0.....@. ..
20000384:	02ec 2000 6008 0000                         ... .`..

2000038c <rf_common_desc_rftx_on>:
2000038c:	2008 4200 3040 3f1e 0300 4000 2000 0003     . .B@0.?...@. ..
2000039c:	20d2 4200 3048 0f03                         . .BH0..

200003a4 <rf_common_desc_rx_setfreq>:
200003a4:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
200003b4:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200003c4:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003d4:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003e4:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
200003f4:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
20000404:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
20000414:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
20000424:	201c 4200 3040 1000 029c 2000 6008 0000     . .B@0..... .`..

20000434 <rf_common_desc_tx_setfreq>:
20000434:	0000 0000 2020 1024 20dc 4200 3040 c0c0     ....  $.. .B@0..
20000444:	20dd 4200 3040 0702 20dc 4200 3040 3c20     . .B@0... .B@0 <
20000454:	20e4 4200 3040 1c14 20de 4200 3040 0400     . .B@0... .B@0..
20000464:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
20000474:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
20000484:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
20000494:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
200004a4:	2004 4200 2080 03ff 201c 4200 3040 1010     . .B. ... .B@0..
200004b4:	1027 4200 3040 8080 029c 2000 6008 0000     '..B@0..... .`..

200004c4 <rf_desc_dcoc_calib_rx_off>:
200004c4:	0200 2000 6000 0000 0228 2000 6000 0000     ... .`..(.. .`..
200004d4:	0324 2000 6008 0000                         $.. .`..

200004dc <rf_desc_dcoc_calib_rx_on>:
200004dc:	03a4 2000 6000 0000 0000 0000 5000 0032     ... .`.......P2.
200004ec:	0220 2000 6000 0000 034c 2000 6000 0000      .. .`..L.. .`..
200004fc:	1004 4200 2000 0001 0230 2000 6000 0000     ...B. ..0.. .`..
2000050c:	0208 2000 6008 0000                         ... .`..

20000514 <cr_regs_addr_list>:
20000514:	0104 4000 0000 e080 1048 e080 0008 4200     ...@....H......B
20000524:	001c 4200 0024 4200 0060 4200 0100 4200     ...B$..B`..B...B
20000534:	0080 4200 0020 4200 0024 4200 000c 4200     ...B ..B$..B...B
20000544:	1030 4200 1100 4200 114c 4200 2008 4200     0..B...BL..B. .B
20000554:	20a8 4200 208c 4200 0020 4000 0024 4000     . .B. .B ..@$..@
20000564:	0028 4000 002c 4000                         (..@,..@

2000056c <gpio_vdd_pin1>:
2000056c:	                                             .

2000056d <gpio_vdd_pin2>:
2000056d:	00ff                                         ...

20000570 <omw_svc_24g_sync_end>:
    sync_cnts++;
20000570:	20001737          	lui	a4,0x20001
20000574:	26c72783          	lw	a5,620(a4) # 2000126c <sync_cnts>
20000578:	0785                	addi	a5,a5,1
2000057a:	26f72623          	sw	a5,620(a4)
}
2000057e:	8082                	ret

20000580 <omw_svc_24g_rx_end>:
    if (!is_crc_err)
20000580:	e901                	bnez	a0,20000590 <omw_svc_24g_rx_end+0x10>
        crc_ok_cnts++;
20000582:	20001737          	lui	a4,0x20001
20000586:	26872783          	lw	a5,616(a4) # 20001268 <__data_end__>
2000058a:	0785                	addi	a5,a5,1
2000058c:	26f72423          	sw	a5,616(a4)
}
20000590:	8082                	ret

20000592 <omw_svc_24g_tx_end>:
}
20000592:	8082                	ret

20000594 <omw_sleep_wkup_worker>:
}
20000594:	00a03533          	snez	a0,a0
20000598:	8082                	ret

2000059a <unused_gpio_mask_parse_and_set>:
void unused_gpio_mask_parse_and_set(unsigned int m){
2000059a:	1171                	addi	sp,sp,-4
2000059c:	c022                	sw	s0,0(sp)
    t = GPIO_INOUT->GPIO_OE;
2000059e:	40010337          	lui	t1,0x40010
200005a2:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
    t = t & (~m);
200005a6:	fff54793          	not	a5,a0
200005aa:	8ff9                	and	a5,a5,a4
    GPIO_INOUT->GPIO_OE = t;
200005ac:	02f32823          	sw	a5,48(t1)
200005b0:	20030313          	addi	t1,t1,512
        for(j=0; j<4; j++){
200005b4:	4291                	li	t0,4
    for(i=0; i<6; i++){
200005b6:	40010437          	lui	s0,0x40010
200005ba:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
200005be:	a025                	j	200005e6 <unused_gpio_mask_parse_and_set+0x4c>
            m = m>>1;
200005c0:	8105                	srli	a0,a0,0x1
            fclr = fclr<<8;
200005c2:	0722                	slli	a4,a4,0x8
            fset = fset<<8;
200005c4:	06a2                	slli	a3,a3,0x8
        for(j=0; j<4; j++){
200005c6:	0785                	addi	a5,a5,1
200005c8:	00578a63          	beq	a5,t0,200005dc <unused_gpio_mask_parse_and_set+0x42>
            if(m&1){
200005cc:	00157593          	andi	a1,a0,1
200005d0:	d9e5                	beqz	a1,200005c0 <unused_gpio_mask_parse_and_set+0x26>
                t = t & (~fclr);
200005d2:	fff74593          	not	a1,a4
200005d6:	8e6d                	and	a2,a2,a1
                t = t | ( fset);
200005d8:	8e55                	or	a2,a2,a3
200005da:	b7dd                	j	200005c0 <unused_gpio_mask_parse_and_set+0x26>
        *(p+i) = t;
200005dc:	00c3a023          	sw	a2,0(t2)
    for(i=0; i<6; i++){
200005e0:	0311                	addi	t1,t1,4
200005e2:	00830b63          	beq	t1,s0,200005f8 <unused_gpio_mask_parse_and_set+0x5e>
        t = *(p+i);
200005e6:	839a                	mv	t2,t1
200005e8:	00032603          	lw	a2,0(t1)
        fset = UNUSED_GPIO_FUNC;
200005ec:	0a000693          	li	a3,160
        fclr = 0xff;
200005f0:	0ff00713          	li	a4,255
        for(j=0; j<4; j++){
200005f4:	4781                	li	a5,0
200005f6:	bfd9                	j	200005cc <unused_gpio_mask_parse_and_set+0x32>
}
200005f8:	4402                	lw	s0,0(sp)
200005fa:	0111                	addi	sp,sp,4
200005fc:	8082                	ret

200005fe <delay_us>:

#ifdef OMW_EN_DEEP_SLEEP
__RAM_CODE_SECTION
#endif
void delay_us(uint32_t us)
{
200005fe:	1171                	addi	sp,sp,-4
    volatile uint32_t cur_us = REG_RD(0x42000104);
20000600:	420007b7          	lui	a5,0x42000
20000604:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
20000608:	c03e                	sw	a5,0(sp)
    while(REG_RD(0x42000104) - cur_us < us);
2000060a:	420006b7          	lui	a3,0x42000
2000060e:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000612:	4702                	lw	a4,0(sp)
20000614:	8f99                	sub	a5,a5,a4
20000616:	fea7ece3          	bltu	a5,a0,2000060e <delay_us+0x10>
2000061a:	0111                	addi	sp,sp,4
2000061c:	8082                	ret

2000061e <RADIO_DMA_Handler>:
{
2000061e:	fd810113          	addi	sp,sp,-40
20000622:	d206                	sw	ra,36(sp)
20000624:	d016                	sw	t0,32(sp)
20000626:	ce1a                	sw	t1,28(sp)
20000628:	cc1e                	sw	t2,24(sp)
2000062a:	ca2a                	sw	a0,20(sp)
2000062c:	c82e                	sw	a1,16(sp)
2000062e:	c632                	sw	a2,12(sp)
20000630:	c436                	sw	a3,8(sp)
20000632:	c23a                	sw	a4,4(sp)
20000634:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
20000636:	2a21                	jal	2000074e <RF_2G4_RADIO_Handler>
}
20000638:	5092                	lw	ra,36(sp)
2000063a:	5282                	lw	t0,32(sp)
2000063c:	4372                	lw	t1,28(sp)
2000063e:	43e2                	lw	t2,24(sp)
20000640:	4552                	lw	a0,20(sp)
20000642:	45c2                	lw	a1,16(sp)
20000644:	4632                	lw	a2,12(sp)
20000646:	46a2                	lw	a3,8(sp)
20000648:	4712                	lw	a4,4(sp)
2000064a:	4782                	lw	a5,0(sp)
2000064c:	02810113          	addi	sp,sp,40
20000650:	30200073          	mret

20000654 <flash_power_off>:
    t = GPIO_INOUT->GPIO_O;
20000654:	40010737          	lui	a4,0x40010
20000658:	4334                	lw	a3,64(a4)
    t = t & (~(1<<p));
2000065a:	4785                	li	a5,1
2000065c:	00a797b3          	sll	a5,a5,a0
20000660:	fff7c793          	not	a5,a5
    GPIO_INOUT->GPIO_O = t;
20000664:	8ff5                	and	a5,a5,a3
20000666:	c33c                	sw	a5,64(a4)
}
20000668:	8082                	ret

2000066a <qspi_regs_restore>:
	REG_WRT(0x40010208, QSPI_FLASH_FUNC_REG1_VAL);
2000066a:	40010737          	lui	a4,0x40010
2000066e:	001907b7          	lui	a5,0x190
20000672:	20f72423          	sw	a5,520(a4) # 40010208 <__StackTop+0x2000c208>
    REG_WRT(0x4001020C, QSPI_FLASH_FUNC_REG2_VAL);
20000676:	191907b7          	lui	a5,0x19190
2000067a:	07e5                	addi	a5,a5,25 # 19190019 <__ROM_SIZE+0x19150019>
2000067c:	20f72623          	sw	a5,524(a4)
}
20000680:	8082                	ret

20000682 <gpio_regs_restore_before_rel_gpio_hold>:
}
20000682:	8082                	ret
	...

200006c0 <trap_handler>:
200006c0:	30047573          	csrrci	a0,mstatus,8

200006c4 <__deadloop>:
200006c4:	a001                	j	200006c4 <__deadloop>
200006c6:	30200073          	mret

200006ca <omw_svc_2g4_mdf_whiten_desc>:
200006ca:	00359793          	slli	a5,a1,0x3
200006ce:	953e                	add	a0,a0,a5
200006d0:	00b67c63          	bgeu	a2,a1,200006e8 <omw_svc_2g4_mdf_whiten_desc+0x1e>
200006d4:	8082                	ret
200006d6:	0407e793          	ori	a5,a5,64
200006da:	c15c                	sw	a5,4(a0)
200006dc:	0521                	addi	a0,a0,8
200006de:	0585                	addi	a1,a1,1
200006e0:	0ff5f593          	zext.b	a1,a1
200006e4:	feb668e3          	bltu	a2,a1,200006d4 <omw_svc_2g4_mdf_whiten_desc+0xa>
200006e8:	415c                	lw	a5,4(a0)
200006ea:	fbf7f793          	andi	a5,a5,-65
200006ee:	f6e5                	bnez	a3,200006d6 <omw_svc_2g4_mdf_whiten_desc+0xc>
200006f0:	c15c                	sw	a5,4(a0)
200006f2:	b7ed                	j	200006dc <omw_svc_2g4_mdf_whiten_desc+0x12>

200006f4 <omw_svc_2g4_update_rx_to>:
200006f4:	200017b7          	lui	a5,0x20001
200006f8:	2ec78793          	addi	a5,a5,748 # 200012ec <rf_2g4_rx_pkt_desc>
200006fc:	0007a023          	sw	zero,0(a5)
20000700:	0542                	slli	a0,a0,0x10
20000702:	09056513          	ori	a0,a0,144
20000706:	c3c8                	sw	a0,4(a5)
20000708:	8082                	ret

2000070a <omw_svc_24g_is_txrx_idle>:
2000070a:	420007b7          	lui	a5,0x42000
2000070e:	43c8                	lw	a0,4(a5)
20000710:	8909                	andi	a0,a0,2
20000712:	8082                	ret

20000714 <dynamic_agc_info_get>:
20000714:	8921                	andi	a0,a0,8
20000716:	c505                	beqz	a0,2000073e <dynamic_agc_info_get+0x2a>
20000718:	420017b7          	lui	a5,0x42001
2000071c:	1007a783          	lw	a5,256(a5) # 42001100 <__StackTop+0x21ffd100>
20000720:	8b85                	andi	a5,a5,1
20000722:	e78d                	bnez	a5,2000074c <dynamic_agc_info_get+0x38>
20000724:	420017b7          	lui	a5,0x42001
20000728:	1ec7a683          	lw	a3,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
2000072c:	1007a703          	lw	a4,256(a5)
20000730:	00176713          	ori	a4,a4,1
20000734:	10e7a023          	sw	a4,256(a5)
20000738:	10d7a223          	sw	a3,260(a5)
2000073c:	8082                	ret
2000073e:	42001737          	lui	a4,0x42001
20000742:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
20000746:	9bf9                	andi	a5,a5,-2
20000748:	10f72023          	sw	a5,256(a4)
2000074c:	8082                	ret

2000074e <RF_2G4_RADIO_Handler>:
2000074e:	1131                	addi	sp,sp,-20
20000750:	c806                	sw	ra,16(sp)
20000752:	c622                	sw	s0,12(sp)
20000754:	c426                	sw	s1,8(sp)
20000756:	420007b7          	lui	a5,0x42000
2000075a:	4705                	li	a4,1
2000075c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000760:	20001737          	lui	a4,0x20001
20000764:	36072a23          	sw	zero,884(a4) # 20001374 <rf_stop_desc>
20000768:	43c0                	lw	s0,4(a5)
2000076a:	01041793          	slli	a5,s0,0x10
2000076e:	83c1                	srli	a5,a5,0x10
20000770:	c23e                	sw	a5,4(sp)
20000772:	00847493          	andi	s1,s0,8
20000776:	00447793          	andi	a5,s0,4
2000077a:	c03e                	sw	a5,0(sp)
2000077c:	200007b7          	lui	a5,0x20000
20000780:	0fc7c783          	lbu	a5,252(a5) # 200000fc <is_rx>
20000784:	0ff7f793          	zext.b	a5,a5
20000788:	c7dd                	beqz	a5,20000836 <RF_2G4_RADIO_Handler+0xe8>
2000078a:	200017b7          	lui	a5,0x20001
2000078e:	2a07c783          	lbu	a5,672(a5) # 200012a0 <is_sync>
20000792:	0ff7f793          	zext.b	a5,a5
20000796:	e3c5                	bnez	a5,20000836 <RF_2G4_RADIO_Handler+0xe8>
20000798:	04049663          	bnez	s1,200007e4 <RF_2G4_RADIO_Handler+0x96>
2000079c:	42001737          	lui	a4,0x42001
200007a0:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200007a4:	0ff7f793          	zext.b	a5,a5
200007a8:	20001637          	lui	a2,0x20001
200007ac:	36f62c23          	sw	a5,888(a2) # 20001378 <rssi>
200007b0:	1ec74783          	lbu	a5,492(a4)
200007b4:	0ff7f793          	zext.b	a5,a5
200007b8:	200016b7          	lui	a3,0x20001
200007bc:	36f6ae23          	sw	a5,892(a3) # 2000137c <rx_gain>
200007c0:	00070023          	sb	zero,0(a4)
200007c4:	420007b7          	lui	a5,0x42000
200007c8:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200007cc:	200017b7          	lui	a5,0x20001
200007d0:	3707c783          	lbu	a5,880(a5) # 20001370 <rf_2g4_wait_ack>
200007d4:	4705                	li	a4,1
200007d6:	08e79f63          	bne	a5,a4,20000874 <RF_2G4_RADIO_Handler+0x126>
200007da:	200017b7          	lui	a5,0x20001
200007de:	36078823          	sb	zero,880(a5) # 20001370 <rf_2g4_wait_ack>
200007e2:	a0e9                	j	200008ac <RF_2G4_RADIO_Handler+0x15e>
200007e4:	3371                	jal	20000570 <omw_svc_24g_sync_end>
200007e6:	200017b7          	lui	a5,0x20001
200007ea:	4705                	li	a4,1
200007ec:	2ae78023          	sb	a4,672(a5) # 200012a0 <is_sync>
200007f0:	4792                	lw	a5,4(sp)
200007f2:	8b89                	andi	a5,a5,2
200007f4:	c7fd                	beqz	a5,200008e2 <RF_2G4_RADIO_Handler+0x194>
200007f6:	42001737          	lui	a4,0x42001
200007fa:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200007fe:	0ff7f793          	zext.b	a5,a5
20000802:	20001637          	lui	a2,0x20001
20000806:	36f62c23          	sw	a5,888(a2) # 20001378 <rssi>
2000080a:	1ec74783          	lbu	a5,492(a4)
2000080e:	0ff7f793          	zext.b	a5,a5
20000812:	200016b7          	lui	a3,0x20001
20000816:	36f6ae23          	sw	a5,892(a3) # 2000137c <rx_gain>
2000081a:	00070023          	sb	zero,0(a4)
2000081e:	420007b7          	lui	a5,0x42000
20000822:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000826:	200017b7          	lui	a5,0x20001
2000082a:	3707c783          	lbu	a5,880(a5) # 20001370 <rf_2g4_wait_ack>
2000082e:	4705                	li	a4,1
20000830:	04e79263          	bne	a5,a4,20000874 <RF_2G4_RADIO_Handler+0x126>
20000834:	a08d                	j	20000896 <RF_2G4_RADIO_Handler+0x148>
20000836:	42001737          	lui	a4,0x42001
2000083a:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
2000083e:	0ff7f793          	zext.b	a5,a5
20000842:	20001637          	lui	a2,0x20001
20000846:	36f62c23          	sw	a5,888(a2) # 20001378 <rssi>
2000084a:	1ec74783          	lbu	a5,492(a4)
2000084e:	0ff7f793          	zext.b	a5,a5
20000852:	200016b7          	lui	a3,0x20001
20000856:	36f6ae23          	sw	a5,892(a3) # 2000137c <rx_gain>
2000085a:	00070023          	sb	zero,0(a4)
2000085e:	420007b7          	lui	a5,0x42000
20000862:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000866:	200017b7          	lui	a5,0x20001
2000086a:	3707c783          	lbu	a5,880(a5) # 20001370 <rf_2g4_wait_ack>
2000086e:	4705                	li	a4,1
20000870:	02e78263          	beq	a5,a4,20000894 <RF_2G4_RADIO_Handler+0x146>
20000874:	4709                	li	a4,2
20000876:	06e78b63          	beq	a5,a4,200008ec <RF_2G4_RADIO_Handler+0x19e>
2000087a:	470d                	li	a4,3
2000087c:	08e78663          	beq	a5,a4,20000908 <RF_2G4_RADIO_Handler+0x1ba>
20000880:	200017b7          	lui	a5,0x20001
20000884:	2ba7c783          	lbu	a5,698(a5) # 200012ba <rf_2g4_mgr+0x12>
20000888:	c7cd                	beqz	a5,20000932 <RF_2G4_RADIO_Handler+0x1e4>
2000088a:	0a048c63          	beqz	s1,20000942 <RF_2G4_RADIO_Handler+0x1f4>
2000088e:	4782                	lw	a5,0(sp)
20000890:	ebcd                	bnez	a5,20000942 <RF_2G4_RADIO_Handler+0x1f4>
20000892:	a04d                	j	20000934 <RF_2G4_RADIO_Handler+0x1e6>
20000894:	d0b9                	beqz	s1,200007da <RF_2G4_RADIO_Handler+0x8c>
20000896:	200017b7          	lui	a5,0x20001
2000089a:	36078823          	sb	zero,880(a5) # 20001370 <rf_2g4_wait_ack>
2000089e:	200017b7          	lui	a5,0x20001
200008a2:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
200008a6:	4705                	li	a4,1
200008a8:	02e784a3          	sb	a4,41(a5)
200008ac:	200017b7          	lui	a5,0x20001
200008b0:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
200008b4:	02078423          	sb	zero,40(a5)
200008b8:	200007b7          	lui	a5,0x20000
200008bc:	0fc7c783          	lbu	a5,252(a5) # 200000fc <is_rx>
200008c0:	0ff7f793          	zext.b	a5,a5
200008c4:	c7b9                	beqz	a5,20000912 <RF_2G4_RADIO_Handler+0x1c4>
200008c6:	200007b7          	lui	a5,0x20000
200008ca:	0e078e23          	sb	zero,252(a5) # 200000fc <is_rx>
200008ce:	01041513          	slli	a0,s0,0x10
200008d2:	8141                	srli	a0,a0,0x10
200008d4:	3581                	jal	20000714 <dynamic_agc_info_get>
200008d6:	4505                	li	a0,1
200008d8:	c481                	beqz	s1,200008e0 <RF_2G4_RADIO_Handler+0x192>
200008da:	4782                	lw	a5,0(sp)
200008dc:	00f03533          	snez	a0,a5
200008e0:	3145                	jal	20000580 <omw_svc_24g_rx_end>
200008e2:	40c2                	lw	ra,16(sp)
200008e4:	4432                	lw	s0,12(sp)
200008e6:	44a2                	lw	s1,8(sp)
200008e8:	0151                	addi	sp,sp,20
200008ea:	8082                	ret
200008ec:	200017b7          	lui	a5,0x20001
200008f0:	2ba7c783          	lbu	a5,698(a5) # 200012ba <rf_2g4_mgr+0x12>
200008f4:	c38d                	beqz	a5,20000916 <RF_2G4_RADIO_Handler+0x1c8>
200008f6:	00048463          	beqz	s1,200008fe <RF_2G4_RADIO_Handler+0x1b0>
200008fa:	4782                	lw	a5,0(sp)
200008fc:	cf91                	beqz	a5,20000918 <RF_2G4_RADIO_Handler+0x1ca>
200008fe:	200017b7          	lui	a5,0x20001
20000902:	36078823          	sb	zero,880(a5) # 20001370 <rf_2g4_wait_ack>
20000906:	b75d                	j	200008ac <RF_2G4_RADIO_Handler+0x15e>
20000908:	200017b7          	lui	a5,0x20001
2000090c:	36078823          	sb	zero,880(a5) # 20001370 <rf_2g4_wait_ack>
20000910:	bf71                	j	200008ac <RF_2G4_RADIO_Handler+0x15e>
20000912:	3141                	jal	20000592 <omw_svc_24g_tx_end>
20000914:	b7f9                	j	200008e2 <RF_2G4_RADIO_Handler+0x194>
20000916:	d4e5                	beqz	s1,200008fe <RF_2G4_RADIO_Handler+0x1b0>
20000918:	200017b7          	lui	a5,0x20001
2000091c:	470d                	li	a4,3
2000091e:	36e78823          	sb	a4,880(a5) # 20001370 <rf_2g4_wait_ack>
20000922:	200017b7          	lui	a5,0x20001
20000926:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
2000092a:	4705                	li	a4,1
2000092c:	02e784a3          	sb	a4,41(a5)
20000930:	b761                	j	200008b8 <RF_2G4_RADIO_Handler+0x16a>
20000932:	c881                	beqz	s1,20000942 <RF_2G4_RADIO_Handler+0x1f4>
20000934:	200017b7          	lui	a5,0x20001
20000938:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
2000093c:	4705                	li	a4,1
2000093e:	02e784a3          	sb	a4,41(a5)
20000942:	200017b7          	lui	a5,0x20001
20000946:	3707c783          	lbu	a5,880(a5) # 20001370 <rf_2g4_wait_ack>
2000094a:	f7bd                	bnez	a5,200008b8 <RF_2G4_RADIO_Handler+0x16a>
2000094c:	b785                	j	200008ac <RF_2G4_RADIO_Handler+0x15e>

2000094e <omw_svc_2g4_rx_data>:
2000094e:	1151                	addi	sp,sp,-12
20000950:	c406                	sw	ra,8(sp)
20000952:	c222                	sw	s0,4(sp)
20000954:	c026                	sw	s1,0(sp)
20000956:	4405                	li	s0,1
20000958:	20001737          	lui	a4,0x20001
2000095c:	2a870713          	addi	a4,a4,680 # 200012a8 <rf_2g4_mgr>
20000960:	02870423          	sb	s0,40(a4)
20000964:	20000737          	lui	a4,0x20000
20000968:	0e870e23          	sb	s0,252(a4) # 200000fc <is_rx>
2000096c:	20001737          	lui	a4,0x20001
20000970:	2a070023          	sb	zero,672(a4) # 200012a0 <is_sync>
20000974:	20001737          	lui	a4,0x20001
20000978:	2ec70713          	addi	a4,a4,748 # 200012ec <rf_2g4_rx_pkt_desc>
2000097c:	cb08                	sw	a0,16(a4)
2000097e:	00359793          	slli	a5,a1,0x3
20000982:	17fd                	addi	a5,a5,-1
20000984:	07c2                	slli	a5,a5,0x10
20000986:	01475583          	lhu	a1,20(a4)
2000098a:	8fcd                	or	a5,a5,a1
2000098c:	cb5c                	sw	a5,20(a4)
2000098e:	06c2                	slli	a3,a3,0x10
20000990:	82c1                	srli	a3,a3,0x10
20000992:	420004b7          	lui	s1,0x42000
20000996:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
2000099a:	85b2                	mv	a1,a2
2000099c:	20000537          	lui	a0,0x20000
200009a0:	3a450513          	addi	a0,a0,932 # 200003a4 <rf_common_desc_rx_setfreq>
200009a4:	2409                	jal	20000ba6 <RADIO_CommonDescInit_SetFreq>
200009a6:	20001737          	lui	a4,0x20001
200009aa:	200007b7          	lui	a5,0x20000
200009ae:	17078793          	addi	a5,a5,368 # 20000170 <rf_call_desc_list_rx_process+0x38>
200009b2:	36f72a23          	sw	a5,884(a4) # 20001374 <rf_stop_desc>
200009b6:	200007b7          	lui	a5,0x20000
200009ba:	10078793          	addi	a5,a5,256 # 20000100 <rf_2g4_call_desc_list_rx>
200009be:	c4dc                	sw	a5,12(s1)
200009c0:	c080                	sw	s0,0(s1)
200009c2:	40a2                	lw	ra,8(sp)
200009c4:	4412                	lw	s0,4(sp)
200009c6:	4482                	lw	s1,0(sp)
200009c8:	0131                	addi	sp,sp,12
200009ca:	8082                	ret

200009cc <omw_svc_2g4_tx_data>:
200009cc:	1151                	addi	sp,sp,-12
200009ce:	c406                	sw	ra,8(sp)
200009d0:	c222                	sw	s0,4(sp)
200009d2:	c026                	sw	s1,0(sp)
200009d4:	8436                	mv	s0,a3
200009d6:	4485                	li	s1,1
200009d8:	20001737          	lui	a4,0x20001
200009dc:	2a870713          	addi	a4,a4,680 # 200012a8 <rf_2g4_mgr>
200009e0:	02970423          	sb	s1,40(a4)
200009e4:	20000737          	lui	a4,0x20000
200009e8:	0e070e23          	sb	zero,252(a4) # 200000fc <is_rx>
200009ec:	20001737          	lui	a4,0x20001
200009f0:	33070713          	addi	a4,a4,816 # 20001330 <rf_2g4_tx_pkt_desc>
200009f4:	cb08                	sw	a0,16(a4)
200009f6:	00359793          	slli	a5,a1,0x3
200009fa:	17fd                	addi	a5,a5,-1
200009fc:	07c2                	slli	a5,a5,0x10
200009fe:	01475683          	lhu	a3,20(a4)
20000a02:	8fd5                	or	a5,a5,a3
20000a04:	cb5c                	sw	a5,20(a4)
20000a06:	85b2                	mv	a1,a2
20000a08:	20000537          	lui	a0,0x20000
20000a0c:	43450513          	addi	a0,a0,1076 # 20000434 <rf_common_desc_tx_setfreq>
20000a10:	2a59                	jal	20000ba6 <RADIO_CommonDescInit_SetFreq>
20000a12:	20001737          	lui	a4,0x20001
20000a16:	200007b7          	lui	a5,0x20000
20000a1a:	1d078793          	addi	a5,a5,464 # 200001d0 <rf_call_desc_list_tx_process+0x48>
20000a1e:	36f72a23          	sw	a5,884(a4) # 20001374 <rf_stop_desc>
20000a22:	0442                	slli	s0,s0,0x10
20000a24:	8041                	srli	s0,s0,0x10
20000a26:	420007b7          	lui	a5,0x42000
20000a2a:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000a2e:	20000737          	lui	a4,0x20000
20000a32:	11870713          	addi	a4,a4,280 # 20000118 <rf_2g4_call_desc_list_tx>
20000a36:	c7d8                	sw	a4,12(a5)
20000a38:	c384                	sw	s1,0(a5)
20000a3a:	2acd                	jal	20000c2c <calc_hp_offset_at_curr_temp>
20000a3c:	40a2                	lw	ra,8(sp)
20000a3e:	4412                	lw	s0,4(sp)
20000a40:	4482                	lw	s1,0(sp)
20000a42:	0131                	addi	sp,sp,12
20000a44:	8082                	ret

20000a46 <omw_svc_2g4_en_whiten_tx>:
20000a46:	1151                	addi	sp,sp,-12
20000a48:	c406                	sw	ra,8(sp)
20000a4a:	86aa                	mv	a3,a0
20000a4c:	200017b7          	lui	a5,0x20001
20000a50:	29e7c603          	lbu	a2,670(a5) # 2000129e <cur_whiten_desc_tx_ed>
20000a54:	200017b7          	lui	a5,0x20001
20000a58:	29f7c583          	lbu	a1,671(a5) # 2000129f <cur_whiten_desc_tx_st>
20000a5c:	20001537          	lui	a0,0x20001
20000a60:	33050513          	addi	a0,a0,816 # 20001330 <rf_2g4_tx_pkt_desc>
20000a64:	319d                	jal	200006ca <omw_svc_2g4_mdf_whiten_desc>
20000a66:	40a2                	lw	ra,8(sp)
20000a68:	0131                	addi	sp,sp,12
20000a6a:	8082                	ret

20000a6c <omw_svc_2g4_en_whiten_rx>:
20000a6c:	1151                	addi	sp,sp,-12
20000a6e:	c406                	sw	ra,8(sp)
20000a70:	86aa                	mv	a3,a0
20000a72:	200017b7          	lui	a5,0x20001
20000a76:	29c7c603          	lbu	a2,668(a5) # 2000129c <cur_whiten_desc_rx_ed>
20000a7a:	200017b7          	lui	a5,0x20001
20000a7e:	29d7c583          	lbu	a1,669(a5) # 2000129d <cur_whiten_desc_rx_st>
20000a82:	20001537          	lui	a0,0x20001
20000a86:	2ec50513          	addi	a0,a0,748 # 200012ec <rf_2g4_rx_pkt_desc>
20000a8a:	3181                	jal	200006ca <omw_svc_2g4_mdf_whiten_desc>
20000a8c:	40a2                	lw	ra,8(sp)
20000a8e:	0131                	addi	sp,sp,12
20000a90:	8082                	ret

20000a92 <omw_svc_2g4_set_idle>:
20000a92:	420007b7          	lui	a5,0x42000
20000a96:	4709                	li	a4,2
20000a98:	c398                	sw	a4,0(a5)
20000a9a:	200017b7          	lui	a5,0x20001
20000a9e:	3747a503          	lw	a0,884(a5) # 20001374 <rf_stop_desc>
20000aa2:	cd19                	beqz	a0,20000ac0 <omw_svc_2g4_set_idle+0x2e>
20000aa4:	1151                	addi	sp,sp,-12
20000aa6:	c406                	sw	ra,8(sp)
20000aa8:	2aa1                	jal	20000c00 <start_await_dma>
20000aaa:	200017b7          	lui	a5,0x20001
20000aae:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
20000ab2:	02078423          	sb	zero,40(a5)
20000ab6:	020784a3          	sb	zero,41(a5)
20000aba:	40a2                	lw	ra,8(sp)
20000abc:	0131                	addi	sp,sp,12
20000abe:	8082                	ret
20000ac0:	200017b7          	lui	a5,0x20001
20000ac4:	2a878793          	addi	a5,a5,680 # 200012a8 <rf_2g4_mgr>
20000ac8:	02078423          	sb	zero,40(a5)
20000acc:	020784a3          	sb	zero,41(a5)
20000ad0:	8082                	ret

20000ad2 <RADIO_DescInit_Freq>:
20000ad2:	1141                	addi	sp,sp,-16
20000ad4:	c606                	sw	ra,12(sp)
20000ad6:	c422                	sw	s0,8(sp)
20000ad8:	c226                	sw	s1,4(sp)
20000ada:	84aa                	mv	s1,a0
20000adc:	00b5d713          	srli	a4,a1,0xb
20000ae0:	06400793          	li	a5,100
20000ae4:	02f707b3          	mul	a5,a4,a5
20000ae8:	e399                	bnez	a5,20000aee <RADIO_DescInit_Freq+0x1c>
20000aea:	3e800793          	li	a5,1000
20000aee:	7ff5f593          	andi	a1,a1,2047
20000af2:	02f58533          	mul	a0,a1,a5
20000af6:	670d                	lui	a4,0x3
20000af8:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20000afc:	02e54433          	div	s0,a0,a4
20000b00:	0c540413          	addi	s0,s0,197
20000b04:	0442                	slli	s0,s0,0x10
20000b06:	8041                	srli	s0,s0,0x10
20000b08:	02f74733          	div	a4,a4,a5
20000b0c:	02e5e5b3          	rem	a1,a1,a4
20000b10:	02f585b3          	mul	a1,a1,a5
20000b14:	67d5                	lui	a5,0x15
20000b16:	55578793          	addi	a5,a5,1365 # 15555 <__RAM_SIZE+0x11555>
20000b1a:	02f585b3          	mul	a1,a1,a5
20000b1e:	3e800793          	li	a5,1000
20000b22:	02f5c7b3          	div	a5,a1,a5
20000b26:	c03e                	sw	a5,0(sp)
20000b28:	200007b7          	lui	a5,0x20000
20000b2c:	3a478793          	addi	a5,a5,932 # 200003a4 <rf_common_desc_rx_setfreq>
20000b30:	04f48663          	beq	s1,a5,20000b7c <RADIO_DescInit_Freq+0xaa>
20000b34:	200017b7          	lui	a5,0x20001
20000b38:	2aa7c783          	lbu	a5,682(a5) # 200012aa <rf_2g4_mgr+0x2>
20000b3c:	85be                	mv	a1,a5
20000b3e:	4709                	li	a4,2
20000b40:	00f77363          	bgeu	a4,a5,20000b46 <RADIO_DescInit_Freq+0x74>
20000b44:	4589                	li	a1,2
20000b46:	7d000793          	li	a5,2000
20000b4a:	02f54533          	div	a0,a0,a5
20000b4e:	0ff5f593          	zext.b	a1,a1
20000b52:	0ff57513          	zext.b	a0,a0
20000b56:	2a69                	jal	20000cf0 <RF_OnChip_Cfg_KVCO_Cal_val>
20000b58:	4681                	li	a3,0
20000b5a:	4601                	li	a2,0
20000b5c:	4701                	li	a4,0
20000b5e:	01441793          	slli	a5,s0,0x14
20000b62:	4582                	lw	a1,0(sp)
20000b64:	8fcd                	or	a5,a5,a1
20000b66:	8f99                	sub	a5,a5,a4
20000b68:	00d7d7b3          	srl	a5,a5,a3
20000b6c:	8fd1                	or	a5,a5,a2
20000b6e:	c09c                	sw	a5,0(s1)
20000b70:	8526                	mv	a0,s1
20000b72:	40b2                	lw	ra,12(sp)
20000b74:	4422                	lw	s0,8(sp)
20000b76:	4492                	lw	s1,4(sp)
20000b78:	0141                	addi	sp,sp,16
20000b7a:	8082                	ret
20000b7c:	200017b7          	lui	a5,0x20001
20000b80:	2aa7c683          	lbu	a3,682(a5) # 200012aa <rf_2g4_mgr+0x2>
20000b84:	4785                	li	a5,1
20000b86:	00f68963          	beq	a3,a5,20000b98 <RADIO_DescInit_Freq+0xc6>
20000b8a:	4685                	li	a3,1
20000b8c:	80000637          	lui	a2,0x80000
20000b90:	6755                	lui	a4,0x15
20000b92:	55570713          	addi	a4,a4,1365 # 15555 <__RAM_SIZE+0x11555>
20000b96:	b7e1                	j	20000b5e <RADIO_DescInit_Freq+0x8c>
20000b98:	80000637          	lui	a2,0x80000
20000b9c:	0002b737          	lui	a4,0x2b
20000ba0:	aab70713          	addi	a4,a4,-1365 # 2aaab <__RAM_SIZE+0x26aab>
20000ba4:	bf6d                	j	20000b5e <RADIO_DescInit_Freq+0x8c>

20000ba6 <RADIO_CommonDescInit_SetFreq>:
20000ba6:	1151                	addi	sp,sp,-12
20000ba8:	c406                	sw	ra,8(sp)
20000baa:	4601                	li	a2,0
20000bac:	371d                	jal	20000ad2 <RADIO_DescInit_Freq>
20000bae:	40a2                	lw	ra,8(sp)
20000bb0:	0131                	addi	sp,sp,12
20000bb2:	8082                	ret

20000bb4 <trigger_gpadc_temp_sampling>:
20000bb4:	1151                	addi	sp,sp,-12
20000bb6:	c406                	sw	ra,8(sp)
20000bb8:	c222                	sw	s0,4(sp)
20000bba:	420027b7          	lui	a5,0x42002
20000bbe:	43d8                	lw	a4,4(a5)
20000bc0:	00176713          	ori	a4,a4,1
20000bc4:	c3d8                	sw	a4,4(a5)
20000bc6:	40040437          	lui	s0,0x40040
20000bca:	4709                	li	a4,2
20000bcc:	c018                	sw	a4,0(s0)
20000bce:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000bd2:	00176713          	ori	a4,a4,1
20000bd6:	0ee7a423          	sw	a4,232(a5)
20000bda:	08800793          	li	a5,136
20000bde:	c05c                	sw	a5,4(s0)
20000be0:	6791                	lui	a5,0x4
20000be2:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20000be4:	d03c                	sw	a5,96(s0)
20000be6:	50f00793          	li	a5,1295
20000bea:	d83c                	sw	a5,112(s0)
20000bec:	4511                	li	a0,4
20000bee:	3c01                	jal	200005fe <delay_us>
20000bf0:	800047b7          	lui	a5,0x80004
20000bf4:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20000bf6:	d03c                	sw	a5,96(s0)
20000bf8:	40a2                	lw	ra,8(sp)
20000bfa:	4412                	lw	s0,4(sp)
20000bfc:	0131                	addi	sp,sp,12
20000bfe:	8082                	ret

20000c00 <start_await_dma>:
20000c00:	420007b7          	lui	a5,0x42000
20000c04:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20000c08:	c7c8                	sw	a0,12(a5)
20000c0a:	4705                	li	a4,1
20000c0c:	c398                	sw	a4,0(a5)
20000c0e:	42000737          	lui	a4,0x42000
20000c12:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20000c16:	0ff7f793          	zext.b	a5,a5
20000c1a:	dfe5                	beqz	a5,20000c12 <start_await_dma+0x12>
20000c1c:	420007b7          	lui	a5,0x42000
20000c20:	4705                	li	a4,1
20000c22:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000c26:	06e78023          	sb	a4,96(a5)
20000c2a:	8082                	ret

20000c2c <calc_hp_offset_at_curr_temp>:
20000c2c:	1151                	addi	sp,sp,-12
20000c2e:	c406                	sw	ra,8(sp)
20000c30:	200017b7          	lui	a5,0x20001
20000c34:	3c47a783          	lw	a5,964(a5) # 200013c4 <aon_tick.0>
20000c38:	cb99                	beqz	a5,20000c4e <calc_hp_offset_at_curr_temp+0x22>
20000c3a:	40000737          	lui	a4,0x40000
20000c3e:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20000c42:	8f1d                	sub	a4,a4,a5
20000c44:	000287b7          	lui	a5,0x28
20000c48:	17ed                	addi	a5,a5,-5 # 27ffb <__RAM_SIZE+0x23ffb>
20000c4a:	08e7f263          	bgeu	a5,a4,20000cce <calc_hp_offset_at_curr_temp+0xa2>
20000c4e:	379d                	jal	20000bb4 <trigger_gpadc_temp_sampling>
20000c50:	4529                	li	a0,10
20000c52:	3275                	jal	200005fe <delay_us>
20000c54:	400407b7          	lui	a5,0x40040
20000c58:	57f4                	lw	a3,108(a5)
20000c5a:	200017b7          	lui	a5,0x20001
20000c5e:	3dc7d783          	lhu	a5,988(a5) # 200013dc <gpadc_temp_norm>
20000c62:	3ff7f793          	andi	a5,a5,1023
20000c66:	8e9d                	sub	a3,a3,a5
20000c68:	41f6d613          	srai	a2,a3,0x1f
20000c6c:	00767793          	andi	a5,a2,7
20000c70:	97b6                	add	a5,a5,a3
20000c72:	878d                	srai	a5,a5,0x3
20000c74:	00d64733          	xor	a4,a2,a3
20000c78:	8f11                	sub	a4,a4,a2
20000c7a:	8b11                	andi	a4,a4,4
20000c7c:	c319                	beqz	a4,20000c82 <calc_hp_offset_at_curr_temp+0x56>
20000c7e:	00166713          	ori	a4,a2,1
20000c82:	973e                	add	a4,a4,a5
20000c84:	00171793          	slli	a5,a4,0x1
20000c88:	97ba                	add	a5,a5,a4
20000c8a:	078e                	slli	a5,a5,0x3
20000c8c:	97ba                	add	a5,a5,a4
20000c8e:	4629                	li	a2,10
20000c90:	02c7c6b3          	div	a3,a5,a2
20000c94:	41f7d593          	srai	a1,a5,0x1f
20000c98:	00f5c733          	xor	a4,a1,a5
20000c9c:	8f0d                	sub	a4,a4,a1
20000c9e:	02c76733          	rem	a4,a4,a2
20000ca2:	4591                	li	a1,4
20000ca4:	4601                	li	a2,0
20000ca6:	00e5d663          	bge	a1,a4,20000cb2 <calc_hp_offset_at_curr_temp+0x86>
20000caa:	41f7d613          	srai	a2,a5,0x1f
20000cae:	00166613          	ori	a2,a2,1
20000cb2:	00c687b3          	add	a5,a3,a2
20000cb6:	20001737          	lui	a4,0x20001
20000cba:	3cf72c23          	sw	a5,984(a4) # 200013d8 <g_hp_offset>
20000cbe:	400007b7          	lui	a5,0x40000
20000cc2:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
20000cc6:	200017b7          	lui	a5,0x20001
20000cca:	3ce7a223          	sw	a4,964(a5) # 200013c4 <aon_tick.0>
20000cce:	420027b7          	lui	a5,0x42002
20000cd2:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000cd6:	9b79                	andi	a4,a4,-2
20000cd8:	0ee7a423          	sw	a4,232(a5)
20000cdc:	40040737          	lui	a4,0x40040
20000ce0:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
20000ce4:	43d8                	lw	a4,4(a5)
20000ce6:	9b79                	andi	a4,a4,-2
20000ce8:	c3d8                	sw	a4,4(a5)
20000cea:	40a2                	lw	ra,8(sp)
20000cec:	0131                	addi	sp,sp,12
20000cee:	8082                	ret

20000cf0 <RF_OnChip_Cfg_KVCO_Cal_val>:
20000cf0:	1171                	addi	sp,sp,-4
20000cf2:	6785                	lui	a5,0x1
20000cf4:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
20000cf8:	00f11023          	sh	a5,0(sp)
20000cfc:	4789                	li	a5,2
20000cfe:	00f10123          	sb	a5,2(sp)
20000d02:	005c                	addi	a5,sp,4
20000d04:	97ae                	add	a5,a5,a1
20000d06:	ffc78303          	lb	t1,-4(a5)
20000d0a:	47c9                	li	a5,18
20000d0c:	06a7e063          	bltu	a5,a0,20000d6c <RF_OnChip_Cfg_KVCO_Cal_val+0x7c>
20000d10:	47a1                	li	a5,8
20000d12:	4281                	li	t0,0
20000d14:	00a7e863          	bltu	a5,a0,20000d24 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000d18:	00131793          	slli	a5,t1,0x1
20000d1c:	01879313          	slli	t1,a5,0x18
20000d20:	41835313          	srai	t1,t1,0x18
20000d24:	420016b7          	lui	a3,0x42001
20000d28:	5290                	lw	a2,32(a3)
20000d2a:	77c1                	lui	a5,0xffff0
20000d2c:	8e7d                	and	a2,a2,a5
20000d2e:	00129713          	slli	a4,t0,0x1
20000d32:	005707b3          	add	a5,a4,t0
20000d36:	20001737          	lui	a4,0x20001
20000d3a:	3cc70713          	addi	a4,a4,972 # 200013cc <g_hp>
20000d3e:	973e                	add	a4,a4,a5
20000d40:	972e                	add	a4,a4,a1
20000d42:	00074783          	lbu	a5,0(a4)
20000d46:	20001737          	lui	a4,0x20001
20000d4a:	3d872703          	lw	a4,984(a4) # 200013d8 <g_hp_offset>
20000d4e:	97ba                	add	a5,a5,a4
20000d50:	979a                	add	a5,a5,t1
20000d52:	20000737          	lui	a4,0x20000
20000d56:	28070713          	addi	a4,a4,640 # 20000280 <g_lp>
20000d5a:	95ba                	add	a1,a1,a4
20000d5c:	0005c703          	lbu	a4,0(a1)
20000d60:	0722                	slli	a4,a4,0x8
20000d62:	8fd9                	or	a5,a5,a4
20000d64:	8fd1                	or	a5,a5,a2
20000d66:	d29c                	sw	a5,32(a3)
20000d68:	0111                	addi	sp,sp,4
20000d6a:	8082                	ret
20000d6c:	03900793          	li	a5,57
20000d70:	02a7f463          	bgeu	a5,a0,20000d98 <RF_OnChip_Cfg_KVCO_Cal_val+0xa8>
20000d74:	04400793          	li	a5,68
20000d78:	00a7f863          	bgeu	a5,a0,20000d88 <RF_OnChip_Cfg_KVCO_Cal_val+0x98>
20000d7c:	00131793          	slli	a5,t1,0x1
20000d80:	01879313          	slli	t1,a5,0x18
20000d84:	41835313          	srai	t1,t1,0x18
20000d88:	406007b3          	neg	a5,t1
20000d8c:	01879313          	slli	t1,a5,0x18
20000d90:	41835313          	srai	t1,t1,0x18
20000d94:	4289                	li	t0,2
20000d96:	b779                	j	20000d24 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000d98:	1539                	addi	a0,a0,-18
20000d9a:	0ff57513          	zext.b	a0,a0
20000d9e:	47b9                	li	a5,14
20000da0:	00a7f963          	bgeu	a5,a0,20000db2 <RF_OnChip_Cfg_KVCO_Cal_val+0xc2>
20000da4:	47ed                	li	a5,27
20000da6:	4301                	li	t1,0
20000da8:	4285                	li	t0,1
20000daa:	f6a7fde3          	bgeu	a5,a0,20000d24 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000dae:	4289                	li	t0,2
20000db0:	bf95                	j	20000d24 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000db2:	4301                	li	t1,0
20000db4:	4281                	li	t0,0
20000db6:	b7bd                	j	20000d24 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>

20000db8 <RF_OnChip_Corner_Cal_Cfg>:
20000db8:	1151                	addi	sp,sp,-12
20000dba:	c406                	sw	ra,8(sp)
20000dbc:	2aa5                	jal	20000f34 <otp_per_chip_apply>
20000dbe:	40a2                	lw	ra,8(sp)
20000dc0:	0131                	addi	sp,sp,12
20000dc2:	8082                	ret

20000dc4 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20000dc4:	200017b7          	lui	a5,0x20001
20000dc8:	3c87c783          	lbu	a5,968(a5) # 200013c8 <cur_bw>
20000dcc:	00a78663          	beq	a5,a0,20000dd8 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20000dd0:	200017b7          	lui	a5,0x20001
20000dd4:	3ca78423          	sb	a0,968(a5) # 200013c8 <cur_bw>
20000dd8:	8082                	ret

20000dda <RF_OnChip_DCOC_Cal_Cfg>:
20000dda:	200017b7          	lui	a5,0x20001
20000dde:	577d                	li	a4,-1
20000de0:	3ce78423          	sb	a4,968(a5) # 200013c8 <cur_bw>
20000de4:	20001637          	lui	a2,0x20001
20000de8:	3e060613          	addi	a2,a2,992 # 200013e0 <rf_rx_abb_bq_dcoc>
20000dec:	420026b7          	lui	a3,0x42002
20000df0:	02068693          	addi	a3,a3,32 # 42002020 <__StackTop+0x21ffe020>
20000df4:	4701                	li	a4,0
20000df6:	45a5                	li	a1,9
20000df8:	00065783          	lhu	a5,0(a2)
20000dfc:	0792                	slli	a5,a5,0x4
20000dfe:	97ba                	add	a5,a5,a4
20000e00:	c29c                	sw	a5,0(a3)
20000e02:	0705                	addi	a4,a4,1
20000e04:	0609                	addi	a2,a2,2
20000e06:	0691                	addi	a3,a3,4
20000e08:	feb718e3          	bne	a4,a1,20000df8 <RF_OnChip_DCOC_Cal_Cfg+0x1e>
20000e0c:	8082                	ret

20000e0e <RF_OnChip_RC_Cal_Cfg>:
20000e0e:	8082                	ret

20000e10 <RF_OnChip_KVCO_Cal_Cfg>:
20000e10:	8082                	ret

20000e12 <RF_OnChip_Base_Init>:
20000e12:	420027b7          	lui	a5,0x42002
20000e16:	4798                	lw	a4,8(a5)
20000e18:	fc077713          	andi	a4,a4,-64
20000e1c:	01e76713          	ori	a4,a4,30
20000e20:	c798                	sw	a4,8(a5)
20000e22:	4fd8                	lw	a4,28(a5)
20000e24:	81f77713          	andi	a4,a4,-2017
20000e28:	78076713          	ori	a4,a4,1920
20000e2c:	cfd8                	sw	a4,28(a5)
20000e2e:	420016b7          	lui	a3,0x42001
20000e32:	5298                	lw	a4,32(a3)
20000e34:	ff010637          	lui	a2,0xff010
20000e38:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
20000e3a:	8f71                	and	a4,a4,a2
20000e3c:	00160637          	lui	a2,0x160
20000e40:	8f51                	or	a4,a4,a2
20000e42:	d298                	sw	a4,32(a3)
20000e44:	43d8                	lw	a4,4(a5)
20000e46:	20076713          	ori	a4,a4,512
20000e4a:	c3d8                	sw	a4,4(a5)
20000e4c:	40000737          	lui	a4,0x40000
20000e50:	4605                	li	a2,1
20000e52:	30c72023          	sw	a2,768(a4) # 40000300 <__StackTop+0x1fffc300>
20000e56:	43d8                	lw	a4,4(a5)
20000e58:	08076713          	ori	a4,a4,128
20000e5c:	c3d8                	sw	a4,4(a5)
20000e5e:	400805b7          	lui	a1,0x40080
20000e62:	1105a703          	lw	a4,272(a1) # 40080110 <__StackTop+0x2007c110>
20000e66:	ff040637          	lui	a2,0xff040
20000e6a:	161d                	addi	a2,a2,-25 # ff03ffe7 <__StackTop+0xdf03bfe7>
20000e6c:	8f71                	and	a4,a4,a2
20000e6e:	00d00637          	lui	a2,0xd00
20000e72:	8f51                	or	a4,a4,a2
20000e74:	10e5a823          	sw	a4,272(a1)
20000e78:	0e07a703          	lw	a4,224(a5) # 420020e0 <__StackTop+0x21ffe0e0>
20000e7c:	1c076713          	ori	a4,a4,448
20000e80:	0ee7a023          	sw	a4,224(a5)
20000e84:	0d47a703          	lw	a4,212(a5)
20000e88:	6605                	lui	a2,0x1
20000e8a:	80060613          	addi	a2,a2,-2048 # 800 <__STACK_SIZE+0x500>
20000e8e:	8f51                	or	a4,a4,a2
20000e90:	0ce7aa23          	sw	a4,212(a5)
20000e94:	07500713          	li	a4,117
20000e98:	10e6ac23          	sw	a4,280(a3) # 42001118 <__StackTop+0x21ffd118>
20000e9c:	57b8                	lw	a4,104(a5)
20000e9e:	9b41                	andi	a4,a4,-16
20000ea0:	00476713          	ori	a4,a4,4
20000ea4:	d7b8                	sw	a4,104(a5)
20000ea6:	57f8                	lw	a4,108(a5)
20000ea8:	9b41                	andi	a4,a4,-16
20000eaa:	00776713          	ori	a4,a4,7
20000eae:	d7f8                	sw	a4,108(a5)
20000eb0:	5bb8                	lw	a4,112(a5)
20000eb2:	9b41                	andi	a4,a4,-16
20000eb4:	00776713          	ori	a4,a4,7
20000eb8:	dbb8                	sw	a4,112(a5)
20000eba:	5bf8                	lw	a4,116(a5)
20000ebc:	9b41                	andi	a4,a4,-16
20000ebe:	00776713          	ori	a4,a4,7
20000ec2:	dbf8                	sw	a4,116(a5)
20000ec4:	5fb8                	lw	a4,120(a5)
20000ec6:	9b41                	andi	a4,a4,-16
20000ec8:	00776713          	ori	a4,a4,7
20000ecc:	dfb8                	sw	a4,120(a5)
20000ece:	5ff4                	lw	a3,124(a5)
20000ed0:	777d                	lui	a4,0xfffff
20000ed2:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20000ed6:	8ef9                	and	a3,a3,a4
20000ed8:	2006e693          	ori	a3,a3,512
20000edc:	dff4                	sw	a3,124(a5)
20000ede:	0807a683          	lw	a3,128(a5)
20000ee2:	8ef9                	and	a3,a3,a4
20000ee4:	2006e693          	ori	a3,a3,512
20000ee8:	08d7a023          	sw	a3,128(a5)
20000eec:	0847a683          	lw	a3,132(a5)
20000ef0:	8ef9                	and	a3,a3,a4
20000ef2:	2006e693          	ori	a3,a3,512
20000ef6:	08d7a223          	sw	a3,132(a5)
20000efa:	0887a683          	lw	a3,136(a5)
20000efe:	8f75                	and	a4,a4,a3
20000f00:	20076713          	ori	a4,a4,512
20000f04:	08e7a423          	sw	a4,136(a5)
20000f08:	0c87a703          	lw	a4,200(a5)
20000f0c:	8ff77713          	andi	a4,a4,-1793
20000f10:	20076713          	ori	a4,a4,512
20000f14:	0ce7a423          	sw	a4,200(a5)
20000f18:	0ac7a703          	lw	a4,172(a5)
20000f1c:	eff77713          	andi	a4,a4,-257
20000f20:	0ae7a623          	sw	a4,172(a5)
20000f24:	8082                	ret

20000f26 <RF_OnChip_Cali_Cfg>:
20000f26:	1151                	addi	sp,sp,-12
20000f28:	c406                	sw	ra,8(sp)
20000f2a:	3579                	jal	20000db8 <RF_OnChip_Corner_Cal_Cfg>
20000f2c:	357d                	jal	20000dda <RF_OnChip_DCOC_Cal_Cfg>
20000f2e:	40a2                	lw	ra,8(sp)
20000f30:	0131                	addi	sp,sp,12
20000f32:	8082                	ret

20000f34 <otp_per_chip_apply>:
20000f34:	40080637          	lui	a2,0x40080
20000f38:	10462703          	lw	a4,260(a2) # 40080104 <__StackTop+0x2007c104>
20000f3c:	fffc27b7          	lui	a5,0xfffc2
20000f40:	079d                	addi	a5,a5,7 # fffc2007 <__StackTop+0xdffbe007>
20000f42:	8f7d                	and	a4,a4,a5
20000f44:	200017b7          	lui	a5,0x20001
20000f48:	3f97c783          	lbu	a5,1017(a5) # 200013f9 <rf_aon_dig_core_vc>
20000f4c:	078e                	slli	a5,a5,0x3
20000f4e:	200016b7          	lui	a3,0x20001
20000f52:	3f76c683          	lbu	a3,1015(a3) # 200013f7 <rf_aon_adda_vc>
20000f56:	06a2                	slli	a3,a3,0x8
20000f58:	8fd5                	or	a5,a5,a3
20000f5a:	200016b7          	lui	a3,0x20001
20000f5e:	3f66c683          	lbu	a3,1014(a3) # 200013f6 <aon_rg_bg_vref_trim>
20000f62:	06ba                	slli	a3,a3,0xe
20000f64:	8fd5                	or	a5,a5,a3
20000f66:	8fd9                	or	a5,a5,a4
20000f68:	10f62223          	sw	a5,260(a2)
20000f6c:	42002637          	lui	a2,0x42002
20000f70:	460c                	lw	a1,8(a2)
20000f72:	800807b7          	lui	a5,0x80080
20000f76:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20000f7a:	8dfd                	and	a1,a1,a5
20000f7c:	200017b7          	lui	a5,0x20001
20000f80:	3fb7c683          	lbu	a3,1019(a5) # 200013fb <rf_rg_ldo_sx_vc>
20000f84:	00168713          	addi	a4,a3,1
20000f88:	200017b7          	lui	a5,0x20001
20000f8c:	3fa7c783          	lbu	a5,1018(a5) # 200013fa <rf_bg_vtrim>
20000f90:	07ee                	slli	a5,a5,0x1b
20000f92:	069e                	slli	a3,a3,0x7
20000f94:	8fd5                	or	a5,a5,a3
20000f96:	01371693          	slli	a3,a4,0x13
20000f9a:	8fd5                	or	a5,a5,a3
20000f9c:	075e                	slli	a4,a4,0x17
20000f9e:	8fd9                	or	a5,a5,a4
20000fa0:	8fcd                	or	a5,a5,a1
20000fa2:	c61c                	sw	a5,8(a2)
20000fa4:	8082                	ret

20000fa6 <System_Pwr_Cfg>:
20000fa6:	400007b7          	lui	a5,0x40000
20000faa:	4725                	li	a4,9
20000fac:	c3d8                	sw	a4,4(a5)
20000fae:	4775                	li	a4,29
20000fb0:	d398                	sw	a4,32(a5)
20000fb2:	471d                	li	a4,7
20000fb4:	d798                	sw	a4,40(a5)
20000fb6:	6705                	lui	a4,0x1
20000fb8:	30270713          	addi	a4,a4,770 # 1302 <__STACK_SIZE+0x1002>
20000fbc:	d7d8                	sw	a4,44(a5)
20000fbe:	22000713          	li	a4,544
20000fc2:	d3d8                	sw	a4,36(a5)
20000fc4:	40080737          	lui	a4,0x40080
20000fc8:	475c                	lw	a5,12(a4)
20000fca:	9bdd                	andi	a5,a5,-9
20000fcc:	c75c                	sw	a5,12(a4)
20000fce:	8082                	ret

20000fd0 <t1001_sleep_restore_reg_info>:
20000fd0:	0ff57793          	zext.b	a5,a0
20000fd4:	0ff57513          	zext.b	a0,a0
20000fd8:	02b57863          	bgeu	a0,a1,20001008 <t1001_sleep_restore_reg_info+0x38>
20000fdc:	20001737          	lui	a4,0x20001
20000fe0:	40072603          	lw	a2,1024(a4) # 20001400 <g_save_buf>
20000fe4:	200006b7          	lui	a3,0x20000
20000fe8:	51468693          	addi	a3,a3,1300 # 20000514 <cr_regs_addr_list>
20000fec:	050a                	slli	a0,a0,0x2
20000fee:	9532                	add	a0,a0,a2
20000ff0:	4108                	lw	a0,0(a0)
20000ff2:	00279713          	slli	a4,a5,0x2
20000ff6:	9736                	add	a4,a4,a3
20000ff8:	4318                	lw	a4,0(a4)
20000ffa:	c308                	sw	a0,0(a4)
20000ffc:	0785                	addi	a5,a5,1 # 40000001 <__StackTop+0x1fffc001>
20000ffe:	0ff7f793          	zext.b	a5,a5
20001002:	853e                	mv	a0,a5
20001004:	feb7e4e3          	bltu	a5,a1,20000fec <t1001_sleep_restore_reg_info+0x1c>
20001008:	8082                	ret

2000100a <omw_sleep_set_sleep_len>:
2000100a:	3e800793          	li	a5,1000
2000100e:	02f50533          	mul	a0,a0,a5
20001012:	8115                	srli	a0,a0,0x5
20001014:	200017b7          	lui	a5,0x20001
20001018:	40a7a423          	sw	a0,1032(a5) # 20001408 <slp_tm_rtc_cyls>
2000101c:	8082                	ret
2000101e:	4501                	li	a0,0
20001020:	8082                	ret

20001022 <T1001_ChipSleepCriticalWork>:
20001022:	f9410113          	addi	sp,sp,-108
20001026:	d486                	sw	ra,104(sp)
20001028:	d2a2                	sw	s0,100(sp)
2000102a:	d0a6                	sw	s1,96(sp)
2000102c:	0038                	addi	a4,sp,8
2000102e:	200017b7          	lui	a5,0x20001
20001032:	40e7a023          	sw	a4,1024(a5) # 20001400 <g_save_buf>
20001036:	200007b7          	lui	a5,0x20000
2000103a:	51478793          	addi	a5,a5,1300 # 20000514 <cr_regs_addr_list>
2000103e:	05878613          	addi	a2,a5,88
20001042:	4394                	lw	a3,0(a5)
20001044:	4294                	lw	a3,0(a3)
20001046:	c314                	sw	a3,0(a4)
20001048:	0791                	addi	a5,a5,4
2000104a:	0711                	addi	a4,a4,4
2000104c:	fec79be3          	bne	a5,a2,20001042 <T1001_ChipSleepCriticalWork+0x20>
20001050:	400807b7          	lui	a5,0x40080
20001054:	00c7d703          	lhu	a4,12(a5) # 4008000c <__StackTop+0x2007c00c>
20001058:	40076713          	ori	a4,a4,1024
2000105c:	00e79623          	sh	a4,12(a5)
20001060:	20001737          	lui	a4,0x20001
20001064:	22e70713          	addi	a4,a4,558 # 2000122e <CS_contextRestore>
20001068:	d398                	sw	a4,32(a5)
2000106a:	200017b7          	lui	a5,0x20001
2000106e:	2887a503          	lw	a0,648(a5) # 20001288 <unused_gpio_mask_when_sleep>
20001072:	d28ff0ef          	jal	2000059a <unused_gpio_mask_parse_and_set>
20001076:	200017b7          	lui	a5,0x20001
2000107a:	4047c783          	lbu	a5,1028(a5) # 20001404 <has_flash>
2000107e:	c38d                	beqz	a5,200010a0 <T1001_ChipSleepCriticalWork+0x7e>
20001080:	200007b7          	lui	a5,0x20000
20001084:	56c7c503          	lbu	a0,1388(a5) # 2000056c <gpio_vdd_pin1>
20001088:	0ff00793          	li	a5,255
2000108c:	02f51263          	bne	a0,a5,200010b0 <T1001_ChipSleepCriticalWork+0x8e>
20001090:	200007b7          	lui	a5,0x20000
20001094:	56d7c503          	lbu	a0,1389(a5) # 2000056d <gpio_vdd_pin2>
20001098:	0ff00793          	li	a5,255
2000109c:	00f51d63          	bne	a0,a5,200010b6 <T1001_ChipSleepCriticalWork+0x94>
200010a0:	400807b7          	lui	a5,0x40080
200010a4:	4705                	li	a4,1
200010a6:	04e78623          	sb	a4,76(a5) # 4008004c <__StackTop+0x2007c04c>
200010aa:	200014b7          	lui	s1,0x20001
200010ae:	a835                	j	200010ea <T1001_ChipSleepCriticalWork+0xc8>
200010b0:	da4ff0ef          	jal	20000654 <flash_power_off>
200010b4:	bff1                	j	20001090 <T1001_ChipSleepCriticalWork+0x6e>
200010b6:	d9eff0ef          	jal	20000654 <flash_power_off>
200010ba:	b7dd                	j	200010a0 <T1001_ChipSleepCriticalWork+0x7e>
200010bc:	40080437          	lui	s0,0x40080
200010c0:	10442783          	lw	a5,260(s0) # 40080104 <__StackTop+0x2007c104>
200010c4:	7779                	lui	a4,0xffffe
200010c6:	0ff70713          	addi	a4,a4,255 # ffffe0ff <__StackTop+0xdfffa0ff>
200010ca:	8ff9                	and	a5,a5,a4
200010cc:	6007e793          	ori	a5,a5,1536
200010d0:	10f42223          	sw	a5,260(s0)
200010d4:	04040423          	sb	zero,72(s0)
200010d8:	45c9                	li	a1,18
200010da:	4501                	li	a0,0
200010dc:	3dd5                	jal	20000fd0 <t1001_sleep_restore_reg_info>
200010de:	3b15                	jal	20000e12 <RF_OnChip_Base_Init>
200010e0:	3599                	jal	20000f26 <RF_OnChip_Cali_Cfg>
200010e2:	4c48                	lw	a0,28(s0)
200010e4:	cb0ff0ef          	jal	20000594 <omw_sleep_wkup_worker>
200010e8:	ed31                	bnez	a0,20001144 <T1001_ChipSleepCriticalWork+0x122>
200010ea:	400007b7          	lui	a5,0x40000
200010ee:	0b07a783          	lw	a5,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
200010f2:	40848413          	addi	s0,s1,1032 # 20001408 <slp_tm_rtc_cyls>
200010f6:	4018                	lw	a4,0(s0)
200010f8:	97ba                	add	a5,a5,a4
200010fa:	40080737          	lui	a4,0x40080
200010fe:	c35c                	sw	a5,4(a4)
20001100:	10472783          	lw	a5,260(a4) # 40080104 <__StackTop+0x2007c104>
20001104:	76f9                	lui	a3,0xffffe
20001106:	0ff68693          	addi	a3,a3,255 # ffffe0ff <__StackTop+0xdfffa0ff>
2000110a:	8ff5                	and	a5,a5,a3
2000110c:	6685                	lui	a3,0x1
2000110e:	8fd5                	or	a5,a5,a3
20001110:	10f72223          	sw	a5,260(a4)
20001114:	28c9                	jal	200011e6 <CS_contextSave>
20001116:	4018                	lw	a4,0(s0)
20001118:	57fd                	li	a5,-1
2000111a:	faf711e3          	bne	a4,a5,200010bc <T1001_ChipSleepCriticalWork+0x9a>
2000111e:	400807b7          	lui	a5,0x40080
20001122:	4fdc                	lw	a5,28(a5)
20001124:	ffc1                	bnez	a5,200010bc <T1001_ChipSleepCriticalWork+0x9a>
20001126:	c002                	sw	zero,0(sp)
20001128:	4702                	lw	a4,0(sp)
2000112a:	6785                	lui	a5,0x1
2000112c:	bb778793          	addi	a5,a5,-1097 # bb7 <__STACK_SIZE+0x8b7>
20001130:	fae7cde3          	blt	a5,a4,200010ea <T1001_ChipSleepCriticalWork+0xc8>
20001134:	873e                	mv	a4,a5
20001136:	4782                	lw	a5,0(sp)
20001138:	0785                	addi	a5,a5,1
2000113a:	c03e                	sw	a5,0(sp)
2000113c:	4782                	lw	a5,0(sp)
2000113e:	fef75ce3          	bge	a4,a5,20001136 <T1001_ChipSleepCriticalWork+0x114>
20001142:	b765                	j	200010ea <T1001_ChipSleepCriticalWork+0xc8>
20001144:	45d9                	li	a1,22
20001146:	4549                	li	a0,18
20001148:	3561                	jal	20000fd0 <t1001_sleep_restore_reg_info>
2000114a:	200017b7          	lui	a5,0x20001
2000114e:	4047c783          	lbu	a5,1028(a5) # 20001404 <has_flash>
20001152:	e3bd                	bnez	a5,200011b8 <T1001_ChipSleepCriticalWork+0x196>
20001154:	d2eff0ef          	jal	20000682 <gpio_regs_restore_before_rel_gpio_hold>
20001158:	400807b7          	lui	a5,0x40080
2000115c:	04078623          	sb	zero,76(a5) # 4008004c <__StackTop+0x2007c04c>
20001160:	200017b7          	lui	a5,0x20001
20001164:	4057c783          	lbu	a5,1029(a5) # 20001405 <has_otp>
20001168:	cbb9                	beqz	a5,200011be <T1001_ChipSleepCriticalWork+0x19c>
2000116a:	200007b7          	lui	a5,0x20000
2000116e:	0f07a783          	lw	a5,240(a5) # 200000f0 <otp_init>
20001172:	9782                	jalr	a5
20001174:	200017b7          	lui	a5,0x20001
20001178:	4057c783          	lbu	a5,1029(a5) # 20001405 <has_otp>
2000117c:	c3a9                	beqz	a5,200011be <T1001_ChipSleepCriticalWork+0x19c>
2000117e:	200017b7          	lui	a5,0x20001
20001182:	4007a783          	lw	a5,1024(a5) # 20001400 <g_save_buf>
20001186:	47f8                	lw	a4,76(a5)
20001188:	200007b7          	lui	a5,0x20000
2000118c:	5607a783          	lw	a5,1376(a5) # 20000560 <cr_regs_addr_list+0x4c>
20001190:	c398                	sw	a4,0(a5)
20001192:	200017b7          	lui	a5,0x20001
20001196:	4047c783          	lbu	a5,1028(a5) # 20001404 <has_flash>
2000119a:	c789                	beqz	a5,200011a4 <T1001_ChipSleepCriticalWork+0x182>
2000119c:	400007b7          	lui	a5,0x40000
200011a0:	4721                	li	a4,8
200011a2:	c3d8                	sw	a4,4(a5)
200011a4:	400807b7          	lui	a5,0x40080
200011a8:	0207a023          	sw	zero,32(a5) # 40080020 <__StackTop+0x2007c020>
200011ac:	50a6                	lw	ra,104(sp)
200011ae:	5416                	lw	s0,100(sp)
200011b0:	5486                	lw	s1,96(sp)
200011b2:	06c10113          	addi	sp,sp,108
200011b6:	8082                	ret
200011b8:	cb2ff0ef          	jal	2000066a <qspi_regs_restore>
200011bc:	bf61                	j	20001154 <T1001_ChipSleepCriticalWork+0x132>
200011be:	200017b7          	lui	a5,0x20001
200011c2:	4047c783          	lbu	a5,1028(a5) # 20001404 <has_flash>
200011c6:	dfc5                	beqz	a5,2000117e <T1001_ChipSleepCriticalWork+0x15c>
200011c8:	c202                	sw	zero,4(sp)
200011ca:	4712                	lw	a4,4(sp)
200011cc:	25700793          	li	a5,599
200011d0:	fae7c7e3          	blt	a5,a4,2000117e <T1001_ChipSleepCriticalWork+0x15c>
200011d4:	25700713          	li	a4,599
200011d8:	4792                	lw	a5,4(sp)
200011da:	0785                	addi	a5,a5,1
200011dc:	c23e                	sw	a5,4(sp)
200011de:	4792                	lw	a5,4(sp)
200011e0:	fef75ce3          	bge	a4,a5,200011d8 <T1001_ChipSleepCriticalWork+0x1b6>
200011e4:	bf69                	j	2000117e <T1001_ChipSleepCriticalWork+0x15c>

200011e6 <CS_contextSave>:
200011e6:	715d                	addi	sp,sp,-80
200011e8:	c006                	sw	ra,0(sp)
200011ea:	c20a                	sw	sp,4(sp)
200011ec:	c40e                	sw	gp,8(sp)
200011ee:	c612                	sw	tp,12(sp)
200011f0:	c816                	sw	t0,16(sp)
200011f2:	ca1a                	sw	t1,20(sp)
200011f4:	cc1e                	sw	t2,24(sp)
200011f6:	ce22                	sw	s0,28(sp)
200011f8:	d026                	sw	s1,32(sp)
200011fa:	d22a                	sw	a0,36(sp)
200011fc:	d42e                	sw	a1,40(sp)
200011fe:	d632                	sw	a2,44(sp)
20001200:	d836                	sw	a3,48(sp)
20001202:	da3a                	sw	a4,52(sp)
20001204:	dc3e                	sw	a5,56(sp)
20001206:	307024f3          	csrr	s1,mtvt
2000120a:	30502573          	csrr	a0,mtvec
2000120e:	c0a6                	sw	s1,64(sp)
20001210:	c2aa                	sw	a0,68(sp)
20001212:	40080537          	lui	a0,0x40080
20001216:	02450513          	addi	a0,a0,36 # 40080024 <__StackTop+0x2007c024>
2000121a:	00252023          	sw	sp,0(a0)
2000121e:	40080537          	lui	a0,0x40080
20001222:	04850513          	addi	a0,a0,72 # 40080048 <__StackTop+0x2007c048>
20001226:	4585                	li	a1,1
20001228:	c10c                	sw	a1,0(a0)
2000122a:	10500073          	wfi

2000122e <CS_contextRestore>:
2000122e:	40080537          	lui	a0,0x40080
20001232:	02450513          	addi	a0,a0,36 # 40080024 <__StackTop+0x2007c024>
20001236:	410c                	lw	a1,0(a0)
20001238:	812e                	mv	sp,a1
2000123a:	4486                	lw	s1,64(sp)
2000123c:	4516                	lw	a0,68(sp)
2000123e:	30749073          	csrw	mtvt,s1
20001242:	30551073          	csrw	mtvec,a0
20001246:	4082                	lw	ra,0(sp)
20001248:	4112                	lw	sp,4(sp)
2000124a:	41a2                	lw	gp,8(sp)
2000124c:	4232                	lw	tp,12(sp)
2000124e:	42c2                	lw	t0,16(sp)
20001250:	4352                	lw	t1,20(sp)
20001252:	43e2                	lw	t2,24(sp)
20001254:	4472                	lw	s0,28(sp)
20001256:	5482                	lw	s1,32(sp)
20001258:	5512                	lw	a0,36(sp)
2000125a:	55a2                	lw	a1,40(sp)
2000125c:	5632                	lw	a2,44(sp)
2000125e:	56c2                	lw	a3,48(sp)
20001260:	5752                	lw	a4,52(sp)
20001262:	57e2                	lw	a5,56(sp)
20001264:	6161                	addi	sp,sp,80
20001266:	8082                	ret
