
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
1f800024:	5a050513          	addi	a0,a0,1440 # 200005c0 <trap_handler>
1f800028:	00356513          	ori	a0,a0,3
1f80002c:	30551073          	csrw	mtvec,a0
1f800030:	00800517          	auipc	a0,0x800
1f800034:	fd050513          	addi	a0,a0,-48 # 20000000 <__VECTOR_TABLE>
1f800038:	30751073          	csrw	mtvt,a0
1f80003c:	00804117          	auipc	sp,0x804
1f800040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
1f800044:	34011073          	csrw	mscratch,sp
1f800048:	1ca010ef          	jal	1f801212 <sys_entry>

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
1f80007a:	0c070713          	addi	a4,a4,192 # 200000c0 <g_app_rf_pkt_buf>
1f80007e:	05500793          	li	a5,85
1f800082:	00f706a3          	sb	a5,13(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER2] = APP_PKT_HEADER2;
1f800086:	faa00793          	li	a5,-86
1f80008a:	00f70723          	sb	a5,14(a4)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR3] = REG_RD(ROLLING_CODE_ADDR4);
1f80008e:	1f8047b7          	lui	a5,0x1f804
1f800092:	f177c683          	lbu	a3,-233(a5) # 1f803f17 <__etext+0x186b>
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
1f8000dc:	ec47a783          	lw	a5,-316(a5) # 20000ec4 <g_key_scan_value>
1f8000e0:	08000713          	li	a4,128
1f8000e4:	3ee78963          	beq	a5,a4,1f8004d6 <test_tx_packet+0x406>
1f8000e8:	06f76563          	bltu	a4,a5,1f800152 <test_tx_packet+0x82>
1f8000ec:	02000713          	li	a4,32
1f8000f0:	00f76e63          	bltu	a4,a5,1f80010c <test_tx_packet+0x3c>
1f8000f4:	14078563          	beqz	a5,1f80023e <test_tx_packet+0x16e>
1f8000f8:	14f76363          	bltu	a4,a5,1f80023e <test_tx_packet+0x16e>
1f8000fc:	078a                	slli	a5,a5,0x2
1f8000fe:	1f802737          	lui	a4,0x1f802
1f800102:	3e470713          	addi	a4,a4,996 # 1f8023e4 <memset+0x14>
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
1f800118:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80011c:	09500713          	li	a4,149
1f800120:	32f77c63          	bgeu	a4,a5,1f800458 <test_tx_packet+0x388>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_MATCH_ID;
1f800124:	200007b7          	lui	a5,0x20000
1f800128:	fc600713          	li	a4,-58
1f80012c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800130:	20001737          	lui	a4,0x20001
1f800134:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800138:	0785                	addi	a5,a5,1
1f80013a:	eaf70c23          	sb	a5,-328(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_1;//组1开
1f80013e:	4785                	li	a5,1
1f800140:	20001737          	lui	a4,0x20001
1f800144:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800148:	20000737          	lui	a4,0x20000
1f80014c:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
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
1f800180:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800184:	09500713          	li	a4,149
1f800188:	40f77563          	bgeu	a4,a5,1f800592 <test_tx_packet+0x4c2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_MATCH_ID;
1f80018c:	200007b7          	lui	a5,0x20000
1f800190:	fca00713          	li	a4,-54
1f800194:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800198:	20001737          	lui	a4,0x20001
1f80019c:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8001a0:	0785                	addi	a5,a5,1
1f8001a2:	eaf70c23          	sb	a5,-328(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_3;//组3开
1f8001a6:	478d                	li	a5,3
1f8001a8:	20001737          	lui	a4,0x20001
1f8001ac:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8001b0:	20000737          	lui	a4,0x20000
1f8001b4:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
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
1f8001ca:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8001ce:	09500713          	li	a4,149
1f8001d2:	3ef77063          	bgeu	a4,a5,1f8005b2 <test_tx_packet+0x4e2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_CLEAR_ID;
1f8001d6:	200007b7          	lui	a5,0x20000
1f8001da:	fcb00713          	li	a4,-53
1f8001de:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8001e2:	20001737          	lui	a4,0x20001
1f8001e6:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8001ea:	0785                	addi	a5,a5,1
1f8001ec:	eaf70c23          	sb	a5,-328(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
            g_app_seq_num++;
        }
        group_temp = LED_CMD_GROUP_3;//组3关
1f8001f0:	478d                	li	a5,3
1f8001f2:	20001737          	lui	a4,0x20001
1f8001f6:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8001fa:	20000737          	lui	a4,0x20000
1f8001fe:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800202:	a835                	j	1f80023e <test_tx_packet+0x16e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) // 20ms*150=3s-对码键值
1f800204:	200017b7          	lui	a5,0x20001
1f800208:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80020c:	09500713          	li	a4,149
1f800210:	06f77063          	bgeu	a4,a5,1f800270 <test_tx_packet+0x1a0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_MATCH_ID;
1f800214:	200007b7          	lui	a5,0x20000
1f800218:	fc000713          	li	a4,-64
1f80021c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800220:	20001737          	lui	a4,0x20001
1f800224:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800228:	0785                	addi	a5,a5,1
1f80022a:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_ALL;//总开的组号控制
1f80022e:	200017b7          	lui	a5,0x20001
1f800232:	ea078ca3          	sb	zero,-327(a5) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800236:	200007b7          	lui	a5,0x20000
1f80023a:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;

    default:
        break;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_CNT] = g_key_scan_value.pressed_cnt; // 按键按下次数
1f80023e:	20000437          	lui	s0,0x20000
1f800242:	0c040413          	addi	s0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
1f800246:	200017b7          	lui	a5,0x20001
1f80024a:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80024e:	00f40aa3          	sb	a5,21(s0)
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列号
1f800252:	200017b7          	lui	a5,0x20001
1f800256:	eb87c783          	lbu	a5,-328(a5) # 20000eb8 <g_app_seq_num>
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
1f80027a:	0c078a23          	sb	zero,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80027e:	20001737          	lui	a4,0x20001
1f800282:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800286:	0785                	addi	a5,a5,1
1f800288:	eaf70c23          	sb	a5,-328(a4)
1f80028c:	b74d                	j	1f80022e <test_tx_packet+0x15e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-清码键值
1f80028e:	200017b7          	lui	a5,0x20001
1f800292:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800296:	09500713          	li	a4,149
1f80029a:	02f77863          	bgeu	a4,a5,1f8002ca <test_tx_packet+0x1fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_CLEAR_ID;
1f80029e:	200007b7          	lui	a5,0x20000
1f8002a2:	fc100713          	li	a4,-63
1f8002a6:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002aa:	20001737          	lui	a4,0x20001
1f8002ae:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8002b2:	0785                	addi	a5,a5,1
1f8002b4:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_ALL;//总关的组号控制
1f8002b8:	200017b7          	lui	a5,0x20001
1f8002bc:	ea078ca3          	sb	zero,-327(a5) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8002c0:	200007b7          	lui	a5,0x20000
1f8002c4:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8002c8:	bf9d                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-关灯键值
1f8002ca:	4709                	li	a4,2
1f8002cc:	fee796e3          	bne	a5,a4,1f8002b8 <test_tx_packet+0x1e8>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_OFF;
1f8002d0:	200007b7          	lui	a5,0x20000
1f8002d4:	4705                	li	a4,1
1f8002d6:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002da:	20001737          	lui	a4,0x20001
1f8002de:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8002e2:	0785                	addi	a5,a5,1
1f8002e4:	eaf70c23          	sb	a5,-328(a4)
1f8002e8:	bfc1                	j	1f8002b8 <test_tx_packet+0x1e8>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f8002ea:	200017b7          	lui	a5,0x20001
1f8002ee:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8002f2:	09500713          	li	a4,149
1f8002f6:	02f77863          	bgeu	a4,a5,1f800326 <test_tx_packet+0x256>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_LONG;
1f8002fa:	200007b7          	lui	a5,0x20000
1f8002fe:	04200713          	li	a4,66
1f800302:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800306:	20001737          	lui	a4,0x20001
1f80030a:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80030e:	0785                	addi	a5,a5,1
1f800310:	eaf70c23          	sb	a5,-328(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800314:	200017b7          	lui	a5,0x20001
1f800318:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
1f80031c:	200007b7          	lui	a5,0x20000
1f800320:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800324:	bf29                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f800326:	4709                	li	a4,2
1f800328:	fee796e3          	bne	a5,a4,1f800314 <test_tx_packet+0x244>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_SHORT;
1f80032c:	200007b7          	lui	a5,0x20000
1f800330:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800334:	20001737          	lui	a4,0x20001
1f800338:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80033c:	0785                	addi	a5,a5,1
1f80033e:	eaf70c23          	sb	a5,-328(a4)
1f800342:	bfc9                	j	1f800314 <test_tx_packet+0x244>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f800344:	200017b7          	lui	a5,0x20001
1f800348:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80034c:	09500713          	li	a4,149
1f800350:	02f77863          	bgeu	a4,a5,1f800380 <test_tx_packet+0x2b0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_LONG;
1f800354:	200007b7          	lui	a5,0x20000
1f800358:	04500713          	li	a4,69
1f80035c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800360:	20001737          	lui	a4,0x20001
1f800364:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800368:	0785                	addi	a5,a5,1
1f80036a:	eaf70c23          	sb	a5,-328(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80036e:	200017b7          	lui	a5,0x20001
1f800372:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
1f800376:	200007b7          	lui	a5,0x20000
1f80037a:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80037e:	b5c1                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f800380:	4709                	li	a4,2
1f800382:	fee796e3          	bne	a5,a4,1f80036e <test_tx_packet+0x29e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_SHORT;
1f800386:	200007b7          	lui	a5,0x20000
1f80038a:	4715                	li	a4,5
1f80038c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800390:	20001737          	lui	a4,0x20001
1f800394:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800398:	0785                	addi	a5,a5,1
1f80039a:	eaf70c23          	sb	a5,-328(a4)
1f80039e:	bfc1                	j	1f80036e <test_tx_packet+0x29e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f8003a0:	200017b7          	lui	a5,0x20001
1f8003a4:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8003a8:	09500713          	li	a4,149
1f8003ac:	02f77863          	bgeu	a4,a5,1f8003dc <test_tx_packet+0x30c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_LONG;
1f8003b0:	200007b7          	lui	a5,0x20000
1f8003b4:	04400713          	li	a4,68
1f8003b8:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003bc:	20001737          	lui	a4,0x20001
1f8003c0:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8003c4:	0785                	addi	a5,a5,1
1f8003c6:	eaf70c23          	sb	a5,-328(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8003ca:	200017b7          	lui	a5,0x20001
1f8003ce:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
1f8003d2:	200007b7          	lui	a5,0x20000
1f8003d6:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8003da:	b595                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f8003dc:	4709                	li	a4,2
1f8003de:	fee796e3          	bne	a5,a4,1f8003ca <test_tx_packet+0x2fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_SHORT;
1f8003e2:	200007b7          	lui	a5,0x20000
1f8003e6:	4711                	li	a4,4
1f8003e8:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003ec:	20001737          	lui	a4,0x20001
1f8003f0:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8003f4:	0785                	addi	a5,a5,1
1f8003f6:	eaf70c23          	sb	a5,-328(a4)
1f8003fa:	bfc1                	j	1f8003ca <test_tx_packet+0x2fa>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS)
1f8003fc:	200017b7          	lui	a5,0x20001
1f800400:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800404:	09500713          	li	a4,149
1f800408:	02f77863          	bgeu	a4,a5,1f800438 <test_tx_packet+0x368>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_LONG;
1f80040c:	200007b7          	lui	a5,0x20000
1f800410:	04300713          	li	a4,67
1f800414:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800418:	20001737          	lui	a4,0x20001
1f80041c:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800420:	0785                	addi	a5,a5,1
1f800422:	eaf70c23          	sb	a5,-328(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800426:	200017b7          	lui	a5,0x20001
1f80042a:	eb97c703          	lbu	a4,-327(a5) # 20000eb9 <group_temp>
1f80042e:	200007b7          	lui	a5,0x20000
1f800432:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800436:	b521                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS)
1f800438:	4709                	li	a4,2
1f80043a:	fee796e3          	bne	a5,a4,1f800426 <test_tx_packet+0x356>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
1f80043e:	200007b7          	lui	a5,0x20000
1f800442:	470d                	li	a4,3
1f800444:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800448:	20001737          	lui	a4,0x20001
1f80044c:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800450:	0785                	addi	a5,a5,1
1f800452:	eaf70c23          	sb	a5,-328(a4)
1f800456:	bfc1                	j	1f800426 <test_tx_packet+0x356>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
1f800458:	4709                	li	a4,2
1f80045a:	cee792e3          	bne	a5,a4,1f80013e <test_tx_packet+0x6e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
1f80045e:	200007b7          	lui	a5,0x20000
1f800462:	4719                	li	a4,6
1f800464:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800468:	20001737          	lui	a4,0x20001
1f80046c:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800470:	0785                	addi	a5,a5,1
1f800472:	eaf70c23          	sb	a5,-328(a4)
1f800476:	b1e1                	j	1f80013e <test_tx_packet+0x6e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1清码键值
1f800478:	200017b7          	lui	a5,0x20001
1f80047c:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800480:	09500713          	li	a4,149
1f800484:	02f77963          	bgeu	a4,a5,1f8004b6 <test_tx_packet+0x3e6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_CLEAR_ID;
1f800488:	200007b7          	lui	a5,0x20000
1f80048c:	fc700713          	li	a4,-57
1f800490:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800494:	20001737          	lui	a4,0x20001
1f800498:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80049c:	0785                	addi	a5,a5,1
1f80049e:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_1;//组1关
1f8004a2:	4785                	li	a5,1
1f8004a4:	20001737          	lui	a4,0x20001
1f8004a8:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8004ac:	20000737          	lui	a4,0x20000
1f8004b0:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;  
1f8004b4:	b369                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1关键值
1f8004b6:	4709                	li	a4,2
1f8004b8:	fee795e3          	bne	a5,a4,1f8004a2 <test_tx_packet+0x3d2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_OFF;
1f8004bc:	200007b7          	lui	a5,0x20000
1f8004c0:	471d                	li	a4,7
1f8004c2:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004c6:	20001737          	lui	a4,0x20001
1f8004ca:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8004ce:	0785                	addi	a5,a5,1
1f8004d0:	eaf70c23          	sb	a5,-328(a4)
1f8004d4:	b7f9                	j	1f8004a2 <test_tx_packet+0x3d2>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
1f8004d6:	200017b7          	lui	a5,0x20001
1f8004da:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8004de:	09500713          	li	a4,149
1f8004e2:	02f77963          	bgeu	a4,a5,1f800514 <test_tx_packet+0x444>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
1f8004e6:	200007b7          	lui	a5,0x20000
1f8004ea:	fc800713          	li	a4,-56
1f8004ee:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004f2:	20001737          	lui	a4,0x20001
1f8004f6:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8004fa:	0785                	addi	a5,a5,1
1f8004fc:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_2;//组2开
1f800500:	4789                	li	a5,2
1f800502:	20001737          	lui	a4,0x20001
1f800506:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80050a:	20000737          	lui	a4,0x20000
1f80050e:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800512:	b335                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
1f800514:	4709                	li	a4,2
1f800516:	fee795e3          	bne	a5,a4,1f800500 <test_tx_packet+0x430>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
1f80051a:	200007b7          	lui	a5,0x20000
1f80051e:	4721                	li	a4,8
1f800520:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800524:	20001737          	lui	a4,0x20001
1f800528:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80052c:	0785                	addi	a5,a5,1
1f80052e:	eaf70c23          	sb	a5,-328(a4)
1f800532:	b7f9                	j	1f800500 <test_tx_packet+0x430>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
1f800534:	200017b7          	lui	a5,0x20001
1f800538:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80053c:	09500713          	li	a4,149
1f800540:	02f77963          	bgeu	a4,a5,1f800572 <test_tx_packet+0x4a2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
1f800544:	200007b7          	lui	a5,0x20000
1f800548:	fc900713          	li	a4,-55
1f80054c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800550:	20001737          	lui	a4,0x20001
1f800554:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800558:	0785                	addi	a5,a5,1
1f80055a:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_2;//组2关
1f80055e:	4789                	li	a5,2
1f800560:	20001737          	lui	a4,0x20001
1f800564:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800568:	20000737          	lui	a4,0x20000
1f80056c:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800570:	b1f9                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
1f800572:	4709                	li	a4,2
1f800574:	fee795e3          	bne	a5,a4,1f80055e <test_tx_packet+0x48e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
1f800578:	200007b7          	lui	a5,0x20000
1f80057c:	4725                	li	a4,9
1f80057e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800582:	20001737          	lui	a4,0x20001
1f800586:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80058a:	0785                	addi	a5,a5,1
1f80058c:	eaf70c23          	sb	a5,-328(a4)
1f800590:	b7f9                	j	1f80055e <test_tx_packet+0x48e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
1f800592:	4709                	li	a4,2
1f800594:	c0e799e3          	bne	a5,a4,1f8001a6 <test_tx_packet+0xd6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
1f800598:	200007b7          	lui	a5,0x20000
1f80059c:	4729                	li	a4,10
1f80059e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005a2:	20001737          	lui	a4,0x20001
1f8005a6:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005aa:	0785                	addi	a5,a5,1
1f8005ac:	eaf70c23          	sb	a5,-328(a4)
1f8005b0:	bedd                	j	1f8001a6 <test_tx_packet+0xd6>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
1f8005b2:	4709                	li	a4,2
1f8005b4:	c2e79ee3          	bne	a5,a4,1f8001f0 <test_tx_packet+0x120>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
1f8005b8:	200007b7          	lui	a5,0x20000
1f8005bc:	472d                	li	a4,11
1f8005be:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005c2:	20001737          	lui	a4,0x20001
1f8005c6:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005ca:	0785                	addi	a5,a5,1
1f8005cc:	eaf70c23          	sb	a5,-328(a4)
1f8005d0:	b105                	j	1f8001f0 <test_tx_packet+0x120>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
1f8005d2:	200017b7          	lui	a5,0x20001
1f8005d6:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8005da:	09500713          	li	a4,149
1f8005de:	02f77963          	bgeu	a4,a5,1f800610 <test_tx_packet+0x540>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
1f8005e2:	200007b7          	lui	a5,0x20000
1f8005e6:	fcc00713          	li	a4,-52
1f8005ea:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005ee:	20001737          	lui	a4,0x20001
1f8005f2:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005f6:	0785                	addi	a5,a5,1
1f8005f8:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_4;//组4开
1f8005fc:	4791                	li	a5,4
1f8005fe:	20001737          	lui	a4,0x20001
1f800602:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800606:	20000737          	lui	a4,0x20000
1f80060a:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80060e:	b905                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
1f800610:	4709                	li	a4,2
1f800612:	fee795e3          	bne	a5,a4,1f8005fc <test_tx_packet+0x52c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
1f800616:	200007b7          	lui	a5,0x20000
1f80061a:	4731                	li	a4,12
1f80061c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800620:	20001737          	lui	a4,0x20001
1f800624:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800628:	0785                	addi	a5,a5,1
1f80062a:	eaf70c23          	sb	a5,-328(a4)
1f80062e:	b7f9                	j	1f8005fc <test_tx_packet+0x52c>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
1f800630:	200017b7          	lui	a5,0x20001
1f800634:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800638:	09500713          	li	a4,149
1f80063c:	02f77963          	bgeu	a4,a5,1f80066e <test_tx_packet+0x59e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
1f800640:	200007b7          	lui	a5,0x20000
1f800644:	fcd00713          	li	a4,-51
1f800648:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80064c:	20001737          	lui	a4,0x20001
1f800650:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800654:	0785                	addi	a5,a5,1
1f800656:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_4;//组4关    
1f80065a:	4791                	li	a5,4
1f80065c:	20001737          	lui	a4,0x20001
1f800660:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800664:	20000737          	lui	a4,0x20000
1f800668:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80066c:	bec9                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
1f80066e:	4709                	li	a4,2
1f800670:	fee795e3          	bne	a5,a4,1f80065a <test_tx_packet+0x58a>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
1f800674:	200007b7          	lui	a5,0x20000
1f800678:	4735                	li	a4,13
1f80067a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80067e:	20001737          	lui	a4,0x20001
1f800682:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800686:	0785                	addi	a5,a5,1
1f800688:	eaf70c23          	sb	a5,-328(a4)
1f80068c:	b7f9                	j	1f80065a <test_tx_packet+0x58a>

1f80068e <main>:

int main(void)
{
1f80068e:	7139                	addi	sp,sp,-64
1f800690:	de06                	sw	ra,60(sp)
1f800692:	dc22                	sw	s0,56(sp)
1f800694:	da26                	sw	s1,52(sp)
    omw_rf_init();
1f800696:	00c010ef          	jal	1f8016a2 <omw_rf_init>

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
1f80069a:	03200613          	li	a2,50
1f80069e:	4581                	li	a1,0
1f8006a0:	00210513          	addi	a0,sp,2
1f8006a4:	52d010ef          	jal	1f8023d0 <memset>
1f8006a8:	03c00793          	li	a5,60
1f8006ac:	00f11023          	sh	a5,0(sp)
1f8006b0:	4405                	li	s0,1
1f8006b2:	008101a3          	sb	s0,3(sp)
1f8006b6:	8e89c7b7          	lui	a5,0x8e89c
1f8006ba:	ed678793          	addi	a5,a5,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
1f8006be:	c23e                	sw	a5,4(sp)
1f8006c0:	4791                	li	a5,4
1f8006c2:	00f10623          	sb	a5,12(sp)
1f8006c6:	02500793          	li	a5,37
1f8006ca:	00f10823          	sb	a5,16(sp)
1f8006ce:	00810923          	sb	s0,18(sp)
1f8006d2:	478d                	li	a5,3
1f8006d4:	00f109a3          	sb	a5,19(sp)
1f8006d8:	005557b7          	lui	a5,0x555
1f8006dc:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
1f8006e0:	ca3e                	sw	a5,20(sp)
1f8006e2:	010007b7          	lui	a5,0x1000
1f8006e6:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
1f8006ea:	cc3e                	sw	a5,24(sp)
        .rx_timeout = 0x5000,
        .fifo_len   = RX_DATA_LEN,
        #endif
    };

    omw_svc_2g4_init(&tmp_rf_cfg);
1f8006ec:	850a                	mv	a0,sp
1f8006ee:	743000ef          	jal	1f801630 <omw_svc_2g4_init>

    omw_rf_set_tx_power(10);   // 0 dbm, int: -25 ~ 12
1f8006f2:	4529                	li	a0,10
1f8006f4:	7a3000ef          	jal	1f801696 <omw_rf_set_tx_power>

    RF_2G4_PrepareStart();
1f8006f8:	443000ef          	jal	1f80133a <RF_2G4_PrepareStart>
    RF_2G4_UpdateDesc_TxPkt();
1f8006fc:	5db000ef          	jal	1f8014d6 <RF_2G4_UpdateDesc_TxPkt>
    RF_2G4_UpdateDesc_RxPkt();
1f800700:	693000ef          	jal	1f801592 <RF_2G4_UpdateDesc_RxPkt>

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;
1f800704:	400807b7          	lui	a5,0x40080
1f800708:	07a00713          	li	a4,122
1f80070c:	00e78023          	sb	a4,0(a5) # 40080000 <__StackTop+0x2007c000>

	#ifdef OMW_2G4_ROLE_SLAVE_NO_SLP
	hc_Timer_init();
1f800710:	2729                	jal	1f800e1a <hc_Timer_init>
    hc_gpio_init();
1f800712:	2541                	jal	1f800d92 <hc_gpio_init>
	printf("start 2g4 data xfer test[tx_no_slp]!\n");
1f800714:	1f802537          	lui	a0,0x1f802
1f800718:	46850513          	addi	a0,a0,1128 # 1f802468 <memset+0x98>
1f80071c:	2535                	jal	1f800d48 <puts>
    omw_svc_2g4_en_whiten_tx(1);
1f80071e:	8522                	mv	a0,s0
1f800720:	00800097          	auipc	ra,0x800
1f800724:	238080e7          	jalr	568(ra) # 20000958 <omw_svc_2g4_en_whiten_tx>
1f800728:	a021                	j	1f800730 <main+0xa2>
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
#else // 芯片亮灯（正逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN15, LOW);
1f80072a:	4581                	li	a1,0
1f80072c:	453d                	li	a0,15
1f80072e:	2a2d                	jal	1f800868 <omw_gpio_set_output>
        omw_timer_it_en(TIMER0, ENABLE);
1f800730:	4585                	li	a1,1
1f800732:	4501                	li	a0,0
1f800734:	246d                	jal	1f8009de <omw_timer_it_en>
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
1f800736:	200017b7          	lui	a5,0x20001
1f80073a:	ebb7c783          	lbu	a5,-325(a5) # 20000ebb <Key_status>
1f80073e:	dbed                	beqz	a5,1f800730 <main+0xa2>
            Key_status = 0;
1f800740:	200017b7          	lui	a5,0x20001
1f800744:	ea078da3          	sb	zero,-325(a5) # 20000ebb <Key_status>
            key_scan();
1f800748:	2725                	jal	1f800e70 <key_scan>
            if (key_is_pressed())
1f80074a:	0c9000ef          	jal	1f801012 <key_is_pressed>
1f80074e:	dd71                	beqz	a0,1f80072a <main+0x9c>
                omw_gpio_set_output(OMW_GPIO_PIN15, HIGH); 
1f800750:	4585                	li	a1,1
1f800752:	453d                	li	a0,15
1f800754:	2a11                	jal	1f800868 <omw_gpio_set_output>
                omw_timer_it_en(TIMER0, DISABLE);
1f800756:	4581                	li	a1,0
1f800758:	4501                	li	a0,0
1f80075a:	2451                	jal	1f8009de <omw_timer_it_en>
                test_tx_packet();
1f80075c:	3a95                	jal	1f8000d0 <test_tx_packet>
                printf("Packet Data: ");
1f80075e:	1f802537          	lui	a0,0x1f802
1f800762:	49050513          	addi	a0,a0,1168 # 1f802490 <memset+0xc0>
1f800766:	2d01                	jal	1f800d76 <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f800768:	20000437          	lui	s0,0x20000
1f80076c:	0c040413          	addi	s0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
1f800770:	01840493          	addi	s1,s0,24
                    printf("%02X ", g_app_rf_pkt_buf[i]); // 打印为两位十六进制
1f800774:	00044583          	lbu	a1,0(s0)
1f800778:	1f802537          	lui	a0,0x1f802
1f80077c:	4a050513          	addi	a0,a0,1184 # 1f8024a0 <memset+0xd0>
1f800780:	2bdd                	jal	1f800d76 <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f800782:	0405                	addi	s0,s0,1
1f800784:	fe9418e3          	bne	s0,s1,1f800774 <main+0xe6>
                printf("\n");
1f800788:	4529                	li	a0,10
1f80078a:	234d                	jal	1f800d2c <putchar>
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
1f80078c:	02600693          	li	a3,38
1f800790:	03e00613          	li	a2,62
1f800794:	45e1                	li	a1,24
1f800796:	20000537          	lui	a0,0x20000
1f80079a:	0c050513          	addi	a0,a0,192 # 200000c0 <g_app_rf_pkt_buf>
1f80079e:	00800097          	auipc	ra,0x800
1f8007a2:	140080e7          	jalr	320(ra) # 200008de <omw_svc_2g4_tx_data>
                while (rf_2g4_mgr.status_WTR == 1)
1f8007a6:	200017b7          	lui	a5,0x20001
1f8007aa:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f8007ae:	0287c703          	lbu	a4,40(a5)
1f8007b2:	4785                	li	a5,1
1f8007b4:	f6f71ee3          	bne	a4,a5,1f800730 <main+0xa2>
1f8007b8:	200017b7          	lui	a5,0x20001
1f8007bc:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f8007c0:	4685                	li	a3,1
  \brief   Wait For Interrupt
  \details Wait For Interrupt is a hint instruction that suspends execution until one of a number of events occurs.
 */
__ALWAYS_STATIC_INLINE void __WFI(void)
{
    __ASM volatile("wfi");
1f8007c2:	10500073          	wfi
1f8007c6:	0287c703          	lbu	a4,40(a5)
1f8007ca:	f6d713e3          	bne	a4,a3,1f800730 <main+0xa2>
1f8007ce:	bfd5                	j	1f8007c2 <main+0x134>

1f8007d0 <omw_uart_send>:

    #ifdef OMW_HAS_SCH
    __disable_irq();
    #endif

    while (pos < len)
1f8007d0:	ce11                	beqz	a2,1f8007ec <omw_uart_send+0x1c>
1f8007d2:	872e                	mv	a4,a1
1f8007d4:	00c586b3          	add	a3,a1,a2
    {
        while (!(uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_TRANS_EMPTY));
1f8007d8:	495c                	lw	a5,20(a0)
1f8007da:	0207f793          	andi	a5,a5,32
1f8007de:	dfed                	beqz	a5,1f8007d8 <omw_uart_send+0x8>

        uart_cfg_addr[OMW_UART_THR] = ptmp[pos++];
1f8007e0:	00074783          	lbu	a5,0(a4)
1f8007e4:	c11c                	sw	a5,0(a0)
    while (pos < len)
1f8007e6:	0705                	addi	a4,a4,1
1f8007e8:	fed718e3          	bne	a4,a3,1f8007d8 <omw_uart_send+0x8>
    }

    #ifdef OMW_HAS_SCH
    __enable_irq();
    #endif
}
1f8007ec:	8082                	ret

1f8007ee <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
1f8007ee:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1f8007f2:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1f8007f4:	9971                	andi	a0,a0,-4
1f8007f6:	400107b7          	lui	a5,0x40010
1f8007fa:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
1f8007fe:	953e                	add	a0,a0,a5
1f800800:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1f800802:	0ff00793          	li	a5,255
1f800806:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
1f80080a:	fff7c793          	not	a5,a5
1f80080e:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
1f800810:	00e595b3          	sll	a1,a1,a4
1f800814:	8ddd                	or	a1,a1,a5

    *(pcfg + wof) = rv;
1f800816:	c10c                	sw	a1,0(a0)

}
1f800818:	8082                	ret

1f80081a <omw_gpio_init>:
}



void omw_gpio_init(OMW_ENUM_GPIO_PIN pin,OMW_ENUM_GPIO_MODE mode,OMW_ENUM_GPIO_DRIVE_STRENTH drive_strenth)
{
1f80081a:	1171                	addi	sp,sp,-4
1f80081c:	c006                	sw	ra,0(sp)
    uint32_t cfg = mode + (drive_strenth<<3);
1f80081e:	060e                	slli	a2,a2,0x3
    omw_gpio_set_func(pin, cfg);
1f800820:	95b2                	add	a1,a1,a2
1f800822:	37f1                	jal	1f8007ee <omw_gpio_set_func>
}
1f800824:	4082                	lw	ra,0(sp)
1f800826:	0111                	addi	sp,sp,4
1f800828:	8082                	ret

1f80082a <omw_gpio_read_input_data>:

uint8_t omw_gpio_read_input_data(OMW_ENUM_GPIO_PIN pin)
{
    uint8_t bitstatus = 0x00;
	uint32_t flag = (0x01 << pin);
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f80082a:	400107b7          	lui	a5,0x40010
1f80082e:	5398                	lw	a4,32(a5)
	uint32_t flag = (0x01 << pin);
1f800830:	4785                	li	a5,1
1f800832:	00a79533          	sll	a0,a5,a0
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f800836:	8d79                	and	a0,a0,a4
    else
    {
        bitstatus = RESET;
    }
  return bitstatus;
}
1f800838:	00a03533          	snez	a0,a0
1f80083c:	8082                	ret

1f80083e <omw_gpio_set_output_en>:
}


void omw_gpio_set_output_en(OMW_ENUM_GPIO_PIN pin,FunctionalState state)
{
	if(state != DISABLE)
1f80083e:	c991                	beqz	a1,1f800852 <omw_gpio_set_output_en+0x14>
		GPIO_INOUT ->GPIO_OE |= (ENABLE <<pin);
1f800840:	40010737          	lui	a4,0x40010
1f800844:	5b14                	lw	a3,48(a4)
1f800846:	4785                	li	a5,1
1f800848:	00a797b3          	sll	a5,a5,a0
1f80084c:	8fd5                	or	a5,a5,a3
1f80084e:	db1c                	sw	a5,48(a4)
1f800850:	8082                	ret
	else
		GPIO_INOUT ->GPIO_OE &= ~(ENABLE <<pin);
1f800852:	40010737          	lui	a4,0x40010
1f800856:	5b14                	lw	a3,48(a4)
1f800858:	4785                	li	a5,1
1f80085a:	00a797b3          	sll	a5,a5,a0
1f80085e:	fff7c793          	not	a5,a5
1f800862:	8ff5                	and	a5,a5,a3
1f800864:	db1c                	sw	a5,48(a4)
}
1f800866:	8082                	ret

1f800868 <omw_gpio_set_output>:

void omw_gpio_set_output(OMW_ENUM_GPIO_PIN pin, lineStatus flag)
{
	if(flag == LOW)
1f800868:	ed81                	bnez	a1,1f800880 <omw_gpio_set_output+0x18>
		
        GPIO_INOUT ->GPIO_O &= ~(HIGH <<pin);
1f80086a:	40010737          	lui	a4,0x40010
1f80086e:	4334                	lw	a3,64(a4)
1f800870:	4785                	li	a5,1
1f800872:	00a79533          	sll	a0,a5,a0
1f800876:	fff54513          	not	a0,a0
1f80087a:	8d75                	and	a0,a0,a3
1f80087c:	c328                	sw	a0,64(a4)
1f80087e:	8082                	ret
	else if (flag == HIGH)
1f800880:	4785                	li	a5,1
1f800882:	00f58663          	beq	a1,a5,1f80088e <omw_gpio_set_output+0x26>
    {
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
    }
    else if (flag == TOGGLE)
1f800886:	4789                	li	a5,2
1f800888:	00f58b63          	beq	a1,a5,1f80089e <omw_gpio_set_output+0x36>
    {
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
    }		
}
1f80088c:	8082                	ret
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
1f80088e:	40010737          	lui	a4,0x40010
1f800892:	4334                	lw	a3,64(a4)
1f800894:	00a797b3          	sll	a5,a5,a0
1f800898:	8fd5                	or	a5,a5,a3
1f80089a:	c33c                	sw	a5,64(a4)
1f80089c:	8082                	ret
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
1f80089e:	40010737          	lui	a4,0x40010
1f8008a2:	4334                	lw	a3,64(a4)
1f8008a4:	4785                	li	a5,1
1f8008a6:	00a797b3          	sll	a5,a5,a0
1f8008aa:	8fb5                	xor	a5,a5,a3
1f8008ac:	c33c                	sw	a5,64(a4)
}
1f8008ae:	8082                	ret

1f8008b0 <omw_timer_struct_init>:

}

void omw_timer_struct_init(TIMER_InitTypeDef *timer_struct)
{
  timer_struct->timer_pwm_en = OMW_TIMER_PWM_DISABLE;
1f8008b0:	00050023          	sb	zero,0(a0)
  timer_struct->timer_pwm0n100_en = OMW_TIMER_PWM0N100_DISABLE;
1f8008b4:	000500a3          	sb	zero,1(a0)
  timer_struct->timer_mode = OMW_TIMER_MODE_FREE_RUNNING;
1f8008b8:	00050123          	sb	zero,2(a0)
  timer_struct->timer_loadcount = 0xffff;
1f8008bc:	57fd                	li	a5,-1
1f8008be:	00f51223          	sh	a5,4(a0)
  timer_struct->timer_loadcount2= 0xffff;
1f8008c2:	00f51323          	sh	a5,6(a0)
  timer_struct->timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;
1f8008c6:	00051423          	sh	zero,8(a0)
  timer_struct->timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;
1f8008ca:	00052623          	sw	zero,12(a0)
}
1f8008ce:	8082                	ret

1f8008d0 <omw_timer_en>:


void omw_timer_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{

	if (NEWSTATE != DISABLE)
1f8008d0:	cd91                	beqz	a1,1f8008ec <omw_timer_en+0x1c>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1f8008d2:	00251793          	slli	a5,a0,0x2
1f8008d6:	97aa                	add	a5,a5,a0
1f8008d8:	078a                	slli	a5,a5,0x2
1f8008da:	41008737          	lui	a4,0x41008
1f8008de:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8008e0:	97ba                	add	a5,a5,a4
1f8008e2:	4398                	lw	a4,0(a5)
1f8008e4:	00176713          	ori	a4,a4,1
1f8008e8:	c398                	sw	a4,0(a5)
1f8008ea:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE ;
1f8008ec:	00251793          	slli	a5,a0,0x2
1f8008f0:	97aa                	add	a5,a5,a0
1f8008f2:	078a                	slli	a5,a5,0x2
1f8008f4:	41008737          	lui	a4,0x41008
1f8008f8:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8008fa:	97ba                	add	a5,a5,a4
1f8008fc:	4398                	lw	a4,0(a5)
1f8008fe:	9b79                	andi	a4,a4,-2
1f800900:	c398                	sw	a4,0(a5)
  }
	
}
1f800902:	8082                	ret

1f800904 <omw_timer_init>:
{
1f800904:	1151                	addi	sp,sp,-12
1f800906:	c406                	sw	ra,8(sp)
1f800908:	c222                	sw	s0,4(sp)
1f80090a:	c026                	sw	s1,0(sp)
1f80090c:	842a                	mv	s0,a0
1f80090e:	84ae                	mv	s1,a1
  omw_timer_en(TIMERx,DISABLE);
1f800910:	4581                	li	a1,0
1f800912:	3f7d                	jal	1f8008d0 <omw_timer_en>
  uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1f800914:	400006b7          	lui	a3,0x40000
1f800918:	5a98                	lw	a4,48(a3)
  clk &= ~(0x3 << (TIMERx * 2));
1f80091a:	00141613          	slli	a2,s0,0x1
1f80091e:	478d                	li	a5,3
1f800920:	00c797b3          	sll	a5,a5,a2
1f800924:	fff7c793          	not	a5,a5
1f800928:	8ff9                	and	a5,a5,a4
  clk |= (timer_struct->timer_clk << (TIMERx * 2));
1f80092a:	0084d703          	lhu	a4,8(s1)
1f80092e:	00c71733          	sll	a4,a4,a2
1f800932:	8fd9                	or	a5,a5,a4
1f800934:	07c2                	slli	a5,a5,0x10
1f800936:	83c1                	srli	a5,a5,0x10
  *(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1f800938:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
  if(timer_struct->timer_clk == OMW_TIMER_CLK_SEL_PLL48M)
1f80093c:	0084d703          	lhu	a4,8(s1)
1f800940:	4789                	li	a5,2
1f800942:	06f70563          	beq	a4,a5,1f8009ac <omw_timer_init+0xa8>
  uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1f800946:	40000637          	lui	a2,0x40000
1f80094a:	5a54                	lw	a3,52(a2)
  divide &= ~(0xf << (TIMERx * 4));
1f80094c:	00241713          	slli	a4,s0,0x2
1f800950:	47bd                	li	a5,15
1f800952:	00e797b3          	sll	a5,a5,a4
1f800956:	fff7c793          	not	a5,a5
1f80095a:	8ff5                	and	a5,a5,a3
  divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
1f80095c:	44d4                	lw	a3,12(s1)
1f80095e:	00e696b3          	sll	a3,a3,a4
1f800962:	8fd5                	or	a5,a5,a3
  *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1f800964:	da5c                	sw	a5,52(a2)
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800966:	943a                	add	s0,s0,a4
1f800968:	040a                	slli	s0,s0,0x2
1f80096a:	410085b7          	lui	a1,0x41008
1f80096e:	00858693          	addi	a3,a1,8 # 41008008 <__StackTop+0x21004008>
1f800972:	96a2                	add	a3,a3,s0
1f800974:	0006c603          	lbu	a2,0(a3)
  tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
1f800978:	0004c783          	lbu	a5,0(s1)
1f80097c:	0014c503          	lbu	a0,1(s1)
1f800980:	8fc9                	or	a5,a5,a0
1f800982:	0024c503          	lbu	a0,2(s1)
1f800986:	8fc9                	or	a5,a5,a0
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800988:	8fd1                	or	a5,a5,a2
1f80098a:	00f68023          	sb	a5,0(a3)
  *(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1f80098e:	942e                	add	s0,s0,a1
1f800990:	0044d783          	lhu	a5,4(s1)
1f800994:	00f41023          	sh	a5,0(s0)
  if(timer_struct->timer_pwm_en == OMW_TIMER_PWM_ENABLE) 
1f800998:	0004c683          	lbu	a3,0(s1)
1f80099c:	47a1                	li	a5,8
1f80099e:	02f68863          	beq	a3,a5,1f8009ce <omw_timer_init+0xca>
}
1f8009a2:	40a2                	lw	ra,8(sp)
1f8009a4:	4412                	lw	s0,4(sp)
1f8009a6:	4482                	lw	s1,0(sp)
1f8009a8:	0131                	addi	sp,sp,12
1f8009aa:	8082                	ret
	  *(volatile uint8_t*)(0x42002000) |= 2;
1f8009ac:	42002737          	lui	a4,0x42002
1f8009b0:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
1f8009b4:	0027e793          	ori	a5,a5,2
1f8009b8:	00f70023          	sb	a5,0(a4)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) &= ~(0X37 << 4);
1f8009bc:	52d8                	lw	a4,36(a3)
1f8009be:	c8f77713          	andi	a4,a4,-881
1f8009c2:	d2d8                	sw	a4,36(a3)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) |= (0X23 << 4);
1f8009c4:	52d8                	lw	a4,36(a3)
1f8009c6:	23076713          	ori	a4,a4,560
1f8009ca:	d2d8                	sw	a4,36(a3)
1f8009cc:	bfad                	j	1f800946 <omw_timer_init+0x42>
      *(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
1f8009ce:	0b058793          	addi	a5,a1,176
1f8009d2:	973e                	add	a4,a4,a5
1f8009d4:	0064d783          	lhu	a5,6(s1)
1f8009d8:	00f71023          	sh	a5,0(a4)
}
1f8009dc:	b7d9                	j	1f8009a2 <omw_timer_init+0x9e>

1f8009de <omw_timer_it_en>:


void omw_timer_it_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{
    
  if (NEWSTATE != DISABLE)
1f8009de:	cd89                	beqz	a1,1f8009f8 <omw_timer_it_en+0x1a>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(OMW_TIMER_INTR_DISABLE);
1f8009e0:	00251793          	slli	a5,a0,0x2
1f8009e4:	97aa                	add	a5,a5,a0
1f8009e6:	078a                	slli	a5,a5,0x2
1f8009e8:	41008737          	lui	a4,0x41008
1f8009ec:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8009ee:	97ba                	add	a5,a5,a4
1f8009f0:	4398                	lw	a4,0(a5)
1f8009f2:	9b6d                	andi	a4,a4,-5
1f8009f4:	c398                	sw	a4,0(a5)
1f8009f6:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (OMW_TIMER_INTR_DISABLE) ;
1f8009f8:	00251793          	slli	a5,a0,0x2
1f8009fc:	97aa                	add	a5,a5,a0
1f8009fe:	078a                	slli	a5,a5,0x2
1f800a00:	41008737          	lui	a4,0x41008
1f800a04:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800a06:	97ba                	add	a5,a5,a4
1f800a08:	4398                	lw	a4,0(a5)
1f800a0a:	00476713          	ori	a4,a4,4
1f800a0e:	c398                	sw	a4,0(a5)
  }
}
1f800a10:	8082                	ret

1f800a12 <omw_timer_it_clr>:
  return bitstatus;
}

void omw_timer_it_clr(void)
{
	*(volatile uint8_t*)(TIMER_BASE + 0xA4);
1f800a12:	410087b7          	lui	a5,0x41008
1f800a16:	0a47c783          	lbu	a5,164(a5) # 410080a4 <__StackTop+0x210040a4>
}
1f800a1a:	8082                	ret

1f800a1c <print_string_to_buf>:

#endif

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
1f800a1c:	02d05a63          	blez	a3,1f800a50 <print_string_to_buf+0x34>
1f800a20:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1f800a22:	0c700313          	li	t1,199
1f800a26:	0005c703          	lbu	a4,0(a1)
1f800a2a:	02e36363          	bltu	t1,a4,1f800a50 <print_string_to_buf+0x34>
		{
			return;
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1f800a2e:	00f602b3          	add	t0,a2,a5
1f800a32:	0002c283          	lbu	t0,0(t0)
1f800a36:	972a                	add	a4,a4,a0
1f800a38:	00570023          	sb	t0,0(a4)

		*uartSndBufUseLen = *uartSndBufUseLen+1;
1f800a3c:	0005c703          	lbu	a4,0(a1)
1f800a40:	0705                	addi	a4,a4,1
1f800a42:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1f800a46:	0785                	addi	a5,a5,1
1f800a48:	0ff7f793          	zext.b	a5,a5
1f800a4c:	fcd7cde3          	blt	a5,a3,1f800a26 <print_string_to_buf+0xa>
	}
}
1f800a50:	8082                	ret

1f800a52 <omw_dbg_print_string_raw>:

void omw_dbg_print_string_raw(const char *format, va_list vaArgP)
{
1f800a52:	f0410113          	addi	sp,sp,-252
1f800a56:	dd86                	sw	ra,248(sp)
1f800a58:	dba2                	sw	s0,244(sp)
1f800a5a:	d9a6                	sw	s1,240(sp)
1f800a5c:	c02a                	sw	a0,0(sp)
1f800a5e:	c22e                	sw	a1,4(sp)
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
1f800a60:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
1f800a64:	c402                	sw	zero,8(sp)

    while(*format)
1f800a66:	a471                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>

        format += ulIdx;

        if(*format == '%')
        {
            format++;
1f800a68:	00140613          	addi	a2,s0,1

            // Set the digit count to zero, and the fill character to space
            // (i.e. to the defaults).
            ulCount = 0;
            cFill = ' ';
1f800a6c:	02000313          	li	t1,32
            ulCount = 0;
1f800a70:	4401                	li	s0,0

        again:
           switch(*format++)
1f800a72:	05500593          	li	a1,85
1f800a76:	00160513          	addi	a0,a2,1 # 40000001 <__StackTop+0x1fffc001>
1f800a7a:	00064703          	lbu	a4,0(a2)
1f800a7e:	fdb70793          	addi	a5,a4,-37
1f800a82:	0ff7f693          	zext.b	a3,a5
1f800a86:	22d5e063          	bltu	a1,a3,1f800ca6 <omw_dbg_print_string_raw+0x254>
1f800a8a:	00269793          	slli	a5,a3,0x2
1f800a8e:	1f8026b7          	lui	a3,0x1f802
1f800a92:	4dc68693          	addi	a3,a3,1244 # 1f8024dc <memset+0x10c>
1f800a96:	97b6                	add	a5,a5,a3
1f800a98:	439c                	lw	a5,0(a5)
1f800a9a:	8782                	jr	a5
                case '6':
                case '7':
                case '8':
                case '9':
                {
                    if((format[-1] == '0') && (ulCount == 0))
1f800a9c:	03000793          	li	a5,48
1f800aa0:	00f70c63          	beq	a4,a5,1f800ab8 <omw_dbg_print_string_raw+0x66>
                    {
                        cFill = '0';
                    }

                    ulCount *= 10;
1f800aa4:	00241793          	slli	a5,s0,0x2
1f800aa8:	97a2                	add	a5,a5,s0
1f800aaa:	0786                	slli	a5,a5,0x1
1f800aac:	fd078793          	addi	a5,a5,-48
                    ulCount += format[-1] - '0';
1f800ab0:	00f70433          	add	s0,a4,a5
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800ab4:	862a                	mv	a2,a0
1f800ab6:	b7c1                	j	1f800a76 <omw_dbg_print_string_raw+0x24>
                    if((format[-1] == '0') && (ulCount == 0))
1f800ab8:	f475                	bnez	s0,1f800aa4 <omw_dbg_print_string_raw+0x52>
                        cFill = '0';
1f800aba:	833a                	mv	t1,a4
1f800abc:	b7e5                	j	1f800aa4 <omw_dbg_print_string_raw+0x52>
                    goto again;
                }

                case 'c':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800abe:	c02a                	sw	a0,0(sp)
1f800ac0:	4792                	lw	a5,4(sp)
1f800ac2:	00478413          	addi	s0,a5,4
1f800ac6:	439c                	lw	a5,0(a5)
1f800ac8:	d7be                	sw	a5,236(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1f800aca:	4685                	li	a3,1
1f800acc:	11f0                	addi	a2,sp,236
1f800ace:	01310593          	addi	a1,sp,19
1f800ad2:	0848                	addi	a0,sp,20
1f800ad4:	37a1                	jal	1f800a1c <print_string_to_buf>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ad6:	c222                	sw	s0,4(sp)
                    break;
1f800ad8:	ac29                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>
                }

                case 'd':
                case 'z':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ada:	c02a                	sw	a0,0(sp)
1f800adc:	4712                	lw	a4,4(sp)
1f800ade:	00470793          	addi	a5,a4,4
1f800ae2:	430c                	lw	a1,0(a4)
                    ulPos = 0;

                    if((long)ulValue < 0)
1f800ae4:	0005c663          	bltz	a1,1f800af0 <omw_dbg_print_string_raw+0x9e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ae8:	d7ae                	sw	a1,236(sp)
1f800aea:	c23e                	sw	a5,4(sp)
                    else
                    {
                        ulNeg = 0;
                    }

                    ulBase = 10;
1f800aec:	4729                	li	a4,10
1f800aee:	a049                	j	1f800b70 <omw_dbg_print_string_raw+0x11e>
                        ulValue = -(long)ulValue;
1f800af0:	40b005b3          	neg	a1,a1
1f800af4:	d7ae                	sw	a1,236(sp)
                    ulNeg = 0;
                     HexFormat='x';

        convert:
                    for(ulIdx = 1;
                        (((ulIdx * ulBase) <= ulValue) &&
1f800af6:	4625                	li	a2,9
                    ulValue = va_arg(vaArgP, unsigned long);
1f800af8:	c23e                	sw	a5,4(sp)
                        ulNeg = 1;
1f800afa:	4685                	li	a3,1
                    ulBase = 10;
1f800afc:	4729                	li	a4,10
                    for(ulIdx = 1;
1f800afe:	87b6                	mv	a5,a3
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b00:	06b66c63          	bltu	a2,a1,1f800b78 <omw_dbg_print_string_raw+0x126>
1f800b04:	a0c1                	j	1f800bc4 <omw_dbg_print_string_raw+0x172>
                    pcStr = va_arg(vaArgP, char *);
1f800b06:	c02a                	sw	a0,0(sp)
1f800b08:	4792                	lw	a5,4(sp)
1f800b0a:	00478713          	addi	a4,a5,4
1f800b0e:	c63a                	sw	a4,12(sp)
1f800b10:	4390                	lw	a2,0(a5)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800b12:	00064783          	lbu	a5,0(a2)
1f800b16:	c3b9                	beqz	a5,1f800b5c <omw_dbg_print_string_raw+0x10a>
1f800b18:	4481                	li	s1,0
1f800b1a:	0485                	addi	s1,s1,1
1f800b1c:	009607b3          	add	a5,a2,s1
1f800b20:	0007c783          	lbu	a5,0(a5)
1f800b24:	fbfd                	bnez	a5,1f800b1a <omw_dbg_print_string_raw+0xc8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
1f800b26:	86a6                	mv	a3,s1
1f800b28:	01310593          	addi	a1,sp,19
1f800b2c:	0848                	addi	a0,sp,20
1f800b2e:	35fd                	jal	1f800a1c <print_string_to_buf>
                    pcStr = va_arg(vaArgP, char *);
1f800b30:	47b2                	lw	a5,12(sp)
1f800b32:	c23e                	sw	a5,4(sp)
                    if(ulCount > ulIdx)
1f800b34:	1a84ff63          	bgeu	s1,s0,1f800cf2 <omw_dbg_print_string_raw+0x2a0>
                        ulCount -= ulIdx;
1f800b38:	147d                	addi	s0,s0,-1
                        while(ulCount--)
1f800b3a:	8c05                	sub	s0,s0,s1
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
1f800b3c:	4685                	li	a3,1
1f800b3e:	1f802637          	lui	a2,0x1f802
1f800b42:	49c60613          	addi	a2,a2,1180 # 1f80249c <memset+0xcc>
1f800b46:	01310593          	addi	a1,sp,19
1f800b4a:	0848                	addi	a0,sp,20
1f800b4c:	3dc1                	jal	1f800a1c <print_string_to_buf>
                        while(ulCount--)
1f800b4e:	147d                	addi	s0,s0,-1
1f800b50:	57fd                	li	a5,-1
1f800b52:	fef415e3          	bne	s0,a5,1f800b3c <omw_dbg_print_string_raw+0xea>
                    pcStr = va_arg(vaArgP, char *);
1f800b56:	47b2                	lw	a5,12(sp)
1f800b58:	c23e                	sw	a5,4(sp)
1f800b5a:	aa61                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800b5c:	4481                	li	s1,0
1f800b5e:	b7e1                	j	1f800b26 <omw_dbg_print_string_raw+0xd4>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800b60:	c02a                	sw	a0,0(sp)
1f800b62:	4712                	lw	a4,4(sp)
1f800b64:	431c                	lw	a5,0(a4)
1f800b66:	d7be                	sw	a5,236(sp)
1f800b68:	00470793          	addi	a5,a4,4
1f800b6c:	c23e                	sw	a5,4(sp)
                    ulBase = 10;
1f800b6e:	4729                	li	a4,10
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b70:	55be                	lw	a1,236(sp)
1f800b72:	16e5e163          	bltu	a1,a4,1f800cd4 <omw_dbg_print_string_raw+0x282>
1f800b76:	4681                	li	a3,0
1f800b78:	87ba                	mv	a5,a4
                    for(ulIdx = 1;
1f800b7a:	4505                	li	a0,1
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
1f800b7c:	02e7d633          	divu	a2,a5,a4
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b80:	04a61063          	bne	a2,a0,1f800bc0 <omw_dbg_print_string_raw+0x16e>
                        ulIdx *= ulBase, ulCount--)
1f800b84:	147d                	addi	s0,s0,-1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b86:	02e78633          	mul	a2,a5,a4
1f800b8a:	853e                	mv	a0,a5
1f800b8c:	02c5eb63          	bltu	a1,a2,1f800bc2 <omw_dbg_print_string_raw+0x170>
1f800b90:	87b2                	mv	a5,a2
1f800b92:	b7ed                	j	1f800b7c <omw_dbg_print_string_raw+0x12a>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800b94:	c02a                	sw	a0,0(sp)
1f800b96:	4692                	lw	a3,4(sp)
1f800b98:	429c                	lw	a5,0(a3)
1f800b9a:	d7be                	sw	a5,236(sp)
1f800b9c:	00468793          	addi	a5,a3,4
1f800ba0:	c23e                	sw	a5,4(sp)
                    HexFormat='X';
1f800ba2:	c43a                	sw	a4,8(sp)
                    ulBase = 16;
1f800ba4:	4741                	li	a4,16
                    goto convert;
1f800ba6:	b7e9                	j	1f800b70 <omw_dbg_print_string_raw+0x11e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ba8:	c02a                	sw	a0,0(sp)
1f800baa:	4712                	lw	a4,4(sp)
1f800bac:	431c                	lw	a5,0(a4)
1f800bae:	d7be                	sw	a5,236(sp)
1f800bb0:	00470793          	addi	a5,a4,4
1f800bb4:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
1f800bb6:	07800793          	li	a5,120
1f800bba:	c43e                	sw	a5,8(sp)
                    ulBase = 16;
1f800bbc:	4741                	li	a4,16
1f800bbe:	bf4d                	j	1f800b70 <omw_dbg_print_string_raw+0x11e>
1f800bc0:	87aa                	mv	a5,a0
                    {
                    }

                    if(ulNeg)
1f800bc2:	c29d                	beqz	a3,1f800be8 <omw_dbg_print_string_raw+0x196>
                    {
                        ulCount--;
1f800bc4:	fff40693          	addi	a3,s0,-1
                    }

                    if(ulNeg && (cFill == '0'))
1f800bc8:	03000613          	li	a2,48
1f800bcc:	00c30863          	beq	t1,a2,1f800bdc <omw_dbg_print_string_raw+0x18a>
                    {
                        pcBuf[ulPos++] = '-';
                        ulNeg = 0;
                    }

                    if((ulCount > 1) && (ulCount < 16))
1f800bd0:	1475                	addi	s0,s0,-3
1f800bd2:	4635                	li	a2,13
1f800bd4:	06867963          	bgeu	a2,s0,1f800c46 <omw_dbg_print_string_raw+0x1f4>
1f800bd8:	4601                	li	a2,0
1f800bda:	a82d                	j	1f800c14 <omw_dbg_print_string_raw+0x1c2>
                        pcBuf[ulPos++] = '-';
1f800bdc:	02d00613          	li	a2,45
1f800be0:	0cc10e23          	sb	a2,220(sp)
                        ulCount--;
1f800be4:	8436                	mv	s0,a3
                        pcBuf[ulPos++] = '-';
1f800be6:	4685                	li	a3,1
                    if((ulCount > 1) && (ulCount < 16))
1f800be8:	ffe40613          	addi	a2,s0,-2
1f800bec:	4535                	li	a0,13
1f800bee:	02c56d63          	bltu	a0,a2,1f800c28 <omw_dbg_print_string_raw+0x1d6>
1f800bf2:	4281                	li	t0,0
                    {
                        for(ulCount--; ulCount; ulCount--)
1f800bf4:	09f0                	addi	a2,sp,220
1f800bf6:	9636                	add	a2,a2,a3
1f800bf8:	0db10513          	addi	a0,sp,219
1f800bfc:	9536                	add	a0,a0,a3
1f800bfe:	9522                	add	a0,a0,s0
                        {
                            pcBuf[ulPos++] = cFill;
1f800c00:	00660023          	sb	t1,0(a2)
                        for(ulCount--; ulCount; ulCount--)
1f800c04:	0605                	addi	a2,a2,1
1f800c06:	fea61de3          	bne	a2,a0,1f800c00 <omw_dbg_print_string_raw+0x1ae>
1f800c0a:	00868633          	add	a2,a3,s0
1f800c0e:	167d                	addi	a2,a2,-1
                        }
                    }

                    if(ulNeg)
1f800c10:	02028f63          	beqz	t0,1f800c4e <omw_dbg_print_string_raw+0x1fc>
                    {
                        pcBuf[ulPos++] = '-';
1f800c14:	00160693          	addi	a3,a2,1
1f800c18:	0e060613          	addi	a2,a2,224
1f800c1c:	0808                	addi	a0,sp,16
1f800c1e:	962a                	add	a2,a2,a0
1f800c20:	02d00513          	li	a0,45
1f800c24:	fea60623          	sb	a0,-20(a2)
                    }

                    for(; ulIdx; ulIdx /= ulBase)
1f800c28:	c3b5                	beqz	a5,1f800c8c <omw_dbg_print_string_raw+0x23a>
1f800c2a:	0685                	addi	a3,a3,1
                    {
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c2c:	07800313          	li	t1,120
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800c30:	1f8022b7          	lui	t0,0x1f802
1f800c34:	4bc28293          	addi	t0,t0,1212 # 1f8024bc <memset+0xec>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c38:	1f8023b7          	lui	t2,0x1f802
1f800c3c:	4a838393          	addi	t2,t2,1192 # 1f8024a8 <memset+0xd8>
1f800c40:	09e8                	addi	a0,sp,220
1f800c42:	4422                	lw	s0,8(sp)
1f800c44:	a815                	j	1f800c78 <omw_dbg_print_string_raw+0x226>
                        ulCount--;
1f800c46:	8436                	mv	s0,a3
                    if((ulCount > 1) && (ulCount < 16))
1f800c48:	4285                	li	t0,1
1f800c4a:	4681                	li	a3,0
1f800c4c:	b765                	j	1f800bf4 <omw_dbg_print_string_raw+0x1a2>
1f800c4e:	86b2                	mv	a3,a2
1f800c50:	bfe1                	j	1f800c28 <omw_dbg_print_string_raw+0x1d6>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c52:	02f5d633          	divu	a2,a1,a5
1f800c56:	02e67633          	remu	a2,a2,a4
1f800c5a:	961e                	add	a2,a2,t2
1f800c5c:	00064483          	lbu	s1,0(a2)
1f800c60:	00d50633          	add	a2,a0,a3
1f800c64:	fe960fa3          	sb	s1,-1(a2)
                    for(; ulIdx; ulIdx /= ulBase)
1f800c68:	02e7d4b3          	divu	s1,a5,a4
1f800c6c:	00168613          	addi	a2,a3,1
1f800c70:	00e7ee63          	bltu	a5,a4,1f800c8c <omw_dbg_print_string_raw+0x23a>
1f800c74:	86b2                	mv	a3,a2
1f800c76:	87a6                	mv	a5,s1
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c78:	fc640de3          	beq	s0,t1,1f800c52 <omw_dbg_print_string_raw+0x200>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800c7c:	02f5d633          	divu	a2,a1,a5
1f800c80:	02e67633          	remu	a2,a2,a4
1f800c84:	9616                	add	a2,a2,t0
1f800c86:	00064483          	lbu	s1,0(a2)
1f800c8a:	bfd9                	j	1f800c60 <omw_dbg_print_string_raw+0x20e>
                    }

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
1f800c8c:	09f0                	addi	a2,sp,220
1f800c8e:	01310593          	addi	a1,sp,19
1f800c92:	0848                	addi	a0,sp,20
1f800c94:	3361                	jal	1f800a1c <print_string_to_buf>
                    break;
1f800c96:	a8b1                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>
                }

                case '%':
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1f800c98:	c02a                	sw	a0,0(sp)
1f800c9a:	4685                	li	a3,1
1f800c9c:	01310593          	addi	a1,sp,19
1f800ca0:	0848                	addi	a0,sp,20
1f800ca2:	3bad                	jal	1f800a1c <print_string_to_buf>
                    break;
1f800ca4:	a0b9                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>
                    goto again;
                }

                default:
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
1f800ca6:	c02a                	sw	a0,0(sp)
1f800ca8:	4695                	li	a3,5
1f800caa:	1f802637          	lui	a2,0x1f802
1f800cae:	4d060613          	addi	a2,a2,1232 # 1f8024d0 <memset+0x100>
1f800cb2:	01310593          	addi	a1,sp,19
1f800cb6:	0848                	addi	a0,sp,20
1f800cb8:	3395                	jal	1f800a1c <print_string_to_buf>
                    break;
1f800cba:	a825                	j	1f800cf2 <omw_dbg_print_string_raw+0x2a0>
        }//if
    }//while

    // Send packet
#if defined(DEBUG_STRING_NO_PROTOCOL) || defined(FUNCTION_CONTROL_DEBUG_PRINTF_ONLY_ENABLE)
    omw_uart_send(OMW_LOG_UART, uart_tx_buff, uart_tx_local_ptr);
1f800cbc:	01314603          	lbu	a2,19(sp)
1f800cc0:	084c                	addi	a1,sp,20
1f800cc2:	41001537          	lui	a0,0x41001
1f800cc6:	3629                	jal	1f8007d0 <omw_uart_send>
#else
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}
1f800cc8:	50ee                	lw	ra,248(sp)
1f800cca:	545e                	lw	s0,244(sp)
1f800ccc:	54ce                	lw	s1,240(sp)
1f800cce:	0fc10113          	addi	sp,sp,252
1f800cd2:	8082                	ret
                    for(ulIdx = 1;
1f800cd4:	4785                	li	a5,1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800cd6:	4681                	li	a3,0
1f800cd8:	bf01                	j	1f800be8 <omw_dbg_print_string_raw+0x196>
        if(ulIdx>0)
1f800cda:	d80687e3          	beqz	a3,1f800a68 <omw_dbg_print_string_raw+0x16>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1f800cde:	4602                	lw	a2,0(sp)
1f800ce0:	01310593          	addi	a1,sp,19
1f800ce4:	0848                	addi	a0,sp,20
1f800ce6:	3b1d                	jal	1f800a1c <print_string_to_buf>
        if(*format == '%')
1f800ce8:	02500793          	li	a5,37
1f800cec:	d6f48ee3          	beq	s1,a5,1f800a68 <omw_dbg_print_string_raw+0x16>
        format += ulIdx;
1f800cf0:	c022                	sw	s0,0(sp)
    while(*format)
1f800cf2:	4402                	lw	s0,0(sp)
1f800cf4:	00044703          	lbu	a4,0(s0)
1f800cf8:	d371                	beqz	a4,1f800cbc <omw_dbg_print_string_raw+0x26a>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800cfa:	02500613          	li	a2,37
1f800cfe:	4681                	li	a3,0
1f800d00:	87b2                	mv	a5,a2
1f800d02:	d6c703e3          	beq	a4,a2,1f800a68 <omw_dbg_print_string_raw+0x16>
1f800d06:	0685                	addi	a3,a3,1
1f800d08:	0405                	addi	s0,s0,1
1f800d0a:	00044483          	lbu	s1,0(s0)
1f800d0e:	fcf486e3          	beq	s1,a5,1f800cda <omw_dbg_print_string_raw+0x288>
1f800d12:	f8f5                	bnez	s1,1f800d06 <omw_dbg_print_string_raw+0x2b4>
        if(ulIdx>0)
1f800d14:	def1                	beqz	a3,1f800cf0 <omw_dbg_print_string_raw+0x29e>
1f800d16:	b7e1                	j	1f800cde <omw_dbg_print_string_raw+0x28c>

1f800d18 <strlen>:
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
}

size_t strlen(const char * str)
{
1f800d18:	86aa                	mv	a3,a0
    int c = 0;

    while(str[c++] != '\0');
1f800d1a:	4781                	li	a5,0
1f800d1c:	853e                	mv	a0,a5
1f800d1e:	0785                	addi	a5,a5,1
1f800d20:	00f68733          	add	a4,a3,a5
1f800d24:	fff74703          	lbu	a4,-1(a4)
1f800d28:	fb75                	bnez	a4,1f800d1c <strlen+0x4>

    return (c - 1);
}
1f800d2a:	8082                	ret

1f800d2c <putchar>:

int putchar(int ch)
{
1f800d2c:	1161                	addi	sp,sp,-8
1f800d2e:	c206                	sw	ra,4(sp)
    int8_t u8_ch = ch;
1f800d30:	00a101a3          	sb	a0,3(sp)
    omw_uart_send(OMW_LOG_UART, &u8_ch, 1);
1f800d34:	4605                	li	a2,1
1f800d36:	00310593          	addi	a1,sp,3
1f800d3a:	41001537          	lui	a0,0x41001
1f800d3e:	3c49                	jal	1f8007d0 <omw_uart_send>

    return 0;
}
1f800d40:	4501                	li	a0,0
1f800d42:	4092                	lw	ra,4(sp)
1f800d44:	0121                	addi	sp,sp,8
1f800d46:	8082                	ret

1f800d48 <puts>:

int puts(const char * str)
{
1f800d48:	1161                	addi	sp,sp,-8
1f800d4a:	c206                	sw	ra,4(sp)
1f800d4c:	c022                	sw	s0,0(sp)
1f800d4e:	842a                	mv	s0,a0
	omw_uart_send(OMW_LOG_UART, (void *)str, strlen(str));
1f800d50:	37e1                	jal	1f800d18 <strlen>
1f800d52:	862a                	mv	a2,a0
1f800d54:	85a2                	mv	a1,s0
1f800d56:	41001537          	lui	a0,0x41001
1f800d5a:	3c9d                	jal	1f8007d0 <omw_uart_send>
    omw_uart_send(OMW_LOG_UART, "\n", 1);
1f800d5c:	4605                	li	a2,1
1f800d5e:	1f8025b7          	lui	a1,0x1f802
1f800d62:	4d858593          	addi	a1,a1,1240 # 1f8024d8 <memset+0x108>
1f800d66:	41001537          	lui	a0,0x41001
1f800d6a:	349d                	jal	1f8007d0 <omw_uart_send>

    return 0;
}
1f800d6c:	4501                	li	a0,0
1f800d6e:	4092                	lw	ra,4(sp)
1f800d70:	4402                	lw	s0,0(sp)
1f800d72:	0121                	addi	sp,sp,8
1f800d74:	8082                	ret

1f800d76 <printf>:

int printf(const char *format, ...)
{
1f800d76:	1111                	addi	sp,sp,-28
1f800d78:	c206                	sw	ra,4(sp)
1f800d7a:	c42e                	sw	a1,8(sp)
1f800d7c:	c632                	sw	a2,12(sp)
1f800d7e:	c836                	sw	a3,16(sp)
1f800d80:	ca3a                	sw	a4,20(sp)
1f800d82:	cc3e                	sw	a5,24(sp)
	va_list ap;

	va_start(ap, format);
1f800d84:	002c                	addi	a1,sp,8
1f800d86:	c02e                	sw	a1,0(sp)

    omw_dbg_print_string_raw(format, ap);
1f800d88:	31e9                	jal	1f800a52 <omw_dbg_print_string_raw>

    va_end(ap);

    return 0;
}
1f800d8a:	4501                	li	a0,0
1f800d8c:	4092                	lw	ra,4(sp)
1f800d8e:	0171                	addi	sp,sp,28
1f800d90:	8082                	ret

1f800d92 <hc_gpio_init>:
#define NVIC_SetPriority(IRQn, priority) csi_vic_set_prio(IRQn, priority)

uint8_t Key_num[4] = {0};

void hc_gpio_init(void)
{
1f800d92:	1171                	addi	sp,sp,-4
1f800d94:	c006                	sw	ra,0(sp)
	omw_gpio_init(OMW_GPIO_PIN5, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);

#else // 芯片
//设置列IO的输出使能，10，11，12，14
	omw_gpio_set_output_en(OMW_GPIO_PIN10, ENABLE);
1f800d96:	4585                	li	a1,1
1f800d98:	4529                	li	a0,10
1f800d9a:	3455                	jal	1f80083e <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN11, ENABLE);
1f800d9c:	4585                	li	a1,1
1f800d9e:	452d                	li	a0,11
1f800da0:	3c79                	jal	1f80083e <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN12, ENABLE);
1f800da2:	4585                	li	a1,1
1f800da4:	4531                	li	a0,12
1f800da6:	3c61                	jal	1f80083e <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN14, ENABLE);
1f800da8:	4585                	li	a1,1
1f800daa:	4539                	li	a0,14
1f800dac:	3c49                	jal	1f80083e <omw_gpio_set_output_en>
	// 使能LED的IO
	omw_gpio_set_output_en(OMW_GPIO_PIN15, ENABLE);
1f800dae:	4585                	li	a1,1
1f800db0:	453d                	li	a0,15
1f800db2:	3471                	jal	1f80083e <omw_gpio_set_output_en>
	// 设置0、1、2为输入上拉高电平
	omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800db4:	4601                	li	a2,0
1f800db6:	02000593          	li	a1,32
1f800dba:	4501                	li	a0,0
1f800dbc:	3cb9                	jal	1f80081a <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800dbe:	4601                	li	a2,0
1f800dc0:	02000593          	li	a1,32
1f800dc4:	4505                	li	a0,1
1f800dc6:	3c91                	jal	1f80081a <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800dc8:	4601                	li	a2,0
1f800dca:	02000593          	li	a1,32
1f800dce:	4509                	li	a0,2
1f800dd0:	34a9                	jal	1f80081a <omw_gpio_init>
#endif
}
1f800dd2:	4082                	lw	ra,0(sp)
1f800dd4:	0111                	addi	sp,sp,4
1f800dd6:	8082                	ret

1f800dd8 <hc_irq_init>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1f800dd8:	e08007b7          	lui	a5,0xe0800
1f800ddc:	43dc                	lw	a5,4(a5)
1f800dde:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800de0:	8bbd                	andi	a5,a5,15
1f800de2:	4621                	li	a2,8
1f800de4:	8e1d                	sub	a2,a2,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800de6:	e08016b7          	lui	a3,0xe0801
1f800dea:	0a36c783          	lbu	a5,163(a3) # e08010a3 <__StackTop+0xc07fd0a3>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800dee:	0ff00713          	li	a4,255
1f800df2:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800df6:	fff74713          	not	a4,a4
1f800dfa:	8ff9                	and	a5,a5,a4
1f800dfc:	4711                	li	a4,4
1f800dfe:	00c71733          	sll	a4,a4,a2
1f800e02:	8fd9                	or	a5,a5,a4
1f800e04:	0ff7f793          	zext.b	a5,a5
1f800e08:	0af681a3          	sb	a5,163(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1f800e0c:	0a16c783          	lbu	a5,161(a3)
1f800e10:	0017e793          	ori	a5,a5,1
1f800e14:	0af680a3          	sb	a5,161(a3)

void hc_irq_init(void)
{
	NVIC_SetPriority(TIMER0_IRQn,IRQ_CRITICAL_PRIORITY);
	NVIC_EnableIRQ(TIMER0_IRQn);								//总中断开启  
}
1f800e18:	8082                	ret

1f800e1a <hc_Timer_init>:

void hc_Timer_init(void)
{
1f800e1a:	1121                	addi	sp,sp,-24
1f800e1c:	ca06                	sw	ra,20(sp)
1f800e1e:	c822                	sw	s0,16(sp)
	num_timer1 = 0;
1f800e20:	200017b7          	lui	a5,0x20001
1f800e24:	ea078ea3          	sb	zero,-323(a5) # 20000ebd <num_timer1>
	num_timer2 = 0;
1f800e28:	200017b7          	lui	a5,0x20001
1f800e2c:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
	
	hc_irq_init();
1f800e30:	3765                	jal	1f800dd8 <hc_irq_init>
		
	TIMER_InitTypeDef timer_struct_0;
	omw_timer_struct_init(&timer_struct_0);
1f800e32:	850a                	mv	a0,sp
1f800e34:	3cb5                	jal	1f8008b0 <omw_timer_struct_init>
	timer_struct_0.timer_mode = OMW_TIMER_MODE_USER_DEFINED;	//自由定义count数值，free_mode模式下，计数器数值最大为65535
1f800e36:	4789                	li	a5,2
1f800e38:	00f10123          	sb	a5,2(sp)
	timer_struct_0.timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;	//时钟分频，默认二分频
1f800e3c:	c602                	sw	zero,12(sp)
	timer_struct_0.timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;		//时钟选择
1f800e3e:	00011423          	sh	zero,8(sp)
	timer_struct_0.timer_loadcount = 6000;						//定义count数值，当前设定下以12M时钟计数自减,0.5ms进入中断一次
1f800e42:	6785                	lui	a5,0x1
1f800e44:	77078793          	addi	a5,a5,1904 # 1770 <__STACK_SIZE+0x1470>
1f800e48:	00f11223          	sh	a5,4(sp)
	timer_struct_0.timer_pwm_en = OMW_TIMER_PWM_DISABLE;		//PWM使能位
1f800e4c:	00010023          	sb	zero,0(sp)
	omw_timer_en(TIMER0,DISABLE);
1f800e50:	4581                	li	a1,0
1f800e52:	4501                	li	a0,0
1f800e54:	3cb5                	jal	1f8008d0 <omw_timer_en>
	omw_timer_init(TIMER0,&timer_struct_0);
1f800e56:	858a                	mv	a1,sp
1f800e58:	4501                	li	a0,0
1f800e5a:	346d                	jal	1f800904 <omw_timer_init>
	omw_timer_it_en(TIMER0,ENABLE);
1f800e5c:	4585                	li	a1,1
1f800e5e:	4501                	li	a0,0
1f800e60:	3ebd                	jal	1f8009de <omw_timer_it_en>
	omw_timer_en(TIMER0,ENABLE);
1f800e62:	4585                	li	a1,1
1f800e64:	4501                	li	a0,0
1f800e66:	34ad                	jal	1f8008d0 <omw_timer_en>
}
1f800e68:	40d2                	lw	ra,20(sp)
1f800e6a:	4442                	lw	s0,16(sp)
1f800e6c:	0161                	addi	sp,sp,24
1f800e6e:	8082                	ret

1f800e70 <key_scan>:
// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
1f800e70:	1151                	addi	sp,sp,-12
1f800e72:	c406                	sw	ra,8(sp)
1f800e74:	c222                	sw	s0,4(sp)
1f800e76:	c026                	sw	s1,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN10, HIGH);
1f800e78:	4585                	li	a1,1
1f800e7a:	4529                	li	a0,10
1f800e7c:	32f5                	jal	1f800868 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN11, HIGH);
1f800e7e:	4585                	li	a1,1
1f800e80:	452d                	li	a0,11
1f800e82:	32dd                	jal	1f800868 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN12, HIGH);
1f800e84:	4585                	li	a1,1
1f800e86:	4531                	li	a0,12
1f800e88:	32c5                	jal	1f800868 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN14, HIGH);
1f800e8a:	4585                	li	a1,1
1f800e8c:	4539                	li	a0,14
1f800e8e:	3ae9                	jal	1f800868 <omw_gpio_set_output>
    if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800e90:	4501                	li	a0,0
1f800e92:	3a61                	jal	1f80082a <omw_gpio_read_input_data>
1f800e94:	84aa                	mv	s1,a0
1f800e96:	00153413          	seqz	s0,a0
1f800e9a:	0432                	slli	s0,s0,0xc
    if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800e9c:	4505                	li	a0,1
1f800e9e:	3271                	jal	1f80082a <omw_gpio_read_input_data>
1f800ea0:	ed0d                	bnez	a0,1f800eda <key_scan+0x6a>
        key_value |= KEY_S14;
1f800ea2:	6709                	lui	a4,0x2
1f800ea4:	8f41                	or	a4,a4,s0
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ea6:	20001637          	lui	a2,0x20001
1f800eaa:	ec062783          	lw	a5,-320(a2) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800eae:	200016b7          	lui	a3,0x20001
1f800eb2:	ec468693          	addi	a3,a3,-316 # 20000ec4 <g_key_scan_value>
1f800eb6:	c29c                	sw	a5,0(a3)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800eb8:	00f745b3          	xor	a1,a4,a5
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800ebc:	c2cc                	sw	a1,4(a3)
    last_key_value_temp = key_value_temp;
1f800ebe:	ece62023          	sw	a4,-320(a2)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800ec2:	02f70f63          	beq	a4,a5,1f800f00 <key_scan+0x90>
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
1f800ec6:	4701                	li	a4,0
1f800ec8:	200017b7          	lui	a5,0x20001
1f800ecc:	ece79623          	sh	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
    }
}
1f800ed0:	40a2                	lw	ra,8(sp)
1f800ed2:	4412                	lw	s0,4(sp)
1f800ed4:	4482                	lw	s1,0(sp)
1f800ed6:	0131                	addi	sp,sp,12
1f800ed8:	8082                	ret
    if (key_value == KEY_NONE)
1f800eda:	ec8d                	bnez	s1,1f800f14 <key_scan+0xa4>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800edc:	200016b7          	lui	a3,0x20001
1f800ee0:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800ee4:	20001737          	lui	a4,0x20001
1f800ee8:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
1f800eec:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800eee:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800ef2:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f800ef4:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800ef8:	00878663          	beq	a5,s0,1f800f04 <key_scan+0x94>
        g_key_scan_value.pressed_cnt = 0;
1f800efc:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800efe:	f469                	bnez	s0,1f800ec8 <key_scan+0x58>
        g_key_scan_value.pressed_cnt = 0;
1f800f00:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800f02:	d3f9                	beqz	a5,1f800ec8 <key_scan+0x58>
        g_key_scan_value.pressed_cnt++;
1f800f04:	200017b7          	lui	a5,0x20001
1f800f08:	ecc7d703          	lhu	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800f0c:	0705                	addi	a4,a4,1
1f800f0e:	0742                	slli	a4,a4,0x10
1f800f10:	8341                	srli	a4,a4,0x10
1f800f12:	bf5d                	j	1f800ec8 <key_scan+0x58>
        omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800f14:	4581                	li	a1,0
1f800f16:	4529                	li	a0,10
1f800f18:	3a81                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800f1a:	4585                	li	a1,1
1f800f1c:	452d                	li	a0,11
1f800f1e:	32a9                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800f20:	4585                	li	a1,1
1f800f22:	4531                	li	a0,12
1f800f24:	3291                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f26:	4585                	li	a1,1
1f800f28:	4539                	li	a0,14
1f800f2a:	3a3d                	jal	1f800868 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f2c:	4501                	li	a0,0
1f800f2e:	38f5                	jal	1f80082a <omw_gpio_read_input_data>
1f800f30:	00153413          	seqz	s0,a0
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800f34:	4505                	li	a0,1
1f800f36:	38d5                	jal	1f80082a <omw_gpio_read_input_data>
1f800f38:	e119                	bnez	a0,1f800f3e <key_scan+0xce>
            key_value |= KEY_S5;
1f800f3a:	01046413          	ori	s0,s0,16
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800f3e:	4509                	li	a0,2
1f800f40:	30ed                	jal	1f80082a <omw_gpio_read_input_data>
1f800f42:	e119                	bnez	a0,1f800f48 <key_scan+0xd8>
            key_value |= KEY_S9;
1f800f44:	10046413          	ori	s0,s0,256
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800f48:	4585                	li	a1,1
1f800f4a:	4529                	li	a0,10
1f800f4c:	3a31                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800f4e:	4581                	li	a1,0
1f800f50:	452d                	li	a0,11
1f800f52:	3a19                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800f54:	4585                	li	a1,1
1f800f56:	4531                	li	a0,12
1f800f58:	3a01                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f5a:	4585                	li	a1,1
1f800f5c:	4539                	li	a0,14
1f800f5e:	3229                	jal	1f800868 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f60:	4501                	li	a0,0
1f800f62:	30e1                	jal	1f80082a <omw_gpio_read_input_data>
1f800f64:	e119                	bnez	a0,1f800f6a <key_scan+0xfa>
            key_value |= KEY_S2;
1f800f66:	00246413          	ori	s0,s0,2
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800f6a:	4505                	li	a0,1
1f800f6c:	387d                	jal	1f80082a <omw_gpio_read_input_data>
1f800f6e:	e119                	bnez	a0,1f800f74 <key_scan+0x104>
            key_value |= KEY_S6;
1f800f70:	02046413          	ori	s0,s0,32
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800f74:	4509                	li	a0,2
1f800f76:	3855                	jal	1f80082a <omw_gpio_read_input_data>
1f800f78:	e119                	bnez	a0,1f800f7e <key_scan+0x10e>
            key_value |= KEY_S10;
1f800f7a:	20046413          	ori	s0,s0,512
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800f7e:	4585                	li	a1,1
1f800f80:	4529                	li	a0,10
1f800f82:	30dd                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800f84:	4585                	li	a1,1
1f800f86:	452d                	li	a0,11
1f800f88:	30c5                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800f8a:	4581                	li	a1,0
1f800f8c:	4531                	li	a0,12
1f800f8e:	38e9                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f90:	4585                	li	a1,1
1f800f92:	4539                	li	a0,14
1f800f94:	38d1                	jal	1f800868 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f96:	4501                	li	a0,0
1f800f98:	3849                	jal	1f80082a <omw_gpio_read_input_data>
1f800f9a:	e119                	bnez	a0,1f800fa0 <key_scan+0x130>
            key_value |= KEY_S3;
1f800f9c:	00446413          	ori	s0,s0,4
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800fa0:	4505                	li	a0,1
1f800fa2:	3061                	jal	1f80082a <omw_gpio_read_input_data>
1f800fa4:	e119                	bnez	a0,1f800faa <key_scan+0x13a>
            key_value |= KEY_S7;
1f800fa6:	04046413          	ori	s0,s0,64
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800faa:	4509                	li	a0,2
1f800fac:	38bd                	jal	1f80082a <omw_gpio_read_input_data>
1f800fae:	e119                	bnez	a0,1f800fb4 <key_scan+0x144>
            key_value |= KEY_S11;
1f800fb0:	40046413          	ori	s0,s0,1024
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800fb4:	4585                	li	a1,1
1f800fb6:	4529                	li	a0,10
1f800fb8:	3845                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800fba:	4585                	li	a1,1
1f800fbc:	452d                	li	a0,11
1f800fbe:	306d                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800fc0:	4585                	li	a1,1
1f800fc2:	4531                	li	a0,12
1f800fc4:	3055                	jal	1f800868 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800fc6:	4581                	li	a1,0
1f800fc8:	4539                	li	a0,14
1f800fca:	3879                	jal	1f800868 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800fcc:	4501                	li	a0,0
1f800fce:	38b1                	jal	1f80082a <omw_gpio_read_input_data>
1f800fd0:	e119                	bnez	a0,1f800fd6 <key_scan+0x166>
            key_value |= KEY_S4;
1f800fd2:	00846413          	ori	s0,s0,8
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800fd6:	4505                	li	a0,1
1f800fd8:	3889                	jal	1f80082a <omw_gpio_read_input_data>
1f800fda:	e119                	bnez	a0,1f800fe0 <key_scan+0x170>
            key_value |= KEY_S8;
1f800fdc:	08046413          	ori	s0,s0,128
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800fe0:	4509                	li	a0,2
1f800fe2:	30a1                	jal	1f80082a <omw_gpio_read_input_data>
1f800fe4:	e511                	bnez	a0,1f800ff0 <key_scan+0x180>
            key_value |= KEY_S12;
1f800fe6:	6785                	lui	a5,0x1
1f800fe8:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f800fec:	8c5d                	or	s0,s0,a5
1f800fee:	b5fd                	j	1f800edc <key_scan+0x6c>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ff0:	200016b7          	lui	a3,0x20001
1f800ff4:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800ff8:	20001737          	lui	a4,0x20001
1f800ffc:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
1f801000:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f801002:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f801006:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f801008:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f80100c:	ee8798e3          	bne	a5,s0,1f800efc <key_scan+0x8c>
1f801010:	bdc5                	j	1f800f00 <key_scan+0x90>

1f801012 <key_is_pressed>:



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
1f801012:	200017b7          	lui	a5,0x20001
1f801016:	ec478793          	addi	a5,a5,-316 # 20000ec4 <g_key_scan_value>
1f80101a:	4388                	lw	a0,0(a5)
1f80101c:	43dc                	lw	a5,4(a5)
1f80101e:	8d5d                	or	a0,a0,a5
    {
        return 1;
    }
    return 0;
}
1f801020:	00a03533          	snez	a0,a0
1f801024:	8082                	ret

1f801026 <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f801026:	1f802737          	lui	a4,0x1f802
1f80102a:	69870713          	addi	a4,a4,1688 # 1f802698 <__copy_table_start__>
1f80102e:	1f8027b7          	lui	a5,0x1f802
1f801032:	6a478793          	addi	a5,a5,1700 # 1f8026a4 <__copy_table_end__>
1f801036:	86ba                	mv	a3,a4
1f801038:	853e                	mv	a0,a5
1f80103a:	04f76563          	bltu	a4,a5,1f801084 <ram_init+0x5e>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f80103e:	1f802737          	lui	a4,0x1f802
1f801042:	6a470713          	addi	a4,a4,1700 # 1f8026a4 <__copy_table_end__>
1f801046:	1f8027b7          	lui	a5,0x1f802
1f80104a:	6ac78793          	addi	a5,a5,1708 # 1f8026ac <__etext>
1f80104e:	06f77063          	bgeu	a4,a5,1f8010ae <ram_init+0x88>
1f801052:	86ba                	mv	a3,a4
1f801054:	1f8025b7          	lui	a1,0x1f802
1f801058:	6ab58593          	addi	a1,a1,1707 # 1f8026ab <__copy_table_end__+0x7>
1f80105c:	8d99                	sub	a1,a1,a4
1f80105e:	99e1                	andi	a1,a1,-8
1f801060:	05a1                	addi	a1,a1,8
1f801062:	95ba                	add	a1,a1,a4
1f801064:	a089                	j	1f8010a6 <ram_init+0x80>
            pTable->dest[i] = pTable->src[i];
1f801066:	00279613          	slli	a2,a5,0x2
1f80106a:	4298                	lw	a4,0(a3)
1f80106c:	9732                	add	a4,a4,a2
1f80106e:	430c                	lw	a1,0(a4)
1f801070:	42d8                	lw	a4,4(a3)
1f801072:	9732                	add	a4,a4,a2
1f801074:	c30c                	sw	a1,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801076:	0785                	addi	a5,a5,1
1f801078:	4698                	lw	a4,8(a3)
1f80107a:	fee7e6e3          	bltu	a5,a4,1f801066 <ram_init+0x40>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f80107e:	06b1                	addi	a3,a3,12
1f801080:	faa6ffe3          	bgeu	a3,a0,1f80103e <ram_init+0x18>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801084:	4698                	lw	a4,8(a3)
1f801086:	4781                	li	a5,0
1f801088:	ff79                	bnez	a4,1f801066 <ram_init+0x40>
1f80108a:	bfd5                	j	1f80107e <ram_init+0x58>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
1f80108c:	4298                	lw	a4,0(a3)
1f80108e:	00279613          	slli	a2,a5,0x2
1f801092:	9732                	add	a4,a4,a2
1f801094:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801098:	0785                	addi	a5,a5,1
1f80109a:	42d8                	lw	a4,4(a3)
1f80109c:	fee7e8e3          	bltu	a5,a4,1f80108c <ram_init+0x66>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f8010a0:	06a1                	addi	a3,a3,8
1f8010a2:	00b68663          	beq	a3,a1,1f8010ae <ram_init+0x88>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f8010a6:	42d8                	lw	a4,4(a3)
1f8010a8:	4781                	li	a5,0
1f8010aa:	f36d                	bnez	a4,1f80108c <ram_init+0x66>
1f8010ac:	bfd5                	j	1f8010a0 <ram_init+0x7a>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
1f8010ae:	8082                	ret

1f8010b0 <SystemInit>:

void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
1f8010b0:	1161                	addi	sp,sp,-8
1f8010b2:	c206                	sw	ra,4(sp)
1f8010b4:	c022                	sw	s0,0(sp)
    EN_RTC();
1f8010b6:	40080437          	lui	s0,0x40080
1f8010ba:	4785                	li	a5,1
1f8010bc:	c83c                	sw	a5,80(s0)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
1f8010be:	42000737          	lui	a4,0x42000
1f8010c2:	6785                	lui	a5,0x1
1f8010c4:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1f8010c8:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>

    #ifndef OMW_ON_FPGA
    #ifndef OMW_MCU_ONLY
    PMU_OnChip_Init();
1f8010cc:	7fc000ef          	jal	1f8018c8 <PMU_OnChip_Init>
    #endif
    #endif

	#ifdef OMW_EN_DEEP_SLEEP
    #ifndef OMW_OTP_ROM_TEST
    AON_CTRL->AON_CTRL0 = 0x7A;
1f8010d0:	07a00793          	li	a5,122
1f8010d4:	00f40023          	sb	a5,0(s0) # 40080000 <__StackTop+0x2007c000>
    #else
    AON_CTRL->AON_CTRL0 = 0xFA;
    #endif
    AON_CTRL->GOSLEEP   = 0;
1f8010d8:	04040423          	sb	zero,72(s0)

    #ifdef OMW_EN_FORCE_SLEEP
    force_sleep_wakeup_check();
    #endif

    (void)omw_sleep_clr_wkup_rec();
1f8010dc:	20d1                	jal	1f8011a0 <omw_sleep_clr_wkup_rec>
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
1f8010de:	400007b7          	lui	a5,0x40000
1f8010e2:	53d8                	lw	a4,36(a5)
1f8010e4:	22076713          	ori	a4,a4,544
1f8010e8:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
1f8010ea:	53d8                	lw	a4,36(a5)
1f8010ec:	fffd06b7          	lui	a3,0xfffd0
1f8010f0:	16fd                	addi	a3,a3,-1 # fffcffff <__StackTop+0xdffcbfff>
1f8010f2:	8f75                	and	a4,a4,a3
1f8010f4:	66c1                	lui	a3,0x10
1f8010f6:	8f55                	or	a4,a4,a3
1f8010f8:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
1f8010fa:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // int t = *(volatile int *)(0x40000024);
    // t = t + (0x02<<18);
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
1f8010fe:	00c73537          	lui	a0,0xc73
1f801102:	bf850513          	addi	a0,a0,-1032 # c72bf8 <__ROM_SIZE+0xc32bf8>
1f801106:	007ff097          	auipc	ra,0x7ff
1f80110a:	3ea080e7          	jalr	1002(ra) # 200004f0 <unused_gpio_mask_parse_and_set>
    #endif
}
1f80110e:	4092                	lw	ra,4(sp)
1f801110:	4402                	lw	s0,0(sp)
1f801112:	0121                	addi	sp,sp,8
1f801114:	8082                	ret

1f801116 <TIMER0_Handler>:
    RF_2G4_RADIO_Handler();
}
#endif

ATTRIBUTE_ISR void  TIMER0_Handler(void)
{
1f801116:	fd810113          	addi	sp,sp,-40
1f80111a:	d206                	sw	ra,36(sp)
1f80111c:	d016                	sw	t0,32(sp)
1f80111e:	ce1a                	sw	t1,28(sp)
1f801120:	cc1e                	sw	t2,24(sp)
1f801122:	ca2a                	sw	a0,20(sp)
1f801124:	c82e                	sw	a1,16(sp)
1f801126:	c632                	sw	a2,12(sp)
1f801128:	c436                	sw	a3,8(sp)
1f80112a:	c23a                	sw	a4,4(sp)
1f80112c:	c03e                	sw	a5,0(sp)
    omw_timer_it_clr();
1f80112e:	30d5                	jal	1f800a12 <omw_timer_it_clr>
	num_timer1++;
1f801130:	200017b7          	lui	a5,0x20001
1f801134:	ebd7c703          	lbu	a4,-323(a5) # 20000ebd <num_timer1>
1f801138:	0705                	addi	a4,a4,1
1f80113a:	0ff77713          	zext.b	a4,a4
1f80113e:	eae78ea3          	sb	a4,-323(a5)
	num_timer2++;
1f801142:	200016b7          	lui	a3,0x20001
1f801146:	ebc6c783          	lbu	a5,-324(a3) # 20000ebc <num_timer2>
1f80114a:	0785                	addi	a5,a5,1
1f80114c:	0ff7f793          	zext.b	a5,a5
1f801150:	eaf68e23          	sb	a5,-324(a3)
	if (num_timer1>=20) {
1f801154:	46cd                	li	a3,19
1f801156:	00e6fb63          	bgeu	a3,a4,1f80116c <TIMER0_Handler+0x56>
		num_timer1 = 0;
1f80115a:	20001737          	lui	a4,0x20001
1f80115e:	ea070ea3          	sb	zero,-323(a4) # 20000ebd <num_timer1>
		Key_status = 1;
1f801162:	20001737          	lui	a4,0x20001
1f801166:	4685                	li	a3,1
1f801168:	ead70da3          	sb	a3,-325(a4) # 20000ebb <Key_status>
	}
	
	if (num_timer2>=20) {
1f80116c:	474d                	li	a4,19
1f80116e:	00f77b63          	bgeu	a4,a5,1f801184 <TIMER0_Handler+0x6e>
		num_timer2 = 0;
1f801172:	200017b7          	lui	a5,0x20001
1f801176:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
		Sleep_flg = 1;
1f80117a:	200017b7          	lui	a5,0x20001
1f80117e:	4705                	li	a4,1
1f801180:	eae78d23          	sb	a4,-326(a5) # 20000eba <Sleep_flg>
	}
}
1f801184:	5092                	lw	ra,36(sp)
1f801186:	5282                	lw	t0,32(sp)
1f801188:	4372                	lw	t1,28(sp)
1f80118a:	43e2                	lw	t2,24(sp)
1f80118c:	4552                	lw	a0,20(sp)
1f80118e:	45c2                	lw	a1,16(sp)
1f801190:	4632                	lw	a2,12(sp)
1f801192:	46a2                	lw	a3,8(sp)
1f801194:	4712                	lw	a4,4(sp)
1f801196:	4782                	lw	a5,0(sp)
1f801198:	02810113          	addi	sp,sp,40
1f80119c:	30200073          	mret

1f8011a0 <omw_sleep_clr_wkup_rec>:

}

uint32_t omw_sleep_clr_wkup_rec()
{
    uint32_t  w_rec = AON_CTRL->WAKEUP_RECORD;
1f8011a0:	400807b7          	lui	a5,0x40080
1f8011a4:	4fc8                	lw	a0,28(a5)

    if (w_rec)
1f8011a6:	c515                	beqz	a0,1f8011d2 <omw_sleep_clr_wkup_rec+0x32>
{
1f8011a8:	1171                	addi	sp,sp,-4
    {
        AON_CTRL->WAKEUP_CLEAR = w_rec;
1f8011aa:	cf88                	sw	a0,24(a5)
        for (volatile int i = 0; i < 500; i++);
1f8011ac:	c002                	sw	zero,0(sp)
1f8011ae:	4702                	lw	a4,0(sp)
1f8011b0:	1f300793          	li	a5,499
1f8011b4:	00e7c963          	blt	a5,a4,1f8011c6 <omw_sleep_clr_wkup_rec+0x26>
1f8011b8:	873e                	mv	a4,a5
1f8011ba:	4782                	lw	a5,0(sp)
1f8011bc:	0785                	addi	a5,a5,1 # 40080001 <__StackTop+0x2007c001>
1f8011be:	c03e                	sw	a5,0(sp)
1f8011c0:	4782                	lw	a5,0(sp)
1f8011c2:	fef75ce3          	bge	a4,a5,1f8011ba <omw_sleep_clr_wkup_rec+0x1a>
        AON_CTRL->WAKEUP_CLEAR = 0;
1f8011c6:	400807b7          	lui	a5,0x40080
1f8011ca:	0007ac23          	sw	zero,24(a5) # 40080018 <__StackTop+0x2007c018>
    }

    return w_rec;
}
1f8011ce:	0111                	addi	sp,sp,4
1f8011d0:	8082                	ret
1f8011d2:	8082                	ret

1f8011d4 <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
1f8011d4:	300477f3          	csrrci	a5,mstatus,8

    while(1);
1f8011d8:	a001                	j	1f8011d8 <Default_Handler+0x4>

1f8011da <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
1f8011da:	e0800737          	lui	a4,0xe0800
1f8011de:	435c                	lw	a5,4(a4)
1f8011e0:	83d1                	srli	a5,a5,0x14
1f8011e2:	8bf9                	andi	a5,a5,30
1f8011e4:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
1f8011e8:	4701                	li	a4,0
1f8011ea:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
1f8011ee:	6585                	lui	a1,0x1
1f8011f0:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
1f8011f2:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
1f8011f6:	00271793          	slli	a5,a4,0x2
1f8011fa:	97aa                	add	a5,a5,a0
1f8011fc:	97ae                	add	a5,a5,a1
1f8011fe:	00d78023          	sb	a3,0(a5)
        CLIC->CLICINT[i].IE = 0;
1f801202:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
1f801206:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
1f80120a:	0705                	addi	a4,a4,1
1f80120c:	fec715e3          	bne	a4,a2,1f8011f6 <clic_init+0x1c>
}
1f801210:	8082                	ret

1f801212 <sys_entry>:
{
1f801212:	1171                	addi	sp,sp,-4
1f801214:	c006                	sw	ra,0(sp)
    ram_init();
1f801216:	3d01                	jal	1f801026 <ram_init>
    clic_init();
1f801218:	37c9                	jal	1f8011da <clic_init>
    SystemInit();
1f80121a:	3d59                	jal	1f8010b0 <SystemInit>
    GLOBAL_INT_START();
1f80121c:	300467f3          	csrrsi	a5,mstatus,8
    main();
1f801220:	c6eff0ef          	jal	1f80068e <main>
}
1f801224:	4082                	lw	ra,0(sp)
1f801226:	0111                	addi	sp,sp,4
1f801228:	8082                	ret

1f80122a <RF_2G4_DescInit_Mode>:
1f80122a:	200017b7          	lui	a5,0x20001
1f80122e:	f627c703          	lbu	a4,-158(a5) # 20000f62 <rf_2g4_thld+0x2>
1f801232:	420027b7          	lui	a5,0x42002
1f801236:	0c07a683          	lw	a3,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f80123a:	07f6f693          	andi	a3,a3,127
1f80123e:	0cd7a023          	sw	a3,192(a5)
1f801242:	0cc7a683          	lw	a3,204(a5)
1f801246:	ffd00637          	lui	a2,0xffd00
1f80124a:	167d                	addi	a2,a2,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f80124c:	8ef1                	and	a3,a3,a2
1f80124e:	0cd7a623          	sw	a3,204(a5)
1f801252:	0cc7a683          	lw	a3,204(a5)
1f801256:	00100637          	lui	a2,0x100
1f80125a:	8ed1                	or	a3,a3,a2
1f80125c:	0cd7a623          	sw	a3,204(a5)
1f801260:	0cc7a683          	lw	a3,204(a5)
1f801264:	cff6f693          	andi	a3,a3,-769
1f801268:	0cd7a623          	sw	a3,204(a5)
1f80126c:	0cc7a683          	lw	a3,204(a5)
1f801270:	1006e693          	ori	a3,a3,256
1f801274:	0cd7a623          	sw	a3,204(a5)
1f801278:	420017b7          	lui	a5,0x42001
1f80127c:	53f4                	lw	a3,100(a5)
1f80127e:	0607a223          	sw	zero,100(a5) # 42001064 <__StackTop+0x21ffd064>
1f801282:	200017b7          	lui	a5,0x20001
1f801286:	ede7c783          	lbu	a5,-290(a5) # 20000ede <rf_2g4_mgr+0x2>
1f80128a:	cf9d                	beqz	a5,1f8012c8 <RF_2G4_DescInit_Mode+0x9e>
1f80128c:	4685                	li	a3,1
1f80128e:	04d78563          	beq	a5,a3,1f8012d8 <RF_2G4_DescInit_Mode+0xae>
1f801292:	08000793          	li	a5,128
1f801296:	46c5                	li	a3,17
1f801298:	42001637          	lui	a2,0x42001
1f80129c:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
1f8012a0:	c10c                	sw	a1,0(a0)
1f8012a2:	06c2                	slli	a3,a3,0x10
1f8012a4:	6589                	lui	a1,0x2
1f8012a6:	8ecd                	or	a3,a3,a1
1f8012a8:	c154                	sw	a3,4(a0)
1f8012aa:	08c60693          	addi	a3,a2,140
1f8012ae:	c514                	sw	a3,8(a0)
1f8012b0:	0742                	slli	a4,a4,0x10
1f8012b2:	8f4d                	or	a4,a4,a1
1f8012b4:	c558                	sw	a4,12(a0)
1f8012b6:	05060613          	addi	a2,a2,80
1f8012ba:	c910                	sw	a2,16(a0)
1f8012bc:	07c2                	slli	a5,a5,0x10
1f8012be:	8fcd                	or	a5,a5,a1
1f8012c0:	0087e793          	ori	a5,a5,8
1f8012c4:	c95c                	sw	a5,20(a0)
1f8012c6:	8082                	ret
1f8012c8:	200017b7          	lui	a5,0x20001
1f8012cc:	f607c703          	lbu	a4,-160(a5) # 20000f60 <rf_2g4_thld>
1f8012d0:	08000793          	li	a5,128
1f8012d4:	4685                	li	a3,1
1f8012d6:	b7c9                	j	1f801298 <RF_2G4_DescInit_Mode+0x6e>
1f8012d8:	420027b7          	lui	a5,0x42002
1f8012dc:	0c07a703          	lw	a4,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f8012e0:	08076713          	ori	a4,a4,128
1f8012e4:	0ce7a023          	sw	a4,192(a5)
1f8012e8:	0cc7a703          	lw	a4,204(a5)
1f8012ec:	ffd006b7          	lui	a3,0xffd00
1f8012f0:	16fd                	addi	a3,a3,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f8012f2:	8f75                	and	a4,a4,a3
1f8012f4:	0ce7a623          	sw	a4,204(a5)
1f8012f8:	0cc7a703          	lw	a4,204(a5)
1f8012fc:	002006b7          	lui	a3,0x200
1f801300:	8f55                	or	a4,a4,a3
1f801302:	0ce7a623          	sw	a4,204(a5)
1f801306:	0cc7a703          	lw	a4,204(a5)
1f80130a:	cff77713          	andi	a4,a4,-769
1f80130e:	0ce7a623          	sw	a4,204(a5)
1f801312:	0cc7a703          	lw	a4,204(a5)
1f801316:	20076713          	ori	a4,a4,512
1f80131a:	0ce7a623          	sw	a4,204(a5)
1f80131e:	42001737          	lui	a4,0x42001
1f801322:	537c                	lw	a5,100(a4)
1f801324:	0017e793          	ori	a5,a5,1
1f801328:	d37c                	sw	a5,100(a4)
1f80132a:	200017b7          	lui	a5,0x20001
1f80132e:	f617c703          	lbu	a4,-159(a5) # 20000f61 <rf_2g4_thld+0x1>
1f801332:	08400793          	li	a5,132
1f801336:	468d                	li	a3,3
1f801338:	b785                	j	1f801298 <RF_2G4_DescInit_Mode+0x6e>

1f80133a <RF_2G4_PrepareStart>:
1f80133a:	1151                	addi	sp,sp,-12
1f80133c:	c406                	sw	ra,8(sp)
1f80133e:	c222                	sw	s0,4(sp)
1f801340:	c026                	sw	s1,0(sp)
1f801342:	20001437          	lui	s0,0x20001
1f801346:	edc40413          	addi	s0,s0,-292 # 20000edc <rf_2g4_mgr>
1f80134a:	00244703          	lbu	a4,2(s0)
1f80134e:	1f8027b7          	lui	a5,0x1f802
1f801352:	63478793          	addi	a5,a5,1588 # 1f802634 <freq_ratios>
1f801356:	97ba                	add	a5,a5,a4
1f801358:	0007c483          	lbu	s1,0(a5)
1f80135c:	00249793          	slli	a5,s1,0x2
1f801360:	97a6                	add	a5,a5,s1
1f801362:	07c2                	slli	a5,a5,0x10
1f801364:	6715                	lui	a4,0x5
1f801366:	8fd9                	or	a5,a5,a4
1f801368:	0087e793          	ori	a5,a5,8
1f80136c:	20000737          	lui	a4,0x20000
1f801370:	24f72c23          	sw	a5,600(a4) # 20000258 <rf_common_desc_tx_end_delay+0x4>
1f801374:	4058                	lw	a4,4(s0)
1f801376:	420007b7          	lui	a5,0x42000
1f80137a:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
1f80137e:	01344703          	lbu	a4,19(s0)
1f801382:	cfd8                	sw	a4,28(a5)
1f801384:	4858                	lw	a4,20(s0)
1f801386:	d398                	sw	a4,32(a5)
1f801388:	4c18                	lw	a4,24(s0)
1f80138a:	d3d8                	sw	a4,36(a5)
1f80138c:	01044703          	lbu	a4,16(s0)
1f801390:	00e79a23          	sh	a4,20(a5)
1f801394:	00045583          	lhu	a1,0(s0)
1f801398:	20000537          	lui	a0,0x20000
1f80139c:	41050513          	addi	a0,a0,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f8013a0:	007ff097          	auipc	ra,0x7ff
1f8013a4:	718080e7          	jalr	1816(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
1f8013a8:	00045583          	lhu	a1,0(s0)
1f8013ac:	20000537          	lui	a0,0x20000
1f8013b0:	38050513          	addi	a0,a0,896 # 20000380 <rf_common_desc_rx_setfreq>
1f8013b4:	007ff097          	auipc	ra,0x7ff
1f8013b8:	704080e7          	jalr	1796(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
1f8013bc:	20001537          	lui	a0,0x20001
1f8013c0:	fdc50513          	addi	a0,a0,-36 # 20000fdc <rf_common_desc_modem_tx>
1f8013c4:	359d                	jal	1f80122a <RF_2G4_DescInit_Mode>
1f8013c6:	20001537          	lui	a0,0x20001
1f8013ca:	fc450513          	addi	a0,a0,-60 # 20000fc4 <rf_common_desc_modem_rx>
1f8013ce:	3db1                	jal	1f80122a <RF_2G4_DescInit_Mode>
1f8013d0:	4785                	li	a5,1
1f8013d2:	0a97f563          	bgeu	a5,s1,1f80147c <RF_2G4_PrepareStart+0x142>
1f8013d6:	0ff48713          	addi	a4,s1,255
1f8013da:	420017b7          	lui	a5,0x42001
1f8013de:	06e79823          	sh	a4,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f8013e2:	420007b7          	lui	a5,0x42000
1f8013e6:	4705                	li	a4,1
1f8013e8:	0ce787a3          	sb	a4,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f8013ec:	67c1                	lui	a5,0x10
1f8013ee:	94be                	add	s1,s1,a5
1f8013f0:	420006b7          	lui	a3,0x42000
1f8013f4:	cee4                	sw	s1,92(a3)
1f8013f6:	200007b7          	lui	a5,0x20000
1f8013fa:	10c78793          	addi	a5,a5,268 # 2000010c <rf_2g4_common_desc_pll_delay>
1f8013fe:	0047d703          	lhu	a4,4(a5)
1f801402:	001e0637          	lui	a2,0x1e0
1f801406:	8f51                	or	a4,a4,a2
1f801408:	c3d8                	sw	a4,4(a5)
1f80140a:	20000737          	lui	a4,0x20000
1f80140e:	200017b7          	lui	a5,0x20001
1f801412:	f6478793          	addi	a5,a5,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f801416:	18f72e23          	sw	a5,412(a4) # 2000019c <rf_call_desc_list_tx_process+0x38>
1f80141a:	20000737          	lui	a4,0x20000
1f80141e:	200017b7          	lui	a5,0x20001
1f801422:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f801426:	14f72223          	sw	a5,324(a4) # 20000144 <rf_call_desc_list_rx_process+0x30>
1f80142a:	4ebc                	lw	a5,88(a3)
1f80142c:	83a1                	srli	a5,a5,0x8
1f80142e:	8b85                	andi	a5,a5,1
1f801430:	20001737          	lui	a4,0x20001
1f801434:	ee074703          	lbu	a4,-288(a4) # 20000ee0 <rf_2g4_mgr+0x4>
1f801438:	8b05                	andi	a4,a4,1
1f80143a:	05500693          	li	a3,85
1f80143e:	04e78863          	beq	a5,a4,1f80148e <RF_2G4_PrepareStart+0x154>
1f801442:	200017b7          	lui	a5,0x20001
1f801446:	edf7c703          	lbu	a4,-289(a5) # 20000edf <rf_2g4_mgr+0x3>
1f80144a:	cb19                	beqz	a4,1f801460 <RF_2G4_PrepareStart+0x126>
1f80144c:	200017b7          	lui	a5,0x20001
1f801450:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
1f801454:	973e                	add	a4,a4,a5
1f801456:	00d78023          	sb	a3,0(a5)
1f80145a:	0785                	addi	a5,a5,1
1f80145c:	fee79de3          	bne	a5,a4,1f801456 <RF_2G4_PrepareStart+0x11c>
1f801460:	200017b7          	lui	a5,0x20001
1f801464:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f801468:	4705                	li	a4,1
1f80146a:	02e78423          	sb	a4,40(a5)
1f80146e:	020784a3          	sb	zero,41(a5)
1f801472:	40a2                	lw	ra,8(sp)
1f801474:	4412                	lw	s0,4(sp)
1f801476:	4482                	lw	s1,0(sp)
1f801478:	0131                	addi	sp,sp,12
1f80147a:	8082                	ret
1f80147c:	420017b7          	lui	a5,0x42001
1f801480:	06079823          	sh	zero,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f801484:	420007b7          	lui	a5,0x42000
1f801488:	0c0787a3          	sb	zero,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f80148c:	b785                	j	1f8013ec <RF_2G4_PrepareStart+0xb2>
1f80148e:	0aa00693          	li	a3,170
1f801492:	bf45                	j	1f801442 <RF_2G4_PrepareStart+0x108>

1f801494 <RF_2G4_UpdateDesc_TxCommon>:
1f801494:	20001537          	lui	a0,0x20001
1f801498:	f6450513          	addi	a0,a0,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f80149c:	200017b7          	lui	a5,0x20001
1f8014a0:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
1f8014a4:	c11c                	sw	a5,0(a0)
1f8014a6:	200016b7          	lui	a3,0x20001
1f8014aa:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
1f8014ae:	0036c703          	lbu	a4,3(a3)
1f8014b2:	070e                	slli	a4,a4,0x3
1f8014b4:	177d                	addi	a4,a4,-1
1f8014b6:	0742                	slli	a4,a4,0x10
1f8014b8:	6605                	lui	a2,0x1
1f8014ba:	8f51                	or	a4,a4,a2
1f8014bc:	c158                	sw	a4,4(a0)
1f8014be:	00468793          	addi	a5,a3,4
1f8014c2:	c51c                	sw	a5,8(a0)
1f8014c4:	00c6c783          	lbu	a5,12(a3)
1f8014c8:	078e                	slli	a5,a5,0x3
1f8014ca:	17fd                	addi	a5,a5,-1
1f8014cc:	07c2                	slli	a5,a5,0x10
1f8014ce:	8fd1                	or	a5,a5,a2
1f8014d0:	c55c                	sw	a5,12(a0)
1f8014d2:	0521                	addi	a0,a0,8
1f8014d4:	8082                	ret

1f8014d6 <RF_2G4_UpdateDesc_TxPkt>:
1f8014d6:	1141                	addi	sp,sp,-16
1f8014d8:	c606                	sw	ra,12(sp)
1f8014da:	c422                	sw	s0,8(sp)
1f8014dc:	c226                	sw	s1,4(sp)
1f8014de:	200017b7          	lui	a5,0x20001
1f8014e2:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
1f8014e6:	00803433          	snez	s0,s0
1f8014ea:	041a                	slli	s0,s0,0x6
1f8014ec:	200017b7          	lui	a5,0x20001
1f8014f0:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
1f8014f4:	ebbd                	bnez	a5,1f80156a <RF_2G4_UpdateDesc_TxPkt+0x94>
1f8014f6:	c002                	sw	zero,0(sp)
1f8014f8:	4481                	li	s1,0
1f8014fa:	3f69                	jal	1f801494 <RF_2G4_UpdateDesc_TxCommon>
1f8014fc:	200016b7          	lui	a3,0x20001
1f801500:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
1f801504:	01c6d583          	lhu	a1,28(a3)
1f801508:	01e6d783          	lhu	a5,30(a3)
1f80150c:	8f8d                	sub	a5,a5,a1
1f80150e:	07c2                	slli	a5,a5,0x10
1f801510:	83c1                	srli	a5,a5,0x10
1f801512:	00850713          	addi	a4,a0,8
1f801516:	20001637          	lui	a2,0x20001
1f80151a:	f6460613          	addi	a2,a2,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f80151e:	8f11                	sub	a4,a4,a2
1f801520:	870d                	srai	a4,a4,0x3
1f801522:	0ff77713          	zext.b	a4,a4
1f801526:	20001637          	lui	a2,0x20001
1f80152a:	ece609a3          	sb	a4,-301(a2) # 20000ed3 <cur_whiten_desc_tx_st>
1f80152e:	20001637          	lui	a2,0x20001
1f801532:	ed862603          	lw	a2,-296(a2) # 20000ed8 <rf_2g4_fifo>
1f801536:	962e                	add	a2,a2,a1
1f801538:	c510                	sw	a2,8(a0)
1f80153a:	078e                	slli	a5,a5,0x3
1f80153c:	17fd                	addi	a5,a5,-1
1f80153e:	07c2                	slli	a5,a5,0x10
1f801540:	0116c683          	lbu	a3,17(a3)
1f801544:	8cd5                	or	s1,s1,a3
1f801546:	8cdd                	or	s1,s1,a5
1f801548:	8c45                	or	s0,s0,s1
1f80154a:	4782                	lw	a5,0(sp)
1f80154c:	8c5d                	or	s0,s0,a5
1f80154e:	6785                	lui	a5,0x1
1f801550:	8c5d                	or	s0,s0,a5
1f801552:	200017b7          	lui	a5,0x20001
1f801556:	ece78923          	sb	a4,-302(a5) # 20000ed2 <cur_whiten_desc_tx_ed>
1f80155a:	00846413          	ori	s0,s0,8
1f80155e:	c540                	sw	s0,12(a0)
1f801560:	40b2                	lw	ra,12(sp)
1f801562:	4422                	lw	s0,8(sp)
1f801564:	4492                	lw	s1,4(sp)
1f801566:	0141                	addi	sp,sp,16
1f801568:	8082                	ret
1f80156a:	47c1                	li	a5,16
1f80156c:	c03e                	sw	a5,0(sp)
1f80156e:	02000493          	li	s1,32
1f801572:	b761                	j	1f8014fa <RF_2G4_UpdateDesc_TxPkt+0x24>

1f801574 <RF_2G4_UpdateDesc_RxCommon>:
1f801574:	200017b7          	lui	a5,0x20001
1f801578:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f80157c:	0007a023          	sw	zero,0(a5)
1f801580:	0542                	slli	a0,a0,0x10
1f801582:	09056513          	ori	a0,a0,144
1f801586:	c3c8                	sw	a0,4(a5)
1f801588:	6711                	lui	a4,0x4
1f80158a:	c7d8                	sw	a4,12(a5)
1f80158c:	01078513          	addi	a0,a5,16
1f801590:	8082                	ret

1f801592 <RF_2G4_UpdateDesc_RxPkt>:
1f801592:	1131                	addi	sp,sp,-20
1f801594:	c806                	sw	ra,16(sp)
1f801596:	c622                	sw	s0,12(sp)
1f801598:	c426                	sw	s1,8(sp)
1f80159a:	200017b7          	lui	a5,0x20001
1f80159e:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
1f8015a2:	00803433          	snez	s0,s0
1f8015a6:	041a                	slli	s0,s0,0x6
1f8015a8:	200017b7          	lui	a5,0x20001
1f8015ac:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
1f8015b0:	e7bd                	bnez	a5,1f80161e <RF_2G4_UpdateDesc_RxPkt+0x8c>
1f8015b2:	c202                	sw	zero,4(sp)
1f8015b4:	c002                	sw	zero,0(sp)
1f8015b6:	200014b7          	lui	s1,0x20001
1f8015ba:	edc48493          	addi	s1,s1,-292 # 20000edc <rf_2g4_mgr>
1f8015be:	44c8                	lw	a0,12(s1)
1f8015c0:	8121                	srli	a0,a0,0x8
1f8015c2:	0542                	slli	a0,a0,0x10
1f8015c4:	8141                	srli	a0,a0,0x10
1f8015c6:	377d                	jal	1f801574 <RF_2G4_UpdateDesc_RxCommon>
1f8015c8:	20001737          	lui	a4,0x20001
1f8015cc:	f2070713          	addi	a4,a4,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f8015d0:	40e50733          	sub	a4,a0,a4
1f8015d4:	870d                	srai	a4,a4,0x3
1f8015d6:	0ff77713          	zext.b	a4,a4
1f8015da:	200017b7          	lui	a5,0x20001
1f8015de:	ece788a3          	sb	a4,-303(a5) # 20000ed1 <cur_whiten_desc_rx_st>
1f8015e2:	200017b7          	lui	a5,0x20001
1f8015e6:	ed87a783          	lw	a5,-296(a5) # 20000ed8 <rf_2g4_fifo>
1f8015ea:	c11c                	sw	a5,0(a0)
1f8015ec:	01e4d783          	lhu	a5,30(s1)
1f8015f0:	078e                	slli	a5,a5,0x3
1f8015f2:	17fd                	addi	a5,a5,-1
1f8015f4:	07c2                	slli	a5,a5,0x10
1f8015f6:	0114c683          	lbu	a3,17(s1)
1f8015fa:	8fd5                	or	a5,a5,a3
1f8015fc:	8c5d                	or	s0,s0,a5
1f8015fe:	4792                	lw	a5,4(sp)
1f801600:	8c5d                	or	s0,s0,a5
1f801602:	4782                	lw	a5,0(sp)
1f801604:	8c5d                	or	s0,s0,a5
1f801606:	200017b7          	lui	a5,0x20001
1f80160a:	ece78823          	sb	a4,-304(a5) # 20000ed0 <cur_whiten_desc_rx_ed>
1f80160e:	00846413          	ori	s0,s0,8
1f801612:	c140                	sw	s0,4(a0)
1f801614:	40c2                	lw	ra,16(sp)
1f801616:	4432                	lw	s0,12(sp)
1f801618:	44a2                	lw	s1,8(sp)
1f80161a:	0151                	addi	sp,sp,20
1f80161c:	8082                	ret
1f80161e:	47c1                	li	a5,16
1f801620:	c23e                	sw	a5,4(sp)
1f801622:	02000793          	li	a5,32
1f801626:	c03e                	sw	a5,0(sp)
1f801628:	b779                	j	1f8015b6 <RF_2G4_UpdateDesc_RxPkt+0x24>

1f80162a <omw_svc_24g_rx_end>:
1f80162a:	8082                	ret

1f80162c <omw_svc_24g_tx_end>:
1f80162c:	8082                	ret

1f80162e <omw_svc_24g_sync_end>:
1f80162e:	8082                	ret

1f801630 <omw_svc_2g4_init>:
1f801630:	1151                	addi	sp,sp,-12
1f801632:	c406                	sw	ra,8(sp)
1f801634:	85aa                	mv	a1,a0
1f801636:	200017b7          	lui	a5,0x20001
1f80163a:	f6078793          	addi	a5,a5,-160 # 20000f60 <rf_2g4_thld>
1f80163e:	4709                	li	a4,2
1f801640:	00e78023          	sb	a4,0(a5)
1f801644:	00e780a3          	sb	a4,1(a5)
1f801648:	00e78123          	sb	a4,2(a5)
1f80164c:	00e781a3          	sb	a4,3(a5)
1f801650:	200017b7          	lui	a5,0x20001
1f801654:	fb478793          	addi	a5,a5,-76 # 20000fb4 <rf_common_desc_coded_recal>
1f801658:	6755                	lui	a4,0x15
1f80165a:	c3d8                	sw	a4,4(a5)
1f80165c:	0721                	addi	a4,a4,8 # 15008 <__RAM_SIZE+0x11008>
1f80165e:	c7d8                	sw	a4,12(a5)
1f801660:	03400613          	li	a2,52
1f801664:	20001537          	lui	a0,0x20001
1f801668:	edc50513          	addi	a0,a0,-292 # 20000edc <rf_2g4_mgr>
1f80166c:	54d000ef          	jal	1f8023b8 <memcpy>
1f801670:	20000737          	lui	a4,0x20000
1f801674:	200007b7          	lui	a5,0x20000
1f801678:	41078793          	addi	a5,a5,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f80167c:	0ef72a23          	sw	a5,244(a4) # 200000f4 <rf_2g4_call_desc_list_tx>
1f801680:	20000737          	lui	a4,0x20000
1f801684:	200007b7          	lui	a5,0x20000
1f801688:	38078793          	addi	a5,a5,896 # 20000380 <rf_common_desc_rx_setfreq>
1f80168c:	0cf72e23          	sw	a5,220(a4) # 200000dc <rf_2g4_call_desc_list_rx>
1f801690:	40a2                	lw	ra,8(sp)
1f801692:	0131                	addi	sp,sp,12
1f801694:	8082                	ret

1f801696 <omw_rf_set_tx_power>:
1f801696:	1151                	addi	sp,sp,-12
1f801698:	c406                	sw	ra,8(sp)
1f80169a:	2225                	jal	1f8017c2 <omw_rf_set_tx_pwr_lvl>
1f80169c:	40a2                	lw	ra,8(sp)
1f80169e:	0131                	addi	sp,sp,12
1f8016a0:	8082                	ret

1f8016a2 <omw_rf_init>:
1f8016a2:	1151                	addi	sp,sp,-12
1f8016a4:	c406                	sw	ra,8(sp)
1f8016a6:	420006b7          	lui	a3,0x42000
1f8016aa:	6605                	lui	a2,0x1
1f8016ac:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
1f8016b0:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1f8016b4:	478d                	li	a5,3
1f8016b6:	06f68023          	sb	a5,96(a3)
1f8016ba:	e08007b7          	lui	a5,0xe0800
1f8016be:	43d8                	lw	a4,4(a5)
1f8016c0:	8355                	srli	a4,a4,0x15
1f8016c2:	00f77793          	andi	a5,a4,15
1f8016c6:	4721                	li	a4,8
1f8016c8:	8f1d                	sub	a4,a4,a5
1f8016ca:	e08015b7          	lui	a1,0xe0801
1f8016ce:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
1f8016d2:	0ff7f513          	zext.b	a0,a5
1f8016d6:	0ff00793          	li	a5,255
1f8016da:	00e797b3          	sll	a5,a5,a4
1f8016de:	fff7c793          	not	a5,a5
1f8016e2:	8fe9                	and	a5,a5,a0
1f8016e4:	4511                	li	a0,4
1f8016e6:	00e51733          	sll	a4,a0,a4
1f8016ea:	8fd9                	or	a5,a5,a4
1f8016ec:	0ff7f793          	zext.b	a5,a5
1f8016f0:	04f585a3          	sb	a5,75(a1)
1f8016f4:	0495c783          	lbu	a5,73(a1)
1f8016f8:	0ff7f793          	zext.b	a5,a5
1f8016fc:	0017e793          	ori	a5,a5,1
1f801700:	04f584a3          	sb	a5,73(a1)
1f801704:	02f00713          	li	a4,47
1f801708:	0ce6a623          	sw	a4,204(a3)
1f80170c:	77fd                	lui	a5,0xfffff
1f80170e:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
1f801712:	00f69423          	sh	a5,8(a3)
1f801716:	420017b7          	lui	a5,0x42001
1f80171a:	30160613          	addi	a2,a2,769
1f80171e:	db90                	sw	a2,48(a5)
1f801720:	0ca68723          	sb	a0,206(a3)
1f801724:	02c00713          	li	a4,44
1f801728:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1f80172c:	2421                	jal	1f801934 <RF_OnChip_Init>
1f80172e:	200007b7          	lui	a5,0x20000
1f801732:	16478793          	addi	a5,a5,356 # 20000164 <rf_call_desc_list_tx_process>
1f801736:	20000737          	lui	a4,0x20000
1f80173a:	26070713          	addi	a4,a4,608 # 20000260 <rf_common_desc_mdm_txon_ext>
1f80173e:	db98                	sw	a4,48(a5)
1f801740:	20000737          	lui	a4,0x20000
1f801744:	36870713          	addi	a4,a4,872 # 20000368 <rf_common_desc_rftx_on>
1f801748:	c798                	sw	a4,8(a5)
1f80174a:	20000737          	lui	a4,0x20000
1f80174e:	35070713          	addi	a4,a4,848 # 20000350 <rf_common_desc_rftx_off>
1f801752:	d7b8                	sw	a4,104(a5)
1f801754:	200007b7          	lui	a5,0x20000
1f801758:	11478793          	addi	a5,a5,276 # 20000114 <rf_call_desc_list_rx_process>
1f80175c:	20000737          	lui	a4,0x20000
1f801760:	32870713          	addi	a4,a4,808 # 20000328 <rf_common_desc_rfrx_on>
1f801764:	c798                	sw	a4,8(a5)
1f801766:	20000737          	lui	a4,0x20000
1f80176a:	30070713          	addi	a4,a4,768 # 20000300 <rf_common_desc_rfrx_off>
1f80176e:	c7b8                	sw	a4,72(a5)
1f801770:	40a2                	lw	ra,8(sp)
1f801772:	0131                	addi	sp,sp,12
1f801774:	8082                	ret

1f801776 <RF_OnChip_KVCO_CAL_Trig>:
1f801776:	420027b7          	lui	a5,0x42002
1f80177a:	0cc7a703          	lw	a4,204(a5) # 420020cc <__StackTop+0x21ffe0cc>
1f80177e:	100006b7          	lui	a3,0x10000
1f801782:	8f55                	or	a4,a4,a3
1f801784:	0ce7a623          	sw	a4,204(a5)
1f801788:	0cc7a703          	lw	a4,204(a5)
1f80178c:	f00006b7          	lui	a3,0xf0000
1f801790:	16fd                	addi	a3,a3,-1 # efffffff <__StackTop+0xcfffbfff>
1f801792:	8f75                	and	a4,a4,a3
1f801794:	0ce7a623          	sw	a4,204(a5)
1f801798:	4705                	li	a4,1
1f80179a:	cf98                	sw	a4,24(a5)
1f80179c:	4715                	li	a4,5
1f80179e:	cf98                	sw	a4,24(a5)
1f8017a0:	8082                	ret

1f8017a2 <RF_BT_update_rfpll_off_bit1_val>:
1f8017a2:	20000737          	lui	a4,0x20000
1f8017a6:	2c870713          	addi	a4,a4,712 # 200002c8 <rf_common_desc_rfpll_off>
1f8017aa:	535c                	lw	a5,36(a4)
1f8017ac:	ff0106b7          	lui	a3,0xff010
1f8017b0:	16fd                	addi	a3,a3,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f8017b2:	8ff5                	and	a5,a5,a3
1f8017b4:	0506                	slli	a0,a0,0x1
1f8017b6:	0ff57513          	zext.b	a0,a0
1f8017ba:	0542                	slli	a0,a0,0x10
1f8017bc:	8d5d                	or	a0,a0,a5
1f8017be:	d348                	sw	a0,36(a4)
1f8017c0:	8082                	ret

1f8017c2 <omw_rf_set_tx_pwr_lvl>:
1f8017c2:	01950713          	addi	a4,a0,25
1f8017c6:	02500793          	li	a5,37
1f8017ca:	0ee7ed63          	bltu	a5,a4,1f8018c4 <omw_rf_set_tx_pwr_lvl+0x102>
1f8017ce:	200017b7          	lui	a5,0x20001
1f8017d2:	03278783          	lb	a5,50(a5) # 20001032 <rf_tx_power_offset>
1f8017d6:	953e                	add	a0,a0,a5
1f8017d8:	579d                	li	a5,-25
1f8017da:	00f55363          	bge	a0,a5,1f8017e0 <omw_rf_set_tx_pwr_lvl+0x1e>
1f8017de:	551d                	li	a0,-25
1f8017e0:	200017b7          	lui	a5,0x20001
1f8017e4:	02f7c683          	lbu	a3,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
1f8017e8:	01968593          	addi	a1,a3,25
1f8017ec:	0ff5f593          	zext.b	a1,a1
1f8017f0:	47b1                	li	a5,12
1f8017f2:	00a7d363          	bge	a5,a0,1f8017f8 <omw_rf_set_tx_pwr_lvl+0x36>
1f8017f6:	4531                	li	a0,12
1f8017f8:	01950793          	addi	a5,a0,25
1f8017fc:	0ff7f793          	zext.b	a5,a5
1f801800:	02000713          	li	a4,32
1f801804:	4601                	li	a2,0
1f801806:	00f77d63          	bgeu	a4,a5,1f801820 <omw_rf_set_tx_pwr_lvl+0x5e>
1f80180a:	fdf78713          	addi	a4,a5,-33
1f80180e:	00171613          	slli	a2,a4,0x1
1f801812:	1f802737          	lui	a4,0x1f802
1f801816:	68c70713          	addi	a4,a4,1676 # 1f80268c <rf_pwr_lvl_map_1>
1f80181a:	9732                	add	a4,a4,a2
1f80181c:	00075603          	lhu	a2,0(a4)
1f801820:	00561713          	slli	a4,a2,0x5
1f801824:	80077713          	andi	a4,a4,-2048
1f801828:	03f67613          	andi	a2,a2,63
1f80182c:	8e59                	or	a2,a2,a4
1f80182e:	00168713          	addi	a4,a3,1
1f801832:	072e                	slli	a4,a4,0xb
1f801834:	06be                	slli	a3,a3,0xf
1f801836:	8ecd                	or	a3,a3,a1
1f801838:	8ed9                	or	a3,a3,a4
1f80183a:	00c68733          	add	a4,a3,a2
1f80183e:	00179693          	slli	a3,a5,0x1
1f801842:	1f8027b7          	lui	a5,0x1f802
1f801846:	64078793          	addi	a5,a5,1600 # 1f802640 <rf_pwr_lvl_map_0>
1f80184a:	97b6                	add	a5,a5,a3
1f80184c:	0007d783          	lhu	a5,0(a5)
1f801850:	420026b7          	lui	a3,0x42002
1f801854:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
1f801858:	03f7f613          	andi	a2,a5,63
1f80185c:	fffc0537          	lui	a0,0xfffc0
1f801860:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
1f801864:	8de9                	and	a1,a1,a0
1f801866:	8e4d                	or	a2,a2,a1
1f801868:	0796                	slli	a5,a5,0x5
1f80186a:	8007f793          	andi	a5,a5,-2048
1f80186e:	8fd1                	or	a5,a5,a2
1f801870:	08f6a623          	sw	a5,140(a3)
1f801874:	469c                	lw	a5,8(a3)
1f801876:	fff80637          	lui	a2,0xfff80
1f80187a:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
1f80187e:	8ff1                	and	a5,a5,a2
1f801880:	8fd9                	or	a5,a5,a4
1f801882:	c69c                	sw	a5,8(a3)
1f801884:	200007b7          	lui	a5,0x20000
1f801888:	41078793          	addi	a5,a5,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f80188c:	00b75693          	srli	a3,a4,0xb
1f801890:	8abd                	andi	a3,a3,15
1f801892:	06ce                	slli	a3,a3,0x13
1f801894:	5bcc                	lw	a1,52(a5)
1f801896:	ff010637          	lui	a2,0xff010
1f80189a:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f80189c:	8df1                	and	a1,a1,a2
1f80189e:	8ecd                	or	a3,a3,a1
1f8018a0:	dbd4                	sw	a3,52(a5)
1f8018a2:	00f75693          	srli	a3,a4,0xf
1f8018a6:	8a85                	andi	a3,a3,1
1f8018a8:	06de                	slli	a3,a3,0x17
1f8018aa:	5fcc                	lw	a1,60(a5)
1f8018ac:	8df1                	and	a1,a1,a2
1f8018ae:	8ecd                	or	a3,a3,a1
1f8018b0:	dfd4                	sw	a3,60(a5)
1f8018b2:	000706b7          	lui	a3,0x70
1f8018b6:	8f75                	and	a4,a4,a3
1f8018b8:	43f4                	lw	a3,68(a5)
1f8018ba:	8e75                	and	a2,a2,a3
1f8018bc:	8f51                	or	a4,a4,a2
1f8018be:	c3f8                	sw	a4,68(a5)
1f8018c0:	4501                	li	a0,0
1f8018c2:	8082                	ret
1f8018c4:	557d                	li	a0,-1
1f8018c6:	8082                	ret

1f8018c8 <PMU_OnChip_Init>:
1f8018c8:	1151                	addi	sp,sp,-12
1f8018ca:	c406                	sw	ra,8(sp)
1f8018cc:	2fc5                	jal	1f8020bc <otp_per_chip_calib>
1f8018ce:	400807b7          	lui	a5,0x40080
1f8018d2:	6725                	lui	a4,0x9
1f8018d4:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
1f8018d8:	d3b8                	sw	a4,96(a5)
1f8018da:	6719                	lui	a4,0x6
1f8018dc:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
1f8018e0:	10e7a623          	sw	a4,268(a5) # 4008010c <__StackTop+0x2007c10c>
1f8018e4:	670d                	lui	a4,0x3
1f8018e6:	08270713          	addi	a4,a4,130 # 3082 <__STACK_SIZE+0x2d82>
1f8018ea:	10e7a223          	sw	a4,260(a5)
1f8018ee:	1087a703          	lw	a4,264(a5)
1f8018f2:	f7f77713          	andi	a4,a4,-129
1f8018f6:	10e7a423          	sw	a4,264(a5)
1f8018fa:	11020737          	lui	a4,0x11020
1f8018fe:	177d                	addi	a4,a4,-1 # 1101ffff <__ROM_SIZE+0x10fdffff>
1f801900:	c798                	sw	a4,8(a5)
1f801902:	40a2                	lw	ra,8(sp)
1f801904:	0131                	addi	sp,sp,12
1f801906:	8082                	ret

1f801908 <Radio_OnChip_Set_Freq_Sw>:
1f801908:	4719                	li	a4,6
1f80190a:	02e547b3          	div	a5,a0,a4
1f80190e:	0c878793          	addi	a5,a5,200
1f801912:	07d2                	slli	a5,a5,0x14
1f801914:	02e57533          	remu	a0,a0,a4
1f801918:	0002b737          	lui	a4,0x2b
1f80191c:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
1f801920:	02e50533          	mul	a0,a0,a4
1f801924:	8fc9                	or	a5,a5,a0
1f801926:	80000737          	lui	a4,0x80000
1f80192a:	8fd9                	or	a5,a5,a4
1f80192c:	42001737          	lui	a4,0x42001
1f801930:	d35c                	sw	a5,36(a4)
1f801932:	8082                	ret

1f801934 <RF_OnChip_Init>:
1f801934:	fd810113          	addi	sp,sp,-40
1f801938:	d206                	sw	ra,36(sp)
1f80193a:	d022                	sw	s0,32(sp)
1f80193c:	ce26                	sw	s1,28(sp)
1f80193e:	4505                	li	a0,1
1f801940:	358d                	jal	1f8017a2 <RF_BT_update_rfpll_off_bit1_val>
1f801942:	007ff097          	auipc	ra,0x7ff
1f801946:	3e2080e7          	jalr	994(ra) # 20000d24 <RF_OnChip_Base_Init>
1f80194a:	200017b7          	lui	a5,0x20001
1f80194e:	02f7c603          	lbu	a2,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
1f801952:	200004b7          	lui	s1,0x20000
1f801956:	36848593          	addi	a1,s1,872 # 20000368 <rf_common_desc_rftx_on>
1f80195a:	41d8                	lw	a4,4(a1)
1f80195c:	ff0107b7          	lui	a5,0xff010
1f801960:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801962:	8f7d                	and	a4,a4,a5
1f801964:	01960693          	addi	a3,a2,25
1f801968:	0ff6f693          	zext.b	a3,a3
1f80196c:	06c2                	slli	a3,a3,0x10
1f80196e:	8f55                	or	a4,a4,a3
1f801970:	c1d8                	sw	a4,4(a1)
1f801972:	200006b7          	lui	a3,0x20000
1f801976:	35068693          	addi	a3,a3,848 # 20000350 <rf_common_desc_rftx_off>
1f80197a:	42d8                	lw	a4,4(a3)
1f80197c:	8f7d                	and	a4,a4,a5
1f80197e:	200015b7          	lui	a1,0x20001
1f801982:	02b5c583          	lbu	a1,43(a1) # 2000102b <rf_aon_adda_vc>
1f801986:	05c2                	slli	a1,a1,0x10
1f801988:	8f4d                	or	a4,a4,a1
1f80198a:	c2d8                	sw	a4,4(a3)
1f80198c:	20000737          	lui	a4,0x20000
1f801990:	41070413          	addi	s0,a4,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f801994:	4478                	lw	a4,76(s0)
1f801996:	8f7d                	and	a4,a4,a5
1f801998:	200016b7          	lui	a3,0x20001
1f80199c:	02c6c683          	lbu	a3,44(a3) # 2000102c <rf_aon_adda_vc_tx>
1f8019a0:	06c2                	slli	a3,a3,0x10
1f8019a2:	8f55                	or	a4,a4,a3
1f8019a4:	c478                	sw	a4,76(s0)
1f8019a6:	5858                	lw	a4,52(s0)
1f8019a8:	8f7d                	and	a4,a4,a5
1f8019aa:	00160693          	addi	a3,a2,1
1f8019ae:	0ff6f693          	zext.b	a3,a3
1f8019b2:	06ce                	slli	a3,a3,0x13
1f8019b4:	8f55                	or	a4,a4,a3
1f8019b6:	d858                	sw	a4,52(s0)
1f8019b8:	01761513          	slli	a0,a2,0x17
1f8019bc:	00ff0337          	lui	t1,0xff0
1f8019c0:	00657533          	and	a0,a0,t1
1f8019c4:	5c58                	lw	a4,60(s0)
1f8019c6:	8f7d                	and	a4,a4,a5
1f8019c8:	8f49                	or	a4,a4,a0
1f8019ca:	dc58                	sw	a4,60(s0)
1f8019cc:	00165593          	srli	a1,a2,0x1
1f8019d0:	05c2                	slli	a1,a1,0x10
1f8019d2:	4078                	lw	a4,68(s0)
1f8019d4:	8f7d                	and	a4,a4,a5
1f8019d6:	8f4d                	or	a4,a4,a1
1f8019d8:	c078                	sw	a4,68(s0)
1f8019da:	fff60713          	addi	a4,a2,-1
1f8019de:	0ff77713          	zext.b	a4,a4
1f8019e2:	200002b7          	lui	t0,0x20000
1f8019e6:	38028293          	addi	t0,t0,896 # 20000380 <rf_common_desc_rx_setfreq>
1f8019ea:	0342a683          	lw	a3,52(t0)
1f8019ee:	8efd                	and	a3,a3,a5
1f8019f0:	01371393          	slli	t2,a4,0x13
1f8019f4:	0076e6b3          	or	a3,a3,t2
1f8019f8:	02d2aa23          	sw	a3,52(t0)
1f8019fc:	03c2a683          	lw	a3,60(t0)
1f801a00:	8efd                	and	a3,a3,a5
1f801a02:	01771393          	slli	t2,a4,0x17
1f801a06:	0063f3b3          	and	t2,t2,t1
1f801a0a:	0076e6b3          	or	a3,a3,t2
1f801a0e:	02d2ae23          	sw	a3,60(t0)
1f801a12:	0442a683          	lw	a3,68(t0)
1f801a16:	00f6f3b3          	and	t2,a3,a5
1f801a1a:	00175693          	srli	a3,a4,0x1
1f801a1e:	06c2                	slli	a3,a3,0x10
1f801a20:	00d3e6b3          	or	a3,t2,a3
1f801a24:	04d2a223          	sw	a3,68(t0)
1f801a28:	ffe60713          	addi	a4,a2,-2
1f801a2c:	0ff77713          	zext.b	a4,a4
1f801a30:	200006b7          	lui	a3,0x20000
1f801a34:	32868693          	addi	a3,a3,808 # 20000328 <rf_common_desc_rfrx_on>
1f801a38:	46d0                	lw	a2,12(a3)
1f801a3a:	8e7d                	and	a2,a2,a5
1f801a3c:	01771293          	slli	t0,a4,0x17
1f801a40:	0062f333          	and	t1,t0,t1
1f801a44:	00666333          	or	t1,a2,t1
1f801a48:	0066a623          	sw	t1,12(a3)
1f801a4c:	4ad0                	lw	a2,20(a3)
1f801a4e:	8e7d                	and	a2,a2,a5
1f801a50:	8305                	srli	a4,a4,0x1
1f801a52:	0742                	slli	a4,a4,0x10
1f801a54:	8f51                	or	a4,a4,a2
1f801a56:	cad8                	sw	a4,20(a3)
1f801a58:	20000737          	lui	a4,0x20000
1f801a5c:	30070713          	addi	a4,a4,768 # 20000300 <rf_common_desc_rfrx_off>
1f801a60:	4354                	lw	a3,4(a4)
1f801a62:	8efd                	and	a3,a3,a5
1f801a64:	8d55                	or	a0,a0,a3
1f801a66:	c348                	sw	a0,4(a4)
1f801a68:	4754                	lw	a3,12(a4)
1f801a6a:	8ff5                	and	a5,a5,a3
1f801a6c:	8ddd                	or	a1,a1,a5
1f801a6e:	c74c                	sw	a1,12(a4)
1f801a70:	21e1                	jal	1f801f38 <rf_dcoc_calib>
1f801a72:	6785                	lui	a5,0x1
1f801a74:	50878793          	addi	a5,a5,1288 # 1508 <__STACK_SIZE+0x1208>
1f801a78:	00f11c23          	sh	a5,24(sp)
1f801a7c:	02200793          	li	a5,34
1f801a80:	00f10d23          	sb	a5,26(sp)
1f801a84:	420027b7          	lui	a5,0x42002
1f801a88:	20200713          	li	a4,514
1f801a8c:	cbd8                	sw	a4,20(a5)
1f801a8e:	400006b7          	lui	a3,0x40000
1f801a92:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1f801a96:	7701                	lui	a4,0xfffe0
1f801a98:	8ff9                	and	a5,a5,a4
1f801a9a:	6741                	lui	a4,0x10
1f801a9c:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
1f801aa0:	8fd9                	or	a5,a5,a4
1f801aa2:	18f6a223          	sw	a5,388(a3)
1f801aa6:	8660b7b7          	lui	a5,0x8660b
1f801aaa:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801aae:	c01c                	sw	a5,0(s0)
1f801ab0:	20000737          	lui	a4,0x20000
1f801ab4:	41070513          	addi	a0,a4,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f801ab8:	007ff097          	auipc	ra,0x7ff
1f801abc:	05a080e7          	jalr	90(ra) # 20000b12 <start_await_dma>
1f801ac0:	36848513          	addi	a0,s1,872
1f801ac4:	007ff097          	auipc	ra,0x7ff
1f801ac8:	04e080e7          	jalr	78(ra) # 20000b12 <start_await_dma>
1f801acc:	083c                	addi	a5,sp,24
1f801ace:	c03e                	sw	a5,0(sp)
1f801ad0:	200017b7          	lui	a5,0x20001
1f801ad4:	00078793          	mv	a5,a5
1f801ad8:	c23e                	sw	a5,4(sp)
1f801ada:	6785                	lui	a5,0x1
1f801adc:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f801ae0:	ca3e                	sw	a5,20(sp)
1f801ae2:	4782                	lw	a5,0(sp)
1f801ae4:	0007c503          	lbu	a0,0(a5)
1f801ae8:	3505                	jal	1f801908 <Radio_OnChip_Set_Freq_Sw>
1f801aea:	42002437          	lui	s0,0x42002
1f801aee:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1f801af2:	4785                	li	a5,1
1f801af4:	cc1c                	sw	a5,24(s0)
1f801af6:	470d                	li	a4,3
1f801af8:	cc18                	sw	a4,24(s0)
1f801afa:	cc1c                	sw	a5,24(s0)
1f801afc:	0c800513          	li	a0,200
1f801b00:	007ff097          	auipc	ra,0x7ff
1f801b04:	a54080e7          	jalr	-1452(ra) # 20000554 <delay_us>
1f801b08:	4c5c                	lw	a5,28(s0)
1f801b0a:	0002c737          	lui	a4,0x2c
1f801b0e:	8fd9                	or	a5,a5,a4
1f801b10:	cc5c                	sw	a5,28(s0)
1f801b12:	6725                	lui	a4,0x9
1f801b14:	80270793          	addi	a5,a4,-2046 # 8802 <__RAM_SIZE+0x4802>
1f801b18:	0cf42a23          	sw	a5,212(s0)
1f801b1c:	400004b7          	lui	s1,0x40000
1f801b20:	1844a783          	lw	a5,388(s1) # 40000184 <__StackTop+0x1fffc184>
1f801b24:	7741                	lui	a4,0xffff0
1f801b26:	8ff9                	and	a5,a5,a4
1f801b28:	19c7e793          	ori	a5,a5,412
1f801b2c:	18f4a223          	sw	a5,388(s1)
1f801b30:	3199                	jal	1f801776 <RF_OnChip_KVCO_CAL_Trig>
1f801b32:	4c5c                	lw	a5,28(s0)
1f801b34:	83b9                	srli	a5,a5,0xe
1f801b36:	8b8d                	andi	a5,a5,3
1f801b38:	46d2                	lw	a3,20(sp)
1f801b3a:	00f695b3          	sll	a1,a3,a5
1f801b3e:	47e1                	li	a5,24
1f801b40:	c42e                	sw	a1,8(sp)
1f801b42:	02f5d7b3          	divu	a5,a1,a5
1f801b46:	03278693          	addi	a3,a5,50
1f801b4a:	c636                	sw	a3,12(sp)
1f801b4c:	8536                	mv	a0,a3
1f801b4e:	007ff097          	auipc	ra,0x7ff
1f801b52:	a06080e7          	jalr	-1530(ra) # 20000554 <delay_us>
1f801b56:	0f042603          	lw	a2,240(s0)
1f801b5a:	c832                	sw	a2,16(sp)
1f801b5c:	1844a783          	lw	a5,388(s1)
1f801b60:	7741                	lui	a4,0xffff0
1f801b62:	8ff9                	and	a5,a5,a4
1f801b64:	2647e793          	ori	a5,a5,612
1f801b68:	18f4a223          	sw	a5,388(s1)
1f801b6c:	3129                	jal	1f801776 <RF_OnChip_KVCO_CAL_Trig>
1f801b6e:	4532                	lw	a0,12(sp)
1f801b70:	007ff097          	auipc	ra,0x7ff
1f801b74:	9e4080e7          	jalr	-1564(ra) # 20000554 <delay_us>
1f801b78:	0f042783          	lw	a5,240(s0)
1f801b7c:	1844a703          	lw	a4,388(s1)
1f801b80:	76c1                	lui	a3,0xffff0
1f801b82:	8f75                	and	a4,a4,a3
1f801b84:	20076713          	ori	a4,a4,512
1f801b88:	18e4a223          	sw	a4,388(s1)
1f801b8c:	4c58                	lw	a4,28(s0)
1f801b8e:	7681                	lui	a3,0xfffe0
1f801b90:	16fd                	addi	a3,a3,-1 # fffdffff <__StackTop+0xdffdbfff>
1f801b92:	8f75                	and	a4,a4,a3
1f801b94:	cc58                	sw	a4,28(s0)
1f801b96:	6725                	lui	a4,0x9
1f801b98:	81970713          	addi	a4,a4,-2023 # 8819 <__RAM_SIZE+0x4819>
1f801b9c:	0ce42a23          	sw	a4,212(s0)
1f801ba0:	00200737          	lui	a4,0x200
1f801ba4:	177d                	addi	a4,a4,-1 # 1fffff <__ROM_SIZE+0x1bffff>
1f801ba6:	8ff9                	and	a5,a5,a4
1f801ba8:	4642                	lw	a2,16(sp)
1f801baa:	8f71                	and	a4,a4,a2
1f801bac:	8f99                	sub	a5,a5,a4
1f801bae:	00179713          	slli	a4,a5,0x1
1f801bb2:	97ba                	add	a5,a5,a4
1f801bb4:	0786                	slli	a5,a5,0x1
1f801bb6:	45a2                	lw	a1,8(sp)
1f801bb8:	00559713          	slli	a4,a1,0x5
1f801bbc:	8f0d                	sub	a4,a4,a1
1f801bbe:	070a                	slli	a4,a4,0x2
1f801bc0:	972e                	add	a4,a4,a1
1f801bc2:	02f75733          	divu	a4,a4,a5
1f801bc6:	46a9                	li	a3,10
1f801bc8:	02d77633          	remu	a2,a4,a3
1f801bcc:	00563613          	sltiu	a2,a2,5
1f801bd0:	00164613          	xori	a2,a2,1
1f801bd4:	02d75733          	divu	a4,a4,a3
1f801bd8:	0705                	addi	a4,a4,1
1f801bda:	9732                	add	a4,a4,a2
1f801bdc:	4512                	lw	a0,4(sp)
1f801bde:	00e50123          	sb	a4,2(a0)
1f801be2:	0fa00713          	li	a4,250
1f801be6:	02e58733          	mul	a4,a1,a4
1f801bea:	02f75733          	divu	a4,a4,a5
1f801bee:	02d75633          	divu	a2,a4,a3
1f801bf2:	060d                	addi	a2,a2,3
1f801bf4:	02d77733          	remu	a4,a4,a3
1f801bf8:	00573713          	sltiu	a4,a4,5
1f801bfc:	00174713          	xori	a4,a4,1
1f801c00:	9732                	add	a4,a4,a2
1f801c02:	00e50023          	sb	a4,0(a0)
1f801c06:	1f400713          	li	a4,500
1f801c0a:	02e58733          	mul	a4,a1,a4
1f801c0e:	02f757b3          	divu	a5,a4,a5
1f801c12:	02d7f733          	remu	a4,a5,a3
1f801c16:	00573713          	sltiu	a4,a4,5
1f801c1a:	00174713          	xori	a4,a4,1
1f801c1e:	02d7d7b3          	divu	a5,a5,a3
1f801c22:	0799                	addi	a5,a5,6
1f801c24:	97ba                	add	a5,a5,a4
1f801c26:	00f500a3          	sb	a5,1(a0)
1f801c2a:	4782                	lw	a5,0(sp)
1f801c2c:	0785                	addi	a5,a5,1
1f801c2e:	c03e                	sw	a5,0(sp)
1f801c30:	00350793          	addi	a5,a0,3
1f801c34:	c23e                	sw	a5,4(sp)
1f801c36:	20001737          	lui	a4,0x20001
1f801c3a:	00970713          	addi	a4,a4,9 # 20001009 <g_hp+0x9>
1f801c3e:	eae792e3          	bne	a5,a4,1f801ae2 <RF_OnChip_Init+0x1ae>
1f801c42:	20000537          	lui	a0,0x20000
1f801c46:	35050513          	addi	a0,a0,848 # 20000350 <rf_common_desc_rftx_off>
1f801c4a:	007ff097          	auipc	ra,0x7ff
1f801c4e:	ec8080e7          	jalr	-312(ra) # 20000b12 <start_await_dma>
1f801c52:	40000737          	lui	a4,0x40000
1f801c56:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
1f801c5a:	7681                	lui	a3,0xfffe0
1f801c5c:	8ff5                	and	a5,a5,a3
1f801c5e:	2007e793          	ori	a5,a5,512
1f801c62:	18f72223          	sw	a5,388(a4)
1f801c66:	00042a23          	sw	zero,20(s0)
1f801c6a:	007ff097          	auipc	ra,0x7ff
1f801c6e:	e5c080e7          	jalr	-420(ra) # 20000ac6 <trigger_gpadc_temp_sampling>
1f801c72:	4529                	li	a0,10
1f801c74:	007ff097          	auipc	ra,0x7ff
1f801c78:	8e0080e7          	jalr	-1824(ra) # 20000554 <delay_us>
1f801c7c:	40040737          	lui	a4,0x40040
1f801c80:	5774                	lw	a3,108(a4)
1f801c82:	200017b7          	lui	a5,0x20001
1f801c86:	00d79823          	sh	a3,16(a5) # 20001010 <gpadc_temp_norm>
1f801c8a:	0e842783          	lw	a5,232(s0)
1f801c8e:	9bf9                	andi	a5,a5,-2
1f801c90:	0ef42423          	sw	a5,232(s0)
1f801c94:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
1f801c98:	405c                	lw	a5,4(s0)
1f801c9a:	9bf9                	andi	a5,a5,-2
1f801c9c:	c05c                	sw	a5,4(s0)
1f801c9e:	007ff097          	auipc	ra,0x7ff
1f801ca2:	19a080e7          	jalr	410(ra) # 20000e38 <RF_OnChip_Cali_Cfg>
1f801ca6:	4501                	li	a0,0
1f801ca8:	3e29                	jal	1f8017c2 <omw_rf_set_tx_pwr_lvl>
1f801caa:	5092                	lw	ra,36(sp)
1f801cac:	5402                	lw	s0,32(sp)
1f801cae:	44f2                	lw	s1,28(sp)
1f801cb0:	02810113          	addi	sp,sp,40
1f801cb4:	8082                	ret

1f801cb6 <start_adc_cap>:
1f801cb6:	1161                	addi	sp,sp,-8
1f801cb8:	400007b7          	lui	a5,0x40000
1f801cbc:	4705                	li	a4,1
1f801cbe:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801cc2:	420007b7          	lui	a5,0x42000
1f801cc6:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801cca:	c23e                	sw	a5,4(sp)
1f801ccc:	42000637          	lui	a2,0x42000
1f801cd0:	46cd                	li	a3,19
1f801cd2:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801cd6:	4712                	lw	a4,4(sp)
1f801cd8:	8f99                	sub	a5,a5,a4
1f801cda:	fef6fce3          	bgeu	a3,a5,1f801cd2 <start_adc_cap+0x1c>
1f801cde:	400007b7          	lui	a5,0x40000
1f801ce2:	470d                	li	a4,3
1f801ce4:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801ce8:	420007b7          	lui	a5,0x42000
1f801cec:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801cf0:	c03e                	sw	a5,0(sp)
1f801cf2:	42000637          	lui	a2,0x42000
1f801cf6:	46cd                	li	a3,19
1f801cf8:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801cfc:	4702                	lw	a4,0(sp)
1f801cfe:	8f99                	sub	a5,a5,a4
1f801d00:	fef6fce3          	bgeu	a3,a5,1f801cf8 <start_adc_cap+0x42>
1f801d04:	400007b7          	lui	a5,0x40000
1f801d08:	4705                	li	a4,1
1f801d0a:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801d0e:	40000737          	lui	a4,0x40000
1f801d12:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
1f801d16:	8b9d                	andi	a5,a5,7
1f801d18:	ffed                	bnez	a5,1f801d12 <start_adc_cap+0x5c>
1f801d1a:	40000737          	lui	a4,0x40000
1f801d1e:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
1f801d22:	000907b7          	lui	a5,0x90
1f801d26:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
1f801d28:	16f72823          	sw	a5,368(a4)
1f801d2c:	0121                	addi	sp,sp,8
1f801d2e:	8082                	ret

1f801d30 <get_dc_info_iq>:
1f801d30:	fcc10113          	addi	sp,sp,-52
1f801d34:	d806                	sw	ra,48(sp)
1f801d36:	d622                	sw	s0,44(sp)
1f801d38:	d426                	sw	s1,40(sp)
1f801d3a:	200007b7          	lui	a5,0x20000
1f801d3e:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
1f801d42:	0047a303          	lw	t1,4(a5)
1f801d46:	4788                	lw	a0,8(a5)
1f801d48:	47cc                	lw	a1,12(a5)
1f801d4a:	4b90                	lw	a2,16(a5)
1f801d4c:	4bd4                	lw	a3,20(a5)
1f801d4e:	4f98                	lw	a4,24(a5)
1f801d50:	4fdc                	lw	a5,28(a5)
1f801d52:	c416                	sw	t0,8(sp)
1f801d54:	c61a                	sw	t1,12(sp)
1f801d56:	c82a                	sw	a0,16(sp)
1f801d58:	ca2e                	sw	a1,20(sp)
1f801d5a:	cc32                	sw	a2,24(sp)
1f801d5c:	ce36                	sw	a3,28(sp)
1f801d5e:	d03a                	sw	a4,32(sp)
1f801d60:	d23e                	sw	a5,36(sp)
1f801d62:	400007b7          	lui	a5,0x40000
1f801d66:	00110737          	lui	a4,0x110
1f801d6a:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
1f801d6e:	01090737          	lui	a4,0x1090
1f801d72:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
1f801d74:	16e7a823          	sw	a4,368(a5)
1f801d78:	53d8                	lw	a4,36(a5)
1f801d7a:	6689                	lui	a3,0x2
1f801d7c:	8f55                	or	a4,a4,a3
1f801d7e:	d3d8                	sw	a4,36(a5)
1f801d80:	47a1                	li	a5,8
1f801d82:	c23e                	sw	a5,4(sp)
1f801d84:	4401                	li	s0,0
1f801d86:	4481                	li	s1,0
1f801d88:	200007b7          	lui	a5,0x20000
1f801d8c:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
1f801d90:	c03e                	sw	a5,0(sp)
1f801d92:	a82d                	j	1f801dcc <get_dc_info_iq+0x9c>
1f801d94:	943a                	add	s0,s0,a4
1f801d96:	0691                	addi	a3,a3,4 # 2004 <__STACK_SIZE+0x1d04>
1f801d98:	4782                	lw	a5,0(sp)
1f801d9a:	02f68563          	beq	a3,a5,1f801dc4 <get_dc_info_iq+0x94>
1f801d9e:	429c                	lw	a5,0(a3)
1f801da0:	00a7d713          	srli	a4,a5,0xa
1f801da4:	3ff77613          	andi	a2,a4,1023
1f801da8:	20077713          	andi	a4,a4,512
1f801dac:	c319                	beqz	a4,1f801db2 <get_dc_info_iq+0x82>
1f801dae:	c0060613          	addi	a2,a2,-1024
1f801db2:	94b2                	add	s1,s1,a2
1f801db4:	3ff7f713          	andi	a4,a5,1023
1f801db8:	2007f793          	andi	a5,a5,512
1f801dbc:	dfe1                	beqz	a5,1f801d94 <get_dc_info_iq+0x64>
1f801dbe:	c0070713          	addi	a4,a4,-1024
1f801dc2:	bfc9                	j	1f801d94 <get_dc_info_iq+0x64>
1f801dc4:	4792                	lw	a5,4(sp)
1f801dc6:	17fd                	addi	a5,a5,-1
1f801dc8:	c23e                	sw	a5,4(sp)
1f801dca:	c789                	beqz	a5,1f801dd4 <get_dc_info_iq+0xa4>
1f801dcc:	35ed                	jal	1f801cb6 <start_adc_cap>
1f801dce:	200006b7          	lui	a3,0x20000
1f801dd2:	b7f1                	j	1f801d9e <get_dc_info_iq+0x6e>
1f801dd4:	200007b7          	lui	a5,0x20000
1f801dd8:	42b2                	lw	t0,12(sp)
1f801dda:	4342                	lw	t1,16(sp)
1f801ddc:	4552                	lw	a0,20(sp)
1f801dde:	45e2                	lw	a1,24(sp)
1f801de0:	4672                	lw	a2,28(sp)
1f801de2:	5682                	lw	a3,32(sp)
1f801de4:	5712                	lw	a4,36(sp)
1f801de6:	43a2                	lw	t2,8(sp)
1f801de8:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
1f801dec:	0057a223          	sw	t0,4(a5)
1f801df0:	0067a423          	sw	t1,8(a5)
1f801df4:	c7c8                	sw	a0,12(a5)
1f801df6:	cb8c                	sw	a1,16(a5)
1f801df8:	cbd0                	sw	a2,20(a5)
1f801dfa:	cf94                	sw	a3,24(a5)
1f801dfc:	cfd8                	sw	a4,28(a5)
1f801dfe:	41f4d513          	srai	a0,s1,0x1f
1f801e02:	0ff57513          	zext.b	a0,a0
1f801e06:	9526                	add	a0,a0,s1
1f801e08:	8521                	srai	a0,a0,0x8
1f801e0a:	0542                	slli	a0,a0,0x10
1f801e0c:	41f45793          	srai	a5,s0,0x1f
1f801e10:	0ff7f793          	zext.b	a5,a5
1f801e14:	97a2                	add	a5,a5,s0
1f801e16:	87a1                	srai	a5,a5,0x8
1f801e18:	07c2                	slli	a5,a5,0x10
1f801e1a:	83c1                	srli	a5,a5,0x10
1f801e1c:	8d5d                	or	a0,a0,a5
1f801e1e:	50c2                	lw	ra,48(sp)
1f801e20:	5432                	lw	s0,44(sp)
1f801e22:	54a2                	lw	s1,40(sp)
1f801e24:	03410113          	addi	sp,sp,52
1f801e28:	8082                	ret

1f801e2a <rf_dcoc_calib_iq_bq>:
1f801e2a:	1101                	addi	sp,sp,-32
1f801e2c:	ce06                	sw	ra,28(sp)
1f801e2e:	cc22                	sw	s0,24(sp)
1f801e30:	ca26                	sw	s1,20(sp)
1f801e32:	108017b7          	lui	a5,0x10801
1f801e36:	81078793          	addi	a5,a5,-2032 # 10800810 <__ROM_SIZE+0x107c0810>
1f801e3a:	8f89                	sub	a5,a5,a0
1f801e3c:	078a                	slli	a5,a5,0x2
1f801e3e:	c83e                	sw	a5,16(sp)
1f801e40:	0512                	slli	a0,a0,0x4
1f801e42:	08800793          	li	a5,136
1f801e46:	40a78533          	sub	a0,a5,a0
1f801e4a:	420017b7          	lui	a5,0x42001
1f801e4e:	10a7a223          	sw	a0,260(a5) # 42001104 <__StackTop+0x21ffd104>
1f801e52:	3df9                	jal	1f801d30 <get_dc_info_iq>
1f801e54:	41055493          	srai	s1,a0,0x10
1f801e58:	01051413          	slli	s0,a0,0x10
1f801e5c:	8441                	srai	s0,s0,0x10
1f801e5e:	0c000793          	li	a5,192
1f801e62:	c23e                	sw	a5,4(sp)
1f801e64:	fc000793          	li	a5,-64
1f801e68:	c03e                	sw	a5,0(sp)
1f801e6a:	02905163          	blez	s1,1f801e8c <rf_dcoc_calib_iq_bq+0x62>
1f801e6e:	0c000793          	li	a5,192
1f801e72:	c63e                	sw	a5,12(sp)
1f801e74:	fc000793          	li	a5,-64
1f801e78:	c43e                	sw	a5,8(sp)
1f801e7a:	00805e63          	blez	s0,1f801e96 <rf_dcoc_calib_iq_bq+0x6c>
1f801e7e:	04d1                	addi	s1,s1,20
1f801e80:	0294b493          	sltiu	s1,s1,41
1f801e84:	0451                	addi	s0,s0,20
1f801e86:	02943413          	sltiu	s0,s0,41
1f801e8a:	a0b1                	j	1f801ed6 <rf_dcoc_calib_iq_bq+0xac>
1f801e8c:	04000793          	li	a5,64
1f801e90:	c23e                	sw	a5,4(sp)
1f801e92:	c03e                	sw	a5,0(sp)
1f801e94:	bfe9                	j	1f801e6e <rf_dcoc_calib_iq_bq+0x44>
1f801e96:	04000793          	li	a5,64
1f801e9a:	c63e                	sw	a5,12(sp)
1f801e9c:	c43e                	sw	a5,8(sp)
1f801e9e:	b7c5                	j	1f801e7e <rf_dcoc_calib_iq_bq+0x54>
1f801ea0:	46c2                	lw	a3,16(sp)
1f801ea2:	429c                	lw	a5,0(a3)
1f801ea4:	fff01737          	lui	a4,0xfff01
1f801ea8:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
1f801eaa:	8f7d                	and	a4,a4,a5
1f801eac:	4792                	lw	a5,4(sp)
1f801eae:	07b2                	slli	a5,a5,0xc
1f801eb0:	8fd9                	or	a5,a5,a4
1f801eb2:	c29c                	sw	a5,0(a3)
1f801eb4:	ec0d                	bnez	s0,1f801eee <rf_dcoc_calib_iq_bq+0xc4>
1f801eb6:	a01d                	j	1f801edc <rf_dcoc_calib_iq_bq+0xb2>
1f801eb8:	4592                	lw	a1,4(sp)
1f801eba:	95b6                	add	a1,a1,a3
1f801ebc:	c22e                	sw	a1,4(sp)
1f801ebe:	c036                	sw	a3,0(sp)
1f801ec0:	a8b9                	j	1f801f1e <rf_dcoc_calib_iq_bq+0xf4>
1f801ec2:	46b2                	lw	a3,12(sp)
1f801ec4:	96b2                	add	a3,a3,a2
1f801ec6:	c636                	sw	a3,12(sp)
1f801ec8:	c432                	sw	a2,8(sp)
1f801eca:	0751                	addi	a4,a4,20
1f801ecc:	02973493          	sltiu	s1,a4,41
1f801ed0:	07d1                	addi	a5,a5,20
1f801ed2:	0297b413          	sltiu	s0,a5,41
1f801ed6:	d4e9                	beqz	s1,1f801ea0 <rf_dcoc_calib_iq_bq+0x76>
1f801ed8:	04041b63          	bnez	s0,1f801f2e <rf_dcoc_calib_iq_bq+0x104>
1f801edc:	46c2                	lw	a3,16(sp)
1f801ede:	429c                	lw	a5,0(a3)
1f801ee0:	777d                	lui	a4,0xfffff
1f801ee2:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
1f801ee4:	8f7d                	and	a4,a4,a5
1f801ee6:	47b2                	lw	a5,12(sp)
1f801ee8:	0792                	slli	a5,a5,0x4
1f801eea:	8fd9                	or	a5,a5,a4
1f801eec:	c29c                	sw	a5,0(a3)
1f801eee:	3589                	jal	1f801d30 <get_dc_info_iq>
1f801ef0:	41055713          	srai	a4,a0,0x10
1f801ef4:	01051793          	slli	a5,a0,0x10
1f801ef8:	87c1                	srai	a5,a5,0x10
1f801efa:	4602                	lw	a2,0(sp)
1f801efc:	40165693          	srai	a3,a2,0x1
1f801f00:	02c68763          	beq	a3,a2,1f801f2e <rf_dcoc_calib_iq_bq+0x104>
1f801f04:	45a2                	lw	a1,8(sp)
1f801f06:	4015d613          	srai	a2,a1,0x1
1f801f0a:	02b60263          	beq	a2,a1,1f801f2e <rf_dcoc_calib_iq_bq+0x104>
1f801f0e:	00049863          	bnez	s1,1f801f1e <rf_dcoc_calib_iq_bq+0xf4>
1f801f12:	fa0743e3          	bltz	a4,1f801eb8 <rf_dcoc_calib_iq_bq+0x8e>
1f801f16:	4592                	lw	a1,4(sp)
1f801f18:	8d95                	sub	a1,a1,a3
1f801f1a:	c22e                	sw	a1,4(sp)
1f801f1c:	c036                	sw	a3,0(sp)
1f801f1e:	f455                	bnez	s0,1f801eca <rf_dcoc_calib_iq_bq+0xa0>
1f801f20:	fa07c1e3          	bltz	a5,1f801ec2 <rf_dcoc_calib_iq_bq+0x98>
1f801f24:	46b2                	lw	a3,12(sp)
1f801f26:	8e91                	sub	a3,a3,a2
1f801f28:	c636                	sw	a3,12(sp)
1f801f2a:	c432                	sw	a2,8(sp)
1f801f2c:	bf79                	j	1f801eca <rf_dcoc_calib_iq_bq+0xa0>
1f801f2e:	40f2                	lw	ra,28(sp)
1f801f30:	4462                	lw	s0,24(sp)
1f801f32:	44d2                	lw	s1,20(sp)
1f801f34:	6105                	addi	sp,sp,32
1f801f36:	8082                	ret

1f801f38 <rf_dcoc_calib>:
1f801f38:	1151                	addi	sp,sp,-12
1f801f3a:	c406                	sw	ra,8(sp)
1f801f3c:	c222                	sw	s0,4(sp)
1f801f3e:	c026                	sw	s1,0(sp)
1f801f40:	20000737          	lui	a4,0x20000
1f801f44:	8660b7b7          	lui	a5,0x8660b
1f801f48:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801f4c:	38f72023          	sw	a5,896(a4) # 20000380 <rf_common_desc_rx_setfreq>
1f801f50:	20000537          	lui	a0,0x20000
1f801f54:	4b850513          	addi	a0,a0,1208 # 200004b8 <rf_desc_dcoc_calib_rx_on>
1f801f58:	007ff097          	auipc	ra,0x7ff
1f801f5c:	bba080e7          	jalr	-1094(ra) # 20000b12 <start_await_dma>
1f801f60:	42002737          	lui	a4,0x42002
1f801f64:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
1f801f68:	f40006b7          	lui	a3,0xf4000
1f801f6c:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
1f801f6e:	8ff5                	and	a5,a5,a3
1f801f70:	080006b7          	lui	a3,0x8000
1f801f74:	8fd5                	or	a5,a5,a3
1f801f76:	0cf72223          	sw	a5,196(a4)
1f801f7a:	420016b7          	lui	a3,0x42001
1f801f7e:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
1f801f82:	0017e793          	ori	a5,a5,1
1f801f86:	10f6a023          	sw	a5,256(a3)
1f801f8a:	0c072783          	lw	a5,192(a4)
1f801f8e:	9bbd                	andi	a5,a5,-17
1f801f90:	0cf72023          	sw	a5,192(a4)
1f801f94:	4401                	li	s0,0
1f801f96:	44a5                	li	s1,9
1f801f98:	0ff47513          	zext.b	a0,s0
1f801f9c:	3579                	jal	1f801e2a <rf_dcoc_calib_iq_bq>
1f801f9e:	0405                	addi	s0,s0,1
1f801fa0:	fe941ce3          	bne	s0,s1,1f801f98 <rf_dcoc_calib+0x60>
1f801fa4:	200016b7          	lui	a3,0x20001
1f801fa8:	01468693          	addi	a3,a3,20 # 20001014 <rf_rx_abb_bq_dcoc>
1f801fac:	420027b7          	lui	a5,0x42002
1f801fb0:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
1f801fb4:	42002637          	lui	a2,0x42002
1f801fb8:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
1f801fbc:	4398                	lw	a4,0(a5)
1f801fbe:	8311                	srli	a4,a4,0x4
1f801fc0:	00e69023          	sh	a4,0(a3)
1f801fc4:	0791                	addi	a5,a5,4
1f801fc6:	0689                	addi	a3,a3,2
1f801fc8:	fec79ae3          	bne	a5,a2,1f801fbc <rf_dcoc_calib+0x84>
1f801fcc:	42002737          	lui	a4,0x42002
1f801fd0:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1f801fd4:	0107e793          	ori	a5,a5,16
1f801fd8:	0cf72023          	sw	a5,192(a4)
1f801fdc:	42001737          	lui	a4,0x42001
1f801fe0:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
1f801fe4:	9bf9                	andi	a5,a5,-2
1f801fe6:	10f72023          	sw	a5,256(a4)
1f801fea:	20000537          	lui	a0,0x20000
1f801fee:	4a050513          	addi	a0,a0,1184 # 200004a0 <rf_desc_dcoc_calib_rx_off>
1f801ff2:	007ff097          	auipc	ra,0x7ff
1f801ff6:	b20080e7          	jalr	-1248(ra) # 20000b12 <start_await_dma>
1f801ffa:	40a2                	lw	ra,8(sp)
1f801ffc:	4412                	lw	s0,4(sp)
1f801ffe:	4482                	lw	s1,0(sp)
1f802000:	0131                	addi	sp,sp,12
1f802002:	8082                	ret

1f802004 <omw_clkcal_poll_corner>:
1f802004:	1151                	addi	sp,sp,-12
1f802006:	c406                	sw	ra,8(sp)
1f802008:	c222                	sw	s0,4(sp)
1f80200a:	c026                	sw	s1,0(sp)
1f80200c:	40000437          	lui	s0,0x40000
1f802010:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f802014:	0fe7f793          	andi	a5,a5,254
1f802018:	06f40823          	sb	a5,112(s0)
1f80201c:	6785                	lui	a5,0x1
1f80201e:	07a1                	addi	a5,a5,8 # 1008 <__STACK_SIZE+0xd08>
1f802020:	06f41a23          	sh	a5,116(s0)
1f802024:	47a9                	li	a5,10
1f802026:	dc3c                	sw	a5,120(s0)
1f802028:	07044783          	lbu	a5,112(s0)
1f80202c:	0ff7f793          	zext.b	a5,a5
1f802030:	0027e793          	ori	a5,a5,2
1f802034:	06f40823          	sb	a5,112(s0)
1f802038:	06400513          	li	a0,100
1f80203c:	007fe097          	auipc	ra,0x7fe
1f802040:	518080e7          	jalr	1304(ra) # 20000554 <delay_us>
1f802044:	07044783          	lbu	a5,112(s0)
1f802048:	0fd7f793          	andi	a5,a5,253
1f80204c:	06f40823          	sb	a5,112(s0)
1f802050:	06400513          	li	a0,100
1f802054:	007fe097          	auipc	ra,0x7fe
1f802058:	500080e7          	jalr	1280(ra) # 20000554 <delay_us>
1f80205c:	583c                	lw	a5,112(s0)
1f80205e:	0017e793          	ori	a5,a5,1
1f802062:	d83c                	sw	a5,112(s0)
1f802064:	40000737          	lui	a4,0x40000
1f802068:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
1f80206c:	8bc1                	andi	a5,a5,16
1f80206e:	dfed                	beqz	a5,1f802068 <omw_clkcal_poll_corner+0x64>
1f802070:	40000437          	lui	s0,0x40000
1f802074:	5c64                	lw	s1,124(s0)
1f802076:	583c                	lw	a5,112(s0)
1f802078:	9bf9                	andi	a5,a5,-2
1f80207a:	d83c                	sw	a5,112(s0)
1f80207c:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f802080:	0ff7f793          	zext.b	a5,a5
1f802084:	0027e793          	ori	a5,a5,2
1f802088:	06f40823          	sb	a5,112(s0)
1f80208c:	06400513          	li	a0,100
1f802090:	007fe097          	auipc	ra,0x7fe
1f802094:	4c4080e7          	jalr	1220(ra) # 20000554 <delay_us>
1f802098:	07044783          	lbu	a5,112(s0)
1f80209c:	0fd7f793          	andi	a5,a5,253
1f8020a0:	06f40823          	sb	a5,112(s0)
1f8020a4:	06400513          	li	a0,100
1f8020a8:	007fe097          	auipc	ra,0x7fe
1f8020ac:	4ac080e7          	jalr	1196(ra) # 20000554 <delay_us>
1f8020b0:	8526                	mv	a0,s1
1f8020b2:	40a2                	lw	ra,8(sp)
1f8020b4:	4412                	lw	s0,4(sp)
1f8020b6:	4482                	lw	s1,0(sp)
1f8020b8:	0131                	addi	sp,sp,12
1f8020ba:	8082                	ret

1f8020bc <otp_per_chip_calib>:
1f8020bc:	1151                	addi	sp,sp,-12
1f8020be:	c406                	sw	ra,8(sp)
1f8020c0:	c222                	sw	s0,4(sp)
1f8020c2:	c026                	sw	s1,0(sp)
1f8020c4:	1f804737          	lui	a4,0x1f804
1f8020c8:	f3074783          	lbu	a5,-208(a4) # 1f803f30 <__etext+0x1884>
1f8020cc:	0ff7f793          	zext.b	a5,a5
1f8020d0:	200016b7          	lui	a3,0x20001
1f8020d4:	02f68723          	sb	a5,46(a3) # 2000102e <rf_bg_vtrim>
1f8020d8:	f3274603          	lbu	a2,-206(a4)
1f8020dc:	200016b7          	lui	a3,0x20001
1f8020e0:	02c68523          	sb	a2,42(a3) # 2000102a <aon_rg_bg_vref_trim>
1f8020e4:	f3475603          	lhu	a2,-204(a4)
1f8020e8:	200016b7          	lui	a3,0x20001
1f8020ec:	02c69323          	sh	a2,38(a3) # 20001026 <aon_rco24m_cc>
1f8020f0:	f3675603          	lhu	a2,-202(a4)
1f8020f4:	200016b7          	lui	a3,0x20001
1f8020f8:	02c69423          	sh	a2,40(a3) # 20001028 <aon_rco32k_cc>
1f8020fc:	f3875603          	lhu	a2,-200(a4)
1f802100:	200016b7          	lui	a3,0x20001
1f802104:	02c69823          	sh	a2,48(a3) # 20001030 <rf_tgt_freq>
1f802108:	f6475703          	lhu	a4,-156(a4)
1f80210c:	0742                	slli	a4,a4,0x10
1f80210e:	8341                	srli	a4,a4,0x10
1f802110:	66c1                	lui	a3,0x10
1f802112:	16fd                	addi	a3,a3,-1 # ffff <__RAM_SIZE+0xbfff>
1f802114:	00d70d63          	beq	a4,a3,1f80212e <otp_per_chip_calib+0x72>
1f802118:	0752                	slli	a4,a4,0x14
1f80211a:	8351                	srli	a4,a4,0x14
1f80211c:	30800693          	li	a3,776
1f802120:	1ae6e463          	bltu	a3,a4,1f8022c8 <otp_per_chip_calib+0x20c>
1f802124:	20001737          	lui	a4,0x20001
1f802128:	468d                	li	a3,3
1f80212a:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f80212e:	0ff00713          	li	a4,255
1f802132:	20e78c63          	beq	a5,a4,1f80234a <otp_per_chip_calib+0x28e>
1f802136:	42002637          	lui	a2,0x42002
1f80213a:	4618                	lw	a4,8(a2)
1f80213c:	880006b7          	lui	a3,0x88000
1f802140:	16fd                	addi	a3,a3,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f802142:	8f75                	and	a4,a4,a3
1f802144:	07ee                	slli	a5,a5,0x1b
1f802146:	8fd9                	or	a5,a5,a4
1f802148:	c61c                	sw	a5,8(a2)
1f80214a:	200017b7          	lui	a5,0x20001
1f80214e:	0307d703          	lhu	a4,48(a5) # 20001030 <rf_tgt_freq>
1f802152:	67c1                	lui	a5,0x10
1f802154:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1f802156:	20f70b63          	beq	a4,a5,1f80236c <otp_per_chip_calib+0x2b0>
1f80215a:	42002437          	lui	s0,0x42002
1f80215e:	4044                	lw	s1,4(s0)
1f802160:	445c                	lw	a5,12(s0)
1f802162:	1007e793          	ori	a5,a5,256
1f802166:	c45c                	sw	a5,12(s0)
1f802168:	405c                	lw	a5,4(s0)
1f80216a:	01c7e793          	ori	a5,a5,28
1f80216e:	c05c                	sw	a5,4(s0)
1f802170:	405c                	lw	a5,4(s0)
1f802172:	2007e793          	ori	a5,a5,512
1f802176:	c05c                	sw	a5,4(s0)
1f802178:	441c                	lw	a5,8(s0)
1f80217a:	87f7f793          	andi	a5,a5,-1921
1f80217e:	2807e793          	ori	a5,a5,640
1f802182:	c41c                	sw	a5,8(s0)
1f802184:	3541                	jal	1f802004 <omw_clkcal_poll_corner>
1f802186:	445c                	lw	a5,12(s0)
1f802188:	eff7f793          	andi	a5,a5,-257
1f80218c:	c45c                	sw	a5,12(s0)
1f80218e:	c044                	sw	s1,4(s0)
1f802190:	200017b7          	lui	a5,0x20001
1f802194:	0307d783          	lhu	a5,48(a5) # 20001030 <rf_tgt_freq>
1f802198:	0003b6b7          	lui	a3,0x3b
1f80219c:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
1f8021a0:	02a6e733          	rem	a4,a3,a0
1f8021a4:	01f55613          	srli	a2,a0,0x1f
1f8021a8:	962a                	add	a2,a2,a0
1f8021aa:	8605                	srai	a2,a2,0x1
1f8021ac:	00c72733          	slt	a4,a4,a2
1f8021b0:	00174713          	xori	a4,a4,1
1f8021b4:	02a6c6b3          	div	a3,a3,a0
1f8021b8:	9736                	add	a4,a4,a3
1f8021ba:	40e78533          	sub	a0,a5,a4
1f8021be:	46e1                	li	a3,24
1f8021c0:	02d54633          	div	a2,a0,a3
1f8021c4:	41f55593          	srai	a1,a0,0x1f
1f8021c8:	00a5c733          	xor	a4,a1,a0
1f8021cc:	8f0d                	sub	a4,a4,a1
1f8021ce:	02d76733          	rem	a4,a4,a3
1f8021d2:	46ad                	li	a3,11
1f8021d4:	4781                	li	a5,0
1f8021d6:	00e6d463          	bge	a3,a4,1f8021de <otp_per_chip_calib+0x122>
1f8021da:	0015e793          	ori	a5,a1,1
1f8021de:	963e                	add	a2,a2,a5
1f8021e0:	0ff67793          	zext.b	a5,a2
1f8021e4:	00578713          	addi	a4,a5,5
1f8021e8:	0ff77713          	zext.b	a4,a4
1f8021ec:	0f000593          	li	a1,240
1f8021f0:	4681                	li	a3,0
1f8021f2:	00e5e963          	bltu	a1,a4,1f802204 <otp_per_chip_calib+0x148>
1f8021f6:	86ba                	mv	a3,a4
1f8021f8:	45bd                	li	a1,15
1f8021fa:	00e5f363          	bgeu	a1,a4,1f802200 <otp_per_chip_calib+0x144>
1f8021fe:	46bd                	li	a3,15
1f802200:	0ff6f693          	zext.b	a3,a3
1f802204:	20001737          	lui	a4,0x20001
1f802208:	02d707a3          	sb	a3,47(a4) # 2000102f <rf_rg_ldo_sx_vc>
1f80220c:	00260713          	addi	a4,a2,2 # 42002002 <__StackTop+0x21ffe002>
1f802210:	0706                	slli	a4,a4,0x1
1f802212:	0ff77713          	zext.b	a4,a4
1f802216:	0f000593          	li	a1,240
1f80221a:	4681                	li	a3,0
1f80221c:	00e5e963          	bltu	a1,a4,1f80222e <otp_per_chip_calib+0x172>
1f802220:	86ba                	mv	a3,a4
1f802222:	45fd                	li	a1,31
1f802224:	00e5f363          	bgeu	a1,a4,1f80222a <otp_per_chip_calib+0x16e>
1f802228:	46fd                	li	a3,31
1f80222a:	0ff6f693          	zext.b	a3,a3
1f80222e:	20001737          	lui	a4,0x20001
1f802232:	02d706a3          	sb	a3,45(a4) # 2000102d <rf_aon_dig_core_vc>
1f802236:	0786                	slli	a5,a5,0x1
1f802238:	0795                	addi	a5,a5,5
1f80223a:	20001737          	lui	a4,0x20001
1f80223e:	02f705a3          	sb	a5,43(a4) # 2000102b <rf_aon_adda_vc>
1f802242:	00860793          	addi	a5,a2,8
1f802246:	0786                	slli	a5,a5,0x1
1f802248:	20001737          	lui	a4,0x20001
1f80224c:	02f70623          	sb	a5,44(a4) # 2000102c <rf_aon_adda_vc_tx>
1f802250:	200017b7          	lui	a5,0x20001
1f802254:	02e7c703          	lbu	a4,46(a5) # 2000102e <rf_bg_vtrim>
1f802258:	8b3d                	andi	a4,a4,15
1f80225a:	00261793          	slli	a5,a2,0x2
1f80225e:	40f607b3          	sub	a5,a2,a5
1f802262:	078e                	slli	a5,a5,0x3
1f802264:	97aa                	add	a5,a5,a0
1f802266:	4699                	li	a3,6
1f802268:	02d7c6b3          	div	a3,a5,a3
1f80226c:	1007c763          	bltz	a5,1f80237a <otp_per_chip_calib+0x2be>
1f802270:	4619                	li	a2,6
1f802272:	02c7e7b3          	rem	a5,a5,a2
1f802276:	0037a793          	slti	a5,a5,3
1f80227a:	0017c793          	xori	a5,a5,1
1f80227e:	97b6                	add	a5,a5,a3
1f802280:	973e                	add	a4,a4,a5
1f802282:	46bd                	li	a3,15
1f802284:	00e6d363          	bge	a3,a4,1f80228a <otp_per_chip_calib+0x1ce>
1f802288:	473d                	li	a4,15
1f80228a:	fff74693          	not	a3,a4
1f80228e:	86fd                	srai	a3,a3,0x1f
1f802290:	8f75                	and	a4,a4,a3
1f802292:	200016b7          	lui	a3,0x20001
1f802296:	02e68723          	sb	a4,46(a3) # 2000102e <rf_bg_vtrim>
1f80229a:	20001737          	lui	a4,0x20001
1f80229e:	02a74703          	lbu	a4,42(a4) # 2000102a <aon_rg_bg_vref_trim>
1f8022a2:	0ff00693          	li	a3,255
1f8022a6:	10d70363          	beq	a4,a3,1f8023ac <otp_per_chip_calib+0x2f0>
1f8022aa:	8b3d                	andi	a4,a4,15
1f8022ac:	469d                	li	a3,7
1f8022ae:	00e6d363          	bge	a3,a4,1f8022b4 <otp_per_chip_calib+0x1f8>
1f8022b2:	1741                	addi	a4,a4,-16
1f8022b4:	97ba                	add	a5,a5,a4
1f8022b6:	5761                	li	a4,-8
1f8022b8:	0ce7cd63          	blt	a5,a4,1f802392 <otp_per_chip_calib+0x2d6>
1f8022bc:	471d                	li	a4,7
1f8022be:	0ef74563          	blt	a4,a5,1f8023a8 <otp_per_chip_calib+0x2ec>
1f8022c2:	0c07da63          	bgez	a5,1f802396 <otp_per_chip_calib+0x2da>
1f8022c6:	a0f9                	j	1f802394 <otp_per_chip_calib+0x2d8>
1f8022c8:	36700693          	li	a3,871
1f8022cc:	00e6e863          	bltu	a3,a4,1f8022dc <otp_per_chip_calib+0x220>
1f8022d0:	20001737          	lui	a4,0x20001
1f8022d4:	4689                	li	a3,2
1f8022d6:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f8022da:	bd91                	j	1f80212e <otp_per_chip_calib+0x72>
1f8022dc:	3d100693          	li	a3,977
1f8022e0:	00e6e863          	bltu	a3,a4,1f8022f0 <otp_per_chip_calib+0x234>
1f8022e4:	20001737          	lui	a4,0x20001
1f8022e8:	4685                	li	a3,1
1f8022ea:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f8022ee:	b581                	j	1f80212e <otp_per_chip_calib+0x72>
1f8022f0:	44800693          	li	a3,1096
1f8022f4:	00e6e763          	bltu	a3,a4,1f802302 <otp_per_chip_calib+0x246>
1f8022f8:	20001737          	lui	a4,0x20001
1f8022fc:	02070923          	sb	zero,50(a4) # 20001032 <rf_tx_power_offset>
1f802300:	b53d                	j	1f80212e <otp_per_chip_calib+0x72>
1f802302:	4ce00693          	li	a3,1230
1f802306:	00e6e863          	bltu	a3,a4,1f802316 <otp_per_chip_calib+0x25a>
1f80230a:	20001737          	lui	a4,0x20001
1f80230e:	56fd                	li	a3,-1
1f802310:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f802314:	bd29                	j	1f80212e <otp_per_chip_calib+0x72>
1f802316:	56500693          	li	a3,1381
1f80231a:	00e6e863          	bltu	a3,a4,1f80232a <otp_per_chip_calib+0x26e>
1f80231e:	20001737          	lui	a4,0x20001
1f802322:	56f9                	li	a3,-2
1f802324:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f802328:	b519                	j	1f80212e <otp_per_chip_calib+0x72>
1f80232a:	60d00693          	li	a3,1549
1f80232e:	00e6e863          	bltu	a3,a4,1f80233e <otp_per_chip_calib+0x282>
1f802332:	20001737          	lui	a4,0x20001
1f802336:	56f5                	li	a3,-3
1f802338:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f80233c:	bbcd                	j	1f80212e <otp_per_chip_calib+0x72>
1f80233e:	20001737          	lui	a4,0x20001
1f802342:	56f5                	li	a3,-3
1f802344:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f802348:	b3dd                	j	1f80212e <otp_per_chip_calib+0x72>
1f80234a:	200017b7          	lui	a5,0x20001
1f80234e:	4731                	li	a4,12
1f802350:	02e78723          	sb	a4,46(a5) # 2000102e <rf_bg_vtrim>
1f802354:	420026b7          	lui	a3,0x42002
1f802358:	469c                	lw	a5,8(a3)
1f80235a:	88000737          	lui	a4,0x88000
1f80235e:	177d                	addi	a4,a4,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f802360:	8ff9                	and	a5,a5,a4
1f802362:	60000737          	lui	a4,0x60000
1f802366:	8fd9                	or	a5,a5,a4
1f802368:	c69c                	sw	a5,8(a3)
1f80236a:	b3c5                	j	1f80214a <otp_per_chip_calib+0x8e>
1f80236c:	200017b7          	lui	a5,0x20001
1f802370:	12c00713          	li	a4,300
1f802374:	02e79823          	sh	a4,48(a5) # 20001030 <rf_tgt_freq>
1f802378:	b3cd                	j	1f80215a <otp_per_chip_calib+0x9e>
1f80237a:	00161793          	slli	a5,a2,0x1
1f80237e:	97b2                	add	a5,a5,a2
1f802380:	078e                	slli	a5,a5,0x3
1f802382:	8f89                	sub	a5,a5,a0
1f802384:	4619                	li	a2,6
1f802386:	02c7e7b3          	rem	a5,a5,a2
1f80238a:	0037a793          	slti	a5,a5,3
1f80238e:	17fd                	addi	a5,a5,-1
1f802390:	b5fd                	j	1f80227e <otp_per_chip_calib+0x1c2>
1f802392:	57e1                	li	a5,-8
1f802394:	07c1                	addi	a5,a5,16
1f802396:	20001737          	lui	a4,0x20001
1f80239a:	02f70523          	sb	a5,42(a4) # 2000102a <aon_rg_bg_vref_trim>
1f80239e:	40a2                	lw	ra,8(sp)
1f8023a0:	4412                	lw	s0,4(sp)
1f8023a2:	4482                	lw	s1,0(sp)
1f8023a4:	0131                	addi	sp,sp,12
1f8023a6:	8082                	ret
1f8023a8:	479d                	li	a5,7
1f8023aa:	b7f5                	j	1f802396 <otp_per_chip_calib+0x2da>
1f8023ac:	200017b7          	lui	a5,0x20001
1f8023b0:	02078523          	sb	zero,42(a5) # 2000102a <aon_rg_bg_vref_trim>
1f8023b4:	b7ed                	j	1f80239e <otp_per_chip_calib+0x2e2>
	...

1f8023b8 <memcpy>:
1f8023b8:	832a                	mv	t1,a0
1f8023ba:	ca09                	beqz	a2,1f8023cc <memcpy+0x14>
1f8023bc:	00058383          	lb	t2,0(a1)
1f8023c0:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
1f8023c4:	167d                	addi	a2,a2,-1
1f8023c6:	0305                	addi	t1,t1,1
1f8023c8:	0585                	addi	a1,a1,1
1f8023ca:	fa6d                	bnez	a2,1f8023bc <memcpy+0x4>
1f8023cc:	8082                	ret
	...

1f8023d0 <memset>:
1f8023d0:	832a                	mv	t1,a0
1f8023d2:	c611                	beqz	a2,1f8023de <memset+0xe>
1f8023d4:	00b30023          	sb	a1,0(t1)
1f8023d8:	167d                	addi	a2,a2,-1
1f8023da:	0305                	addi	t1,t1,1
1f8023dc:	fe65                	bnez	a2,1f8023d4 <memset+0x4>
1f8023de:	8082                	ret
1f8023e0:	0000                	unimp
1f8023e2:	0000                	unimp
1f8023e4:	023e                	slli	tp,tp,0xf
1f8023e6:	1f80                	addi	s0,sp,1008
1f8023e8:	0204                	addi	s1,sp,256
1f8023ea:	1f80                	addi	s0,sp,1008
1f8023ec:	028e                	slli	t0,t0,0x3
1f8023ee:	1f80                	addi	s0,sp,1008
1f8023f0:	023e                	slli	tp,tp,0xf
1f8023f2:	1f80                	addi	s0,sp,1008
1f8023f4:	02ea                	slli	t0,t0,0x1a
1f8023f6:	1f80                	addi	s0,sp,1008
1f8023f8:	023e                	slli	tp,tp,0xf
1f8023fa:	1f80                	addi	s0,sp,1008
1f8023fc:	023e                	slli	tp,tp,0xf
1f8023fe:	1f80                	addi	s0,sp,1008
1f802400:	023e                	slli	tp,tp,0xf
1f802402:	1f80                	addi	s0,sp,1008
1f802404:	0344                	addi	s1,sp,388
1f802406:	1f80                	addi	s0,sp,1008
1f802408:	023e                	slli	tp,tp,0xf
1f80240a:	1f80                	addi	s0,sp,1008
1f80240c:	023e                	slli	tp,tp,0xf
1f80240e:	1f80                	addi	s0,sp,1008
1f802410:	023e                	slli	tp,tp,0xf
1f802412:	1f80                	addi	s0,sp,1008
1f802414:	023e                	slli	tp,tp,0xf
1f802416:	1f80                	addi	s0,sp,1008
1f802418:	023e                	slli	tp,tp,0xf
1f80241a:	1f80                	addi	s0,sp,1008
1f80241c:	023e                	slli	tp,tp,0xf
1f80241e:	1f80                	addi	s0,sp,1008
1f802420:	023e                	slli	tp,tp,0xf
1f802422:	1f80                	addi	s0,sp,1008
1f802424:	03a0                	addi	s0,sp,456
1f802426:	1f80                	addi	s0,sp,1008
1f802428:	023e                	slli	tp,tp,0xf
1f80242a:	1f80                	addi	s0,sp,1008
1f80242c:	023e                	slli	tp,tp,0xf
1f80242e:	1f80                	addi	s0,sp,1008
1f802430:	023e                	slli	tp,tp,0xf
1f802432:	1f80                	addi	s0,sp,1008
1f802434:	023e                	slli	tp,tp,0xf
1f802436:	1f80                	addi	s0,sp,1008
1f802438:	023e                	slli	tp,tp,0xf
1f80243a:	1f80                	addi	s0,sp,1008
1f80243c:	023e                	slli	tp,tp,0xf
1f80243e:	1f80                	addi	s0,sp,1008
1f802440:	023e                	slli	tp,tp,0xf
1f802442:	1f80                	addi	s0,sp,1008
1f802444:	023e                	slli	tp,tp,0xf
1f802446:	1f80                	addi	s0,sp,1008
1f802448:	023e                	slli	tp,tp,0xf
1f80244a:	1f80                	addi	s0,sp,1008
1f80244c:	023e                	slli	tp,tp,0xf
1f80244e:	1f80                	addi	s0,sp,1008
1f802450:	023e                	slli	tp,tp,0xf
1f802452:	1f80                	addi	s0,sp,1008
1f802454:	023e                	slli	tp,tp,0xf
1f802456:	1f80                	addi	s0,sp,1008
1f802458:	023e                	slli	tp,tp,0xf
1f80245a:	1f80                	addi	s0,sp,1008
1f80245c:	023e                	slli	tp,tp,0xf
1f80245e:	1f80                	addi	s0,sp,1008
1f802460:	023e                	slli	tp,tp,0xf
1f802462:	1f80                	addi	s0,sp,1008
1f802464:	03fc                	addi	a5,sp,460
1f802466:	1f80                	addi	s0,sp,1008
1f802468:	72617473          	.insn	4, 0x72617473
1f80246c:	2074                	.insn	2, 0x2074
1f80246e:	6732                	.insn	2, 0x6732
1f802470:	2034                	.insn	2, 0x2034
1f802472:	6164                	.insn	2, 0x6164
1f802474:	6174                	.insn	2, 0x6174
1f802476:	7820                	.insn	2, 0x7820
1f802478:	6566                	.insn	2, 0x6566
1f80247a:	2072                	.insn	2, 0x2072
1f80247c:	6574                	.insn	2, 0x6574
1f80247e:	745b7473          	.insn	4, 0x745b7473
1f802482:	5f78                	lw	a4,124(a4)
1f802484:	6f6e                	.insn	2, 0x6f6e
1f802486:	735f 706c 215d      	.insn	6, 0x215d706c735f
1f80248c:	0000                	unimp
1f80248e:	0000                	unimp
1f802490:	6150                	.insn	2, 0x6150
1f802492:	74656b63          	bltu	a0,t1,1f802be8 <__etext+0x53c>
1f802496:	4420                	lw	s0,72(s0)
1f802498:	7461                	lui	s0,0xffff8
1f80249a:	3a61                	jal	1f801e32 <rf_dcoc_calib_iq_bq+0x8>
1f80249c:	0020                	addi	s0,sp,8
1f80249e:	0000                	unimp
1f8024a0:	3025                	jal	1f801cc8 <start_adc_cap+0x12>
1f8024a2:	5832                	lw	a6,44(sp)
1f8024a4:	0020                	addi	s0,sp,8
1f8024a6:	0000                	unimp
1f8024a8:	3130                	.insn	2, 0x3130
1f8024aa:	3332                	.insn	2, 0x3332
1f8024ac:	3534                	.insn	2, 0x3534
1f8024ae:	3736                	.insn	2, 0x3736
1f8024b0:	3938                	.insn	2, 0x3938
1f8024b2:	6261                	lui	tp,0x18
1f8024b4:	66656463          	bltu	a0,t1,1f802b1c <__etext+0x470>
1f8024b8:	0000                	unimp
1f8024ba:	0000                	unimp
1f8024bc:	3130                	.insn	2, 0x3130
1f8024be:	3332                	.insn	2, 0x3332
1f8024c0:	3534                	.insn	2, 0x3534
1f8024c2:	3736                	.insn	2, 0x3736
1f8024c4:	3938                	.insn	2, 0x3938
1f8024c6:	4241                	li	tp,16
1f8024c8:	46454443          	.insn	4, 0x46454443
1f8024cc:	0000                	unimp
1f8024ce:	0000                	unimp
1f8024d0:	5245                	li	tp,-15
1f8024d2:	4f52                	lw	t5,20(sp)
1f8024d4:	0052                	c.slli	zero,0x14
1f8024d6:	0000                	unimp
1f8024d8:	000a                	c.slli	zero,0x2
1f8024da:	0000                	unimp
1f8024dc:	0c98                	addi	a4,sp,592
1f8024de:	1f80                	addi	s0,sp,1008
1f8024e0:	0ca6                	slli	s9,s9,0x9
1f8024e2:	1f80                	addi	s0,sp,1008
1f8024e4:	0ca6                	slli	s9,s9,0x9
1f8024e6:	1f80                	addi	s0,sp,1008
1f8024e8:	0ca6                	slli	s9,s9,0x9
1f8024ea:	1f80                	addi	s0,sp,1008
1f8024ec:	0ca6                	slli	s9,s9,0x9
1f8024ee:	1f80                	addi	s0,sp,1008
1f8024f0:	0ca6                	slli	s9,s9,0x9
1f8024f2:	1f80                	addi	s0,sp,1008
1f8024f4:	0ca6                	slli	s9,s9,0x9
1f8024f6:	1f80                	addi	s0,sp,1008
1f8024f8:	0ca6                	slli	s9,s9,0x9
1f8024fa:	1f80                	addi	s0,sp,1008
1f8024fc:	0ca6                	slli	s9,s9,0x9
1f8024fe:	1f80                	addi	s0,sp,1008
1f802500:	0ca6                	slli	s9,s9,0x9
1f802502:	1f80                	addi	s0,sp,1008
1f802504:	0ca6                	slli	s9,s9,0x9
1f802506:	1f80                	addi	s0,sp,1008
1f802508:	0a9c                	addi	a5,sp,336
1f80250a:	1f80                	addi	s0,sp,1008
1f80250c:	0a9c                	addi	a5,sp,336
1f80250e:	1f80                	addi	s0,sp,1008
1f802510:	0a9c                	addi	a5,sp,336
1f802512:	1f80                	addi	s0,sp,1008
1f802514:	0a9c                	addi	a5,sp,336
1f802516:	1f80                	addi	s0,sp,1008
1f802518:	0a9c                	addi	a5,sp,336
1f80251a:	1f80                	addi	s0,sp,1008
1f80251c:	0a9c                	addi	a5,sp,336
1f80251e:	1f80                	addi	s0,sp,1008
1f802520:	0a9c                	addi	a5,sp,336
1f802522:	1f80                	addi	s0,sp,1008
1f802524:	0a9c                	addi	a5,sp,336
1f802526:	1f80                	addi	s0,sp,1008
1f802528:	0a9c                	addi	a5,sp,336
1f80252a:	1f80                	addi	s0,sp,1008
1f80252c:	0a9c                	addi	a5,sp,336
1f80252e:	1f80                	addi	s0,sp,1008
1f802530:	0ca6                	slli	s9,s9,0x9
1f802532:	1f80                	addi	s0,sp,1008
1f802534:	0ca6                	slli	s9,s9,0x9
1f802536:	1f80                	addi	s0,sp,1008
1f802538:	0ca6                	slli	s9,s9,0x9
1f80253a:	1f80                	addi	s0,sp,1008
1f80253c:	0ca6                	slli	s9,s9,0x9
1f80253e:	1f80                	addi	s0,sp,1008
1f802540:	0ca6                	slli	s9,s9,0x9
1f802542:	1f80                	addi	s0,sp,1008
1f802544:	0ca6                	slli	s9,s9,0x9
1f802546:	1f80                	addi	s0,sp,1008
1f802548:	0ca6                	slli	s9,s9,0x9
1f80254a:	1f80                	addi	s0,sp,1008
1f80254c:	0ca6                	slli	s9,s9,0x9
1f80254e:	1f80                	addi	s0,sp,1008
1f802550:	0ca6                	slli	s9,s9,0x9
1f802552:	1f80                	addi	s0,sp,1008
1f802554:	0ca6                	slli	s9,s9,0x9
1f802556:	1f80                	addi	s0,sp,1008
1f802558:	0ca6                	slli	s9,s9,0x9
1f80255a:	1f80                	addi	s0,sp,1008
1f80255c:	0ca6                	slli	s9,s9,0x9
1f80255e:	1f80                	addi	s0,sp,1008
1f802560:	0ca6                	slli	s9,s9,0x9
1f802562:	1f80                	addi	s0,sp,1008
1f802564:	0ca6                	slli	s9,s9,0x9
1f802566:	1f80                	addi	s0,sp,1008
1f802568:	0ca6                	slli	s9,s9,0x9
1f80256a:	1f80                	addi	s0,sp,1008
1f80256c:	0ca6                	slli	s9,s9,0x9
1f80256e:	1f80                	addi	s0,sp,1008
1f802570:	0ca6                	slli	s9,s9,0x9
1f802572:	1f80                	addi	s0,sp,1008
1f802574:	0ca6                	slli	s9,s9,0x9
1f802576:	1f80                	addi	s0,sp,1008
1f802578:	0ca6                	slli	s9,s9,0x9
1f80257a:	1f80                	addi	s0,sp,1008
1f80257c:	0ca6                	slli	s9,s9,0x9
1f80257e:	1f80                	addi	s0,sp,1008
1f802580:	0ca6                	slli	s9,s9,0x9
1f802582:	1f80                	addi	s0,sp,1008
1f802584:	0ca6                	slli	s9,s9,0x9
1f802586:	1f80                	addi	s0,sp,1008
1f802588:	0ca6                	slli	s9,s9,0x9
1f80258a:	1f80                	addi	s0,sp,1008
1f80258c:	0ca6                	slli	s9,s9,0x9
1f80258e:	1f80                	addi	s0,sp,1008
1f802590:	0ca6                	slli	s9,s9,0x9
1f802592:	1f80                	addi	s0,sp,1008
1f802594:	0ca6                	slli	s9,s9,0x9
1f802596:	1f80                	addi	s0,sp,1008
1f802598:	0ca6                	slli	s9,s9,0x9
1f80259a:	1f80                	addi	s0,sp,1008
1f80259c:	0ca6                	slli	s9,s9,0x9
1f80259e:	1f80                	addi	s0,sp,1008
1f8025a0:	0ca6                	slli	s9,s9,0x9
1f8025a2:	1f80                	addi	s0,sp,1008
1f8025a4:	0ca6                	slli	s9,s9,0x9
1f8025a6:	1f80                	addi	s0,sp,1008
1f8025a8:	0b94                	addi	a3,sp,464
1f8025aa:	1f80                	addi	s0,sp,1008
1f8025ac:	0ca6                	slli	s9,s9,0x9
1f8025ae:	1f80                	addi	s0,sp,1008
1f8025b0:	0ca6                	slli	s9,s9,0x9
1f8025b2:	1f80                	addi	s0,sp,1008
1f8025b4:	0ca6                	slli	s9,s9,0x9
1f8025b6:	1f80                	addi	s0,sp,1008
1f8025b8:	0ca6                	slli	s9,s9,0x9
1f8025ba:	1f80                	addi	s0,sp,1008
1f8025bc:	0ca6                	slli	s9,s9,0x9
1f8025be:	1f80                	addi	s0,sp,1008
1f8025c0:	0ca6                	slli	s9,s9,0x9
1f8025c2:	1f80                	addi	s0,sp,1008
1f8025c4:	0ca6                	slli	s9,s9,0x9
1f8025c6:	1f80                	addi	s0,sp,1008
1f8025c8:	0ca6                	slli	s9,s9,0x9
1f8025ca:	1f80                	addi	s0,sp,1008
1f8025cc:	0ca6                	slli	s9,s9,0x9
1f8025ce:	1f80                	addi	s0,sp,1008
1f8025d0:	0ca6                	slli	s9,s9,0x9
1f8025d2:	1f80                	addi	s0,sp,1008
1f8025d4:	0abe                	slli	s5,s5,0xf
1f8025d6:	1f80                	addi	s0,sp,1008
1f8025d8:	0ada                	slli	s5,s5,0x16
1f8025da:	1f80                	addi	s0,sp,1008
1f8025dc:	0ca6                	slli	s9,s9,0x9
1f8025de:	1f80                	addi	s0,sp,1008
1f8025e0:	0ca6                	slli	s9,s9,0x9
1f8025e2:	1f80                	addi	s0,sp,1008
1f8025e4:	0ca6                	slli	s9,s9,0x9
1f8025e6:	1f80                	addi	s0,sp,1008
1f8025e8:	0ca6                	slli	s9,s9,0x9
1f8025ea:	1f80                	addi	s0,sp,1008
1f8025ec:	0ca6                	slli	s9,s9,0x9
1f8025ee:	1f80                	addi	s0,sp,1008
1f8025f0:	0ca6                	slli	s9,s9,0x9
1f8025f2:	1f80                	addi	s0,sp,1008
1f8025f4:	0ca6                	slli	s9,s9,0x9
1f8025f6:	1f80                	addi	s0,sp,1008
1f8025f8:	0ab4                	addi	a3,sp,344
1f8025fa:	1f80                	addi	s0,sp,1008
1f8025fc:	0ca6                	slli	s9,s9,0x9
1f8025fe:	1f80                	addi	s0,sp,1008
1f802600:	0ca6                	slli	s9,s9,0x9
1f802602:	1f80                	addi	s0,sp,1008
1f802604:	0ca6                	slli	s9,s9,0x9
1f802606:	1f80                	addi	s0,sp,1008
1f802608:	0ba8                	addi	a0,sp,472
1f80260a:	1f80                	addi	s0,sp,1008
1f80260c:	0ca6                	slli	s9,s9,0x9
1f80260e:	1f80                	addi	s0,sp,1008
1f802610:	0ca6                	slli	s9,s9,0x9
1f802612:	1f80                	addi	s0,sp,1008
1f802614:	0b06                	slli	s6,s6,0x1
1f802616:	1f80                	addi	s0,sp,1008
1f802618:	0ca6                	slli	s9,s9,0x9
1f80261a:	1f80                	addi	s0,sp,1008
1f80261c:	0b60                	addi	s0,sp,412
1f80261e:	1f80                	addi	s0,sp,1008
1f802620:	0ca6                	slli	s9,s9,0x9
1f802622:	1f80                	addi	s0,sp,1008
1f802624:	0ca6                	slli	s9,s9,0x9
1f802626:	1f80                	addi	s0,sp,1008
1f802628:	0ba8                	addi	a0,sp,472
1f80262a:	1f80                	addi	s0,sp,1008
1f80262c:	0ca6                	slli	s9,s9,0x9
1f80262e:	1f80                	addi	s0,sp,1008
1f802630:	0ada                	slli	s5,s5,0x16
1f802632:	1f80                	addi	s0,sp,1008

1f802634 <freq_ratios>:
1f802634:	0101 0101 0201 0a04 3214 00fa               .........2..

1f802640 <rf_pwr_lvl_map_0>:
1f802640:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
1f802650:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
1f802660:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
1f802670:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
1f802680:	1bcd 1c4d 1d4d 1e8e 1fce 1fce               ..M.M.......

1f80268c <rf_pwr_lvl_map_1>:
1f80268c:	0c40 0c40 0c40 0c43 0c4a                    @.@.@.C.J.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	11d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000001c:	11d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000002c:	11d4 1f80 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 11d4 1f80 11d4 1f80 0574 2000     ............t.. 
2000004c:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
2000005c:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
2000006c:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
2000007c:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
2000008c:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
2000009c:	11d4 1f80 1116 1f80 11d4 1f80 11d4 1f80     ................
200000ac:	11d4 1f80 11d4 1f80 11d4 1f80 11d4 1f80     ................
200000bc:	11d4 1f80                                   ....

200000c0 <g_app_rf_pkt_buf>:
200000c0:	1642 5566 3344 1122 0102 0c06 78aa 049f     B.fUD3"......x..
200000d0:	0843 aa99 ccbb eedd                         C.......

200000d8 <is_rx>:
200000d8:	0001 0000                                   ....

200000dc <rf_2g4_call_desc_list_rx>:
200000dc:	0000 0000 6000 0000 010c 2000 6000 0000     .....`..... .`..
200000ec:	0114 2000 6008 0000                         ... .`..

200000f4 <rf_2g4_call_desc_list_tx>:
200000f4:	0000 0000 6000 0000 010c 2000 6000 0000     .....`..... .`..
20000104:	0164 2000 6008 0000                         d.. .`..

2000010c <rf_2g4_common_desc_pll_delay>:
2000010c:	0000 0000 5008 001e                         .....P..

20000114 <rf_call_desc_list_rx_process>:
20000114:	01fc 2000 6000 0000 01d4 2000 6000 0000     ... .`..... .`..
20000124:	0fb4 2000 6000 0000 0fc4 2000 6000 0000     ... .`..... .`..
20000134:	020c 2000 6000 0000 01e4 2000 6000 0000     ... .`..... .`..
20000144:	0000 0000 6000 0000 01dc 2000 6000 0000     .....`..... .`..
20000154:	0204 2000 6000 0000 01d4 2000 6008 0000     ... .`..... .`..

20000164 <rf_call_desc_list_tx_process>:
20000164:	01fc 2000 6000 0000 01d4 2000 6000 0000     ... .`..... .`..
20000174:	0fdc 2000 6000 0000 021c 2000 6000 0000     ... .`..... .`..
20000184:	022c 2000 6000 0000 024c 2000 6000 0000     ,.. .`..L.. .`..
20000194:	01f4 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001a4:	0254 2000 6000 0000 0224 2000 6000 0000     T.. .`..$.. .`..
200001b4:	01ec 2000 6000 0000 0214 2000 6000 0000     ... .`..... .`..
200001c4:	01dc 2000 6000 0000 01d4 2000 6008 0000     ... .`..... .`..

200001d4 <rf_common_desc_empty>:
200001d4:	0000 0000 5008 0001                         .....P..

200001dc <rf_common_desc_mdm_off>:
200001dc:	1000 4200 2008 0000                         ...B. ..

200001e4 <rf_common_desc_mdm_rxon>:
200001e4:	1000 4200 2008 000c                         ...B. ..

200001ec <rf_common_desc_mdm_txoff>:
200001ec:	1000 4200 2008 0001                         ...B. ..

200001f4 <rf_common_desc_mdm_txon>:
200001f4:	1000 4200 2008 0003                         ...B. ..

200001fc <rf_common_desc_resetmdm>:
200001fc:	0000 4200 2008 0006                         ...B. ..

20000204 <rf_common_desc_rf_off>:
20000204:	0084 4200 2008 0000                         ...B. ..

2000020c <rf_common_desc_rf_rxon>:
2000020c:	0084 4200 2008 0001                         ...B. ..

20000214 <rf_common_desc_rf_tx_dac_off>:
20000214:	0084 4200 3048 0200                         ...BH0..

2000021c <rf_common_desc_rf_tx_dac_on>:
2000021c:	0084 4200 3048 0202                         ...BH0..

20000224 <rf_common_desc_rf_tx_pa_off>:
20000224:	0084 4200 3048 0400                         ...BH0..

2000022c <rf_common_desc_rf_tx_pa_on>:
2000022c:	0084 4200 3048 0404                         ...BH0..

20000234 <rf_common_desc_setfreq>:
20000234:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
20000244:	0000 0000 5008 0001                         .....P..

2000024c <rf_common_desc_tx_carrier>:
2000024c:	0ff4 2000 1008 000f                         ... ....

20000254 <rf_common_desc_tx_end_delay>:
20000254:	0000 0000 5008 0005                         .....P..

2000025c <g_lp>:
2000025c:	562b 0016                                   +V..

20000260 <rf_common_desc_mdm_txon_ext>:
20000260:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
20000270:	1027 4200 3048 8000                         '..BH0..

20000278 <rf_common_desc_pll_on_3>:
20000278:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
20000288:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
20000298:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200002a8:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
200002b8:	2018 4200 3040 0200 0234 2000 6008 0000     . .B@0..4.. .`..

200002c8 <rf_common_desc_rfpll_off>:
200002c8:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
200002d8:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
200002e8:	2004 4200 3040 0200 2004 4200 3040 fc80     . .B@0... .B@0..
200002f8:	2005 4200 3048 0100                         . .BH0..

20000300 <rf_common_desc_rfrx_off>:
20000300:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
20000310:	0300 4000 2000 0002 2010 4200 2080 0000     ...@. ... .B. ..
20000320:	02c8 2000 6008 0000                         ... .`..

20000328 <rf_common_desc_rfrx_on>:
20000328:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000338:	2009 4200 3040 0701 0300 4000 2000 0001     . .B@0.....@. ..
20000348:	2010 4200 2088 01ff                         . .B. ..

20000350 <rf_common_desc_rftx_off>:
20000350:	0105 4008 3040 1f05 0300 4000 2000 0002     ...@@0.....@. ..
20000360:	02c8 2000 6008 0000                         ... .`..

20000368 <rf_common_desc_rftx_on>:
20000368:	2008 4200 3040 3f1e 0300 4000 2000 0003     . .B@0.?...@. ..
20000378:	20d2 4200 3048 0f03                         . .BH0..

20000380 <rf_common_desc_rx_setfreq>:
20000380:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
20000390:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200003a0:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003b0:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003c0:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
200003d0:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
200003e0:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
200003f0:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
20000400:	201c 4200 3040 1000 0278 2000 6008 0000     . .B@0..x.. .`..

20000410 <rf_common_desc_tx_setfreq>:
20000410:	0000 0000 2020 1024 20dc 4200 3040 c0c0     ....  $.. .B@0..
20000420:	20dd 4200 3040 0702 20dc 4200 3040 3c20     . .B@0... .B@0 <
20000430:	20e4 4200 3040 1c14 20de 4200 3040 0400     . .B@0... .B@0..
20000440:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
20000450:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
20000460:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
20000470:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
20000480:	2004 4200 2080 03ff 201c 4200 3040 1010     . .B. ... .B@0..
20000490:	1027 4200 3040 8080 0278 2000 6008 0000     '..B@0..x.. .`..

200004a0 <rf_desc_dcoc_calib_rx_off>:
200004a0:	01dc 2000 6000 0000 0204 2000 6000 0000     ... .`..... .`..
200004b0:	0300 2000 6008 0000                         ... .`..

200004b8 <rf_desc_dcoc_calib_rx_on>:
200004b8:	0380 2000 6000 0000 0000 0000 5000 0032     ... .`.......P2.
200004c8:	01fc 2000 6000 0000 0328 2000 6000 0000     ... .`..(.. .`..
200004d8:	1004 4200 2000 0001 020c 2000 6000 0000     ...B. ..... .`..
200004e8:	01e4 2000 6008 0000                         ... .`..

200004f0 <unused_gpio_mask_parse_and_set>:
void unused_gpio_mask_parse_and_set(unsigned int m){
200004f0:	1171                	addi	sp,sp,-4
200004f2:	c022                	sw	s0,0(sp)
    t = GPIO_INOUT->GPIO_OE;
200004f4:	40010337          	lui	t1,0x40010
200004f8:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
    t = t & (~m);
200004fc:	fff54793          	not	a5,a0
20000500:	8ff9                	and	a5,a5,a4
    GPIO_INOUT->GPIO_OE = t;
20000502:	02f32823          	sw	a5,48(t1)
20000506:	20030313          	addi	t1,t1,512
        for(j=0; j<4; j++){
2000050a:	4291                	li	t0,4
    for(i=0; i<6; i++){
2000050c:	40010437          	lui	s0,0x40010
20000510:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
20000514:	a025                	j	2000053c <unused_gpio_mask_parse_and_set+0x4c>
            m = m>>1;
20000516:	8105                	srli	a0,a0,0x1
            fclr = fclr<<8;
20000518:	0722                	slli	a4,a4,0x8
            fset = fset<<8;
2000051a:	06a2                	slli	a3,a3,0x8
        for(j=0; j<4; j++){
2000051c:	0785                	addi	a5,a5,1
2000051e:	00578a63          	beq	a5,t0,20000532 <unused_gpio_mask_parse_and_set+0x42>
            if(m&1){
20000522:	00157593          	andi	a1,a0,1
20000526:	d9e5                	beqz	a1,20000516 <unused_gpio_mask_parse_and_set+0x26>
                t = t & (~fclr);
20000528:	fff74593          	not	a1,a4
2000052c:	8e6d                	and	a2,a2,a1
                t = t | ( fset);
2000052e:	8e55                	or	a2,a2,a3
20000530:	b7dd                	j	20000516 <unused_gpio_mask_parse_and_set+0x26>
        *(p+i) = t;
20000532:	00c3a023          	sw	a2,0(t2)
    for(i=0; i<6; i++){
20000536:	0311                	addi	t1,t1,4
20000538:	00830b63          	beq	t1,s0,2000054e <unused_gpio_mask_parse_and_set+0x5e>
        t = *(p+i);
2000053c:	839a                	mv	t2,t1
2000053e:	00032603          	lw	a2,0(t1)
        fset = UNUSED_GPIO_FUNC;
20000542:	0a000693          	li	a3,160
        fclr = 0xff;
20000546:	0ff00713          	li	a4,255
        for(j=0; j<4; j++){
2000054a:	4781                	li	a5,0
2000054c:	bfd9                	j	20000522 <unused_gpio_mask_parse_and_set+0x32>
}
2000054e:	4402                	lw	s0,0(sp)
20000550:	0111                	addi	sp,sp,4
20000552:	8082                	ret

20000554 <delay_us>:

#ifdef OMW_EN_DEEP_SLEEP
__RAM_CODE_SECTION
#endif
void delay_us(uint32_t us)
{
20000554:	1171                	addi	sp,sp,-4
    volatile uint32_t cur_us = REG_RD(0x42000104);
20000556:	420007b7          	lui	a5,0x42000
2000055a:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
2000055e:	c03e                	sw	a5,0(sp)
    while(REG_RD(0x42000104) - cur_us < us);
20000560:	420006b7          	lui	a3,0x42000
20000564:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
20000568:	4702                	lw	a4,0(sp)
2000056a:	8f99                	sub	a5,a5,a4
2000056c:	fea7ece3          	bltu	a5,a0,20000564 <delay_us+0x10>
20000570:	0111                	addi	sp,sp,4
20000572:	8082                	ret

20000574 <RADIO_DMA_Handler>:
{
20000574:	fd810113          	addi	sp,sp,-40
20000578:	d206                	sw	ra,36(sp)
2000057a:	d016                	sw	t0,32(sp)
2000057c:	ce1a                	sw	t1,28(sp)
2000057e:	cc1e                	sw	t2,24(sp)
20000580:	ca2a                	sw	a0,20(sp)
20000582:	c82e                	sw	a1,16(sp)
20000584:	c632                	sw	a2,12(sp)
20000586:	c436                	sw	a3,8(sp)
20000588:	c23a                	sw	a4,4(sp)
2000058a:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
2000058c:	20c9                	jal	2000064e <RF_2G4_RADIO_Handler>
}
2000058e:	5092                	lw	ra,36(sp)
20000590:	5282                	lw	t0,32(sp)
20000592:	4372                	lw	t1,28(sp)
20000594:	43e2                	lw	t2,24(sp)
20000596:	4552                	lw	a0,20(sp)
20000598:	45c2                	lw	a1,16(sp)
2000059a:	4632                	lw	a2,12(sp)
2000059c:	46a2                	lw	a3,8(sp)
2000059e:	4712                	lw	a4,4(sp)
200005a0:	4782                	lw	a5,0(sp)
200005a2:	02810113          	addi	sp,sp,40
200005a6:	30200073          	mret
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
20000680:	0d87c783          	lbu	a5,216(a5) # 200000d8 <is_rx>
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
200006e4:	ff801097          	auipc	ra,0xff801
200006e8:	f4a080e7          	jalr	-182(ra) # 1f80162e <omw_svc_24g_sync_end>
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
200007c2:	0d87c783          	lbu	a5,216(a5) # 200000d8 <is_rx>
200007c6:	0ff7f793          	zext.b	a5,a5
200007ca:	cbb1                	beqz	a5,2000081e <RF_2G4_RADIO_Handler+0x1d0>
200007cc:	200007b7          	lui	a5,0x20000
200007d0:	0c078c23          	sb	zero,216(a5) # 200000d8 <is_rx>
200007d4:	01041513          	slli	a0,s0,0x10
200007d8:	8141                	srli	a0,a0,0x10
200007da:	3d2d                	jal	20000614 <dynamic_agc_info_get>
200007dc:	4505                	li	a0,1
200007de:	c481                	beqz	s1,200007e6 <RF_2G4_RADIO_Handler+0x198>
200007e0:	4782                	lw	a5,0(sp)
200007e2:	00f03533          	snez	a0,a5
200007e6:	ff801097          	auipc	ra,0xff801
200007ea:	e44080e7          	jalr	-444(ra) # 1f80162a <omw_svc_24g_rx_end>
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
2000081e:	ff801097          	auipc	ra,0xff801
20000822:	e0e080e7          	jalr	-498(ra) # 1f80162c <omw_svc_24g_tx_end>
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
2000087a:	0c870c23          	sb	s0,216(a4) # 200000d8 <is_rx>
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
200008b2:	38050513          	addi	a0,a0,896 # 20000380 <rf_common_desc_rx_setfreq>
200008b6:	2409                	jal	20000ab8 <RADIO_CommonDescInit_SetFreq>
200008b8:	20001737          	lui	a4,0x20001
200008bc:	200007b7          	lui	a5,0x20000
200008c0:	14c78793          	addi	a5,a5,332 # 2000014c <rf_call_desc_list_rx_process+0x38>
200008c4:	faf72423          	sw	a5,-88(a4) # 20000fa8 <rf_stop_desc>
200008c8:	200007b7          	lui	a5,0x20000
200008cc:	0dc78793          	addi	a5,a5,220 # 200000dc <rf_2g4_call_desc_list_rx>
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
200008fa:	0c070c23          	sb	zero,216(a4) # 200000d8 <is_rx>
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
2000091e:	41050513          	addi	a0,a0,1040 # 20000410 <rf_common_desc_tx_setfreq>
20000922:	2a59                	jal	20000ab8 <RADIO_CommonDescInit_SetFreq>
20000924:	20001737          	lui	a4,0x20001
20000928:	200007b7          	lui	a5,0x20000
2000092c:	1ac78793          	addi	a5,a5,428 # 200001ac <rf_call_desc_list_tx_process+0x48>
20000930:	faf72423          	sw	a5,-88(a4) # 20000fa8 <rf_stop_desc>
20000934:	0442                	slli	s0,s0,0x10
20000936:	8041                	srli	s0,s0,0x10
20000938:	420007b7          	lui	a5,0x42000
2000093c:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
20000940:	20000737          	lui	a4,0x20000
20000944:	0f470713          	addi	a4,a4,244 # 200000f4 <rf_2g4_call_desc_list_tx>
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
20000a3e:	38078793          	addi	a5,a5,896 # 20000380 <rf_common_desc_rx_setfreq>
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
20000b00:	3c91                	jal	20000554 <delay_us>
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
20000b64:	3ac5                	jal	20000554 <delay_us>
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
20000c68:	25c70713          	addi	a4,a4,604 # 2000025c <g_lp>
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
