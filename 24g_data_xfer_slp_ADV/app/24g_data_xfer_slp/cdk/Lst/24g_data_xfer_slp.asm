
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
1f800048:	1cc010ef          	jal	1f801214 <sys_entry>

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
1f8000e4:	3ee78a63          	beq	a5,a4,1f8004d8 <test_tx_packet+0x408>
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
1f800168:	46e78663          	beq	a5,a4,1f8005d4 <test_tx_packet+0x504>
1f80016c:	40000713          	li	a4,1024
1f800170:	4ce78163          	beq	a5,a4,1f800632 <test_tx_packet+0x562>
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
1f800188:	40f77663          	bgeu	a4,a5,1f800594 <test_tx_packet+0x4c4>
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
1f8001bc:	36e78d63          	beq	a5,a4,1f800536 <test_tx_packet+0x466>
1f8001c0:	6709                	lui	a4,0x2
1f8001c2:	06e79e63          	bne	a5,a4,1f80023e <test_tx_packet+0x16e>
    case KEY_S14://组3关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3清码键值
1f8001c6:	200017b7          	lui	a5,0x20001
1f8001ca:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8001ce:	09500713          	li	a4,149
1f8001d2:	3ef77163          	bgeu	a4,a5,1f8005b4 <test_tx_packet+0x4e4>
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
1f8004c0:	fc700713          	li	a4,-57
1f8004c4:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004c8:	20001737          	lui	a4,0x20001
1f8004cc:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8004d0:	0785                	addi	a5,a5,1
1f8004d2:	eaf70c23          	sb	a5,-328(a4)
1f8004d6:	b7f1                	j	1f8004a2 <test_tx_packet+0x3d2>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
1f8004d8:	200017b7          	lui	a5,0x20001
1f8004dc:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8004e0:	09500713          	li	a4,149
1f8004e4:	02f77963          	bgeu	a4,a5,1f800516 <test_tx_packet+0x446>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
1f8004e8:	200007b7          	lui	a5,0x20000
1f8004ec:	fc800713          	li	a4,-56
1f8004f0:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004f4:	20001737          	lui	a4,0x20001
1f8004f8:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8004fc:	0785                	addi	a5,a5,1
1f8004fe:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_2;//组2开
1f800502:	4789                	li	a5,2
1f800504:	20001737          	lui	a4,0x20001
1f800508:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80050c:	20000737          	lui	a4,0x20000
1f800510:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800514:	b32d                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
1f800516:	4709                	li	a4,2
1f800518:	fee795e3          	bne	a5,a4,1f800502 <test_tx_packet+0x432>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
1f80051c:	200007b7          	lui	a5,0x20000
1f800520:	4721                	li	a4,8
1f800522:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800526:	20001737          	lui	a4,0x20001
1f80052a:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80052e:	0785                	addi	a5,a5,1
1f800530:	eaf70c23          	sb	a5,-328(a4)
1f800534:	b7f9                	j	1f800502 <test_tx_packet+0x432>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
1f800536:	200017b7          	lui	a5,0x20001
1f80053a:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80053e:	09500713          	li	a4,149
1f800542:	02f77963          	bgeu	a4,a5,1f800574 <test_tx_packet+0x4a4>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
1f800546:	200007b7          	lui	a5,0x20000
1f80054a:	fc900713          	li	a4,-55
1f80054e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800552:	20001737          	lui	a4,0x20001
1f800556:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80055a:	0785                	addi	a5,a5,1
1f80055c:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_2;//组2关
1f800560:	4789                	li	a5,2
1f800562:	20001737          	lui	a4,0x20001
1f800566:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80056a:	20000737          	lui	a4,0x20000
1f80056e:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800572:	b1f1                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
1f800574:	4709                	li	a4,2
1f800576:	fee795e3          	bne	a5,a4,1f800560 <test_tx_packet+0x490>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
1f80057a:	200007b7          	lui	a5,0x20000
1f80057e:	4725                	li	a4,9
1f800580:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800584:	20001737          	lui	a4,0x20001
1f800588:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80058c:	0785                	addi	a5,a5,1
1f80058e:	eaf70c23          	sb	a5,-328(a4)
1f800592:	b7f9                	j	1f800560 <test_tx_packet+0x490>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
1f800594:	4709                	li	a4,2
1f800596:	c0e798e3          	bne	a5,a4,1f8001a6 <test_tx_packet+0xd6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
1f80059a:	200007b7          	lui	a5,0x20000
1f80059e:	4729                	li	a4,10
1f8005a0:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005a4:	20001737          	lui	a4,0x20001
1f8005a8:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005ac:	0785                	addi	a5,a5,1
1f8005ae:	eaf70c23          	sb	a5,-328(a4)
1f8005b2:	bed5                	j	1f8001a6 <test_tx_packet+0xd6>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
1f8005b4:	4709                	li	a4,2
1f8005b6:	c2e79de3          	bne	a5,a4,1f8001f0 <test_tx_packet+0x120>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
1f8005ba:	200007b7          	lui	a5,0x20000
1f8005be:	472d                	li	a4,11
1f8005c0:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005c4:	20001737          	lui	a4,0x20001
1f8005c8:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005cc:	0785                	addi	a5,a5,1
1f8005ce:	eaf70c23          	sb	a5,-328(a4)
1f8005d2:	b939                	j	1f8001f0 <test_tx_packet+0x120>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
1f8005d4:	200017b7          	lui	a5,0x20001
1f8005d8:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f8005dc:	09500713          	li	a4,149
1f8005e0:	02f77963          	bgeu	a4,a5,1f800612 <test_tx_packet+0x542>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
1f8005e4:	200007b7          	lui	a5,0x20000
1f8005e8:	fcc00713          	li	a4,-52
1f8005ec:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005f0:	20001737          	lui	a4,0x20001
1f8005f4:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f8005f8:	0785                	addi	a5,a5,1
1f8005fa:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_4;//组4开
1f8005fe:	4791                	li	a5,4
1f800600:	20001737          	lui	a4,0x20001
1f800604:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800608:	20000737          	lui	a4,0x20000
1f80060c:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800610:	b13d                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
1f800612:	4709                	li	a4,2
1f800614:	fee795e3          	bne	a5,a4,1f8005fe <test_tx_packet+0x52e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
1f800618:	200007b7          	lui	a5,0x20000
1f80061c:	4731                	li	a4,12
1f80061e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800622:	20001737          	lui	a4,0x20001
1f800626:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f80062a:	0785                	addi	a5,a5,1
1f80062c:	eaf70c23          	sb	a5,-328(a4)
1f800630:	b7f9                	j	1f8005fe <test_tx_packet+0x52e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
1f800632:	200017b7          	lui	a5,0x20001
1f800636:	ecc7d783          	lhu	a5,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f80063a:	09500713          	li	a4,149
1f80063e:	02f77963          	bgeu	a4,a5,1f800670 <test_tx_packet+0x5a0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
1f800642:	200007b7          	lui	a5,0x20000
1f800646:	fcd00713          	li	a4,-51
1f80064a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80064e:	20001737          	lui	a4,0x20001
1f800652:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800656:	0785                	addi	a5,a5,1
1f800658:	eaf70c23          	sb	a5,-328(a4)
        group_temp = LED_CMD_GROUP_4;//组4关    
1f80065c:	4791                	li	a5,4
1f80065e:	20001737          	lui	a4,0x20001
1f800662:	eaf70ca3          	sb	a5,-327(a4) # 20000eb9 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800666:	20000737          	lui	a4,0x20000
1f80066a:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80066e:	bec1                	j	1f80023e <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
1f800670:	4709                	li	a4,2
1f800672:	fee795e3          	bne	a5,a4,1f80065c <test_tx_packet+0x58c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
1f800676:	200007b7          	lui	a5,0x20000
1f80067a:	4735                	li	a4,13
1f80067c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800680:	20001737          	lui	a4,0x20001
1f800684:	eb874783          	lbu	a5,-328(a4) # 20000eb8 <g_app_seq_num>
1f800688:	0785                	addi	a5,a5,1
1f80068a:	eaf70c23          	sb	a5,-328(a4)
1f80068e:	b7f9                	j	1f80065c <test_tx_packet+0x58c>

1f800690 <main>:

int main(void)
{
1f800690:	7139                	addi	sp,sp,-64
1f800692:	de06                	sw	ra,60(sp)
1f800694:	dc22                	sw	s0,56(sp)
1f800696:	da26                	sw	s1,52(sp)
    omw_rf_init();
1f800698:	00c010ef          	jal	1f8016a4 <omw_rf_init>

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
1f80069c:	03200613          	li	a2,50
1f8006a0:	4581                	li	a1,0
1f8006a2:	00210513          	addi	a0,sp,2
1f8006a6:	52b010ef          	jal	1f8023d0 <memset>
1f8006aa:	03c00793          	li	a5,60
1f8006ae:	00f11023          	sh	a5,0(sp)
1f8006b2:	4405                	li	s0,1
1f8006b4:	008101a3          	sb	s0,3(sp)
1f8006b8:	8e89c7b7          	lui	a5,0x8e89c
1f8006bc:	ed678793          	addi	a5,a5,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
1f8006c0:	c23e                	sw	a5,4(sp)
1f8006c2:	4791                	li	a5,4
1f8006c4:	00f10623          	sb	a5,12(sp)
1f8006c8:	02500793          	li	a5,37
1f8006cc:	00f10823          	sb	a5,16(sp)
1f8006d0:	00810923          	sb	s0,18(sp)
1f8006d4:	478d                	li	a5,3
1f8006d6:	00f109a3          	sb	a5,19(sp)
1f8006da:	005557b7          	lui	a5,0x555
1f8006de:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
1f8006e2:	ca3e                	sw	a5,20(sp)
1f8006e4:	010007b7          	lui	a5,0x1000
1f8006e8:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
1f8006ec:	cc3e                	sw	a5,24(sp)
        .rx_timeout = 0x5000,
        .fifo_len   = RX_DATA_LEN,
        #endif
    };

    omw_svc_2g4_init(&tmp_rf_cfg);
1f8006ee:	850a                	mv	a0,sp
1f8006f0:	743000ef          	jal	1f801632 <omw_svc_2g4_init>

    omw_rf_set_tx_power(8);   // 0 dbm, int: -25 ~ 12
1f8006f4:	4521                	li	a0,8
1f8006f6:	7a3000ef          	jal	1f801698 <omw_rf_set_tx_power>

    RF_2G4_PrepareStart();
1f8006fa:	443000ef          	jal	1f80133c <RF_2G4_PrepareStart>
    RF_2G4_UpdateDesc_TxPkt();
1f8006fe:	5db000ef          	jal	1f8014d8 <RF_2G4_UpdateDesc_TxPkt>
    RF_2G4_UpdateDesc_RxPkt();
1f800702:	693000ef          	jal	1f801594 <RF_2G4_UpdateDesc_RxPkt>

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;
1f800706:	400807b7          	lui	a5,0x40080
1f80070a:	07a00713          	li	a4,122
1f80070e:	00e78023          	sb	a4,0(a5) # 40080000 <__StackTop+0x2007c000>

	#ifdef OMW_2G4_ROLE_SLAVE_NO_SLP
	hc_Timer_init();
1f800712:	2729                	jal	1f800e1c <hc_Timer_init>
    hc_gpio_init();
1f800714:	2541                	jal	1f800d94 <hc_gpio_init>
	printf("start 2g4 data xfer test[tx_no_slp]!\n");
1f800716:	1f802537          	lui	a0,0x1f802
1f80071a:	46850513          	addi	a0,a0,1128 # 1f802468 <memset+0x98>
1f80071e:	2535                	jal	1f800d4a <puts>
    omw_svc_2g4_en_whiten_tx(1);
1f800720:	8522                	mv	a0,s0
1f800722:	00800097          	auipc	ra,0x800
1f800726:	236080e7          	jalr	566(ra) # 20000958 <omw_svc_2g4_en_whiten_tx>
1f80072a:	a021                	j	1f800732 <main+0xa2>
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
#else // 芯片亮灯（正逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN15, LOW);
1f80072c:	4581                	li	a1,0
1f80072e:	453d                	li	a0,15
1f800730:	2a2d                	jal	1f80086a <omw_gpio_set_output>
        omw_timer_it_en(TIMER0, ENABLE);
1f800732:	4585                	li	a1,1
1f800734:	4501                	li	a0,0
1f800736:	246d                	jal	1f8009e0 <omw_timer_it_en>
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
1f800738:	200017b7          	lui	a5,0x20001
1f80073c:	ebb7c783          	lbu	a5,-325(a5) # 20000ebb <Key_status>
1f800740:	dbed                	beqz	a5,1f800732 <main+0xa2>
            Key_status = 0;
1f800742:	200017b7          	lui	a5,0x20001
1f800746:	ea078da3          	sb	zero,-325(a5) # 20000ebb <Key_status>
            key_scan();
1f80074a:	2725                	jal	1f800e72 <key_scan>
            if (key_is_pressed())
1f80074c:	0c9000ef          	jal	1f801014 <key_is_pressed>
1f800750:	dd71                	beqz	a0,1f80072c <main+0x9c>
                omw_gpio_set_output(OMW_GPIO_PIN15, HIGH); 
1f800752:	4585                	li	a1,1
1f800754:	453d                	li	a0,15
1f800756:	2a11                	jal	1f80086a <omw_gpio_set_output>
                omw_timer_it_en(TIMER0, DISABLE);
1f800758:	4581                	li	a1,0
1f80075a:	4501                	li	a0,0
1f80075c:	2451                	jal	1f8009e0 <omw_timer_it_en>
                test_tx_packet();
1f80075e:	3a8d                	jal	1f8000d0 <test_tx_packet>
                printf("Packet Data: ");
1f800760:	1f802537          	lui	a0,0x1f802
1f800764:	49050513          	addi	a0,a0,1168 # 1f802490 <memset+0xc0>
1f800768:	2d01                	jal	1f800d78 <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f80076a:	20000437          	lui	s0,0x20000
1f80076e:	0c040413          	addi	s0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
1f800772:	01840493          	addi	s1,s0,24
                    printf("%02X ", g_app_rf_pkt_buf[i]); // 打印为两位十六进制
1f800776:	00044583          	lbu	a1,0(s0)
1f80077a:	1f802537          	lui	a0,0x1f802
1f80077e:	4a050513          	addi	a0,a0,1184 # 1f8024a0 <memset+0xd0>
1f800782:	2bdd                	jal	1f800d78 <printf>
                for (int i = 0; i < sizeof(g_app_rf_pkt_buf); i++)
1f800784:	0405                	addi	s0,s0,1
1f800786:	fe9418e3          	bne	s0,s1,1f800776 <main+0xe6>
                printf("\n");
1f80078a:	4529                	li	a0,10
1f80078c:	234d                	jal	1f800d2e <putchar>
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
1f80078e:	02600693          	li	a3,38
1f800792:	03e00613          	li	a2,62
1f800796:	45e1                	li	a1,24
1f800798:	20000537          	lui	a0,0x20000
1f80079c:	0c050513          	addi	a0,a0,192 # 200000c0 <g_app_rf_pkt_buf>
1f8007a0:	00800097          	auipc	ra,0x800
1f8007a4:	13e080e7          	jalr	318(ra) # 200008de <omw_svc_2g4_tx_data>
                while (rf_2g4_mgr.status_WTR == 1)
1f8007a8:	200017b7          	lui	a5,0x20001
1f8007ac:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f8007b0:	0287c703          	lbu	a4,40(a5)
1f8007b4:	4785                	li	a5,1
1f8007b6:	f6f71ee3          	bne	a4,a5,1f800732 <main+0xa2>
1f8007ba:	200017b7          	lui	a5,0x20001
1f8007be:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f8007c2:	4685                	li	a3,1
  \brief   Wait For Interrupt
  \details Wait For Interrupt is a hint instruction that suspends execution until one of a number of events occurs.
 */
__ALWAYS_STATIC_INLINE void __WFI(void)
{
    __ASM volatile("wfi");
1f8007c4:	10500073          	wfi
1f8007c8:	0287c703          	lbu	a4,40(a5)
1f8007cc:	f6d713e3          	bne	a4,a3,1f800732 <main+0xa2>
1f8007d0:	bfd5                	j	1f8007c4 <main+0x134>

1f8007d2 <omw_uart_send>:

    #ifdef OMW_HAS_SCH
    __disable_irq();
    #endif

    while (pos < len)
1f8007d2:	ce11                	beqz	a2,1f8007ee <omw_uart_send+0x1c>
1f8007d4:	872e                	mv	a4,a1
1f8007d6:	00c586b3          	add	a3,a1,a2
    {
        while (!(uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_TRANS_EMPTY));
1f8007da:	495c                	lw	a5,20(a0)
1f8007dc:	0207f793          	andi	a5,a5,32
1f8007e0:	dfed                	beqz	a5,1f8007da <omw_uart_send+0x8>

        uart_cfg_addr[OMW_UART_THR] = ptmp[pos++];
1f8007e2:	00074783          	lbu	a5,0(a4)
1f8007e6:	c11c                	sw	a5,0(a0)
    while (pos < len)
1f8007e8:	0705                	addi	a4,a4,1
1f8007ea:	fed718e3          	bne	a4,a3,1f8007da <omw_uart_send+0x8>
    }

    #ifdef OMW_HAS_SCH
    __enable_irq();
    #endif
}
1f8007ee:	8082                	ret

1f8007f0 <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
1f8007f0:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1f8007f4:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1f8007f6:	9971                	andi	a0,a0,-4
1f8007f8:	400107b7          	lui	a5,0x40010
1f8007fc:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
1f800800:	953e                	add	a0,a0,a5
1f800802:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1f800804:	0ff00793          	li	a5,255
1f800808:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
1f80080c:	fff7c793          	not	a5,a5
1f800810:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
1f800812:	00e595b3          	sll	a1,a1,a4
1f800816:	8ddd                	or	a1,a1,a5

    *(pcfg + wof) = rv;
1f800818:	c10c                	sw	a1,0(a0)

}
1f80081a:	8082                	ret

1f80081c <omw_gpio_init>:
}



void omw_gpio_init(OMW_ENUM_GPIO_PIN pin,OMW_ENUM_GPIO_MODE mode,OMW_ENUM_GPIO_DRIVE_STRENTH drive_strenth)
{
1f80081c:	1171                	addi	sp,sp,-4
1f80081e:	c006                	sw	ra,0(sp)
    uint32_t cfg = mode + (drive_strenth<<3);
1f800820:	060e                	slli	a2,a2,0x3
    omw_gpio_set_func(pin, cfg);
1f800822:	95b2                	add	a1,a1,a2
1f800824:	37f1                	jal	1f8007f0 <omw_gpio_set_func>
}
1f800826:	4082                	lw	ra,0(sp)
1f800828:	0111                	addi	sp,sp,4
1f80082a:	8082                	ret

1f80082c <omw_gpio_read_input_data>:

uint8_t omw_gpio_read_input_data(OMW_ENUM_GPIO_PIN pin)
{
    uint8_t bitstatus = 0x00;
	uint32_t flag = (0x01 << pin);
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f80082c:	400107b7          	lui	a5,0x40010
1f800830:	5398                	lw	a4,32(a5)
	uint32_t flag = (0x01 << pin);
1f800832:	4785                	li	a5,1
1f800834:	00a79533          	sll	a0,a5,a0
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f800838:	8d79                	and	a0,a0,a4
    else
    {
        bitstatus = RESET;
    }
  return bitstatus;
}
1f80083a:	00a03533          	snez	a0,a0
1f80083e:	8082                	ret

1f800840 <omw_gpio_set_output_en>:
}


void omw_gpio_set_output_en(OMW_ENUM_GPIO_PIN pin,FunctionalState state)
{
	if(state != DISABLE)
1f800840:	c991                	beqz	a1,1f800854 <omw_gpio_set_output_en+0x14>
		GPIO_INOUT ->GPIO_OE |= (ENABLE <<pin);
1f800842:	40010737          	lui	a4,0x40010
1f800846:	5b14                	lw	a3,48(a4)
1f800848:	4785                	li	a5,1
1f80084a:	00a797b3          	sll	a5,a5,a0
1f80084e:	8fd5                	or	a5,a5,a3
1f800850:	db1c                	sw	a5,48(a4)
1f800852:	8082                	ret
	else
		GPIO_INOUT ->GPIO_OE &= ~(ENABLE <<pin);
1f800854:	40010737          	lui	a4,0x40010
1f800858:	5b14                	lw	a3,48(a4)
1f80085a:	4785                	li	a5,1
1f80085c:	00a797b3          	sll	a5,a5,a0
1f800860:	fff7c793          	not	a5,a5
1f800864:	8ff5                	and	a5,a5,a3
1f800866:	db1c                	sw	a5,48(a4)
}
1f800868:	8082                	ret

1f80086a <omw_gpio_set_output>:

void omw_gpio_set_output(OMW_ENUM_GPIO_PIN pin, lineStatus flag)
{
	if(flag == LOW)
1f80086a:	ed81                	bnez	a1,1f800882 <omw_gpio_set_output+0x18>
		
        GPIO_INOUT ->GPIO_O &= ~(HIGH <<pin);
1f80086c:	40010737          	lui	a4,0x40010
1f800870:	4334                	lw	a3,64(a4)
1f800872:	4785                	li	a5,1
1f800874:	00a79533          	sll	a0,a5,a0
1f800878:	fff54513          	not	a0,a0
1f80087c:	8d75                	and	a0,a0,a3
1f80087e:	c328                	sw	a0,64(a4)
1f800880:	8082                	ret
	else if (flag == HIGH)
1f800882:	4785                	li	a5,1
1f800884:	00f58663          	beq	a1,a5,1f800890 <omw_gpio_set_output+0x26>
    {
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
    }
    else if (flag == TOGGLE)
1f800888:	4789                	li	a5,2
1f80088a:	00f58b63          	beq	a1,a5,1f8008a0 <omw_gpio_set_output+0x36>
    {
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
    }		
}
1f80088e:	8082                	ret
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
1f800890:	40010737          	lui	a4,0x40010
1f800894:	4334                	lw	a3,64(a4)
1f800896:	00a797b3          	sll	a5,a5,a0
1f80089a:	8fd5                	or	a5,a5,a3
1f80089c:	c33c                	sw	a5,64(a4)
1f80089e:	8082                	ret
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
1f8008a0:	40010737          	lui	a4,0x40010
1f8008a4:	4334                	lw	a3,64(a4)
1f8008a6:	4785                	li	a5,1
1f8008a8:	00a797b3          	sll	a5,a5,a0
1f8008ac:	8fb5                	xor	a5,a5,a3
1f8008ae:	c33c                	sw	a5,64(a4)
}
1f8008b0:	8082                	ret

1f8008b2 <omw_timer_struct_init>:

}

void omw_timer_struct_init(TIMER_InitTypeDef *timer_struct)
{
  timer_struct->timer_pwm_en = OMW_TIMER_PWM_DISABLE;
1f8008b2:	00050023          	sb	zero,0(a0)
  timer_struct->timer_pwm0n100_en = OMW_TIMER_PWM0N100_DISABLE;
1f8008b6:	000500a3          	sb	zero,1(a0)
  timer_struct->timer_mode = OMW_TIMER_MODE_FREE_RUNNING;
1f8008ba:	00050123          	sb	zero,2(a0)
  timer_struct->timer_loadcount = 0xffff;
1f8008be:	57fd                	li	a5,-1
1f8008c0:	00f51223          	sh	a5,4(a0)
  timer_struct->timer_loadcount2= 0xffff;
1f8008c4:	00f51323          	sh	a5,6(a0)
  timer_struct->timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;
1f8008c8:	00051423          	sh	zero,8(a0)
  timer_struct->timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;
1f8008cc:	00052623          	sw	zero,12(a0)
}
1f8008d0:	8082                	ret

1f8008d2 <omw_timer_en>:


void omw_timer_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{

	if (NEWSTATE != DISABLE)
1f8008d2:	cd91                	beqz	a1,1f8008ee <omw_timer_en+0x1c>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1f8008d4:	00251793          	slli	a5,a0,0x2
1f8008d8:	97aa                	add	a5,a5,a0
1f8008da:	078a                	slli	a5,a5,0x2
1f8008dc:	41008737          	lui	a4,0x41008
1f8008e0:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8008e2:	97ba                	add	a5,a5,a4
1f8008e4:	4398                	lw	a4,0(a5)
1f8008e6:	00176713          	ori	a4,a4,1
1f8008ea:	c398                	sw	a4,0(a5)
1f8008ec:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE ;
1f8008ee:	00251793          	slli	a5,a0,0x2
1f8008f2:	97aa                	add	a5,a5,a0
1f8008f4:	078a                	slli	a5,a5,0x2
1f8008f6:	41008737          	lui	a4,0x41008
1f8008fa:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8008fc:	97ba                	add	a5,a5,a4
1f8008fe:	4398                	lw	a4,0(a5)
1f800900:	9b79                	andi	a4,a4,-2
1f800902:	c398                	sw	a4,0(a5)
  }
	
}
1f800904:	8082                	ret

1f800906 <omw_timer_init>:
{
1f800906:	1151                	addi	sp,sp,-12
1f800908:	c406                	sw	ra,8(sp)
1f80090a:	c222                	sw	s0,4(sp)
1f80090c:	c026                	sw	s1,0(sp)
1f80090e:	842a                	mv	s0,a0
1f800910:	84ae                	mv	s1,a1
  omw_timer_en(TIMERx,DISABLE);
1f800912:	4581                	li	a1,0
1f800914:	3f7d                	jal	1f8008d2 <omw_timer_en>
  uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1f800916:	400006b7          	lui	a3,0x40000
1f80091a:	5a98                	lw	a4,48(a3)
  clk &= ~(0x3 << (TIMERx * 2));
1f80091c:	00141613          	slli	a2,s0,0x1
1f800920:	478d                	li	a5,3
1f800922:	00c797b3          	sll	a5,a5,a2
1f800926:	fff7c793          	not	a5,a5
1f80092a:	8ff9                	and	a5,a5,a4
  clk |= (timer_struct->timer_clk << (TIMERx * 2));
1f80092c:	0084d703          	lhu	a4,8(s1)
1f800930:	00c71733          	sll	a4,a4,a2
1f800934:	8fd9                	or	a5,a5,a4
1f800936:	07c2                	slli	a5,a5,0x10
1f800938:	83c1                	srli	a5,a5,0x10
  *(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1f80093a:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
  if(timer_struct->timer_clk == OMW_TIMER_CLK_SEL_PLL48M)
1f80093e:	0084d703          	lhu	a4,8(s1)
1f800942:	4789                	li	a5,2
1f800944:	06f70563          	beq	a4,a5,1f8009ae <omw_timer_init+0xa8>
  uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1f800948:	40000637          	lui	a2,0x40000
1f80094c:	5a54                	lw	a3,52(a2)
  divide &= ~(0xf << (TIMERx * 4));
1f80094e:	00241713          	slli	a4,s0,0x2
1f800952:	47bd                	li	a5,15
1f800954:	00e797b3          	sll	a5,a5,a4
1f800958:	fff7c793          	not	a5,a5
1f80095c:	8ff5                	and	a5,a5,a3
  divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
1f80095e:	44d4                	lw	a3,12(s1)
1f800960:	00e696b3          	sll	a3,a3,a4
1f800964:	8fd5                	or	a5,a5,a3
  *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1f800966:	da5c                	sw	a5,52(a2)
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800968:	943a                	add	s0,s0,a4
1f80096a:	040a                	slli	s0,s0,0x2
1f80096c:	410085b7          	lui	a1,0x41008
1f800970:	00858693          	addi	a3,a1,8 # 41008008 <__StackTop+0x21004008>
1f800974:	96a2                	add	a3,a3,s0
1f800976:	0006c603          	lbu	a2,0(a3)
  tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
1f80097a:	0004c783          	lbu	a5,0(s1)
1f80097e:	0014c503          	lbu	a0,1(s1)
1f800982:	8fc9                	or	a5,a5,a0
1f800984:	0024c503          	lbu	a0,2(s1)
1f800988:	8fc9                	or	a5,a5,a0
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f80098a:	8fd1                	or	a5,a5,a2
1f80098c:	00f68023          	sb	a5,0(a3)
  *(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1f800990:	942e                	add	s0,s0,a1
1f800992:	0044d783          	lhu	a5,4(s1)
1f800996:	00f41023          	sh	a5,0(s0)
  if(timer_struct->timer_pwm_en == OMW_TIMER_PWM_ENABLE) 
1f80099a:	0004c683          	lbu	a3,0(s1)
1f80099e:	47a1                	li	a5,8
1f8009a0:	02f68863          	beq	a3,a5,1f8009d0 <omw_timer_init+0xca>
}
1f8009a4:	40a2                	lw	ra,8(sp)
1f8009a6:	4412                	lw	s0,4(sp)
1f8009a8:	4482                	lw	s1,0(sp)
1f8009aa:	0131                	addi	sp,sp,12
1f8009ac:	8082                	ret
	  *(volatile uint8_t*)(0x42002000) |= 2;
1f8009ae:	42002737          	lui	a4,0x42002
1f8009b2:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
1f8009b6:	0027e793          	ori	a5,a5,2
1f8009ba:	00f70023          	sb	a5,0(a4)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) &= ~(0X37 << 4);
1f8009be:	52d8                	lw	a4,36(a3)
1f8009c0:	c8f77713          	andi	a4,a4,-881
1f8009c4:	d2d8                	sw	a4,36(a3)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) |= (0X23 << 4);
1f8009c6:	52d8                	lw	a4,36(a3)
1f8009c8:	23076713          	ori	a4,a4,560
1f8009cc:	d2d8                	sw	a4,36(a3)
1f8009ce:	bfad                	j	1f800948 <omw_timer_init+0x42>
      *(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
1f8009d0:	0b058793          	addi	a5,a1,176
1f8009d4:	973e                	add	a4,a4,a5
1f8009d6:	0064d783          	lhu	a5,6(s1)
1f8009da:	00f71023          	sh	a5,0(a4)
}
1f8009de:	b7d9                	j	1f8009a4 <omw_timer_init+0x9e>

1f8009e0 <omw_timer_it_en>:


void omw_timer_it_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{
    
  if (NEWSTATE != DISABLE)
1f8009e0:	cd89                	beqz	a1,1f8009fa <omw_timer_it_en+0x1a>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(OMW_TIMER_INTR_DISABLE);
1f8009e2:	00251793          	slli	a5,a0,0x2
1f8009e6:	97aa                	add	a5,a5,a0
1f8009e8:	078a                	slli	a5,a5,0x2
1f8009ea:	41008737          	lui	a4,0x41008
1f8009ee:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f8009f0:	97ba                	add	a5,a5,a4
1f8009f2:	4398                	lw	a4,0(a5)
1f8009f4:	9b6d                	andi	a4,a4,-5
1f8009f6:	c398                	sw	a4,0(a5)
1f8009f8:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (OMW_TIMER_INTR_DISABLE) ;
1f8009fa:	00251793          	slli	a5,a0,0x2
1f8009fe:	97aa                	add	a5,a5,a0
1f800a00:	078a                	slli	a5,a5,0x2
1f800a02:	41008737          	lui	a4,0x41008
1f800a06:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800a08:	97ba                	add	a5,a5,a4
1f800a0a:	4398                	lw	a4,0(a5)
1f800a0c:	00476713          	ori	a4,a4,4
1f800a10:	c398                	sw	a4,0(a5)
  }
}
1f800a12:	8082                	ret

1f800a14 <omw_timer_it_clr>:
  return bitstatus;
}

void omw_timer_it_clr(void)
{
	*(volatile uint8_t*)(TIMER_BASE + 0xA4);
1f800a14:	410087b7          	lui	a5,0x41008
1f800a18:	0a47c783          	lbu	a5,164(a5) # 410080a4 <__StackTop+0x210040a4>
}
1f800a1c:	8082                	ret

1f800a1e <print_string_to_buf>:

#endif

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
1f800a1e:	02d05a63          	blez	a3,1f800a52 <print_string_to_buf+0x34>
1f800a22:	4781                	li	a5,0
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1f800a24:	0c700313          	li	t1,199
1f800a28:	0005c703          	lbu	a4,0(a1)
1f800a2c:	02e36363          	bltu	t1,a4,1f800a52 <print_string_to_buf+0x34>
		{
			return;
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
1f800a30:	00f602b3          	add	t0,a2,a5
1f800a34:	0002c283          	lbu	t0,0(t0)
1f800a38:	972a                	add	a4,a4,a0
1f800a3a:	00570023          	sb	t0,0(a4)

		*uartSndBufUseLen = *uartSndBufUseLen+1;
1f800a3e:	0005c703          	lbu	a4,0(a1)
1f800a42:	0705                	addi	a4,a4,1
1f800a44:	00e58023          	sb	a4,0(a1)
	for(uint8_t i = 0; i < len; i ++)
1f800a48:	0785                	addi	a5,a5,1
1f800a4a:	0ff7f793          	zext.b	a5,a5
1f800a4e:	fcd7cde3          	blt	a5,a3,1f800a28 <print_string_to_buf+0xa>
	}
}
1f800a52:	8082                	ret

1f800a54 <omw_dbg_print_string_raw>:

void omw_dbg_print_string_raw(const char *format, va_list vaArgP)
{
1f800a54:	f0410113          	addi	sp,sp,-252
1f800a58:	dd86                	sw	ra,248(sp)
1f800a5a:	dba2                	sw	s0,244(sp)
1f800a5c:	d9a6                	sw	s1,240(sp)
1f800a5e:	c02a                	sw	a0,0(sp)
1f800a60:	c22e                	sw	a1,4(sp)
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
1f800a62:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
1f800a66:	c402                	sw	zero,8(sp)

    while(*format)
1f800a68:	a471                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>

        format += ulIdx;

        if(*format == '%')
        {
            format++;
1f800a6a:	00140613          	addi	a2,s0,1

            // Set the digit count to zero, and the fill character to space
            // (i.e. to the defaults).
            ulCount = 0;
            cFill = ' ';
1f800a6e:	02000313          	li	t1,32
            ulCount = 0;
1f800a72:	4401                	li	s0,0

        again:
           switch(*format++)
1f800a74:	05500593          	li	a1,85
1f800a78:	00160513          	addi	a0,a2,1 # 40000001 <__StackTop+0x1fffc001>
1f800a7c:	00064703          	lbu	a4,0(a2)
1f800a80:	fdb70793          	addi	a5,a4,-37
1f800a84:	0ff7f693          	zext.b	a3,a5
1f800a88:	22d5e063          	bltu	a1,a3,1f800ca8 <omw_dbg_print_string_raw+0x254>
1f800a8c:	00269793          	slli	a5,a3,0x2
1f800a90:	1f8026b7          	lui	a3,0x1f802
1f800a94:	4dc68693          	addi	a3,a3,1244 # 1f8024dc <memset+0x10c>
1f800a98:	97b6                	add	a5,a5,a3
1f800a9a:	439c                	lw	a5,0(a5)
1f800a9c:	8782                	jr	a5
                case '6':
                case '7':
                case '8':
                case '9':
                {
                    if((format[-1] == '0') && (ulCount == 0))
1f800a9e:	03000793          	li	a5,48
1f800aa2:	00f70c63          	beq	a4,a5,1f800aba <omw_dbg_print_string_raw+0x66>
                    {
                        cFill = '0';
                    }

                    ulCount *= 10;
1f800aa6:	00241793          	slli	a5,s0,0x2
1f800aaa:	97a2                	add	a5,a5,s0
1f800aac:	0786                	slli	a5,a5,0x1
1f800aae:	fd078793          	addi	a5,a5,-48
                    ulCount += format[-1] - '0';
1f800ab2:	00f70433          	add	s0,a4,a5
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800ab6:	862a                	mv	a2,a0
1f800ab8:	b7c1                	j	1f800a78 <omw_dbg_print_string_raw+0x24>
                    if((format[-1] == '0') && (ulCount == 0))
1f800aba:	f475                	bnez	s0,1f800aa6 <omw_dbg_print_string_raw+0x52>
                        cFill = '0';
1f800abc:	833a                	mv	t1,a4
1f800abe:	b7e5                	j	1f800aa6 <omw_dbg_print_string_raw+0x52>
                    goto again;
                }

                case 'c':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ac0:	c02a                	sw	a0,0(sp)
1f800ac2:	4792                	lw	a5,4(sp)
1f800ac4:	00478413          	addi	s0,a5,4
1f800ac8:	439c                	lw	a5,0(a5)
1f800aca:	d7be                	sw	a5,236(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
1f800acc:	4685                	li	a3,1
1f800ace:	11f0                	addi	a2,sp,236
1f800ad0:	01310593          	addi	a1,sp,19
1f800ad4:	0848                	addi	a0,sp,20
1f800ad6:	37a1                	jal	1f800a1e <print_string_to_buf>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800ad8:	c222                	sw	s0,4(sp)
                    break;
1f800ada:	ac29                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>
                }

                case 'd':
                case 'z':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1f800adc:	c02a                	sw	a0,0(sp)
1f800ade:	4712                	lw	a4,4(sp)
1f800ae0:	00470793          	addi	a5,a4,4
1f800ae4:	430c                	lw	a1,0(a4)
                    ulPos = 0;

                    if((long)ulValue < 0)
1f800ae6:	0005c663          	bltz	a1,1f800af2 <omw_dbg_print_string_raw+0x9e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800aea:	d7ae                	sw	a1,236(sp)
1f800aec:	c23e                	sw	a5,4(sp)
                    else
                    {
                        ulNeg = 0;
                    }

                    ulBase = 10;
1f800aee:	4729                	li	a4,10
1f800af0:	a049                	j	1f800b72 <omw_dbg_print_string_raw+0x11e>
                        ulValue = -(long)ulValue;
1f800af2:	40b005b3          	neg	a1,a1
1f800af6:	d7ae                	sw	a1,236(sp)
                    ulNeg = 0;
                     HexFormat='x';

        convert:
                    for(ulIdx = 1;
                        (((ulIdx * ulBase) <= ulValue) &&
1f800af8:	4625                	li	a2,9
                    ulValue = va_arg(vaArgP, unsigned long);
1f800afa:	c23e                	sw	a5,4(sp)
                        ulNeg = 1;
1f800afc:	4685                	li	a3,1
                    ulBase = 10;
1f800afe:	4729                	li	a4,10
                    for(ulIdx = 1;
1f800b00:	87b6                	mv	a5,a3
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b02:	06b66c63          	bltu	a2,a1,1f800b7a <omw_dbg_print_string_raw+0x126>
1f800b06:	a0c1                	j	1f800bc6 <omw_dbg_print_string_raw+0x172>
                    pcStr = va_arg(vaArgP, char *);
1f800b08:	c02a                	sw	a0,0(sp)
1f800b0a:	4792                	lw	a5,4(sp)
1f800b0c:	00478713          	addi	a4,a5,4
1f800b10:	c63a                	sw	a4,12(sp)
1f800b12:	4390                	lw	a2,0(a5)
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800b14:	00064783          	lbu	a5,0(a2)
1f800b18:	c3b9                	beqz	a5,1f800b5e <omw_dbg_print_string_raw+0x10a>
1f800b1a:	4481                	li	s1,0
1f800b1c:	0485                	addi	s1,s1,1
1f800b1e:	009607b3          	add	a5,a2,s1
1f800b22:	0007c783          	lbu	a5,0(a5)
1f800b26:	fbfd                	bnez	a5,1f800b1c <omw_dbg_print_string_raw+0xc8>
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
1f800b28:	86a6                	mv	a3,s1
1f800b2a:	01310593          	addi	a1,sp,19
1f800b2e:	0848                	addi	a0,sp,20
1f800b30:	35fd                	jal	1f800a1e <print_string_to_buf>
                    pcStr = va_arg(vaArgP, char *);
1f800b32:	47b2                	lw	a5,12(sp)
1f800b34:	c23e                	sw	a5,4(sp)
                    if(ulCount > ulIdx)
1f800b36:	1a84ff63          	bgeu	s1,s0,1f800cf4 <omw_dbg_print_string_raw+0x2a0>
                        ulCount -= ulIdx;
1f800b3a:	147d                	addi	s0,s0,-1
                        while(ulCount--)
1f800b3c:	8c05                	sub	s0,s0,s1
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
1f800b3e:	4685                	li	a3,1
1f800b40:	1f802637          	lui	a2,0x1f802
1f800b44:	49c60613          	addi	a2,a2,1180 # 1f80249c <memset+0xcc>
1f800b48:	01310593          	addi	a1,sp,19
1f800b4c:	0848                	addi	a0,sp,20
1f800b4e:	3dc1                	jal	1f800a1e <print_string_to_buf>
                        while(ulCount--)
1f800b50:	147d                	addi	s0,s0,-1
1f800b52:	57fd                	li	a5,-1
1f800b54:	fef415e3          	bne	s0,a5,1f800b3e <omw_dbg_print_string_raw+0xea>
                    pcStr = va_arg(vaArgP, char *);
1f800b58:	47b2                	lw	a5,12(sp)
1f800b5a:	c23e                	sw	a5,4(sp)
1f800b5c:	aa61                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
1f800b5e:	4481                	li	s1,0
1f800b60:	b7e1                	j	1f800b28 <omw_dbg_print_string_raw+0xd4>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800b62:	c02a                	sw	a0,0(sp)
1f800b64:	4712                	lw	a4,4(sp)
1f800b66:	431c                	lw	a5,0(a4)
1f800b68:	d7be                	sw	a5,236(sp)
1f800b6a:	00470793          	addi	a5,a4,4
1f800b6e:	c23e                	sw	a5,4(sp)
                    ulBase = 10;
1f800b70:	4729                	li	a4,10
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b72:	55be                	lw	a1,236(sp)
1f800b74:	16e5e163          	bltu	a1,a4,1f800cd6 <omw_dbg_print_string_raw+0x282>
1f800b78:	4681                	li	a3,0
1f800b7a:	87ba                	mv	a5,a4
                    for(ulIdx = 1;
1f800b7c:	4505                	li	a0,1
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
1f800b7e:	02e7d633          	divu	a2,a5,a4
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b82:	04a61063          	bne	a2,a0,1f800bc2 <omw_dbg_print_string_raw+0x16e>
                        ulIdx *= ulBase, ulCount--)
1f800b86:	147d                	addi	s0,s0,-1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800b88:	02e78633          	mul	a2,a5,a4
1f800b8c:	853e                	mv	a0,a5
1f800b8e:	02c5eb63          	bltu	a1,a2,1f800bc4 <omw_dbg_print_string_raw+0x170>
1f800b92:	87b2                	mv	a5,a2
1f800b94:	b7ed                	j	1f800b7e <omw_dbg_print_string_raw+0x12a>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800b96:	c02a                	sw	a0,0(sp)
1f800b98:	4692                	lw	a3,4(sp)
1f800b9a:	429c                	lw	a5,0(a3)
1f800b9c:	d7be                	sw	a5,236(sp)
1f800b9e:	00468793          	addi	a5,a3,4
1f800ba2:	c23e                	sw	a5,4(sp)
                    HexFormat='X';
1f800ba4:	c43a                	sw	a4,8(sp)
                    ulBase = 16;
1f800ba6:	4741                	li	a4,16
                    goto convert;
1f800ba8:	b7e9                	j	1f800b72 <omw_dbg_print_string_raw+0x11e>
                    ulValue = va_arg(vaArgP, unsigned long);
1f800baa:	c02a                	sw	a0,0(sp)
1f800bac:	4712                	lw	a4,4(sp)
1f800bae:	431c                	lw	a5,0(a4)
1f800bb0:	d7be                	sw	a5,236(sp)
1f800bb2:	00470793          	addi	a5,a4,4
1f800bb6:	c23e                	sw	a5,4(sp)
                     HexFormat='x';
1f800bb8:	07800793          	li	a5,120
1f800bbc:	c43e                	sw	a5,8(sp)
                    ulBase = 16;
1f800bbe:	4741                	li	a4,16
1f800bc0:	bf4d                	j	1f800b72 <omw_dbg_print_string_raw+0x11e>
1f800bc2:	87aa                	mv	a5,a0
                    {
                    }

                    if(ulNeg)
1f800bc4:	c29d                	beqz	a3,1f800bea <omw_dbg_print_string_raw+0x196>
                    {
                        ulCount--;
1f800bc6:	fff40693          	addi	a3,s0,-1
                    }

                    if(ulNeg && (cFill == '0'))
1f800bca:	03000613          	li	a2,48
1f800bce:	00c30863          	beq	t1,a2,1f800bde <omw_dbg_print_string_raw+0x18a>
                    {
                        pcBuf[ulPos++] = '-';
                        ulNeg = 0;
                    }

                    if((ulCount > 1) && (ulCount < 16))
1f800bd2:	1475                	addi	s0,s0,-3
1f800bd4:	4635                	li	a2,13
1f800bd6:	06867963          	bgeu	a2,s0,1f800c48 <omw_dbg_print_string_raw+0x1f4>
1f800bda:	4601                	li	a2,0
1f800bdc:	a82d                	j	1f800c16 <omw_dbg_print_string_raw+0x1c2>
                        pcBuf[ulPos++] = '-';
1f800bde:	02d00613          	li	a2,45
1f800be2:	0cc10e23          	sb	a2,220(sp)
                        ulCount--;
1f800be6:	8436                	mv	s0,a3
                        pcBuf[ulPos++] = '-';
1f800be8:	4685                	li	a3,1
                    if((ulCount > 1) && (ulCount < 16))
1f800bea:	ffe40613          	addi	a2,s0,-2
1f800bee:	4535                	li	a0,13
1f800bf0:	02c56d63          	bltu	a0,a2,1f800c2a <omw_dbg_print_string_raw+0x1d6>
1f800bf4:	4281                	li	t0,0
                    {
                        for(ulCount--; ulCount; ulCount--)
1f800bf6:	09f0                	addi	a2,sp,220
1f800bf8:	9636                	add	a2,a2,a3
1f800bfa:	0db10513          	addi	a0,sp,219
1f800bfe:	9536                	add	a0,a0,a3
1f800c00:	9522                	add	a0,a0,s0
                        {
                            pcBuf[ulPos++] = cFill;
1f800c02:	00660023          	sb	t1,0(a2)
                        for(ulCount--; ulCount; ulCount--)
1f800c06:	0605                	addi	a2,a2,1
1f800c08:	fea61de3          	bne	a2,a0,1f800c02 <omw_dbg_print_string_raw+0x1ae>
1f800c0c:	00868633          	add	a2,a3,s0
1f800c10:	167d                	addi	a2,a2,-1
                        }
                    }

                    if(ulNeg)
1f800c12:	02028f63          	beqz	t0,1f800c50 <omw_dbg_print_string_raw+0x1fc>
                    {
                        pcBuf[ulPos++] = '-';
1f800c16:	00160693          	addi	a3,a2,1
1f800c1a:	0e060613          	addi	a2,a2,224
1f800c1e:	0808                	addi	a0,sp,16
1f800c20:	962a                	add	a2,a2,a0
1f800c22:	02d00513          	li	a0,45
1f800c26:	fea60623          	sb	a0,-20(a2)
                    }

                    for(; ulIdx; ulIdx /= ulBase)
1f800c2a:	c3b5                	beqz	a5,1f800c8e <omw_dbg_print_string_raw+0x23a>
1f800c2c:	0685                	addi	a3,a3,1
                    {
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c2e:	07800313          	li	t1,120
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800c32:	1f8022b7          	lui	t0,0x1f802
1f800c36:	4bc28293          	addi	t0,t0,1212 # 1f8024bc <memset+0xec>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c3a:	1f8023b7          	lui	t2,0x1f802
1f800c3e:	4a838393          	addi	t2,t2,1192 # 1f8024a8 <memset+0xd8>
1f800c42:	09e8                	addi	a0,sp,220
1f800c44:	4422                	lw	s0,8(sp)
1f800c46:	a815                	j	1f800c7a <omw_dbg_print_string_raw+0x226>
                        ulCount--;
1f800c48:	8436                	mv	s0,a3
                    if((ulCount > 1) && (ulCount < 16))
1f800c4a:	4285                	li	t0,1
1f800c4c:	4681                	li	a3,0
1f800c4e:	b765                	j	1f800bf6 <omw_dbg_print_string_raw+0x1a2>
1f800c50:	86b2                	mv	a3,a2
1f800c52:	bfe1                	j	1f800c2a <omw_dbg_print_string_raw+0x1d6>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c54:	02f5d633          	divu	a2,a1,a5
1f800c58:	02e67633          	remu	a2,a2,a4
1f800c5c:	961e                	add	a2,a2,t2
1f800c5e:	00064483          	lbu	s1,0(a2)
1f800c62:	00d50633          	add	a2,a0,a3
1f800c66:	fe960fa3          	sb	s1,-1(a2)
                    for(; ulIdx; ulIdx /= ulBase)
1f800c6a:	02e7d4b3          	divu	s1,a5,a4
1f800c6e:	00168613          	addi	a2,a3,1
1f800c72:	00e7ee63          	bltu	a5,a4,1f800c8e <omw_dbg_print_string_raw+0x23a>
1f800c76:	86b2                	mv	a3,a2
1f800c78:	87a6                	mv	a5,s1
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1f800c7a:	fc640de3          	beq	s0,t1,1f800c54 <omw_dbg_print_string_raw+0x200>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1f800c7e:	02f5d633          	divu	a2,a1,a5
1f800c82:	02e67633          	remu	a2,a2,a4
1f800c86:	9616                	add	a2,a2,t0
1f800c88:	00064483          	lbu	s1,0(a2)
1f800c8c:	bfd9                	j	1f800c62 <omw_dbg_print_string_raw+0x20e>
                    }

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
1f800c8e:	09f0                	addi	a2,sp,220
1f800c90:	01310593          	addi	a1,sp,19
1f800c94:	0848                	addi	a0,sp,20
1f800c96:	3361                	jal	1f800a1e <print_string_to_buf>
                    break;
1f800c98:	a8b1                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>
                }

                case '%':
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1f800c9a:	c02a                	sw	a0,0(sp)
1f800c9c:	4685                	li	a3,1
1f800c9e:	01310593          	addi	a1,sp,19
1f800ca2:	0848                	addi	a0,sp,20
1f800ca4:	3bad                	jal	1f800a1e <print_string_to_buf>
                    break;
1f800ca6:	a0b9                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>
                    goto again;
                }

                default:
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
1f800ca8:	c02a                	sw	a0,0(sp)
1f800caa:	4695                	li	a3,5
1f800cac:	1f802637          	lui	a2,0x1f802
1f800cb0:	4d060613          	addi	a2,a2,1232 # 1f8024d0 <memset+0x100>
1f800cb4:	01310593          	addi	a1,sp,19
1f800cb8:	0848                	addi	a0,sp,20
1f800cba:	3395                	jal	1f800a1e <print_string_to_buf>
                    break;
1f800cbc:	a825                	j	1f800cf4 <omw_dbg_print_string_raw+0x2a0>
        }//if
    }//while

    // Send packet
#if defined(DEBUG_STRING_NO_PROTOCOL) || defined(FUNCTION_CONTROL_DEBUG_PRINTF_ONLY_ENABLE)
    omw_uart_send(OMW_LOG_UART, uart_tx_buff, uart_tx_local_ptr);
1f800cbe:	01314603          	lbu	a2,19(sp)
1f800cc2:	084c                	addi	a1,sp,20
1f800cc4:	41001537          	lui	a0,0x41001
1f800cc8:	3629                	jal	1f8007d2 <omw_uart_send>
#else
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}
1f800cca:	50ee                	lw	ra,248(sp)
1f800ccc:	545e                	lw	s0,244(sp)
1f800cce:	54ce                	lw	s1,240(sp)
1f800cd0:	0fc10113          	addi	sp,sp,252
1f800cd4:	8082                	ret
                    for(ulIdx = 1;
1f800cd6:	4785                	li	a5,1
                        (((ulIdx * ulBase) <= ulValue) &&
1f800cd8:	4681                	li	a3,0
1f800cda:	bf01                	j	1f800bea <omw_dbg_print_string_raw+0x196>
        if(ulIdx>0)
1f800cdc:	d80687e3          	beqz	a3,1f800a6a <omw_dbg_print_string_raw+0x16>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
1f800ce0:	4602                	lw	a2,0(sp)
1f800ce2:	01310593          	addi	a1,sp,19
1f800ce6:	0848                	addi	a0,sp,20
1f800ce8:	3b1d                	jal	1f800a1e <print_string_to_buf>
        if(*format == '%')
1f800cea:	02500793          	li	a5,37
1f800cee:	d6f48ee3          	beq	s1,a5,1f800a6a <omw_dbg_print_string_raw+0x16>
        format += ulIdx;
1f800cf2:	c022                	sw	s0,0(sp)
    while(*format)
1f800cf4:	4402                	lw	s0,0(sp)
1f800cf6:	00044703          	lbu	a4,0(s0)
1f800cfa:	d371                	beqz	a4,1f800cbe <omw_dbg_print_string_raw+0x26a>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1f800cfc:	02500613          	li	a2,37
1f800d00:	4681                	li	a3,0
1f800d02:	87b2                	mv	a5,a2
1f800d04:	d6c703e3          	beq	a4,a2,1f800a6a <omw_dbg_print_string_raw+0x16>
1f800d08:	0685                	addi	a3,a3,1
1f800d0a:	0405                	addi	s0,s0,1
1f800d0c:	00044483          	lbu	s1,0(s0)
1f800d10:	fcf486e3          	beq	s1,a5,1f800cdc <omw_dbg_print_string_raw+0x288>
1f800d14:	f8f5                	bnez	s1,1f800d08 <omw_dbg_print_string_raw+0x2b4>
        if(ulIdx>0)
1f800d16:	def1                	beqz	a3,1f800cf2 <omw_dbg_print_string_raw+0x29e>
1f800d18:	b7e1                	j	1f800ce0 <omw_dbg_print_string_raw+0x28c>

1f800d1a <strlen>:
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
}

size_t strlen(const char * str)
{
1f800d1a:	86aa                	mv	a3,a0
    int c = 0;

    while(str[c++] != '\0');
1f800d1c:	4781                	li	a5,0
1f800d1e:	853e                	mv	a0,a5
1f800d20:	0785                	addi	a5,a5,1
1f800d22:	00f68733          	add	a4,a3,a5
1f800d26:	fff74703          	lbu	a4,-1(a4)
1f800d2a:	fb75                	bnez	a4,1f800d1e <strlen+0x4>

    return (c - 1);
}
1f800d2c:	8082                	ret

1f800d2e <putchar>:

int putchar(int ch)
{
1f800d2e:	1161                	addi	sp,sp,-8
1f800d30:	c206                	sw	ra,4(sp)
    int8_t u8_ch = ch;
1f800d32:	00a101a3          	sb	a0,3(sp)
    omw_uart_send(OMW_LOG_UART, &u8_ch, 1);
1f800d36:	4605                	li	a2,1
1f800d38:	00310593          	addi	a1,sp,3
1f800d3c:	41001537          	lui	a0,0x41001
1f800d40:	3c49                	jal	1f8007d2 <omw_uart_send>

    return 0;
}
1f800d42:	4501                	li	a0,0
1f800d44:	4092                	lw	ra,4(sp)
1f800d46:	0121                	addi	sp,sp,8
1f800d48:	8082                	ret

1f800d4a <puts>:

int puts(const char * str)
{
1f800d4a:	1161                	addi	sp,sp,-8
1f800d4c:	c206                	sw	ra,4(sp)
1f800d4e:	c022                	sw	s0,0(sp)
1f800d50:	842a                	mv	s0,a0
	omw_uart_send(OMW_LOG_UART, (void *)str, strlen(str));
1f800d52:	37e1                	jal	1f800d1a <strlen>
1f800d54:	862a                	mv	a2,a0
1f800d56:	85a2                	mv	a1,s0
1f800d58:	41001537          	lui	a0,0x41001
1f800d5c:	3c9d                	jal	1f8007d2 <omw_uart_send>
    omw_uart_send(OMW_LOG_UART, "\n", 1);
1f800d5e:	4605                	li	a2,1
1f800d60:	1f8025b7          	lui	a1,0x1f802
1f800d64:	4d858593          	addi	a1,a1,1240 # 1f8024d8 <memset+0x108>
1f800d68:	41001537          	lui	a0,0x41001
1f800d6c:	349d                	jal	1f8007d2 <omw_uart_send>

    return 0;
}
1f800d6e:	4501                	li	a0,0
1f800d70:	4092                	lw	ra,4(sp)
1f800d72:	4402                	lw	s0,0(sp)
1f800d74:	0121                	addi	sp,sp,8
1f800d76:	8082                	ret

1f800d78 <printf>:

int printf(const char *format, ...)
{
1f800d78:	1111                	addi	sp,sp,-28
1f800d7a:	c206                	sw	ra,4(sp)
1f800d7c:	c42e                	sw	a1,8(sp)
1f800d7e:	c632                	sw	a2,12(sp)
1f800d80:	c836                	sw	a3,16(sp)
1f800d82:	ca3a                	sw	a4,20(sp)
1f800d84:	cc3e                	sw	a5,24(sp)
	va_list ap;

	va_start(ap, format);
1f800d86:	002c                	addi	a1,sp,8
1f800d88:	c02e                	sw	a1,0(sp)

    omw_dbg_print_string_raw(format, ap);
1f800d8a:	31e9                	jal	1f800a54 <omw_dbg_print_string_raw>

    va_end(ap);

    return 0;
}
1f800d8c:	4501                	li	a0,0
1f800d8e:	4092                	lw	ra,4(sp)
1f800d90:	0171                	addi	sp,sp,28
1f800d92:	8082                	ret

1f800d94 <hc_gpio_init>:
#define NVIC_SetPriority(IRQn, priority) csi_vic_set_prio(IRQn, priority)

uint8_t Key_num[4] = {0};

void hc_gpio_init(void)
{
1f800d94:	1171                	addi	sp,sp,-4
1f800d96:	c006                	sw	ra,0(sp)
	omw_gpio_init(OMW_GPIO_PIN5, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);

#else // 芯片
//设置列IO的输出使能，10，11，12，14
	omw_gpio_set_output_en(OMW_GPIO_PIN10, ENABLE);
1f800d98:	4585                	li	a1,1
1f800d9a:	4529                	li	a0,10
1f800d9c:	3455                	jal	1f800840 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN11, ENABLE);
1f800d9e:	4585                	li	a1,1
1f800da0:	452d                	li	a0,11
1f800da2:	3c79                	jal	1f800840 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN12, ENABLE);
1f800da4:	4585                	li	a1,1
1f800da6:	4531                	li	a0,12
1f800da8:	3c61                	jal	1f800840 <omw_gpio_set_output_en>
	omw_gpio_set_output_en(OMW_GPIO_PIN14, ENABLE);
1f800daa:	4585                	li	a1,1
1f800dac:	4539                	li	a0,14
1f800dae:	3c49                	jal	1f800840 <omw_gpio_set_output_en>
	// 使能LED的IO
	omw_gpio_set_output_en(OMW_GPIO_PIN15, ENABLE);
1f800db0:	4585                	li	a1,1
1f800db2:	453d                	li	a0,15
1f800db4:	3471                	jal	1f800840 <omw_gpio_set_output_en>
	// 设置0、1、2为输入上拉高电平
	omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800db6:	4601                	li	a2,0
1f800db8:	02000593          	li	a1,32
1f800dbc:	4501                	li	a0,0
1f800dbe:	3cb9                	jal	1f80081c <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800dc0:	4601                	li	a2,0
1f800dc2:	02000593          	li	a1,32
1f800dc6:	4505                	li	a0,1
1f800dc8:	3c91                	jal	1f80081c <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800dca:	4601                	li	a2,0
1f800dcc:	02000593          	li	a1,32
1f800dd0:	4509                	li	a0,2
1f800dd2:	34a9                	jal	1f80081c <omw_gpio_init>
#endif
}
1f800dd4:	4082                	lw	ra,0(sp)
1f800dd6:	0111                	addi	sp,sp,4
1f800dd8:	8082                	ret

1f800dda <hc_irq_init>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1f800dda:	e08007b7          	lui	a5,0xe0800
1f800dde:	43dc                	lw	a5,4(a5)
1f800de0:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800de2:	8bbd                	andi	a5,a5,15
1f800de4:	4621                	li	a2,8
1f800de6:	8e1d                	sub	a2,a2,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800de8:	e08016b7          	lui	a3,0xe0801
1f800dec:	0a36c783          	lbu	a5,163(a3) # e08010a3 <__StackTop+0xc07fd0a3>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800df0:	0ff00713          	li	a4,255
1f800df4:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800df8:	fff74713          	not	a4,a4
1f800dfc:	8ff9                	and	a5,a5,a4
1f800dfe:	4711                	li	a4,4
1f800e00:	00c71733          	sll	a4,a4,a2
1f800e04:	8fd9                	or	a5,a5,a4
1f800e06:	0ff7f793          	zext.b	a5,a5
1f800e0a:	0af681a3          	sb	a5,163(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1f800e0e:	0a16c783          	lbu	a5,161(a3)
1f800e12:	0017e793          	ori	a5,a5,1
1f800e16:	0af680a3          	sb	a5,161(a3)

void hc_irq_init(void)
{
	NVIC_SetPriority(TIMER0_IRQn,IRQ_CRITICAL_PRIORITY);
	NVIC_EnableIRQ(TIMER0_IRQn);								//总中断开启  
}
1f800e1a:	8082                	ret

1f800e1c <hc_Timer_init>:

void hc_Timer_init(void)
{
1f800e1c:	1121                	addi	sp,sp,-24
1f800e1e:	ca06                	sw	ra,20(sp)
1f800e20:	c822                	sw	s0,16(sp)
	num_timer1 = 0;
1f800e22:	200017b7          	lui	a5,0x20001
1f800e26:	ea078ea3          	sb	zero,-323(a5) # 20000ebd <num_timer1>
	num_timer2 = 0;
1f800e2a:	200017b7          	lui	a5,0x20001
1f800e2e:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
	
	hc_irq_init();
1f800e32:	3765                	jal	1f800dda <hc_irq_init>
		
	TIMER_InitTypeDef timer_struct_0;
	omw_timer_struct_init(&timer_struct_0);
1f800e34:	850a                	mv	a0,sp
1f800e36:	3cb5                	jal	1f8008b2 <omw_timer_struct_init>
	timer_struct_0.timer_mode = OMW_TIMER_MODE_USER_DEFINED;	//自由定义count数值，free_mode模式下，计数器数值最大为65535
1f800e38:	4789                	li	a5,2
1f800e3a:	00f10123          	sb	a5,2(sp)
	timer_struct_0.timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;	//时钟分频，默认二分频
1f800e3e:	c602                	sw	zero,12(sp)
	timer_struct_0.timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;		//时钟选择
1f800e40:	00011423          	sh	zero,8(sp)
	timer_struct_0.timer_loadcount = 6000;						//定义count数值，当前设定下以12M时钟计数自减,0.5ms进入中断一次
1f800e44:	6785                	lui	a5,0x1
1f800e46:	77078793          	addi	a5,a5,1904 # 1770 <__STACK_SIZE+0x1470>
1f800e4a:	00f11223          	sh	a5,4(sp)
	timer_struct_0.timer_pwm_en = OMW_TIMER_PWM_DISABLE;		//PWM使能位
1f800e4e:	00010023          	sb	zero,0(sp)
	omw_timer_en(TIMER0,DISABLE);
1f800e52:	4581                	li	a1,0
1f800e54:	4501                	li	a0,0
1f800e56:	3cb5                	jal	1f8008d2 <omw_timer_en>
	omw_timer_init(TIMER0,&timer_struct_0);
1f800e58:	858a                	mv	a1,sp
1f800e5a:	4501                	li	a0,0
1f800e5c:	346d                	jal	1f800906 <omw_timer_init>
	omw_timer_it_en(TIMER0,ENABLE);
1f800e5e:	4585                	li	a1,1
1f800e60:	4501                	li	a0,0
1f800e62:	3ebd                	jal	1f8009e0 <omw_timer_it_en>
	omw_timer_en(TIMER0,ENABLE);
1f800e64:	4585                	li	a1,1
1f800e66:	4501                	li	a0,0
1f800e68:	34ad                	jal	1f8008d2 <omw_timer_en>
}
1f800e6a:	40d2                	lw	ra,20(sp)
1f800e6c:	4442                	lw	s0,16(sp)
1f800e6e:	0161                	addi	sp,sp,24
1f800e70:	8082                	ret

1f800e72 <key_scan>:
// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
1f800e72:	1151                	addi	sp,sp,-12
1f800e74:	c406                	sw	ra,8(sp)
1f800e76:	c222                	sw	s0,4(sp)
1f800e78:	c026                	sw	s1,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN10, HIGH);
1f800e7a:	4585                	li	a1,1
1f800e7c:	4529                	li	a0,10
1f800e7e:	32f5                	jal	1f80086a <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN11, HIGH);
1f800e80:	4585                	li	a1,1
1f800e82:	452d                	li	a0,11
1f800e84:	32dd                	jal	1f80086a <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN12, HIGH);
1f800e86:	4585                	li	a1,1
1f800e88:	4531                	li	a0,12
1f800e8a:	32c5                	jal	1f80086a <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN14, HIGH);
1f800e8c:	4585                	li	a1,1
1f800e8e:	4539                	li	a0,14
1f800e90:	3ae9                	jal	1f80086a <omw_gpio_set_output>
    if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800e92:	4501                	li	a0,0
1f800e94:	3a61                	jal	1f80082c <omw_gpio_read_input_data>
1f800e96:	84aa                	mv	s1,a0
1f800e98:	00153413          	seqz	s0,a0
1f800e9c:	0432                	slli	s0,s0,0xc
    if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800e9e:	4505                	li	a0,1
1f800ea0:	3271                	jal	1f80082c <omw_gpio_read_input_data>
1f800ea2:	ed0d                	bnez	a0,1f800edc <key_scan+0x6a>
        key_value |= KEY_S14;
1f800ea4:	6709                	lui	a4,0x2
1f800ea6:	8f41                	or	a4,a4,s0
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ea8:	20001637          	lui	a2,0x20001
1f800eac:	ec062783          	lw	a5,-320(a2) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800eb0:	200016b7          	lui	a3,0x20001
1f800eb4:	ec468693          	addi	a3,a3,-316 # 20000ec4 <g_key_scan_value>
1f800eb8:	c29c                	sw	a5,0(a3)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800eba:	00f745b3          	xor	a1,a4,a5
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800ebe:	c2cc                	sw	a1,4(a3)
    last_key_value_temp = key_value_temp;
1f800ec0:	ece62023          	sw	a4,-320(a2)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800ec4:	02f70f63          	beq	a4,a5,1f800f02 <key_scan+0x90>
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
1f800ec8:	4701                	li	a4,0
1f800eca:	200017b7          	lui	a5,0x20001
1f800ece:	ece79623          	sh	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
    }
}
1f800ed2:	40a2                	lw	ra,8(sp)
1f800ed4:	4412                	lw	s0,4(sp)
1f800ed6:	4482                	lw	s1,0(sp)
1f800ed8:	0131                	addi	sp,sp,12
1f800eda:	8082                	ret
    if (key_value == KEY_NONE)
1f800edc:	ec8d                	bnez	s1,1f800f16 <key_scan+0xa4>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ede:	200016b7          	lui	a3,0x20001
1f800ee2:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800ee6:	20001737          	lui	a4,0x20001
1f800eea:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
1f800eee:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ef0:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800ef4:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f800ef6:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800efa:	00878663          	beq	a5,s0,1f800f06 <key_scan+0x94>
        g_key_scan_value.pressed_cnt = 0;
1f800efe:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800f00:	f469                	bnez	s0,1f800eca <key_scan+0x58>
        g_key_scan_value.pressed_cnt = 0;
1f800f02:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800f04:	d3f9                	beqz	a5,1f800eca <key_scan+0x58>
        g_key_scan_value.pressed_cnt++;
1f800f06:	200017b7          	lui	a5,0x20001
1f800f0a:	ecc7d703          	lhu	a4,-308(a5) # 20000ecc <g_key_scan_value+0x8>
1f800f0e:	0705                	addi	a4,a4,1
1f800f10:	0742                	slli	a4,a4,0x10
1f800f12:	8341                	srli	a4,a4,0x10
1f800f14:	bf5d                	j	1f800eca <key_scan+0x58>
        omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800f16:	4581                	li	a1,0
1f800f18:	4529                	li	a0,10
1f800f1a:	3a81                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800f1c:	4585                	li	a1,1
1f800f1e:	452d                	li	a0,11
1f800f20:	32a9                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800f22:	4585                	li	a1,1
1f800f24:	4531                	li	a0,12
1f800f26:	3291                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f28:	4585                	li	a1,1
1f800f2a:	4539                	li	a0,14
1f800f2c:	3a3d                	jal	1f80086a <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f2e:	4501                	li	a0,0
1f800f30:	38f5                	jal	1f80082c <omw_gpio_read_input_data>
1f800f32:	00153413          	seqz	s0,a0
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800f36:	4505                	li	a0,1
1f800f38:	38d5                	jal	1f80082c <omw_gpio_read_input_data>
1f800f3a:	e119                	bnez	a0,1f800f40 <key_scan+0xce>
            key_value |= KEY_S5;
1f800f3c:	01046413          	ori	s0,s0,16
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800f40:	4509                	li	a0,2
1f800f42:	30ed                	jal	1f80082c <omw_gpio_read_input_data>
1f800f44:	e119                	bnez	a0,1f800f4a <key_scan+0xd8>
            key_value |= KEY_S9;
1f800f46:	10046413          	ori	s0,s0,256
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800f4a:	4585                	li	a1,1
1f800f4c:	4529                	li	a0,10
1f800f4e:	3a31                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800f50:	4581                	li	a1,0
1f800f52:	452d                	li	a0,11
1f800f54:	3a19                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800f56:	4585                	li	a1,1
1f800f58:	4531                	li	a0,12
1f800f5a:	3a01                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f5c:	4585                	li	a1,1
1f800f5e:	4539                	li	a0,14
1f800f60:	3229                	jal	1f80086a <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f62:	4501                	li	a0,0
1f800f64:	30e1                	jal	1f80082c <omw_gpio_read_input_data>
1f800f66:	e119                	bnez	a0,1f800f6c <key_scan+0xfa>
            key_value |= KEY_S2;
1f800f68:	00246413          	ori	s0,s0,2
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800f6c:	4505                	li	a0,1
1f800f6e:	387d                	jal	1f80082c <omw_gpio_read_input_data>
1f800f70:	e119                	bnez	a0,1f800f76 <key_scan+0x104>
            key_value |= KEY_S6;
1f800f72:	02046413          	ori	s0,s0,32
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800f76:	4509                	li	a0,2
1f800f78:	3855                	jal	1f80082c <omw_gpio_read_input_data>
1f800f7a:	e119                	bnez	a0,1f800f80 <key_scan+0x10e>
            key_value |= KEY_S10;
1f800f7c:	20046413          	ori	s0,s0,512
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800f80:	4585                	li	a1,1
1f800f82:	4529                	li	a0,10
1f800f84:	30dd                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800f86:	4585                	li	a1,1
1f800f88:	452d                	li	a0,11
1f800f8a:	30c5                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800f8c:	4581                	li	a1,0
1f800f8e:	4531                	li	a0,12
1f800f90:	38e9                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800f92:	4585                	li	a1,1
1f800f94:	4539                	li	a0,14
1f800f96:	38d1                	jal	1f80086a <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800f98:	4501                	li	a0,0
1f800f9a:	3849                	jal	1f80082c <omw_gpio_read_input_data>
1f800f9c:	e119                	bnez	a0,1f800fa2 <key_scan+0x130>
            key_value |= KEY_S3;
1f800f9e:	00446413          	ori	s0,s0,4
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800fa2:	4505                	li	a0,1
1f800fa4:	3061                	jal	1f80082c <omw_gpio_read_input_data>
1f800fa6:	e119                	bnez	a0,1f800fac <key_scan+0x13a>
            key_value |= KEY_S7;
1f800fa8:	04046413          	ori	s0,s0,64
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800fac:	4509                	li	a0,2
1f800fae:	38bd                	jal	1f80082c <omw_gpio_read_input_data>
1f800fb0:	e119                	bnez	a0,1f800fb6 <key_scan+0x144>
            key_value |= KEY_S11;
1f800fb2:	40046413          	ori	s0,s0,1024
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800fb6:	4585                	li	a1,1
1f800fb8:	4529                	li	a0,10
1f800fba:	3845                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800fbc:	4585                	li	a1,1
1f800fbe:	452d                	li	a0,11
1f800fc0:	306d                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800fc2:	4585                	li	a1,1
1f800fc4:	4531                	li	a0,12
1f800fc6:	3055                	jal	1f80086a <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800fc8:	4581                	li	a1,0
1f800fca:	4539                	li	a0,14
1f800fcc:	3879                	jal	1f80086a <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800fce:	4501                	li	a0,0
1f800fd0:	38b1                	jal	1f80082c <omw_gpio_read_input_data>
1f800fd2:	e119                	bnez	a0,1f800fd8 <key_scan+0x166>
            key_value |= KEY_S4;
1f800fd4:	00846413          	ori	s0,s0,8
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800fd8:	4505                	li	a0,1
1f800fda:	3889                	jal	1f80082c <omw_gpio_read_input_data>
1f800fdc:	e119                	bnez	a0,1f800fe2 <key_scan+0x170>
            key_value |= KEY_S8;
1f800fde:	08046413          	ori	s0,s0,128
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800fe2:	4509                	li	a0,2
1f800fe4:	30a1                	jal	1f80082c <omw_gpio_read_input_data>
1f800fe6:	e511                	bnez	a0,1f800ff2 <key_scan+0x180>
            key_value |= KEY_S12;
1f800fe8:	6785                	lui	a5,0x1
1f800fea:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f800fee:	8c5d                	or	s0,s0,a5
1f800ff0:	b5fd                	j	1f800ede <key_scan+0x6c>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ff2:	200016b7          	lui	a3,0x20001
1f800ff6:	ec06a783          	lw	a5,-320(a3) # 20000ec0 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800ffa:	20001737          	lui	a4,0x20001
1f800ffe:	ec470713          	addi	a4,a4,-316 # 20000ec4 <g_key_scan_value>
1f801002:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f801004:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f801008:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f80100a:	ec86a023          	sw	s0,-320(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f80100e:	ee8798e3          	bne	a5,s0,1f800efe <key_scan+0x8c>
1f801012:	bdc5                	j	1f800f02 <key_scan+0x90>

1f801014 <key_is_pressed>:



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
1f801014:	200017b7          	lui	a5,0x20001
1f801018:	ec478793          	addi	a5,a5,-316 # 20000ec4 <g_key_scan_value>
1f80101c:	4388                	lw	a0,0(a5)
1f80101e:	43dc                	lw	a5,4(a5)
1f801020:	8d5d                	or	a0,a0,a5
    {
        return 1;
    }
    return 0;
}
1f801022:	00a03533          	snez	a0,a0
1f801026:	8082                	ret

1f801028 <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f801028:	1f802737          	lui	a4,0x1f802
1f80102c:	69870713          	addi	a4,a4,1688 # 1f802698 <__copy_table_start__>
1f801030:	1f8027b7          	lui	a5,0x1f802
1f801034:	6a478793          	addi	a5,a5,1700 # 1f8026a4 <__copy_table_end__>
1f801038:	86ba                	mv	a3,a4
1f80103a:	853e                	mv	a0,a5
1f80103c:	04f76563          	bltu	a4,a5,1f801086 <ram_init+0x5e>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f801040:	1f802737          	lui	a4,0x1f802
1f801044:	6a470713          	addi	a4,a4,1700 # 1f8026a4 <__copy_table_end__>
1f801048:	1f8027b7          	lui	a5,0x1f802
1f80104c:	6ac78793          	addi	a5,a5,1708 # 1f8026ac <__etext>
1f801050:	06f77063          	bgeu	a4,a5,1f8010b0 <ram_init+0x88>
1f801054:	86ba                	mv	a3,a4
1f801056:	1f8025b7          	lui	a1,0x1f802
1f80105a:	6ab58593          	addi	a1,a1,1707 # 1f8026ab <__copy_table_end__+0x7>
1f80105e:	8d99                	sub	a1,a1,a4
1f801060:	99e1                	andi	a1,a1,-8
1f801062:	05a1                	addi	a1,a1,8
1f801064:	95ba                	add	a1,a1,a4
1f801066:	a089                	j	1f8010a8 <ram_init+0x80>
            pTable->dest[i] = pTable->src[i];
1f801068:	00279613          	slli	a2,a5,0x2
1f80106c:	4298                	lw	a4,0(a3)
1f80106e:	9732                	add	a4,a4,a2
1f801070:	430c                	lw	a1,0(a4)
1f801072:	42d8                	lw	a4,4(a3)
1f801074:	9732                	add	a4,a4,a2
1f801076:	c30c                	sw	a1,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801078:	0785                	addi	a5,a5,1
1f80107a:	4698                	lw	a4,8(a3)
1f80107c:	fee7e6e3          	bltu	a5,a4,1f801068 <ram_init+0x40>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f801080:	06b1                	addi	a3,a3,12
1f801082:	faa6ffe3          	bgeu	a3,a0,1f801040 <ram_init+0x18>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f801086:	4698                	lw	a4,8(a3)
1f801088:	4781                	li	a5,0
1f80108a:	ff79                	bnez	a4,1f801068 <ram_init+0x40>
1f80108c:	bfd5                	j	1f801080 <ram_init+0x58>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
1f80108e:	4298                	lw	a4,0(a3)
1f801090:	00279613          	slli	a2,a5,0x2
1f801094:	9732                	add	a4,a4,a2
1f801096:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f80109a:	0785                	addi	a5,a5,1
1f80109c:	42d8                	lw	a4,4(a3)
1f80109e:	fee7e8e3          	bltu	a5,a4,1f80108e <ram_init+0x66>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f8010a2:	06a1                	addi	a3,a3,8
1f8010a4:	00b68663          	beq	a3,a1,1f8010b0 <ram_init+0x88>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f8010a8:	42d8                	lw	a4,4(a3)
1f8010aa:	4781                	li	a5,0
1f8010ac:	f36d                	bnez	a4,1f80108e <ram_init+0x66>
1f8010ae:	bfd5                	j	1f8010a2 <ram_init+0x7a>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
1f8010b0:	8082                	ret

1f8010b2 <SystemInit>:

void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
1f8010b2:	1161                	addi	sp,sp,-8
1f8010b4:	c206                	sw	ra,4(sp)
1f8010b6:	c022                	sw	s0,0(sp)
    EN_RTC();
1f8010b8:	40080437          	lui	s0,0x40080
1f8010bc:	4785                	li	a5,1
1f8010be:	c83c                	sw	a5,80(s0)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
1f8010c0:	42000737          	lui	a4,0x42000
1f8010c4:	6785                	lui	a5,0x1
1f8010c6:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1f8010ca:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>

    #ifndef OMW_ON_FPGA
    #ifndef OMW_MCU_ONLY
    PMU_OnChip_Init();
1f8010ce:	7fc000ef          	jal	1f8018ca <PMU_OnChip_Init>
    #endif
    #endif

	#ifdef OMW_EN_DEEP_SLEEP
    #ifndef OMW_OTP_ROM_TEST
    AON_CTRL->AON_CTRL0 = 0x7A;
1f8010d2:	07a00793          	li	a5,122
1f8010d6:	00f40023          	sb	a5,0(s0) # 40080000 <__StackTop+0x2007c000>
    #else
    AON_CTRL->AON_CTRL0 = 0xFA;
    #endif
    AON_CTRL->GOSLEEP   = 0;
1f8010da:	04040423          	sb	zero,72(s0)

    #ifdef OMW_EN_FORCE_SLEEP
    force_sleep_wakeup_check();
    #endif

    (void)omw_sleep_clr_wkup_rec();
1f8010de:	20d1                	jal	1f8011a2 <omw_sleep_clr_wkup_rec>
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
1f8010e0:	400007b7          	lui	a5,0x40000
1f8010e4:	53d8                	lw	a4,36(a5)
1f8010e6:	22076713          	ori	a4,a4,544
1f8010ea:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
1f8010ec:	53d8                	lw	a4,36(a5)
1f8010ee:	fffd06b7          	lui	a3,0xfffd0
1f8010f2:	16fd                	addi	a3,a3,-1 # fffcffff <__StackTop+0xdffcbfff>
1f8010f4:	8f75                	and	a4,a4,a3
1f8010f6:	66c1                	lui	a3,0x10
1f8010f8:	8f55                	or	a4,a4,a3
1f8010fa:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
1f8010fc:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // int t = *(volatile int *)(0x40000024);
    // t = t + (0x02<<18);
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
1f801100:	00c73537          	lui	a0,0xc73
1f801104:	bf850513          	addi	a0,a0,-1032 # c72bf8 <__ROM_SIZE+0xc32bf8>
1f801108:	007ff097          	auipc	ra,0x7ff
1f80110c:	3e8080e7          	jalr	1000(ra) # 200004f0 <unused_gpio_mask_parse_and_set>
    #endif
}
1f801110:	4092                	lw	ra,4(sp)
1f801112:	4402                	lw	s0,0(sp)
1f801114:	0121                	addi	sp,sp,8
1f801116:	8082                	ret

1f801118 <TIMER0_Handler>:
    RF_2G4_RADIO_Handler();
}
#endif

ATTRIBUTE_ISR void  TIMER0_Handler(void)
{
1f801118:	fd810113          	addi	sp,sp,-40
1f80111c:	d206                	sw	ra,36(sp)
1f80111e:	d016                	sw	t0,32(sp)
1f801120:	ce1a                	sw	t1,28(sp)
1f801122:	cc1e                	sw	t2,24(sp)
1f801124:	ca2a                	sw	a0,20(sp)
1f801126:	c82e                	sw	a1,16(sp)
1f801128:	c632                	sw	a2,12(sp)
1f80112a:	c436                	sw	a3,8(sp)
1f80112c:	c23a                	sw	a4,4(sp)
1f80112e:	c03e                	sw	a5,0(sp)
    omw_timer_it_clr();
1f801130:	30d5                	jal	1f800a14 <omw_timer_it_clr>
	num_timer1++;
1f801132:	200017b7          	lui	a5,0x20001
1f801136:	ebd7c703          	lbu	a4,-323(a5) # 20000ebd <num_timer1>
1f80113a:	0705                	addi	a4,a4,1
1f80113c:	0ff77713          	zext.b	a4,a4
1f801140:	eae78ea3          	sb	a4,-323(a5)
	num_timer2++;
1f801144:	200016b7          	lui	a3,0x20001
1f801148:	ebc6c783          	lbu	a5,-324(a3) # 20000ebc <num_timer2>
1f80114c:	0785                	addi	a5,a5,1
1f80114e:	0ff7f793          	zext.b	a5,a5
1f801152:	eaf68e23          	sb	a5,-324(a3)
	if (num_timer1>=20) {
1f801156:	46cd                	li	a3,19
1f801158:	00e6fb63          	bgeu	a3,a4,1f80116e <TIMER0_Handler+0x56>
		num_timer1 = 0;
1f80115c:	20001737          	lui	a4,0x20001
1f801160:	ea070ea3          	sb	zero,-323(a4) # 20000ebd <num_timer1>
		Key_status = 1;
1f801164:	20001737          	lui	a4,0x20001
1f801168:	4685                	li	a3,1
1f80116a:	ead70da3          	sb	a3,-325(a4) # 20000ebb <Key_status>
	}
	
	if (num_timer2>=20) {
1f80116e:	474d                	li	a4,19
1f801170:	00f77b63          	bgeu	a4,a5,1f801186 <TIMER0_Handler+0x6e>
		num_timer2 = 0;
1f801174:	200017b7          	lui	a5,0x20001
1f801178:	ea078e23          	sb	zero,-324(a5) # 20000ebc <num_timer2>
		Sleep_flg = 1;
1f80117c:	200017b7          	lui	a5,0x20001
1f801180:	4705                	li	a4,1
1f801182:	eae78d23          	sb	a4,-326(a5) # 20000eba <Sleep_flg>
	}
}
1f801186:	5092                	lw	ra,36(sp)
1f801188:	5282                	lw	t0,32(sp)
1f80118a:	4372                	lw	t1,28(sp)
1f80118c:	43e2                	lw	t2,24(sp)
1f80118e:	4552                	lw	a0,20(sp)
1f801190:	45c2                	lw	a1,16(sp)
1f801192:	4632                	lw	a2,12(sp)
1f801194:	46a2                	lw	a3,8(sp)
1f801196:	4712                	lw	a4,4(sp)
1f801198:	4782                	lw	a5,0(sp)
1f80119a:	02810113          	addi	sp,sp,40
1f80119e:	30200073          	mret

1f8011a2 <omw_sleep_clr_wkup_rec>:

}

uint32_t omw_sleep_clr_wkup_rec()
{
    uint32_t  w_rec = AON_CTRL->WAKEUP_RECORD;
1f8011a2:	400807b7          	lui	a5,0x40080
1f8011a6:	4fc8                	lw	a0,28(a5)

    if (w_rec)
1f8011a8:	c515                	beqz	a0,1f8011d4 <omw_sleep_clr_wkup_rec+0x32>
{
1f8011aa:	1171                	addi	sp,sp,-4
    {
        AON_CTRL->WAKEUP_CLEAR = w_rec;
1f8011ac:	cf88                	sw	a0,24(a5)
        for (volatile int i = 0; i < 500; i++);
1f8011ae:	c002                	sw	zero,0(sp)
1f8011b0:	4702                	lw	a4,0(sp)
1f8011b2:	1f300793          	li	a5,499
1f8011b6:	00e7c963          	blt	a5,a4,1f8011c8 <omw_sleep_clr_wkup_rec+0x26>
1f8011ba:	873e                	mv	a4,a5
1f8011bc:	4782                	lw	a5,0(sp)
1f8011be:	0785                	addi	a5,a5,1 # 40080001 <__StackTop+0x2007c001>
1f8011c0:	c03e                	sw	a5,0(sp)
1f8011c2:	4782                	lw	a5,0(sp)
1f8011c4:	fef75ce3          	bge	a4,a5,1f8011bc <omw_sleep_clr_wkup_rec+0x1a>
        AON_CTRL->WAKEUP_CLEAR = 0;
1f8011c8:	400807b7          	lui	a5,0x40080
1f8011cc:	0007ac23          	sw	zero,24(a5) # 40080018 <__StackTop+0x2007c018>
    }

    return w_rec;
}
1f8011d0:	0111                	addi	sp,sp,4
1f8011d2:	8082                	ret
1f8011d4:	8082                	ret

1f8011d6 <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
1f8011d6:	300477f3          	csrrci	a5,mstatus,8

    while(1);
1f8011da:	a001                	j	1f8011da <Default_Handler+0x4>

1f8011dc <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
1f8011dc:	e0800737          	lui	a4,0xe0800
1f8011e0:	435c                	lw	a5,4(a4)
1f8011e2:	83d1                	srli	a5,a5,0x14
1f8011e4:	8bf9                	andi	a5,a5,30
1f8011e6:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
1f8011ea:	4701                	li	a4,0
1f8011ec:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
1f8011f0:	6585                	lui	a1,0x1
1f8011f2:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
1f8011f4:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
1f8011f8:	00271793          	slli	a5,a4,0x2
1f8011fc:	97aa                	add	a5,a5,a0
1f8011fe:	97ae                	add	a5,a5,a1
1f801200:	00d78023          	sb	a3,0(a5)
        CLIC->CLICINT[i].IE = 0;
1f801204:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
1f801208:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
1f80120c:	0705                	addi	a4,a4,1
1f80120e:	fec715e3          	bne	a4,a2,1f8011f8 <clic_init+0x1c>
}
1f801212:	8082                	ret

1f801214 <sys_entry>:
{
1f801214:	1171                	addi	sp,sp,-4
1f801216:	c006                	sw	ra,0(sp)
    ram_init();
1f801218:	3d01                	jal	1f801028 <ram_init>
    clic_init();
1f80121a:	37c9                	jal	1f8011dc <clic_init>
    SystemInit();
1f80121c:	3d59                	jal	1f8010b2 <SystemInit>
    GLOBAL_INT_START();
1f80121e:	300467f3          	csrrsi	a5,mstatus,8
    main();
1f801222:	c6eff0ef          	jal	1f800690 <main>
}
1f801226:	4082                	lw	ra,0(sp)
1f801228:	0111                	addi	sp,sp,4
1f80122a:	8082                	ret

1f80122c <RF_2G4_DescInit_Mode>:
1f80122c:	200017b7          	lui	a5,0x20001
1f801230:	f627c703          	lbu	a4,-158(a5) # 20000f62 <rf_2g4_thld+0x2>
1f801234:	420027b7          	lui	a5,0x42002
1f801238:	0c07a683          	lw	a3,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f80123c:	07f6f693          	andi	a3,a3,127
1f801240:	0cd7a023          	sw	a3,192(a5)
1f801244:	0cc7a683          	lw	a3,204(a5)
1f801248:	ffd00637          	lui	a2,0xffd00
1f80124c:	167d                	addi	a2,a2,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f80124e:	8ef1                	and	a3,a3,a2
1f801250:	0cd7a623          	sw	a3,204(a5)
1f801254:	0cc7a683          	lw	a3,204(a5)
1f801258:	00100637          	lui	a2,0x100
1f80125c:	8ed1                	or	a3,a3,a2
1f80125e:	0cd7a623          	sw	a3,204(a5)
1f801262:	0cc7a683          	lw	a3,204(a5)
1f801266:	cff6f693          	andi	a3,a3,-769
1f80126a:	0cd7a623          	sw	a3,204(a5)
1f80126e:	0cc7a683          	lw	a3,204(a5)
1f801272:	1006e693          	ori	a3,a3,256
1f801276:	0cd7a623          	sw	a3,204(a5)
1f80127a:	420017b7          	lui	a5,0x42001
1f80127e:	53f4                	lw	a3,100(a5)
1f801280:	0607a223          	sw	zero,100(a5) # 42001064 <__StackTop+0x21ffd064>
1f801284:	200017b7          	lui	a5,0x20001
1f801288:	ede7c783          	lbu	a5,-290(a5) # 20000ede <rf_2g4_mgr+0x2>
1f80128c:	cf9d                	beqz	a5,1f8012ca <RF_2G4_DescInit_Mode+0x9e>
1f80128e:	4685                	li	a3,1
1f801290:	04d78563          	beq	a5,a3,1f8012da <RF_2G4_DescInit_Mode+0xae>
1f801294:	08000793          	li	a5,128
1f801298:	46c5                	li	a3,17
1f80129a:	42001637          	lui	a2,0x42001
1f80129e:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
1f8012a2:	c10c                	sw	a1,0(a0)
1f8012a4:	06c2                	slli	a3,a3,0x10
1f8012a6:	6589                	lui	a1,0x2
1f8012a8:	8ecd                	or	a3,a3,a1
1f8012aa:	c154                	sw	a3,4(a0)
1f8012ac:	08c60693          	addi	a3,a2,140
1f8012b0:	c514                	sw	a3,8(a0)
1f8012b2:	0742                	slli	a4,a4,0x10
1f8012b4:	8f4d                	or	a4,a4,a1
1f8012b6:	c558                	sw	a4,12(a0)
1f8012b8:	05060613          	addi	a2,a2,80
1f8012bc:	c910                	sw	a2,16(a0)
1f8012be:	07c2                	slli	a5,a5,0x10
1f8012c0:	8fcd                	or	a5,a5,a1
1f8012c2:	0087e793          	ori	a5,a5,8
1f8012c6:	c95c                	sw	a5,20(a0)
1f8012c8:	8082                	ret
1f8012ca:	200017b7          	lui	a5,0x20001
1f8012ce:	f607c703          	lbu	a4,-160(a5) # 20000f60 <rf_2g4_thld>
1f8012d2:	08000793          	li	a5,128
1f8012d6:	4685                	li	a3,1
1f8012d8:	b7c9                	j	1f80129a <RF_2G4_DescInit_Mode+0x6e>
1f8012da:	420027b7          	lui	a5,0x42002
1f8012de:	0c07a703          	lw	a4,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f8012e2:	08076713          	ori	a4,a4,128
1f8012e6:	0ce7a023          	sw	a4,192(a5)
1f8012ea:	0cc7a703          	lw	a4,204(a5)
1f8012ee:	ffd006b7          	lui	a3,0xffd00
1f8012f2:	16fd                	addi	a3,a3,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f8012f4:	8f75                	and	a4,a4,a3
1f8012f6:	0ce7a623          	sw	a4,204(a5)
1f8012fa:	0cc7a703          	lw	a4,204(a5)
1f8012fe:	002006b7          	lui	a3,0x200
1f801302:	8f55                	or	a4,a4,a3
1f801304:	0ce7a623          	sw	a4,204(a5)
1f801308:	0cc7a703          	lw	a4,204(a5)
1f80130c:	cff77713          	andi	a4,a4,-769
1f801310:	0ce7a623          	sw	a4,204(a5)
1f801314:	0cc7a703          	lw	a4,204(a5)
1f801318:	20076713          	ori	a4,a4,512
1f80131c:	0ce7a623          	sw	a4,204(a5)
1f801320:	42001737          	lui	a4,0x42001
1f801324:	537c                	lw	a5,100(a4)
1f801326:	0017e793          	ori	a5,a5,1
1f80132a:	d37c                	sw	a5,100(a4)
1f80132c:	200017b7          	lui	a5,0x20001
1f801330:	f617c703          	lbu	a4,-159(a5) # 20000f61 <rf_2g4_thld+0x1>
1f801334:	08400793          	li	a5,132
1f801338:	468d                	li	a3,3
1f80133a:	b785                	j	1f80129a <RF_2G4_DescInit_Mode+0x6e>

1f80133c <RF_2G4_PrepareStart>:
1f80133c:	1151                	addi	sp,sp,-12
1f80133e:	c406                	sw	ra,8(sp)
1f801340:	c222                	sw	s0,4(sp)
1f801342:	c026                	sw	s1,0(sp)
1f801344:	20001437          	lui	s0,0x20001
1f801348:	edc40413          	addi	s0,s0,-292 # 20000edc <rf_2g4_mgr>
1f80134c:	00244703          	lbu	a4,2(s0)
1f801350:	1f8027b7          	lui	a5,0x1f802
1f801354:	63478793          	addi	a5,a5,1588 # 1f802634 <freq_ratios>
1f801358:	97ba                	add	a5,a5,a4
1f80135a:	0007c483          	lbu	s1,0(a5)
1f80135e:	00249793          	slli	a5,s1,0x2
1f801362:	97a6                	add	a5,a5,s1
1f801364:	07c2                	slli	a5,a5,0x10
1f801366:	6715                	lui	a4,0x5
1f801368:	8fd9                	or	a5,a5,a4
1f80136a:	0087e793          	ori	a5,a5,8
1f80136e:	20000737          	lui	a4,0x20000
1f801372:	24f72c23          	sw	a5,600(a4) # 20000258 <rf_common_desc_tx_end_delay+0x4>
1f801376:	4058                	lw	a4,4(s0)
1f801378:	420007b7          	lui	a5,0x42000
1f80137c:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
1f801380:	01344703          	lbu	a4,19(s0)
1f801384:	cfd8                	sw	a4,28(a5)
1f801386:	4858                	lw	a4,20(s0)
1f801388:	d398                	sw	a4,32(a5)
1f80138a:	4c18                	lw	a4,24(s0)
1f80138c:	d3d8                	sw	a4,36(a5)
1f80138e:	01044703          	lbu	a4,16(s0)
1f801392:	00e79a23          	sh	a4,20(a5)
1f801396:	00045583          	lhu	a1,0(s0)
1f80139a:	20000537          	lui	a0,0x20000
1f80139e:	41050513          	addi	a0,a0,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f8013a2:	007ff097          	auipc	ra,0x7ff
1f8013a6:	716080e7          	jalr	1814(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
1f8013aa:	00045583          	lhu	a1,0(s0)
1f8013ae:	20000537          	lui	a0,0x20000
1f8013b2:	38050513          	addi	a0,a0,896 # 20000380 <rf_common_desc_rx_setfreq>
1f8013b6:	007ff097          	auipc	ra,0x7ff
1f8013ba:	702080e7          	jalr	1794(ra) # 20000ab8 <RADIO_CommonDescInit_SetFreq>
1f8013be:	20001537          	lui	a0,0x20001
1f8013c2:	fdc50513          	addi	a0,a0,-36 # 20000fdc <rf_common_desc_modem_tx>
1f8013c6:	359d                	jal	1f80122c <RF_2G4_DescInit_Mode>
1f8013c8:	20001537          	lui	a0,0x20001
1f8013cc:	fc450513          	addi	a0,a0,-60 # 20000fc4 <rf_common_desc_modem_rx>
1f8013d0:	3db1                	jal	1f80122c <RF_2G4_DescInit_Mode>
1f8013d2:	4785                	li	a5,1
1f8013d4:	0a97f563          	bgeu	a5,s1,1f80147e <RF_2G4_PrepareStart+0x142>
1f8013d8:	0ff48713          	addi	a4,s1,255
1f8013dc:	420017b7          	lui	a5,0x42001
1f8013e0:	06e79823          	sh	a4,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f8013e4:	420007b7          	lui	a5,0x42000
1f8013e8:	4705                	li	a4,1
1f8013ea:	0ce787a3          	sb	a4,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f8013ee:	67c1                	lui	a5,0x10
1f8013f0:	94be                	add	s1,s1,a5
1f8013f2:	420006b7          	lui	a3,0x42000
1f8013f6:	cee4                	sw	s1,92(a3)
1f8013f8:	200007b7          	lui	a5,0x20000
1f8013fc:	10c78793          	addi	a5,a5,268 # 2000010c <rf_2g4_common_desc_pll_delay>
1f801400:	0047d703          	lhu	a4,4(a5)
1f801404:	001e0637          	lui	a2,0x1e0
1f801408:	8f51                	or	a4,a4,a2
1f80140a:	c3d8                	sw	a4,4(a5)
1f80140c:	20000737          	lui	a4,0x20000
1f801410:	200017b7          	lui	a5,0x20001
1f801414:	f6478793          	addi	a5,a5,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f801418:	18f72e23          	sw	a5,412(a4) # 2000019c <rf_call_desc_list_tx_process+0x38>
1f80141c:	20000737          	lui	a4,0x20000
1f801420:	200017b7          	lui	a5,0x20001
1f801424:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f801428:	14f72223          	sw	a5,324(a4) # 20000144 <rf_call_desc_list_rx_process+0x30>
1f80142c:	4ebc                	lw	a5,88(a3)
1f80142e:	83a1                	srli	a5,a5,0x8
1f801430:	8b85                	andi	a5,a5,1
1f801432:	20001737          	lui	a4,0x20001
1f801436:	ee074703          	lbu	a4,-288(a4) # 20000ee0 <rf_2g4_mgr+0x4>
1f80143a:	8b05                	andi	a4,a4,1
1f80143c:	05500693          	li	a3,85
1f801440:	04e78863          	beq	a5,a4,1f801490 <RF_2G4_PrepareStart+0x154>
1f801444:	200017b7          	lui	a5,0x20001
1f801448:	edf7c703          	lbu	a4,-289(a5) # 20000edf <rf_2g4_mgr+0x3>
1f80144c:	cb19                	beqz	a4,1f801462 <RF_2G4_PrepareStart+0x126>
1f80144e:	200017b7          	lui	a5,0x20001
1f801452:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
1f801456:	973e                	add	a4,a4,a5
1f801458:	00d78023          	sb	a3,0(a5)
1f80145c:	0785                	addi	a5,a5,1
1f80145e:	fee79de3          	bne	a5,a4,1f801458 <RF_2G4_PrepareStart+0x11c>
1f801462:	200017b7          	lui	a5,0x20001
1f801466:	edc78793          	addi	a5,a5,-292 # 20000edc <rf_2g4_mgr>
1f80146a:	4705                	li	a4,1
1f80146c:	02e78423          	sb	a4,40(a5)
1f801470:	020784a3          	sb	zero,41(a5)
1f801474:	40a2                	lw	ra,8(sp)
1f801476:	4412                	lw	s0,4(sp)
1f801478:	4482                	lw	s1,0(sp)
1f80147a:	0131                	addi	sp,sp,12
1f80147c:	8082                	ret
1f80147e:	420017b7          	lui	a5,0x42001
1f801482:	06079823          	sh	zero,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f801486:	420007b7          	lui	a5,0x42000
1f80148a:	0c0787a3          	sb	zero,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f80148e:	b785                	j	1f8013ee <RF_2G4_PrepareStart+0xb2>
1f801490:	0aa00693          	li	a3,170
1f801494:	bf45                	j	1f801444 <RF_2G4_PrepareStart+0x108>

1f801496 <RF_2G4_UpdateDesc_TxCommon>:
1f801496:	20001537          	lui	a0,0x20001
1f80149a:	f6450513          	addi	a0,a0,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f80149e:	200017b7          	lui	a5,0x20001
1f8014a2:	f1078793          	addi	a5,a5,-240 # 20000f10 <rf_2g4_preamble>
1f8014a6:	c11c                	sw	a5,0(a0)
1f8014a8:	200016b7          	lui	a3,0x20001
1f8014ac:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
1f8014b0:	0036c703          	lbu	a4,3(a3)
1f8014b4:	070e                	slli	a4,a4,0x3
1f8014b6:	177d                	addi	a4,a4,-1
1f8014b8:	0742                	slli	a4,a4,0x10
1f8014ba:	6605                	lui	a2,0x1
1f8014bc:	8f51                	or	a4,a4,a2
1f8014be:	c158                	sw	a4,4(a0)
1f8014c0:	00468793          	addi	a5,a3,4
1f8014c4:	c51c                	sw	a5,8(a0)
1f8014c6:	00c6c783          	lbu	a5,12(a3)
1f8014ca:	078e                	slli	a5,a5,0x3
1f8014cc:	17fd                	addi	a5,a5,-1
1f8014ce:	07c2                	slli	a5,a5,0x10
1f8014d0:	8fd1                	or	a5,a5,a2
1f8014d2:	c55c                	sw	a5,12(a0)
1f8014d4:	0521                	addi	a0,a0,8
1f8014d6:	8082                	ret

1f8014d8 <RF_2G4_UpdateDesc_TxPkt>:
1f8014d8:	1141                	addi	sp,sp,-16
1f8014da:	c606                	sw	ra,12(sp)
1f8014dc:	c422                	sw	s0,8(sp)
1f8014de:	c226                	sw	s1,4(sp)
1f8014e0:	200017b7          	lui	a5,0x20001
1f8014e4:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
1f8014e8:	00803433          	snez	s0,s0
1f8014ec:	041a                	slli	s0,s0,0x6
1f8014ee:	200017b7          	lui	a5,0x20001
1f8014f2:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
1f8014f6:	ebbd                	bnez	a5,1f80156c <RF_2G4_UpdateDesc_TxPkt+0x94>
1f8014f8:	c002                	sw	zero,0(sp)
1f8014fa:	4481                	li	s1,0
1f8014fc:	3f69                	jal	1f801496 <RF_2G4_UpdateDesc_TxCommon>
1f8014fe:	200016b7          	lui	a3,0x20001
1f801502:	edc68693          	addi	a3,a3,-292 # 20000edc <rf_2g4_mgr>
1f801506:	01c6d583          	lhu	a1,28(a3)
1f80150a:	01e6d783          	lhu	a5,30(a3)
1f80150e:	8f8d                	sub	a5,a5,a1
1f801510:	07c2                	slli	a5,a5,0x10
1f801512:	83c1                	srli	a5,a5,0x10
1f801514:	00850713          	addi	a4,a0,8
1f801518:	20001637          	lui	a2,0x20001
1f80151c:	f6460613          	addi	a2,a2,-156 # 20000f64 <rf_2g4_tx_pkt_desc>
1f801520:	8f11                	sub	a4,a4,a2
1f801522:	870d                	srai	a4,a4,0x3
1f801524:	0ff77713          	zext.b	a4,a4
1f801528:	20001637          	lui	a2,0x20001
1f80152c:	ece609a3          	sb	a4,-301(a2) # 20000ed3 <cur_whiten_desc_tx_st>
1f801530:	20001637          	lui	a2,0x20001
1f801534:	ed862603          	lw	a2,-296(a2) # 20000ed8 <rf_2g4_fifo>
1f801538:	962e                	add	a2,a2,a1
1f80153a:	c510                	sw	a2,8(a0)
1f80153c:	078e                	slli	a5,a5,0x3
1f80153e:	17fd                	addi	a5,a5,-1
1f801540:	07c2                	slli	a5,a5,0x10
1f801542:	0116c683          	lbu	a3,17(a3)
1f801546:	8cd5                	or	s1,s1,a3
1f801548:	8cdd                	or	s1,s1,a5
1f80154a:	8c45                	or	s0,s0,s1
1f80154c:	4782                	lw	a5,0(sp)
1f80154e:	8c5d                	or	s0,s0,a5
1f801550:	6785                	lui	a5,0x1
1f801552:	8c5d                	or	s0,s0,a5
1f801554:	200017b7          	lui	a5,0x20001
1f801558:	ece78923          	sb	a4,-302(a5) # 20000ed2 <cur_whiten_desc_tx_ed>
1f80155c:	00846413          	ori	s0,s0,8
1f801560:	c540                	sw	s0,12(a0)
1f801562:	40b2                	lw	ra,12(sp)
1f801564:	4422                	lw	s0,8(sp)
1f801566:	4492                	lw	s1,4(sp)
1f801568:	0141                	addi	sp,sp,16
1f80156a:	8082                	ret
1f80156c:	47c1                	li	a5,16
1f80156e:	c03e                	sw	a5,0(sp)
1f801570:	02000493          	li	s1,32
1f801574:	b761                	j	1f8014fc <RF_2G4_UpdateDesc_TxPkt+0x24>

1f801576 <RF_2G4_UpdateDesc_RxCommon>:
1f801576:	200017b7          	lui	a5,0x20001
1f80157a:	f2078793          	addi	a5,a5,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f80157e:	0007a023          	sw	zero,0(a5)
1f801582:	0542                	slli	a0,a0,0x10
1f801584:	09056513          	ori	a0,a0,144
1f801588:	c3c8                	sw	a0,4(a5)
1f80158a:	6711                	lui	a4,0x4
1f80158c:	c7d8                	sw	a4,12(a5)
1f80158e:	01078513          	addi	a0,a5,16
1f801592:	8082                	ret

1f801594 <RF_2G4_UpdateDesc_RxPkt>:
1f801594:	1131                	addi	sp,sp,-20
1f801596:	c806                	sw	ra,16(sp)
1f801598:	c622                	sw	s0,12(sp)
1f80159a:	c426                	sw	s1,8(sp)
1f80159c:	200017b7          	lui	a5,0x20001
1f8015a0:	eeb7c403          	lbu	s0,-277(a5) # 20000eeb <rf_2g4_mgr+0xf>
1f8015a4:	00803433          	snez	s0,s0
1f8015a8:	041a                	slli	s0,s0,0x6
1f8015aa:	200017b7          	lui	a5,0x20001
1f8015ae:	eee7c783          	lbu	a5,-274(a5) # 20000eee <rf_2g4_mgr+0x12>
1f8015b2:	e7bd                	bnez	a5,1f801620 <RF_2G4_UpdateDesc_RxPkt+0x8c>
1f8015b4:	c202                	sw	zero,4(sp)
1f8015b6:	c002                	sw	zero,0(sp)
1f8015b8:	200014b7          	lui	s1,0x20001
1f8015bc:	edc48493          	addi	s1,s1,-292 # 20000edc <rf_2g4_mgr>
1f8015c0:	44c8                	lw	a0,12(s1)
1f8015c2:	8121                	srli	a0,a0,0x8
1f8015c4:	0542                	slli	a0,a0,0x10
1f8015c6:	8141                	srli	a0,a0,0x10
1f8015c8:	377d                	jal	1f801576 <RF_2G4_UpdateDesc_RxCommon>
1f8015ca:	20001737          	lui	a4,0x20001
1f8015ce:	f2070713          	addi	a4,a4,-224 # 20000f20 <rf_2g4_rx_pkt_desc>
1f8015d2:	40e50733          	sub	a4,a0,a4
1f8015d6:	870d                	srai	a4,a4,0x3
1f8015d8:	0ff77713          	zext.b	a4,a4
1f8015dc:	200017b7          	lui	a5,0x20001
1f8015e0:	ece788a3          	sb	a4,-303(a5) # 20000ed1 <cur_whiten_desc_rx_st>
1f8015e4:	200017b7          	lui	a5,0x20001
1f8015e8:	ed87a783          	lw	a5,-296(a5) # 20000ed8 <rf_2g4_fifo>
1f8015ec:	c11c                	sw	a5,0(a0)
1f8015ee:	01e4d783          	lhu	a5,30(s1)
1f8015f2:	078e                	slli	a5,a5,0x3
1f8015f4:	17fd                	addi	a5,a5,-1
1f8015f6:	07c2                	slli	a5,a5,0x10
1f8015f8:	0114c683          	lbu	a3,17(s1)
1f8015fc:	8fd5                	or	a5,a5,a3
1f8015fe:	8c5d                	or	s0,s0,a5
1f801600:	4792                	lw	a5,4(sp)
1f801602:	8c5d                	or	s0,s0,a5
1f801604:	4782                	lw	a5,0(sp)
1f801606:	8c5d                	or	s0,s0,a5
1f801608:	200017b7          	lui	a5,0x20001
1f80160c:	ece78823          	sb	a4,-304(a5) # 20000ed0 <cur_whiten_desc_rx_ed>
1f801610:	00846413          	ori	s0,s0,8
1f801614:	c140                	sw	s0,4(a0)
1f801616:	40c2                	lw	ra,16(sp)
1f801618:	4432                	lw	s0,12(sp)
1f80161a:	44a2                	lw	s1,8(sp)
1f80161c:	0151                	addi	sp,sp,20
1f80161e:	8082                	ret
1f801620:	47c1                	li	a5,16
1f801622:	c23e                	sw	a5,4(sp)
1f801624:	02000793          	li	a5,32
1f801628:	c03e                	sw	a5,0(sp)
1f80162a:	b779                	j	1f8015b8 <RF_2G4_UpdateDesc_RxPkt+0x24>

1f80162c <omw_svc_24g_rx_end>:
1f80162c:	8082                	ret

1f80162e <omw_svc_24g_tx_end>:
1f80162e:	8082                	ret

1f801630 <omw_svc_24g_sync_end>:
1f801630:	8082                	ret

1f801632 <omw_svc_2g4_init>:
1f801632:	1151                	addi	sp,sp,-12
1f801634:	c406                	sw	ra,8(sp)
1f801636:	85aa                	mv	a1,a0
1f801638:	200017b7          	lui	a5,0x20001
1f80163c:	f6078793          	addi	a5,a5,-160 # 20000f60 <rf_2g4_thld>
1f801640:	4709                	li	a4,2
1f801642:	00e78023          	sb	a4,0(a5)
1f801646:	00e780a3          	sb	a4,1(a5)
1f80164a:	00e78123          	sb	a4,2(a5)
1f80164e:	00e781a3          	sb	a4,3(a5)
1f801652:	200017b7          	lui	a5,0x20001
1f801656:	fb478793          	addi	a5,a5,-76 # 20000fb4 <rf_common_desc_coded_recal>
1f80165a:	6755                	lui	a4,0x15
1f80165c:	c3d8                	sw	a4,4(a5)
1f80165e:	0721                	addi	a4,a4,8 # 15008 <__RAM_SIZE+0x11008>
1f801660:	c7d8                	sw	a4,12(a5)
1f801662:	03400613          	li	a2,52
1f801666:	20001537          	lui	a0,0x20001
1f80166a:	edc50513          	addi	a0,a0,-292 # 20000edc <rf_2g4_mgr>
1f80166e:	54b000ef          	jal	1f8023b8 <memcpy>
1f801672:	20000737          	lui	a4,0x20000
1f801676:	200007b7          	lui	a5,0x20000
1f80167a:	41078793          	addi	a5,a5,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f80167e:	0ef72a23          	sw	a5,244(a4) # 200000f4 <rf_2g4_call_desc_list_tx>
1f801682:	20000737          	lui	a4,0x20000
1f801686:	200007b7          	lui	a5,0x20000
1f80168a:	38078793          	addi	a5,a5,896 # 20000380 <rf_common_desc_rx_setfreq>
1f80168e:	0cf72e23          	sw	a5,220(a4) # 200000dc <rf_2g4_call_desc_list_rx>
1f801692:	40a2                	lw	ra,8(sp)
1f801694:	0131                	addi	sp,sp,12
1f801696:	8082                	ret

1f801698 <omw_rf_set_tx_power>:
1f801698:	1151                	addi	sp,sp,-12
1f80169a:	c406                	sw	ra,8(sp)
1f80169c:	2225                	jal	1f8017c4 <omw_rf_set_tx_pwr_lvl>
1f80169e:	40a2                	lw	ra,8(sp)
1f8016a0:	0131                	addi	sp,sp,12
1f8016a2:	8082                	ret

1f8016a4 <omw_rf_init>:
1f8016a4:	1151                	addi	sp,sp,-12
1f8016a6:	c406                	sw	ra,8(sp)
1f8016a8:	420006b7          	lui	a3,0x42000
1f8016ac:	6605                	lui	a2,0x1
1f8016ae:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
1f8016b2:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1f8016b6:	478d                	li	a5,3
1f8016b8:	06f68023          	sb	a5,96(a3)
1f8016bc:	e08007b7          	lui	a5,0xe0800
1f8016c0:	43d8                	lw	a4,4(a5)
1f8016c2:	8355                	srli	a4,a4,0x15
1f8016c4:	00f77793          	andi	a5,a4,15
1f8016c8:	4721                	li	a4,8
1f8016ca:	8f1d                	sub	a4,a4,a5
1f8016cc:	e08015b7          	lui	a1,0xe0801
1f8016d0:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
1f8016d4:	0ff7f513          	zext.b	a0,a5
1f8016d8:	0ff00793          	li	a5,255
1f8016dc:	00e797b3          	sll	a5,a5,a4
1f8016e0:	fff7c793          	not	a5,a5
1f8016e4:	8fe9                	and	a5,a5,a0
1f8016e6:	4511                	li	a0,4
1f8016e8:	00e51733          	sll	a4,a0,a4
1f8016ec:	8fd9                	or	a5,a5,a4
1f8016ee:	0ff7f793          	zext.b	a5,a5
1f8016f2:	04f585a3          	sb	a5,75(a1)
1f8016f6:	0495c783          	lbu	a5,73(a1)
1f8016fa:	0ff7f793          	zext.b	a5,a5
1f8016fe:	0017e793          	ori	a5,a5,1
1f801702:	04f584a3          	sb	a5,73(a1)
1f801706:	02f00713          	li	a4,47
1f80170a:	0ce6a623          	sw	a4,204(a3)
1f80170e:	77fd                	lui	a5,0xfffff
1f801710:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
1f801714:	00f69423          	sh	a5,8(a3)
1f801718:	420017b7          	lui	a5,0x42001
1f80171c:	30160613          	addi	a2,a2,769
1f801720:	db90                	sw	a2,48(a5)
1f801722:	0ca68723          	sb	a0,206(a3)
1f801726:	02c00713          	li	a4,44
1f80172a:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1f80172e:	2421                	jal	1f801936 <RF_OnChip_Init>
1f801730:	200007b7          	lui	a5,0x20000
1f801734:	16478793          	addi	a5,a5,356 # 20000164 <rf_call_desc_list_tx_process>
1f801738:	20000737          	lui	a4,0x20000
1f80173c:	26070713          	addi	a4,a4,608 # 20000260 <rf_common_desc_mdm_txon_ext>
1f801740:	db98                	sw	a4,48(a5)
1f801742:	20000737          	lui	a4,0x20000
1f801746:	36870713          	addi	a4,a4,872 # 20000368 <rf_common_desc_rftx_on>
1f80174a:	c798                	sw	a4,8(a5)
1f80174c:	20000737          	lui	a4,0x20000
1f801750:	35070713          	addi	a4,a4,848 # 20000350 <rf_common_desc_rftx_off>
1f801754:	d7b8                	sw	a4,104(a5)
1f801756:	200007b7          	lui	a5,0x20000
1f80175a:	11478793          	addi	a5,a5,276 # 20000114 <rf_call_desc_list_rx_process>
1f80175e:	20000737          	lui	a4,0x20000
1f801762:	32870713          	addi	a4,a4,808 # 20000328 <rf_common_desc_rfrx_on>
1f801766:	c798                	sw	a4,8(a5)
1f801768:	20000737          	lui	a4,0x20000
1f80176c:	30070713          	addi	a4,a4,768 # 20000300 <rf_common_desc_rfrx_off>
1f801770:	c7b8                	sw	a4,72(a5)
1f801772:	40a2                	lw	ra,8(sp)
1f801774:	0131                	addi	sp,sp,12
1f801776:	8082                	ret

1f801778 <RF_OnChip_KVCO_CAL_Trig>:
1f801778:	420027b7          	lui	a5,0x42002
1f80177c:	0cc7a703          	lw	a4,204(a5) # 420020cc <__StackTop+0x21ffe0cc>
1f801780:	100006b7          	lui	a3,0x10000
1f801784:	8f55                	or	a4,a4,a3
1f801786:	0ce7a623          	sw	a4,204(a5)
1f80178a:	0cc7a703          	lw	a4,204(a5)
1f80178e:	f00006b7          	lui	a3,0xf0000
1f801792:	16fd                	addi	a3,a3,-1 # efffffff <__StackTop+0xcfffbfff>
1f801794:	8f75                	and	a4,a4,a3
1f801796:	0ce7a623          	sw	a4,204(a5)
1f80179a:	4705                	li	a4,1
1f80179c:	cf98                	sw	a4,24(a5)
1f80179e:	4715                	li	a4,5
1f8017a0:	cf98                	sw	a4,24(a5)
1f8017a2:	8082                	ret

1f8017a4 <RF_BT_update_rfpll_off_bit1_val>:
1f8017a4:	20000737          	lui	a4,0x20000
1f8017a8:	2c870713          	addi	a4,a4,712 # 200002c8 <rf_common_desc_rfpll_off>
1f8017ac:	535c                	lw	a5,36(a4)
1f8017ae:	ff0106b7          	lui	a3,0xff010
1f8017b2:	16fd                	addi	a3,a3,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f8017b4:	8ff5                	and	a5,a5,a3
1f8017b6:	0506                	slli	a0,a0,0x1
1f8017b8:	0ff57513          	zext.b	a0,a0
1f8017bc:	0542                	slli	a0,a0,0x10
1f8017be:	8d5d                	or	a0,a0,a5
1f8017c0:	d348                	sw	a0,36(a4)
1f8017c2:	8082                	ret

1f8017c4 <omw_rf_set_tx_pwr_lvl>:
1f8017c4:	01950713          	addi	a4,a0,25
1f8017c8:	02500793          	li	a5,37
1f8017cc:	0ee7ed63          	bltu	a5,a4,1f8018c6 <omw_rf_set_tx_pwr_lvl+0x102>
1f8017d0:	200017b7          	lui	a5,0x20001
1f8017d4:	03278783          	lb	a5,50(a5) # 20001032 <rf_tx_power_offset>
1f8017d8:	953e                	add	a0,a0,a5
1f8017da:	579d                	li	a5,-25
1f8017dc:	00f55363          	bge	a0,a5,1f8017e2 <omw_rf_set_tx_pwr_lvl+0x1e>
1f8017e0:	551d                	li	a0,-25
1f8017e2:	200017b7          	lui	a5,0x20001
1f8017e6:	02f7c683          	lbu	a3,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
1f8017ea:	01968593          	addi	a1,a3,25
1f8017ee:	0ff5f593          	zext.b	a1,a1
1f8017f2:	47b1                	li	a5,12
1f8017f4:	00a7d363          	bge	a5,a0,1f8017fa <omw_rf_set_tx_pwr_lvl+0x36>
1f8017f8:	4531                	li	a0,12
1f8017fa:	01950793          	addi	a5,a0,25
1f8017fe:	0ff7f793          	zext.b	a5,a5
1f801802:	02000713          	li	a4,32
1f801806:	4601                	li	a2,0
1f801808:	00f77d63          	bgeu	a4,a5,1f801822 <omw_rf_set_tx_pwr_lvl+0x5e>
1f80180c:	fdf78713          	addi	a4,a5,-33
1f801810:	00171613          	slli	a2,a4,0x1
1f801814:	1f802737          	lui	a4,0x1f802
1f801818:	68c70713          	addi	a4,a4,1676 # 1f80268c <rf_pwr_lvl_map_1>
1f80181c:	9732                	add	a4,a4,a2
1f80181e:	00075603          	lhu	a2,0(a4)
1f801822:	00561713          	slli	a4,a2,0x5
1f801826:	80077713          	andi	a4,a4,-2048
1f80182a:	03f67613          	andi	a2,a2,63
1f80182e:	8e59                	or	a2,a2,a4
1f801830:	00168713          	addi	a4,a3,1
1f801834:	072e                	slli	a4,a4,0xb
1f801836:	06be                	slli	a3,a3,0xf
1f801838:	8ecd                	or	a3,a3,a1
1f80183a:	8ed9                	or	a3,a3,a4
1f80183c:	00c68733          	add	a4,a3,a2
1f801840:	00179693          	slli	a3,a5,0x1
1f801844:	1f8027b7          	lui	a5,0x1f802
1f801848:	64078793          	addi	a5,a5,1600 # 1f802640 <rf_pwr_lvl_map_0>
1f80184c:	97b6                	add	a5,a5,a3
1f80184e:	0007d783          	lhu	a5,0(a5)
1f801852:	420026b7          	lui	a3,0x42002
1f801856:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
1f80185a:	03f7f613          	andi	a2,a5,63
1f80185e:	fffc0537          	lui	a0,0xfffc0
1f801862:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
1f801866:	8de9                	and	a1,a1,a0
1f801868:	8e4d                	or	a2,a2,a1
1f80186a:	0796                	slli	a5,a5,0x5
1f80186c:	8007f793          	andi	a5,a5,-2048
1f801870:	8fd1                	or	a5,a5,a2
1f801872:	08f6a623          	sw	a5,140(a3)
1f801876:	469c                	lw	a5,8(a3)
1f801878:	fff80637          	lui	a2,0xfff80
1f80187c:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
1f801880:	8ff1                	and	a5,a5,a2
1f801882:	8fd9                	or	a5,a5,a4
1f801884:	c69c                	sw	a5,8(a3)
1f801886:	200007b7          	lui	a5,0x20000
1f80188a:	41078793          	addi	a5,a5,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f80188e:	00b75693          	srli	a3,a4,0xb
1f801892:	8abd                	andi	a3,a3,15
1f801894:	06ce                	slli	a3,a3,0x13
1f801896:	5bcc                	lw	a1,52(a5)
1f801898:	ff010637          	lui	a2,0xff010
1f80189c:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f80189e:	8df1                	and	a1,a1,a2
1f8018a0:	8ecd                	or	a3,a3,a1
1f8018a2:	dbd4                	sw	a3,52(a5)
1f8018a4:	00f75693          	srli	a3,a4,0xf
1f8018a8:	8a85                	andi	a3,a3,1
1f8018aa:	06de                	slli	a3,a3,0x17
1f8018ac:	5fcc                	lw	a1,60(a5)
1f8018ae:	8df1                	and	a1,a1,a2
1f8018b0:	8ecd                	or	a3,a3,a1
1f8018b2:	dfd4                	sw	a3,60(a5)
1f8018b4:	000706b7          	lui	a3,0x70
1f8018b8:	8f75                	and	a4,a4,a3
1f8018ba:	43f4                	lw	a3,68(a5)
1f8018bc:	8e75                	and	a2,a2,a3
1f8018be:	8f51                	or	a4,a4,a2
1f8018c0:	c3f8                	sw	a4,68(a5)
1f8018c2:	4501                	li	a0,0
1f8018c4:	8082                	ret
1f8018c6:	557d                	li	a0,-1
1f8018c8:	8082                	ret

1f8018ca <PMU_OnChip_Init>:
1f8018ca:	1151                	addi	sp,sp,-12
1f8018cc:	c406                	sw	ra,8(sp)
1f8018ce:	2fc5                	jal	1f8020be <otp_per_chip_calib>
1f8018d0:	400807b7          	lui	a5,0x40080
1f8018d4:	6725                	lui	a4,0x9
1f8018d6:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
1f8018da:	d3b8                	sw	a4,96(a5)
1f8018dc:	6719                	lui	a4,0x6
1f8018de:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
1f8018e2:	10e7a623          	sw	a4,268(a5) # 4008010c <__StackTop+0x2007c10c>
1f8018e6:	670d                	lui	a4,0x3
1f8018e8:	08270713          	addi	a4,a4,130 # 3082 <__STACK_SIZE+0x2d82>
1f8018ec:	10e7a223          	sw	a4,260(a5)
1f8018f0:	1087a703          	lw	a4,264(a5)
1f8018f4:	f7f77713          	andi	a4,a4,-129
1f8018f8:	10e7a423          	sw	a4,264(a5)
1f8018fc:	11020737          	lui	a4,0x11020
1f801900:	177d                	addi	a4,a4,-1 # 1101ffff <__ROM_SIZE+0x10fdffff>
1f801902:	c798                	sw	a4,8(a5)
1f801904:	40a2                	lw	ra,8(sp)
1f801906:	0131                	addi	sp,sp,12
1f801908:	8082                	ret

1f80190a <Radio_OnChip_Set_Freq_Sw>:
1f80190a:	4719                	li	a4,6
1f80190c:	02e547b3          	div	a5,a0,a4
1f801910:	0c878793          	addi	a5,a5,200
1f801914:	07d2                	slli	a5,a5,0x14
1f801916:	02e57533          	remu	a0,a0,a4
1f80191a:	0002b737          	lui	a4,0x2b
1f80191e:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
1f801922:	02e50533          	mul	a0,a0,a4
1f801926:	8fc9                	or	a5,a5,a0
1f801928:	80000737          	lui	a4,0x80000
1f80192c:	8fd9                	or	a5,a5,a4
1f80192e:	42001737          	lui	a4,0x42001
1f801932:	d35c                	sw	a5,36(a4)
1f801934:	8082                	ret

1f801936 <RF_OnChip_Init>:
1f801936:	fd810113          	addi	sp,sp,-40
1f80193a:	d206                	sw	ra,36(sp)
1f80193c:	d022                	sw	s0,32(sp)
1f80193e:	ce26                	sw	s1,28(sp)
1f801940:	4505                	li	a0,1
1f801942:	358d                	jal	1f8017a4 <RF_BT_update_rfpll_off_bit1_val>
1f801944:	007ff097          	auipc	ra,0x7ff
1f801948:	3e0080e7          	jalr	992(ra) # 20000d24 <RF_OnChip_Base_Init>
1f80194c:	200017b7          	lui	a5,0x20001
1f801950:	02f7c603          	lbu	a2,47(a5) # 2000102f <rf_rg_ldo_sx_vc>
1f801954:	200004b7          	lui	s1,0x20000
1f801958:	36848593          	addi	a1,s1,872 # 20000368 <rf_common_desc_rftx_on>
1f80195c:	41d8                	lw	a4,4(a1)
1f80195e:	ff0107b7          	lui	a5,0xff010
1f801962:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801964:	8f7d                	and	a4,a4,a5
1f801966:	01960693          	addi	a3,a2,25
1f80196a:	0ff6f693          	zext.b	a3,a3
1f80196e:	06c2                	slli	a3,a3,0x10
1f801970:	8f55                	or	a4,a4,a3
1f801972:	c1d8                	sw	a4,4(a1)
1f801974:	200006b7          	lui	a3,0x20000
1f801978:	35068693          	addi	a3,a3,848 # 20000350 <rf_common_desc_rftx_off>
1f80197c:	42d8                	lw	a4,4(a3)
1f80197e:	8f7d                	and	a4,a4,a5
1f801980:	200015b7          	lui	a1,0x20001
1f801984:	02b5c583          	lbu	a1,43(a1) # 2000102b <rf_aon_adda_vc>
1f801988:	05c2                	slli	a1,a1,0x10
1f80198a:	8f4d                	or	a4,a4,a1
1f80198c:	c2d8                	sw	a4,4(a3)
1f80198e:	20000737          	lui	a4,0x20000
1f801992:	41070413          	addi	s0,a4,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f801996:	4478                	lw	a4,76(s0)
1f801998:	8f7d                	and	a4,a4,a5
1f80199a:	200016b7          	lui	a3,0x20001
1f80199e:	02c6c683          	lbu	a3,44(a3) # 2000102c <rf_aon_adda_vc_tx>
1f8019a2:	06c2                	slli	a3,a3,0x10
1f8019a4:	8f55                	or	a4,a4,a3
1f8019a6:	c478                	sw	a4,76(s0)
1f8019a8:	5858                	lw	a4,52(s0)
1f8019aa:	8f7d                	and	a4,a4,a5
1f8019ac:	00160693          	addi	a3,a2,1
1f8019b0:	0ff6f693          	zext.b	a3,a3
1f8019b4:	06ce                	slli	a3,a3,0x13
1f8019b6:	8f55                	or	a4,a4,a3
1f8019b8:	d858                	sw	a4,52(s0)
1f8019ba:	01761513          	slli	a0,a2,0x17
1f8019be:	00ff0337          	lui	t1,0xff0
1f8019c2:	00657533          	and	a0,a0,t1
1f8019c6:	5c58                	lw	a4,60(s0)
1f8019c8:	8f7d                	and	a4,a4,a5
1f8019ca:	8f49                	or	a4,a4,a0
1f8019cc:	dc58                	sw	a4,60(s0)
1f8019ce:	00165593          	srli	a1,a2,0x1
1f8019d2:	05c2                	slli	a1,a1,0x10
1f8019d4:	4078                	lw	a4,68(s0)
1f8019d6:	8f7d                	and	a4,a4,a5
1f8019d8:	8f4d                	or	a4,a4,a1
1f8019da:	c078                	sw	a4,68(s0)
1f8019dc:	fff60713          	addi	a4,a2,-1
1f8019e0:	0ff77713          	zext.b	a4,a4
1f8019e4:	200002b7          	lui	t0,0x20000
1f8019e8:	38028293          	addi	t0,t0,896 # 20000380 <rf_common_desc_rx_setfreq>
1f8019ec:	0342a683          	lw	a3,52(t0)
1f8019f0:	8efd                	and	a3,a3,a5
1f8019f2:	01371393          	slli	t2,a4,0x13
1f8019f6:	0076e6b3          	or	a3,a3,t2
1f8019fa:	02d2aa23          	sw	a3,52(t0)
1f8019fe:	03c2a683          	lw	a3,60(t0)
1f801a02:	8efd                	and	a3,a3,a5
1f801a04:	01771393          	slli	t2,a4,0x17
1f801a08:	0063f3b3          	and	t2,t2,t1
1f801a0c:	0076e6b3          	or	a3,a3,t2
1f801a10:	02d2ae23          	sw	a3,60(t0)
1f801a14:	0442a683          	lw	a3,68(t0)
1f801a18:	00f6f3b3          	and	t2,a3,a5
1f801a1c:	00175693          	srli	a3,a4,0x1
1f801a20:	06c2                	slli	a3,a3,0x10
1f801a22:	00d3e6b3          	or	a3,t2,a3
1f801a26:	04d2a223          	sw	a3,68(t0)
1f801a2a:	ffe60713          	addi	a4,a2,-2
1f801a2e:	0ff77713          	zext.b	a4,a4
1f801a32:	200006b7          	lui	a3,0x20000
1f801a36:	32868693          	addi	a3,a3,808 # 20000328 <rf_common_desc_rfrx_on>
1f801a3a:	46d0                	lw	a2,12(a3)
1f801a3c:	8e7d                	and	a2,a2,a5
1f801a3e:	01771293          	slli	t0,a4,0x17
1f801a42:	0062f333          	and	t1,t0,t1
1f801a46:	00666333          	or	t1,a2,t1
1f801a4a:	0066a623          	sw	t1,12(a3)
1f801a4e:	4ad0                	lw	a2,20(a3)
1f801a50:	8e7d                	and	a2,a2,a5
1f801a52:	8305                	srli	a4,a4,0x1
1f801a54:	0742                	slli	a4,a4,0x10
1f801a56:	8f51                	or	a4,a4,a2
1f801a58:	cad8                	sw	a4,20(a3)
1f801a5a:	20000737          	lui	a4,0x20000
1f801a5e:	30070713          	addi	a4,a4,768 # 20000300 <rf_common_desc_rfrx_off>
1f801a62:	4354                	lw	a3,4(a4)
1f801a64:	8efd                	and	a3,a3,a5
1f801a66:	8d55                	or	a0,a0,a3
1f801a68:	c348                	sw	a0,4(a4)
1f801a6a:	4754                	lw	a3,12(a4)
1f801a6c:	8ff5                	and	a5,a5,a3
1f801a6e:	8ddd                	or	a1,a1,a5
1f801a70:	c74c                	sw	a1,12(a4)
1f801a72:	21e1                	jal	1f801f3a <rf_dcoc_calib>
1f801a74:	6785                	lui	a5,0x1
1f801a76:	50878793          	addi	a5,a5,1288 # 1508 <__STACK_SIZE+0x1208>
1f801a7a:	00f11c23          	sh	a5,24(sp)
1f801a7e:	02200793          	li	a5,34
1f801a82:	00f10d23          	sb	a5,26(sp)
1f801a86:	420027b7          	lui	a5,0x42002
1f801a8a:	20200713          	li	a4,514
1f801a8e:	cbd8                	sw	a4,20(a5)
1f801a90:	400006b7          	lui	a3,0x40000
1f801a94:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1f801a98:	7701                	lui	a4,0xfffe0
1f801a9a:	8ff9                	and	a5,a5,a4
1f801a9c:	6741                	lui	a4,0x10
1f801a9e:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
1f801aa2:	8fd9                	or	a5,a5,a4
1f801aa4:	18f6a223          	sw	a5,388(a3)
1f801aa8:	8660b7b7          	lui	a5,0x8660b
1f801aac:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801ab0:	c01c                	sw	a5,0(s0)
1f801ab2:	20000737          	lui	a4,0x20000
1f801ab6:	41070513          	addi	a0,a4,1040 # 20000410 <rf_common_desc_tx_setfreq>
1f801aba:	007ff097          	auipc	ra,0x7ff
1f801abe:	058080e7          	jalr	88(ra) # 20000b12 <start_await_dma>
1f801ac2:	36848513          	addi	a0,s1,872
1f801ac6:	007ff097          	auipc	ra,0x7ff
1f801aca:	04c080e7          	jalr	76(ra) # 20000b12 <start_await_dma>
1f801ace:	083c                	addi	a5,sp,24
1f801ad0:	c03e                	sw	a5,0(sp)
1f801ad2:	200017b7          	lui	a5,0x20001
1f801ad6:	00078793          	mv	a5,a5
1f801ada:	c23e                	sw	a5,4(sp)
1f801adc:	6785                	lui	a5,0x1
1f801ade:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f801ae2:	ca3e                	sw	a5,20(sp)
1f801ae4:	4782                	lw	a5,0(sp)
1f801ae6:	0007c503          	lbu	a0,0(a5)
1f801aea:	3505                	jal	1f80190a <Radio_OnChip_Set_Freq_Sw>
1f801aec:	42002437          	lui	s0,0x42002
1f801af0:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1f801af4:	4785                	li	a5,1
1f801af6:	cc1c                	sw	a5,24(s0)
1f801af8:	470d                	li	a4,3
1f801afa:	cc18                	sw	a4,24(s0)
1f801afc:	cc1c                	sw	a5,24(s0)
1f801afe:	0c800513          	li	a0,200
1f801b02:	007ff097          	auipc	ra,0x7ff
1f801b06:	a52080e7          	jalr	-1454(ra) # 20000554 <delay_us>
1f801b0a:	4c5c                	lw	a5,28(s0)
1f801b0c:	0002c737          	lui	a4,0x2c
1f801b10:	8fd9                	or	a5,a5,a4
1f801b12:	cc5c                	sw	a5,28(s0)
1f801b14:	6725                	lui	a4,0x9
1f801b16:	80270793          	addi	a5,a4,-2046 # 8802 <__RAM_SIZE+0x4802>
1f801b1a:	0cf42a23          	sw	a5,212(s0)
1f801b1e:	400004b7          	lui	s1,0x40000
1f801b22:	1844a783          	lw	a5,388(s1) # 40000184 <__StackTop+0x1fffc184>
1f801b26:	7741                	lui	a4,0xffff0
1f801b28:	8ff9                	and	a5,a5,a4
1f801b2a:	19c7e793          	ori	a5,a5,412
1f801b2e:	18f4a223          	sw	a5,388(s1)
1f801b32:	3199                	jal	1f801778 <RF_OnChip_KVCO_CAL_Trig>
1f801b34:	4c5c                	lw	a5,28(s0)
1f801b36:	83b9                	srli	a5,a5,0xe
1f801b38:	8b8d                	andi	a5,a5,3
1f801b3a:	46d2                	lw	a3,20(sp)
1f801b3c:	00f695b3          	sll	a1,a3,a5
1f801b40:	47e1                	li	a5,24
1f801b42:	c42e                	sw	a1,8(sp)
1f801b44:	02f5d7b3          	divu	a5,a1,a5
1f801b48:	03278693          	addi	a3,a5,50
1f801b4c:	c636                	sw	a3,12(sp)
1f801b4e:	8536                	mv	a0,a3
1f801b50:	007ff097          	auipc	ra,0x7ff
1f801b54:	a04080e7          	jalr	-1532(ra) # 20000554 <delay_us>
1f801b58:	0f042603          	lw	a2,240(s0)
1f801b5c:	c832                	sw	a2,16(sp)
1f801b5e:	1844a783          	lw	a5,388(s1)
1f801b62:	7741                	lui	a4,0xffff0
1f801b64:	8ff9                	and	a5,a5,a4
1f801b66:	2647e793          	ori	a5,a5,612
1f801b6a:	18f4a223          	sw	a5,388(s1)
1f801b6e:	3129                	jal	1f801778 <RF_OnChip_KVCO_CAL_Trig>
1f801b70:	4532                	lw	a0,12(sp)
1f801b72:	007ff097          	auipc	ra,0x7ff
1f801b76:	9e2080e7          	jalr	-1566(ra) # 20000554 <delay_us>
1f801b7a:	0f042783          	lw	a5,240(s0)
1f801b7e:	1844a703          	lw	a4,388(s1)
1f801b82:	76c1                	lui	a3,0xffff0
1f801b84:	8f75                	and	a4,a4,a3
1f801b86:	20076713          	ori	a4,a4,512
1f801b8a:	18e4a223          	sw	a4,388(s1)
1f801b8e:	4c58                	lw	a4,28(s0)
1f801b90:	7681                	lui	a3,0xfffe0
1f801b92:	16fd                	addi	a3,a3,-1 # fffdffff <__StackTop+0xdffdbfff>
1f801b94:	8f75                	and	a4,a4,a3
1f801b96:	cc58                	sw	a4,28(s0)
1f801b98:	6725                	lui	a4,0x9
1f801b9a:	81970713          	addi	a4,a4,-2023 # 8819 <__RAM_SIZE+0x4819>
1f801b9e:	0ce42a23          	sw	a4,212(s0)
1f801ba2:	00200737          	lui	a4,0x200
1f801ba6:	177d                	addi	a4,a4,-1 # 1fffff <__ROM_SIZE+0x1bffff>
1f801ba8:	8ff9                	and	a5,a5,a4
1f801baa:	4642                	lw	a2,16(sp)
1f801bac:	8f71                	and	a4,a4,a2
1f801bae:	8f99                	sub	a5,a5,a4
1f801bb0:	00179713          	slli	a4,a5,0x1
1f801bb4:	97ba                	add	a5,a5,a4
1f801bb6:	0786                	slli	a5,a5,0x1
1f801bb8:	45a2                	lw	a1,8(sp)
1f801bba:	00559713          	slli	a4,a1,0x5
1f801bbe:	8f0d                	sub	a4,a4,a1
1f801bc0:	070a                	slli	a4,a4,0x2
1f801bc2:	972e                	add	a4,a4,a1
1f801bc4:	02f75733          	divu	a4,a4,a5
1f801bc8:	46a9                	li	a3,10
1f801bca:	02d77633          	remu	a2,a4,a3
1f801bce:	00563613          	sltiu	a2,a2,5
1f801bd2:	00164613          	xori	a2,a2,1
1f801bd6:	02d75733          	divu	a4,a4,a3
1f801bda:	0705                	addi	a4,a4,1
1f801bdc:	9732                	add	a4,a4,a2
1f801bde:	4512                	lw	a0,4(sp)
1f801be0:	00e50123          	sb	a4,2(a0)
1f801be4:	0fa00713          	li	a4,250
1f801be8:	02e58733          	mul	a4,a1,a4
1f801bec:	02f75733          	divu	a4,a4,a5
1f801bf0:	02d75633          	divu	a2,a4,a3
1f801bf4:	060d                	addi	a2,a2,3
1f801bf6:	02d77733          	remu	a4,a4,a3
1f801bfa:	00573713          	sltiu	a4,a4,5
1f801bfe:	00174713          	xori	a4,a4,1
1f801c02:	9732                	add	a4,a4,a2
1f801c04:	00e50023          	sb	a4,0(a0)
1f801c08:	1f400713          	li	a4,500
1f801c0c:	02e58733          	mul	a4,a1,a4
1f801c10:	02f757b3          	divu	a5,a4,a5
1f801c14:	02d7f733          	remu	a4,a5,a3
1f801c18:	00573713          	sltiu	a4,a4,5
1f801c1c:	00174713          	xori	a4,a4,1
1f801c20:	02d7d7b3          	divu	a5,a5,a3
1f801c24:	0799                	addi	a5,a5,6
1f801c26:	97ba                	add	a5,a5,a4
1f801c28:	00f500a3          	sb	a5,1(a0)
1f801c2c:	4782                	lw	a5,0(sp)
1f801c2e:	0785                	addi	a5,a5,1
1f801c30:	c03e                	sw	a5,0(sp)
1f801c32:	00350793          	addi	a5,a0,3
1f801c36:	c23e                	sw	a5,4(sp)
1f801c38:	20001737          	lui	a4,0x20001
1f801c3c:	00970713          	addi	a4,a4,9 # 20001009 <g_hp+0x9>
1f801c40:	eae792e3          	bne	a5,a4,1f801ae4 <RF_OnChip_Init+0x1ae>
1f801c44:	20000537          	lui	a0,0x20000
1f801c48:	35050513          	addi	a0,a0,848 # 20000350 <rf_common_desc_rftx_off>
1f801c4c:	007ff097          	auipc	ra,0x7ff
1f801c50:	ec6080e7          	jalr	-314(ra) # 20000b12 <start_await_dma>
1f801c54:	40000737          	lui	a4,0x40000
1f801c58:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
1f801c5c:	7681                	lui	a3,0xfffe0
1f801c5e:	8ff5                	and	a5,a5,a3
1f801c60:	2007e793          	ori	a5,a5,512
1f801c64:	18f72223          	sw	a5,388(a4)
1f801c68:	00042a23          	sw	zero,20(s0)
1f801c6c:	007ff097          	auipc	ra,0x7ff
1f801c70:	e5a080e7          	jalr	-422(ra) # 20000ac6 <trigger_gpadc_temp_sampling>
1f801c74:	4529                	li	a0,10
1f801c76:	007ff097          	auipc	ra,0x7ff
1f801c7a:	8de080e7          	jalr	-1826(ra) # 20000554 <delay_us>
1f801c7e:	40040737          	lui	a4,0x40040
1f801c82:	5774                	lw	a3,108(a4)
1f801c84:	200017b7          	lui	a5,0x20001
1f801c88:	00d79823          	sh	a3,16(a5) # 20001010 <gpadc_temp_norm>
1f801c8c:	0e842783          	lw	a5,232(s0)
1f801c90:	9bf9                	andi	a5,a5,-2
1f801c92:	0ef42423          	sw	a5,232(s0)
1f801c96:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
1f801c9a:	405c                	lw	a5,4(s0)
1f801c9c:	9bf9                	andi	a5,a5,-2
1f801c9e:	c05c                	sw	a5,4(s0)
1f801ca0:	007ff097          	auipc	ra,0x7ff
1f801ca4:	198080e7          	jalr	408(ra) # 20000e38 <RF_OnChip_Cali_Cfg>
1f801ca8:	4501                	li	a0,0
1f801caa:	3e29                	jal	1f8017c4 <omw_rf_set_tx_pwr_lvl>
1f801cac:	5092                	lw	ra,36(sp)
1f801cae:	5402                	lw	s0,32(sp)
1f801cb0:	44f2                	lw	s1,28(sp)
1f801cb2:	02810113          	addi	sp,sp,40
1f801cb6:	8082                	ret

1f801cb8 <start_adc_cap>:
1f801cb8:	1161                	addi	sp,sp,-8
1f801cba:	400007b7          	lui	a5,0x40000
1f801cbe:	4705                	li	a4,1
1f801cc0:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801cc4:	420007b7          	lui	a5,0x42000
1f801cc8:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801ccc:	c23e                	sw	a5,4(sp)
1f801cce:	42000637          	lui	a2,0x42000
1f801cd2:	46cd                	li	a3,19
1f801cd4:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801cd8:	4712                	lw	a4,4(sp)
1f801cda:	8f99                	sub	a5,a5,a4
1f801cdc:	fef6fce3          	bgeu	a3,a5,1f801cd4 <start_adc_cap+0x1c>
1f801ce0:	400007b7          	lui	a5,0x40000
1f801ce4:	470d                	li	a4,3
1f801ce6:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801cea:	420007b7          	lui	a5,0x42000
1f801cee:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801cf2:	c03e                	sw	a5,0(sp)
1f801cf4:	42000637          	lui	a2,0x42000
1f801cf8:	46cd                	li	a3,19
1f801cfa:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801cfe:	4702                	lw	a4,0(sp)
1f801d00:	8f99                	sub	a5,a5,a4
1f801d02:	fef6fce3          	bgeu	a3,a5,1f801cfa <start_adc_cap+0x42>
1f801d06:	400007b7          	lui	a5,0x40000
1f801d0a:	4705                	li	a4,1
1f801d0c:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801d10:	40000737          	lui	a4,0x40000
1f801d14:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
1f801d18:	8b9d                	andi	a5,a5,7
1f801d1a:	ffed                	bnez	a5,1f801d14 <start_adc_cap+0x5c>
1f801d1c:	40000737          	lui	a4,0x40000
1f801d20:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
1f801d24:	000907b7          	lui	a5,0x90
1f801d28:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
1f801d2a:	16f72823          	sw	a5,368(a4)
1f801d2e:	0121                	addi	sp,sp,8
1f801d30:	8082                	ret

1f801d32 <get_dc_info_iq>:
1f801d32:	fcc10113          	addi	sp,sp,-52
1f801d36:	d806                	sw	ra,48(sp)
1f801d38:	d622                	sw	s0,44(sp)
1f801d3a:	d426                	sw	s1,40(sp)
1f801d3c:	200007b7          	lui	a5,0x20000
1f801d40:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
1f801d44:	0047a303          	lw	t1,4(a5)
1f801d48:	4788                	lw	a0,8(a5)
1f801d4a:	47cc                	lw	a1,12(a5)
1f801d4c:	4b90                	lw	a2,16(a5)
1f801d4e:	4bd4                	lw	a3,20(a5)
1f801d50:	4f98                	lw	a4,24(a5)
1f801d52:	4fdc                	lw	a5,28(a5)
1f801d54:	c416                	sw	t0,8(sp)
1f801d56:	c61a                	sw	t1,12(sp)
1f801d58:	c82a                	sw	a0,16(sp)
1f801d5a:	ca2e                	sw	a1,20(sp)
1f801d5c:	cc32                	sw	a2,24(sp)
1f801d5e:	ce36                	sw	a3,28(sp)
1f801d60:	d03a                	sw	a4,32(sp)
1f801d62:	d23e                	sw	a5,36(sp)
1f801d64:	400007b7          	lui	a5,0x40000
1f801d68:	00110737          	lui	a4,0x110
1f801d6c:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
1f801d70:	01090737          	lui	a4,0x1090
1f801d74:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
1f801d76:	16e7a823          	sw	a4,368(a5)
1f801d7a:	53d8                	lw	a4,36(a5)
1f801d7c:	6689                	lui	a3,0x2
1f801d7e:	8f55                	or	a4,a4,a3
1f801d80:	d3d8                	sw	a4,36(a5)
1f801d82:	47a1                	li	a5,8
1f801d84:	c23e                	sw	a5,4(sp)
1f801d86:	4401                	li	s0,0
1f801d88:	4481                	li	s1,0
1f801d8a:	200007b7          	lui	a5,0x20000
1f801d8e:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
1f801d92:	c03e                	sw	a5,0(sp)
1f801d94:	a82d                	j	1f801dce <get_dc_info_iq+0x9c>
1f801d96:	943a                	add	s0,s0,a4
1f801d98:	0691                	addi	a3,a3,4 # 2004 <__STACK_SIZE+0x1d04>
1f801d9a:	4782                	lw	a5,0(sp)
1f801d9c:	02f68563          	beq	a3,a5,1f801dc6 <get_dc_info_iq+0x94>
1f801da0:	429c                	lw	a5,0(a3)
1f801da2:	00a7d713          	srli	a4,a5,0xa
1f801da6:	3ff77613          	andi	a2,a4,1023
1f801daa:	20077713          	andi	a4,a4,512
1f801dae:	c319                	beqz	a4,1f801db4 <get_dc_info_iq+0x82>
1f801db0:	c0060613          	addi	a2,a2,-1024
1f801db4:	94b2                	add	s1,s1,a2
1f801db6:	3ff7f713          	andi	a4,a5,1023
1f801dba:	2007f793          	andi	a5,a5,512
1f801dbe:	dfe1                	beqz	a5,1f801d96 <get_dc_info_iq+0x64>
1f801dc0:	c0070713          	addi	a4,a4,-1024
1f801dc4:	bfc9                	j	1f801d96 <get_dc_info_iq+0x64>
1f801dc6:	4792                	lw	a5,4(sp)
1f801dc8:	17fd                	addi	a5,a5,-1
1f801dca:	c23e                	sw	a5,4(sp)
1f801dcc:	c789                	beqz	a5,1f801dd6 <get_dc_info_iq+0xa4>
1f801dce:	35ed                	jal	1f801cb8 <start_adc_cap>
1f801dd0:	200006b7          	lui	a3,0x20000
1f801dd4:	b7f1                	j	1f801da0 <get_dc_info_iq+0x6e>
1f801dd6:	200007b7          	lui	a5,0x20000
1f801dda:	42b2                	lw	t0,12(sp)
1f801ddc:	4342                	lw	t1,16(sp)
1f801dde:	4552                	lw	a0,20(sp)
1f801de0:	45e2                	lw	a1,24(sp)
1f801de2:	4672                	lw	a2,28(sp)
1f801de4:	5682                	lw	a3,32(sp)
1f801de6:	5712                	lw	a4,36(sp)
1f801de8:	43a2                	lw	t2,8(sp)
1f801dea:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
1f801dee:	0057a223          	sw	t0,4(a5)
1f801df2:	0067a423          	sw	t1,8(a5)
1f801df6:	c7c8                	sw	a0,12(a5)
1f801df8:	cb8c                	sw	a1,16(a5)
1f801dfa:	cbd0                	sw	a2,20(a5)
1f801dfc:	cf94                	sw	a3,24(a5)
1f801dfe:	cfd8                	sw	a4,28(a5)
1f801e00:	41f4d513          	srai	a0,s1,0x1f
1f801e04:	0ff57513          	zext.b	a0,a0
1f801e08:	9526                	add	a0,a0,s1
1f801e0a:	8521                	srai	a0,a0,0x8
1f801e0c:	0542                	slli	a0,a0,0x10
1f801e0e:	41f45793          	srai	a5,s0,0x1f
1f801e12:	0ff7f793          	zext.b	a5,a5
1f801e16:	97a2                	add	a5,a5,s0
1f801e18:	87a1                	srai	a5,a5,0x8
1f801e1a:	07c2                	slli	a5,a5,0x10
1f801e1c:	83c1                	srli	a5,a5,0x10
1f801e1e:	8d5d                	or	a0,a0,a5
1f801e20:	50c2                	lw	ra,48(sp)
1f801e22:	5432                	lw	s0,44(sp)
1f801e24:	54a2                	lw	s1,40(sp)
1f801e26:	03410113          	addi	sp,sp,52
1f801e2a:	8082                	ret

1f801e2c <rf_dcoc_calib_iq_bq>:
1f801e2c:	1101                	addi	sp,sp,-32
1f801e2e:	ce06                	sw	ra,28(sp)
1f801e30:	cc22                	sw	s0,24(sp)
1f801e32:	ca26                	sw	s1,20(sp)
1f801e34:	108017b7          	lui	a5,0x10801
1f801e38:	81078793          	addi	a5,a5,-2032 # 10800810 <__ROM_SIZE+0x107c0810>
1f801e3c:	8f89                	sub	a5,a5,a0
1f801e3e:	078a                	slli	a5,a5,0x2
1f801e40:	c83e                	sw	a5,16(sp)
1f801e42:	0512                	slli	a0,a0,0x4
1f801e44:	08800793          	li	a5,136
1f801e48:	40a78533          	sub	a0,a5,a0
1f801e4c:	420017b7          	lui	a5,0x42001
1f801e50:	10a7a223          	sw	a0,260(a5) # 42001104 <__StackTop+0x21ffd104>
1f801e54:	3df9                	jal	1f801d32 <get_dc_info_iq>
1f801e56:	41055493          	srai	s1,a0,0x10
1f801e5a:	01051413          	slli	s0,a0,0x10
1f801e5e:	8441                	srai	s0,s0,0x10
1f801e60:	0c000793          	li	a5,192
1f801e64:	c23e                	sw	a5,4(sp)
1f801e66:	fc000793          	li	a5,-64
1f801e6a:	c03e                	sw	a5,0(sp)
1f801e6c:	02905163          	blez	s1,1f801e8e <rf_dcoc_calib_iq_bq+0x62>
1f801e70:	0c000793          	li	a5,192
1f801e74:	c63e                	sw	a5,12(sp)
1f801e76:	fc000793          	li	a5,-64
1f801e7a:	c43e                	sw	a5,8(sp)
1f801e7c:	00805e63          	blez	s0,1f801e98 <rf_dcoc_calib_iq_bq+0x6c>
1f801e80:	04d1                	addi	s1,s1,20
1f801e82:	0294b493          	sltiu	s1,s1,41
1f801e86:	0451                	addi	s0,s0,20
1f801e88:	02943413          	sltiu	s0,s0,41
1f801e8c:	a0b1                	j	1f801ed8 <rf_dcoc_calib_iq_bq+0xac>
1f801e8e:	04000793          	li	a5,64
1f801e92:	c23e                	sw	a5,4(sp)
1f801e94:	c03e                	sw	a5,0(sp)
1f801e96:	bfe9                	j	1f801e70 <rf_dcoc_calib_iq_bq+0x44>
1f801e98:	04000793          	li	a5,64
1f801e9c:	c63e                	sw	a5,12(sp)
1f801e9e:	c43e                	sw	a5,8(sp)
1f801ea0:	b7c5                	j	1f801e80 <rf_dcoc_calib_iq_bq+0x54>
1f801ea2:	46c2                	lw	a3,16(sp)
1f801ea4:	429c                	lw	a5,0(a3)
1f801ea6:	fff01737          	lui	a4,0xfff01
1f801eaa:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
1f801eac:	8f7d                	and	a4,a4,a5
1f801eae:	4792                	lw	a5,4(sp)
1f801eb0:	07b2                	slli	a5,a5,0xc
1f801eb2:	8fd9                	or	a5,a5,a4
1f801eb4:	c29c                	sw	a5,0(a3)
1f801eb6:	ec0d                	bnez	s0,1f801ef0 <rf_dcoc_calib_iq_bq+0xc4>
1f801eb8:	a01d                	j	1f801ede <rf_dcoc_calib_iq_bq+0xb2>
1f801eba:	4592                	lw	a1,4(sp)
1f801ebc:	95b6                	add	a1,a1,a3
1f801ebe:	c22e                	sw	a1,4(sp)
1f801ec0:	c036                	sw	a3,0(sp)
1f801ec2:	a8b9                	j	1f801f20 <rf_dcoc_calib_iq_bq+0xf4>
1f801ec4:	46b2                	lw	a3,12(sp)
1f801ec6:	96b2                	add	a3,a3,a2
1f801ec8:	c636                	sw	a3,12(sp)
1f801eca:	c432                	sw	a2,8(sp)
1f801ecc:	0751                	addi	a4,a4,20
1f801ece:	02973493          	sltiu	s1,a4,41
1f801ed2:	07d1                	addi	a5,a5,20
1f801ed4:	0297b413          	sltiu	s0,a5,41
1f801ed8:	d4e9                	beqz	s1,1f801ea2 <rf_dcoc_calib_iq_bq+0x76>
1f801eda:	04041b63          	bnez	s0,1f801f30 <rf_dcoc_calib_iq_bq+0x104>
1f801ede:	46c2                	lw	a3,16(sp)
1f801ee0:	429c                	lw	a5,0(a3)
1f801ee2:	777d                	lui	a4,0xfffff
1f801ee4:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
1f801ee6:	8f7d                	and	a4,a4,a5
1f801ee8:	47b2                	lw	a5,12(sp)
1f801eea:	0792                	slli	a5,a5,0x4
1f801eec:	8fd9                	or	a5,a5,a4
1f801eee:	c29c                	sw	a5,0(a3)
1f801ef0:	3589                	jal	1f801d32 <get_dc_info_iq>
1f801ef2:	41055713          	srai	a4,a0,0x10
1f801ef6:	01051793          	slli	a5,a0,0x10
1f801efa:	87c1                	srai	a5,a5,0x10
1f801efc:	4602                	lw	a2,0(sp)
1f801efe:	40165693          	srai	a3,a2,0x1
1f801f02:	02c68763          	beq	a3,a2,1f801f30 <rf_dcoc_calib_iq_bq+0x104>
1f801f06:	45a2                	lw	a1,8(sp)
1f801f08:	4015d613          	srai	a2,a1,0x1
1f801f0c:	02b60263          	beq	a2,a1,1f801f30 <rf_dcoc_calib_iq_bq+0x104>
1f801f10:	00049863          	bnez	s1,1f801f20 <rf_dcoc_calib_iq_bq+0xf4>
1f801f14:	fa0743e3          	bltz	a4,1f801eba <rf_dcoc_calib_iq_bq+0x8e>
1f801f18:	4592                	lw	a1,4(sp)
1f801f1a:	8d95                	sub	a1,a1,a3
1f801f1c:	c22e                	sw	a1,4(sp)
1f801f1e:	c036                	sw	a3,0(sp)
1f801f20:	f455                	bnez	s0,1f801ecc <rf_dcoc_calib_iq_bq+0xa0>
1f801f22:	fa07c1e3          	bltz	a5,1f801ec4 <rf_dcoc_calib_iq_bq+0x98>
1f801f26:	46b2                	lw	a3,12(sp)
1f801f28:	8e91                	sub	a3,a3,a2
1f801f2a:	c636                	sw	a3,12(sp)
1f801f2c:	c432                	sw	a2,8(sp)
1f801f2e:	bf79                	j	1f801ecc <rf_dcoc_calib_iq_bq+0xa0>
1f801f30:	40f2                	lw	ra,28(sp)
1f801f32:	4462                	lw	s0,24(sp)
1f801f34:	44d2                	lw	s1,20(sp)
1f801f36:	6105                	addi	sp,sp,32
1f801f38:	8082                	ret

1f801f3a <rf_dcoc_calib>:
1f801f3a:	1151                	addi	sp,sp,-12
1f801f3c:	c406                	sw	ra,8(sp)
1f801f3e:	c222                	sw	s0,4(sp)
1f801f40:	c026                	sw	s1,0(sp)
1f801f42:	20000737          	lui	a4,0x20000
1f801f46:	8660b7b7          	lui	a5,0x8660b
1f801f4a:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801f4e:	38f72023          	sw	a5,896(a4) # 20000380 <rf_common_desc_rx_setfreq>
1f801f52:	20000537          	lui	a0,0x20000
1f801f56:	4b850513          	addi	a0,a0,1208 # 200004b8 <rf_desc_dcoc_calib_rx_on>
1f801f5a:	007ff097          	auipc	ra,0x7ff
1f801f5e:	bb8080e7          	jalr	-1096(ra) # 20000b12 <start_await_dma>
1f801f62:	42002737          	lui	a4,0x42002
1f801f66:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
1f801f6a:	f40006b7          	lui	a3,0xf4000
1f801f6e:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
1f801f70:	8ff5                	and	a5,a5,a3
1f801f72:	080006b7          	lui	a3,0x8000
1f801f76:	8fd5                	or	a5,a5,a3
1f801f78:	0cf72223          	sw	a5,196(a4)
1f801f7c:	420016b7          	lui	a3,0x42001
1f801f80:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
1f801f84:	0017e793          	ori	a5,a5,1
1f801f88:	10f6a023          	sw	a5,256(a3)
1f801f8c:	0c072783          	lw	a5,192(a4)
1f801f90:	9bbd                	andi	a5,a5,-17
1f801f92:	0cf72023          	sw	a5,192(a4)
1f801f96:	4401                	li	s0,0
1f801f98:	44a5                	li	s1,9
1f801f9a:	0ff47513          	zext.b	a0,s0
1f801f9e:	3579                	jal	1f801e2c <rf_dcoc_calib_iq_bq>
1f801fa0:	0405                	addi	s0,s0,1
1f801fa2:	fe941ce3          	bne	s0,s1,1f801f9a <rf_dcoc_calib+0x60>
1f801fa6:	200016b7          	lui	a3,0x20001
1f801faa:	01468693          	addi	a3,a3,20 # 20001014 <rf_rx_abb_bq_dcoc>
1f801fae:	420027b7          	lui	a5,0x42002
1f801fb2:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
1f801fb6:	42002637          	lui	a2,0x42002
1f801fba:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
1f801fbe:	4398                	lw	a4,0(a5)
1f801fc0:	8311                	srli	a4,a4,0x4
1f801fc2:	00e69023          	sh	a4,0(a3)
1f801fc6:	0791                	addi	a5,a5,4
1f801fc8:	0689                	addi	a3,a3,2
1f801fca:	fec79ae3          	bne	a5,a2,1f801fbe <rf_dcoc_calib+0x84>
1f801fce:	42002737          	lui	a4,0x42002
1f801fd2:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1f801fd6:	0107e793          	ori	a5,a5,16
1f801fda:	0cf72023          	sw	a5,192(a4)
1f801fde:	42001737          	lui	a4,0x42001
1f801fe2:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
1f801fe6:	9bf9                	andi	a5,a5,-2
1f801fe8:	10f72023          	sw	a5,256(a4)
1f801fec:	20000537          	lui	a0,0x20000
1f801ff0:	4a050513          	addi	a0,a0,1184 # 200004a0 <rf_desc_dcoc_calib_rx_off>
1f801ff4:	007ff097          	auipc	ra,0x7ff
1f801ff8:	b1e080e7          	jalr	-1250(ra) # 20000b12 <start_await_dma>
1f801ffc:	40a2                	lw	ra,8(sp)
1f801ffe:	4412                	lw	s0,4(sp)
1f802000:	4482                	lw	s1,0(sp)
1f802002:	0131                	addi	sp,sp,12
1f802004:	8082                	ret

1f802006 <omw_clkcal_poll_corner>:
1f802006:	1151                	addi	sp,sp,-12
1f802008:	c406                	sw	ra,8(sp)
1f80200a:	c222                	sw	s0,4(sp)
1f80200c:	c026                	sw	s1,0(sp)
1f80200e:	40000437          	lui	s0,0x40000
1f802012:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f802016:	0fe7f793          	andi	a5,a5,254
1f80201a:	06f40823          	sb	a5,112(s0)
1f80201e:	6785                	lui	a5,0x1
1f802020:	07a1                	addi	a5,a5,8 # 1008 <__STACK_SIZE+0xd08>
1f802022:	06f41a23          	sh	a5,116(s0)
1f802026:	47a9                	li	a5,10
1f802028:	dc3c                	sw	a5,120(s0)
1f80202a:	07044783          	lbu	a5,112(s0)
1f80202e:	0ff7f793          	zext.b	a5,a5
1f802032:	0027e793          	ori	a5,a5,2
1f802036:	06f40823          	sb	a5,112(s0)
1f80203a:	06400513          	li	a0,100
1f80203e:	007fe097          	auipc	ra,0x7fe
1f802042:	516080e7          	jalr	1302(ra) # 20000554 <delay_us>
1f802046:	07044783          	lbu	a5,112(s0)
1f80204a:	0fd7f793          	andi	a5,a5,253
1f80204e:	06f40823          	sb	a5,112(s0)
1f802052:	06400513          	li	a0,100
1f802056:	007fe097          	auipc	ra,0x7fe
1f80205a:	4fe080e7          	jalr	1278(ra) # 20000554 <delay_us>
1f80205e:	583c                	lw	a5,112(s0)
1f802060:	0017e793          	ori	a5,a5,1
1f802064:	d83c                	sw	a5,112(s0)
1f802066:	40000737          	lui	a4,0x40000
1f80206a:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
1f80206e:	8bc1                	andi	a5,a5,16
1f802070:	dfed                	beqz	a5,1f80206a <omw_clkcal_poll_corner+0x64>
1f802072:	40000437          	lui	s0,0x40000
1f802076:	5c64                	lw	s1,124(s0)
1f802078:	583c                	lw	a5,112(s0)
1f80207a:	9bf9                	andi	a5,a5,-2
1f80207c:	d83c                	sw	a5,112(s0)
1f80207e:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f802082:	0ff7f793          	zext.b	a5,a5
1f802086:	0027e793          	ori	a5,a5,2
1f80208a:	06f40823          	sb	a5,112(s0)
1f80208e:	06400513          	li	a0,100
1f802092:	007fe097          	auipc	ra,0x7fe
1f802096:	4c2080e7          	jalr	1218(ra) # 20000554 <delay_us>
1f80209a:	07044783          	lbu	a5,112(s0)
1f80209e:	0fd7f793          	andi	a5,a5,253
1f8020a2:	06f40823          	sb	a5,112(s0)
1f8020a6:	06400513          	li	a0,100
1f8020aa:	007fe097          	auipc	ra,0x7fe
1f8020ae:	4aa080e7          	jalr	1194(ra) # 20000554 <delay_us>
1f8020b2:	8526                	mv	a0,s1
1f8020b4:	40a2                	lw	ra,8(sp)
1f8020b6:	4412                	lw	s0,4(sp)
1f8020b8:	4482                	lw	s1,0(sp)
1f8020ba:	0131                	addi	sp,sp,12
1f8020bc:	8082                	ret

1f8020be <otp_per_chip_calib>:
1f8020be:	1151                	addi	sp,sp,-12
1f8020c0:	c406                	sw	ra,8(sp)
1f8020c2:	c222                	sw	s0,4(sp)
1f8020c4:	c026                	sw	s1,0(sp)
1f8020c6:	1f804737          	lui	a4,0x1f804
1f8020ca:	f3074783          	lbu	a5,-208(a4) # 1f803f30 <__etext+0x1884>
1f8020ce:	0ff7f793          	zext.b	a5,a5
1f8020d2:	200016b7          	lui	a3,0x20001
1f8020d6:	02f68723          	sb	a5,46(a3) # 2000102e <rf_bg_vtrim>
1f8020da:	f3274603          	lbu	a2,-206(a4)
1f8020de:	200016b7          	lui	a3,0x20001
1f8020e2:	02c68523          	sb	a2,42(a3) # 2000102a <aon_rg_bg_vref_trim>
1f8020e6:	f3475603          	lhu	a2,-204(a4)
1f8020ea:	200016b7          	lui	a3,0x20001
1f8020ee:	02c69323          	sh	a2,38(a3) # 20001026 <aon_rco24m_cc>
1f8020f2:	f3675603          	lhu	a2,-202(a4)
1f8020f6:	200016b7          	lui	a3,0x20001
1f8020fa:	02c69423          	sh	a2,40(a3) # 20001028 <aon_rco32k_cc>
1f8020fe:	f3875603          	lhu	a2,-200(a4)
1f802102:	200016b7          	lui	a3,0x20001
1f802106:	02c69823          	sh	a2,48(a3) # 20001030 <rf_tgt_freq>
1f80210a:	f6475703          	lhu	a4,-156(a4)
1f80210e:	0742                	slli	a4,a4,0x10
1f802110:	8341                	srli	a4,a4,0x10
1f802112:	66c1                	lui	a3,0x10
1f802114:	16fd                	addi	a3,a3,-1 # ffff <__RAM_SIZE+0xbfff>
1f802116:	00d70d63          	beq	a4,a3,1f802130 <otp_per_chip_calib+0x72>
1f80211a:	0752                	slli	a4,a4,0x14
1f80211c:	8351                	srli	a4,a4,0x14
1f80211e:	30800693          	li	a3,776
1f802122:	1ae6e463          	bltu	a3,a4,1f8022ca <otp_per_chip_calib+0x20c>
1f802126:	20001737          	lui	a4,0x20001
1f80212a:	468d                	li	a3,3
1f80212c:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f802130:	0ff00713          	li	a4,255
1f802134:	20e78c63          	beq	a5,a4,1f80234c <otp_per_chip_calib+0x28e>
1f802138:	42002637          	lui	a2,0x42002
1f80213c:	4618                	lw	a4,8(a2)
1f80213e:	880006b7          	lui	a3,0x88000
1f802142:	16fd                	addi	a3,a3,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f802144:	8f75                	and	a4,a4,a3
1f802146:	07ee                	slli	a5,a5,0x1b
1f802148:	8fd9                	or	a5,a5,a4
1f80214a:	c61c                	sw	a5,8(a2)
1f80214c:	200017b7          	lui	a5,0x20001
1f802150:	0307d703          	lhu	a4,48(a5) # 20001030 <rf_tgt_freq>
1f802154:	67c1                	lui	a5,0x10
1f802156:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1f802158:	20f70b63          	beq	a4,a5,1f80236e <otp_per_chip_calib+0x2b0>
1f80215c:	42002437          	lui	s0,0x42002
1f802160:	4044                	lw	s1,4(s0)
1f802162:	445c                	lw	a5,12(s0)
1f802164:	1007e793          	ori	a5,a5,256
1f802168:	c45c                	sw	a5,12(s0)
1f80216a:	405c                	lw	a5,4(s0)
1f80216c:	01c7e793          	ori	a5,a5,28
1f802170:	c05c                	sw	a5,4(s0)
1f802172:	405c                	lw	a5,4(s0)
1f802174:	2007e793          	ori	a5,a5,512
1f802178:	c05c                	sw	a5,4(s0)
1f80217a:	441c                	lw	a5,8(s0)
1f80217c:	87f7f793          	andi	a5,a5,-1921
1f802180:	2807e793          	ori	a5,a5,640
1f802184:	c41c                	sw	a5,8(s0)
1f802186:	3541                	jal	1f802006 <omw_clkcal_poll_corner>
1f802188:	445c                	lw	a5,12(s0)
1f80218a:	eff7f793          	andi	a5,a5,-257
1f80218e:	c45c                	sw	a5,12(s0)
1f802190:	c044                	sw	s1,4(s0)
1f802192:	200017b7          	lui	a5,0x20001
1f802196:	0307d783          	lhu	a5,48(a5) # 20001030 <rf_tgt_freq>
1f80219a:	0003b6b7          	lui	a3,0x3b
1f80219e:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
1f8021a2:	02a6e733          	rem	a4,a3,a0
1f8021a6:	01f55613          	srli	a2,a0,0x1f
1f8021aa:	962a                	add	a2,a2,a0
1f8021ac:	8605                	srai	a2,a2,0x1
1f8021ae:	00c72733          	slt	a4,a4,a2
1f8021b2:	00174713          	xori	a4,a4,1
1f8021b6:	02a6c6b3          	div	a3,a3,a0
1f8021ba:	9736                	add	a4,a4,a3
1f8021bc:	40e78533          	sub	a0,a5,a4
1f8021c0:	46e1                	li	a3,24
1f8021c2:	02d54633          	div	a2,a0,a3
1f8021c6:	41f55593          	srai	a1,a0,0x1f
1f8021ca:	00a5c733          	xor	a4,a1,a0
1f8021ce:	8f0d                	sub	a4,a4,a1
1f8021d0:	02d76733          	rem	a4,a4,a3
1f8021d4:	46ad                	li	a3,11
1f8021d6:	4781                	li	a5,0
1f8021d8:	00e6d463          	bge	a3,a4,1f8021e0 <otp_per_chip_calib+0x122>
1f8021dc:	0015e793          	ori	a5,a1,1
1f8021e0:	963e                	add	a2,a2,a5
1f8021e2:	0ff67793          	zext.b	a5,a2
1f8021e6:	00578713          	addi	a4,a5,5
1f8021ea:	0ff77713          	zext.b	a4,a4
1f8021ee:	0f000593          	li	a1,240
1f8021f2:	4681                	li	a3,0
1f8021f4:	00e5e963          	bltu	a1,a4,1f802206 <otp_per_chip_calib+0x148>
1f8021f8:	86ba                	mv	a3,a4
1f8021fa:	45bd                	li	a1,15
1f8021fc:	00e5f363          	bgeu	a1,a4,1f802202 <otp_per_chip_calib+0x144>
1f802200:	46bd                	li	a3,15
1f802202:	0ff6f693          	zext.b	a3,a3
1f802206:	20001737          	lui	a4,0x20001
1f80220a:	02d707a3          	sb	a3,47(a4) # 2000102f <rf_rg_ldo_sx_vc>
1f80220e:	00260713          	addi	a4,a2,2 # 42002002 <__StackTop+0x21ffe002>
1f802212:	0706                	slli	a4,a4,0x1
1f802214:	0ff77713          	zext.b	a4,a4
1f802218:	0f000593          	li	a1,240
1f80221c:	4681                	li	a3,0
1f80221e:	00e5e963          	bltu	a1,a4,1f802230 <otp_per_chip_calib+0x172>
1f802222:	86ba                	mv	a3,a4
1f802224:	45fd                	li	a1,31
1f802226:	00e5f363          	bgeu	a1,a4,1f80222c <otp_per_chip_calib+0x16e>
1f80222a:	46fd                	li	a3,31
1f80222c:	0ff6f693          	zext.b	a3,a3
1f802230:	20001737          	lui	a4,0x20001
1f802234:	02d706a3          	sb	a3,45(a4) # 2000102d <rf_aon_dig_core_vc>
1f802238:	0786                	slli	a5,a5,0x1
1f80223a:	0795                	addi	a5,a5,5
1f80223c:	20001737          	lui	a4,0x20001
1f802240:	02f705a3          	sb	a5,43(a4) # 2000102b <rf_aon_adda_vc>
1f802244:	00860793          	addi	a5,a2,8
1f802248:	0786                	slli	a5,a5,0x1
1f80224a:	20001737          	lui	a4,0x20001
1f80224e:	02f70623          	sb	a5,44(a4) # 2000102c <rf_aon_adda_vc_tx>
1f802252:	200017b7          	lui	a5,0x20001
1f802256:	02e7c703          	lbu	a4,46(a5) # 2000102e <rf_bg_vtrim>
1f80225a:	8b3d                	andi	a4,a4,15
1f80225c:	00261793          	slli	a5,a2,0x2
1f802260:	40f607b3          	sub	a5,a2,a5
1f802264:	078e                	slli	a5,a5,0x3
1f802266:	97aa                	add	a5,a5,a0
1f802268:	4699                	li	a3,6
1f80226a:	02d7c6b3          	div	a3,a5,a3
1f80226e:	1007c763          	bltz	a5,1f80237c <otp_per_chip_calib+0x2be>
1f802272:	4619                	li	a2,6
1f802274:	02c7e7b3          	rem	a5,a5,a2
1f802278:	0037a793          	slti	a5,a5,3
1f80227c:	0017c793          	xori	a5,a5,1
1f802280:	97b6                	add	a5,a5,a3
1f802282:	973e                	add	a4,a4,a5
1f802284:	46bd                	li	a3,15
1f802286:	00e6d363          	bge	a3,a4,1f80228c <otp_per_chip_calib+0x1ce>
1f80228a:	473d                	li	a4,15
1f80228c:	fff74693          	not	a3,a4
1f802290:	86fd                	srai	a3,a3,0x1f
1f802292:	8f75                	and	a4,a4,a3
1f802294:	200016b7          	lui	a3,0x20001
1f802298:	02e68723          	sb	a4,46(a3) # 2000102e <rf_bg_vtrim>
1f80229c:	20001737          	lui	a4,0x20001
1f8022a0:	02a74703          	lbu	a4,42(a4) # 2000102a <aon_rg_bg_vref_trim>
1f8022a4:	0ff00693          	li	a3,255
1f8022a8:	10d70363          	beq	a4,a3,1f8023ae <otp_per_chip_calib+0x2f0>
1f8022ac:	8b3d                	andi	a4,a4,15
1f8022ae:	469d                	li	a3,7
1f8022b0:	00e6d363          	bge	a3,a4,1f8022b6 <otp_per_chip_calib+0x1f8>
1f8022b4:	1741                	addi	a4,a4,-16
1f8022b6:	97ba                	add	a5,a5,a4
1f8022b8:	5761                	li	a4,-8
1f8022ba:	0ce7cd63          	blt	a5,a4,1f802394 <otp_per_chip_calib+0x2d6>
1f8022be:	471d                	li	a4,7
1f8022c0:	0ef74563          	blt	a4,a5,1f8023aa <otp_per_chip_calib+0x2ec>
1f8022c4:	0c07da63          	bgez	a5,1f802398 <otp_per_chip_calib+0x2da>
1f8022c8:	a0f9                	j	1f802396 <otp_per_chip_calib+0x2d8>
1f8022ca:	36700693          	li	a3,871
1f8022ce:	00e6e863          	bltu	a3,a4,1f8022de <otp_per_chip_calib+0x220>
1f8022d2:	20001737          	lui	a4,0x20001
1f8022d6:	4689                	li	a3,2
1f8022d8:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f8022dc:	bd91                	j	1f802130 <otp_per_chip_calib+0x72>
1f8022de:	3d100693          	li	a3,977
1f8022e2:	00e6e863          	bltu	a3,a4,1f8022f2 <otp_per_chip_calib+0x234>
1f8022e6:	20001737          	lui	a4,0x20001
1f8022ea:	4685                	li	a3,1
1f8022ec:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f8022f0:	b581                	j	1f802130 <otp_per_chip_calib+0x72>
1f8022f2:	44800693          	li	a3,1096
1f8022f6:	00e6e763          	bltu	a3,a4,1f802304 <otp_per_chip_calib+0x246>
1f8022fa:	20001737          	lui	a4,0x20001
1f8022fe:	02070923          	sb	zero,50(a4) # 20001032 <rf_tx_power_offset>
1f802302:	b53d                	j	1f802130 <otp_per_chip_calib+0x72>
1f802304:	4ce00693          	li	a3,1230
1f802308:	00e6e863          	bltu	a3,a4,1f802318 <otp_per_chip_calib+0x25a>
1f80230c:	20001737          	lui	a4,0x20001
1f802310:	56fd                	li	a3,-1
1f802312:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f802316:	bd29                	j	1f802130 <otp_per_chip_calib+0x72>
1f802318:	56500693          	li	a3,1381
1f80231c:	00e6e863          	bltu	a3,a4,1f80232c <otp_per_chip_calib+0x26e>
1f802320:	20001737          	lui	a4,0x20001
1f802324:	56f9                	li	a3,-2
1f802326:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f80232a:	b519                	j	1f802130 <otp_per_chip_calib+0x72>
1f80232c:	60d00693          	li	a3,1549
1f802330:	00e6e863          	bltu	a3,a4,1f802340 <otp_per_chip_calib+0x282>
1f802334:	20001737          	lui	a4,0x20001
1f802338:	56f5                	li	a3,-3
1f80233a:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f80233e:	bbcd                	j	1f802130 <otp_per_chip_calib+0x72>
1f802340:	20001737          	lui	a4,0x20001
1f802344:	56f5                	li	a3,-3
1f802346:	02d70923          	sb	a3,50(a4) # 20001032 <rf_tx_power_offset>
1f80234a:	b3dd                	j	1f802130 <otp_per_chip_calib+0x72>
1f80234c:	200017b7          	lui	a5,0x20001
1f802350:	4731                	li	a4,12
1f802352:	02e78723          	sb	a4,46(a5) # 2000102e <rf_bg_vtrim>
1f802356:	420026b7          	lui	a3,0x42002
1f80235a:	469c                	lw	a5,8(a3)
1f80235c:	88000737          	lui	a4,0x88000
1f802360:	177d                	addi	a4,a4,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f802362:	8ff9                	and	a5,a5,a4
1f802364:	60000737          	lui	a4,0x60000
1f802368:	8fd9                	or	a5,a5,a4
1f80236a:	c69c                	sw	a5,8(a3)
1f80236c:	b3c5                	j	1f80214c <otp_per_chip_calib+0x8e>
1f80236e:	200017b7          	lui	a5,0x20001
1f802372:	12c00713          	li	a4,300
1f802376:	02e79823          	sh	a4,48(a5) # 20001030 <rf_tgt_freq>
1f80237a:	b3cd                	j	1f80215c <otp_per_chip_calib+0x9e>
1f80237c:	00161793          	slli	a5,a2,0x1
1f802380:	97b2                	add	a5,a5,a2
1f802382:	078e                	slli	a5,a5,0x3
1f802384:	8f89                	sub	a5,a5,a0
1f802386:	4619                	li	a2,6
1f802388:	02c7e7b3          	rem	a5,a5,a2
1f80238c:	0037a793          	slti	a5,a5,3
1f802390:	17fd                	addi	a5,a5,-1
1f802392:	b5fd                	j	1f802280 <otp_per_chip_calib+0x1c2>
1f802394:	57e1                	li	a5,-8
1f802396:	07c1                	addi	a5,a5,16
1f802398:	20001737          	lui	a4,0x20001
1f80239c:	02f70523          	sb	a5,42(a4) # 2000102a <aon_rg_bg_vref_trim>
1f8023a0:	40a2                	lw	ra,8(sp)
1f8023a2:	4412                	lw	s0,4(sp)
1f8023a4:	4482                	lw	s1,0(sp)
1f8023a6:	0131                	addi	sp,sp,12
1f8023a8:	8082                	ret
1f8023aa:	479d                	li	a5,7
1f8023ac:	b7f5                	j	1f802398 <otp_per_chip_calib+0x2da>
1f8023ae:	200017b7          	lui	a5,0x20001
1f8023b2:	02078523          	sb	zero,42(a5) # 2000102a <aon_rg_bg_vref_trim>
1f8023b6:	b7ed                	j	1f8023a0 <otp_per_chip_calib+0x2e2>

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
1f80249a:	3a61                	jal	1f801e32 <rf_dcoc_calib_iq_bq+0x6>
1f80249c:	0020                	addi	s0,sp,8
1f80249e:	0000                	unimp
1f8024a0:	3025                	jal	1f801cc8 <start_adc_cap+0x10>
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
1f8024dc:	0c9a                	slli	s9,s9,0x6
1f8024de:	1f80                	addi	s0,sp,1008
1f8024e0:	0ca8                	addi	a0,sp,600
1f8024e2:	1f80                	addi	s0,sp,1008
1f8024e4:	0ca8                	addi	a0,sp,600
1f8024e6:	1f80                	addi	s0,sp,1008
1f8024e8:	0ca8                	addi	a0,sp,600
1f8024ea:	1f80                	addi	s0,sp,1008
1f8024ec:	0ca8                	addi	a0,sp,600
1f8024ee:	1f80                	addi	s0,sp,1008
1f8024f0:	0ca8                	addi	a0,sp,600
1f8024f2:	1f80                	addi	s0,sp,1008
1f8024f4:	0ca8                	addi	a0,sp,600
1f8024f6:	1f80                	addi	s0,sp,1008
1f8024f8:	0ca8                	addi	a0,sp,600
1f8024fa:	1f80                	addi	s0,sp,1008
1f8024fc:	0ca8                	addi	a0,sp,600
1f8024fe:	1f80                	addi	s0,sp,1008
1f802500:	0ca8                	addi	a0,sp,600
1f802502:	1f80                	addi	s0,sp,1008
1f802504:	0ca8                	addi	a0,sp,600
1f802506:	1f80                	addi	s0,sp,1008
1f802508:	0a9e                	slli	s5,s5,0x7
1f80250a:	1f80                	addi	s0,sp,1008
1f80250c:	0a9e                	slli	s5,s5,0x7
1f80250e:	1f80                	addi	s0,sp,1008
1f802510:	0a9e                	slli	s5,s5,0x7
1f802512:	1f80                	addi	s0,sp,1008
1f802514:	0a9e                	slli	s5,s5,0x7
1f802516:	1f80                	addi	s0,sp,1008
1f802518:	0a9e                	slli	s5,s5,0x7
1f80251a:	1f80                	addi	s0,sp,1008
1f80251c:	0a9e                	slli	s5,s5,0x7
1f80251e:	1f80                	addi	s0,sp,1008
1f802520:	0a9e                	slli	s5,s5,0x7
1f802522:	1f80                	addi	s0,sp,1008
1f802524:	0a9e                	slli	s5,s5,0x7
1f802526:	1f80                	addi	s0,sp,1008
1f802528:	0a9e                	slli	s5,s5,0x7
1f80252a:	1f80                	addi	s0,sp,1008
1f80252c:	0a9e                	slli	s5,s5,0x7
1f80252e:	1f80                	addi	s0,sp,1008
1f802530:	0ca8                	addi	a0,sp,600
1f802532:	1f80                	addi	s0,sp,1008
1f802534:	0ca8                	addi	a0,sp,600
1f802536:	1f80                	addi	s0,sp,1008
1f802538:	0ca8                	addi	a0,sp,600
1f80253a:	1f80                	addi	s0,sp,1008
1f80253c:	0ca8                	addi	a0,sp,600
1f80253e:	1f80                	addi	s0,sp,1008
1f802540:	0ca8                	addi	a0,sp,600
1f802542:	1f80                	addi	s0,sp,1008
1f802544:	0ca8                	addi	a0,sp,600
1f802546:	1f80                	addi	s0,sp,1008
1f802548:	0ca8                	addi	a0,sp,600
1f80254a:	1f80                	addi	s0,sp,1008
1f80254c:	0ca8                	addi	a0,sp,600
1f80254e:	1f80                	addi	s0,sp,1008
1f802550:	0ca8                	addi	a0,sp,600
1f802552:	1f80                	addi	s0,sp,1008
1f802554:	0ca8                	addi	a0,sp,600
1f802556:	1f80                	addi	s0,sp,1008
1f802558:	0ca8                	addi	a0,sp,600
1f80255a:	1f80                	addi	s0,sp,1008
1f80255c:	0ca8                	addi	a0,sp,600
1f80255e:	1f80                	addi	s0,sp,1008
1f802560:	0ca8                	addi	a0,sp,600
1f802562:	1f80                	addi	s0,sp,1008
1f802564:	0ca8                	addi	a0,sp,600
1f802566:	1f80                	addi	s0,sp,1008
1f802568:	0ca8                	addi	a0,sp,600
1f80256a:	1f80                	addi	s0,sp,1008
1f80256c:	0ca8                	addi	a0,sp,600
1f80256e:	1f80                	addi	s0,sp,1008
1f802570:	0ca8                	addi	a0,sp,600
1f802572:	1f80                	addi	s0,sp,1008
1f802574:	0ca8                	addi	a0,sp,600
1f802576:	1f80                	addi	s0,sp,1008
1f802578:	0ca8                	addi	a0,sp,600
1f80257a:	1f80                	addi	s0,sp,1008
1f80257c:	0ca8                	addi	a0,sp,600
1f80257e:	1f80                	addi	s0,sp,1008
1f802580:	0ca8                	addi	a0,sp,600
1f802582:	1f80                	addi	s0,sp,1008
1f802584:	0ca8                	addi	a0,sp,600
1f802586:	1f80                	addi	s0,sp,1008
1f802588:	0ca8                	addi	a0,sp,600
1f80258a:	1f80                	addi	s0,sp,1008
1f80258c:	0ca8                	addi	a0,sp,600
1f80258e:	1f80                	addi	s0,sp,1008
1f802590:	0ca8                	addi	a0,sp,600
1f802592:	1f80                	addi	s0,sp,1008
1f802594:	0ca8                	addi	a0,sp,600
1f802596:	1f80                	addi	s0,sp,1008
1f802598:	0ca8                	addi	a0,sp,600
1f80259a:	1f80                	addi	s0,sp,1008
1f80259c:	0ca8                	addi	a0,sp,600
1f80259e:	1f80                	addi	s0,sp,1008
1f8025a0:	0ca8                	addi	a0,sp,600
1f8025a2:	1f80                	addi	s0,sp,1008
1f8025a4:	0ca8                	addi	a0,sp,600
1f8025a6:	1f80                	addi	s0,sp,1008
1f8025a8:	0b96                	slli	s7,s7,0x5
1f8025aa:	1f80                	addi	s0,sp,1008
1f8025ac:	0ca8                	addi	a0,sp,600
1f8025ae:	1f80                	addi	s0,sp,1008
1f8025b0:	0ca8                	addi	a0,sp,600
1f8025b2:	1f80                	addi	s0,sp,1008
1f8025b4:	0ca8                	addi	a0,sp,600
1f8025b6:	1f80                	addi	s0,sp,1008
1f8025b8:	0ca8                	addi	a0,sp,600
1f8025ba:	1f80                	addi	s0,sp,1008
1f8025bc:	0ca8                	addi	a0,sp,600
1f8025be:	1f80                	addi	s0,sp,1008
1f8025c0:	0ca8                	addi	a0,sp,600
1f8025c2:	1f80                	addi	s0,sp,1008
1f8025c4:	0ca8                	addi	a0,sp,600
1f8025c6:	1f80                	addi	s0,sp,1008
1f8025c8:	0ca8                	addi	a0,sp,600
1f8025ca:	1f80                	addi	s0,sp,1008
1f8025cc:	0ca8                	addi	a0,sp,600
1f8025ce:	1f80                	addi	s0,sp,1008
1f8025d0:	0ca8                	addi	a0,sp,600
1f8025d2:	1f80                	addi	s0,sp,1008
1f8025d4:	0ac0                	addi	s0,sp,340
1f8025d6:	1f80                	addi	s0,sp,1008
1f8025d8:	0adc                	addi	a5,sp,340
1f8025da:	1f80                	addi	s0,sp,1008
1f8025dc:	0ca8                	addi	a0,sp,600
1f8025de:	1f80                	addi	s0,sp,1008
1f8025e0:	0ca8                	addi	a0,sp,600
1f8025e2:	1f80                	addi	s0,sp,1008
1f8025e4:	0ca8                	addi	a0,sp,600
1f8025e6:	1f80                	addi	s0,sp,1008
1f8025e8:	0ca8                	addi	a0,sp,600
1f8025ea:	1f80                	addi	s0,sp,1008
1f8025ec:	0ca8                	addi	a0,sp,600
1f8025ee:	1f80                	addi	s0,sp,1008
1f8025f0:	0ca8                	addi	a0,sp,600
1f8025f2:	1f80                	addi	s0,sp,1008
1f8025f4:	0ca8                	addi	a0,sp,600
1f8025f6:	1f80                	addi	s0,sp,1008
1f8025f8:	0ab6                	slli	s5,s5,0xd
1f8025fa:	1f80                	addi	s0,sp,1008
1f8025fc:	0ca8                	addi	a0,sp,600
1f8025fe:	1f80                	addi	s0,sp,1008
1f802600:	0ca8                	addi	a0,sp,600
1f802602:	1f80                	addi	s0,sp,1008
1f802604:	0ca8                	addi	a0,sp,600
1f802606:	1f80                	addi	s0,sp,1008
1f802608:	0baa                	slli	s7,s7,0xa
1f80260a:	1f80                	addi	s0,sp,1008
1f80260c:	0ca8                	addi	a0,sp,600
1f80260e:	1f80                	addi	s0,sp,1008
1f802610:	0ca8                	addi	a0,sp,600
1f802612:	1f80                	addi	s0,sp,1008
1f802614:	0b08                	addi	a0,sp,400
1f802616:	1f80                	addi	s0,sp,1008
1f802618:	0ca8                	addi	a0,sp,600
1f80261a:	1f80                	addi	s0,sp,1008
1f80261c:	0b62                	slli	s6,s6,0x18
1f80261e:	1f80                	addi	s0,sp,1008
1f802620:	0ca8                	addi	a0,sp,600
1f802622:	1f80                	addi	s0,sp,1008
1f802624:	0ca8                	addi	a0,sp,600
1f802626:	1f80                	addi	s0,sp,1008
1f802628:	0baa                	slli	s7,s7,0xa
1f80262a:	1f80                	addi	s0,sp,1008
1f80262c:	0ca8                	addi	a0,sp,600
1f80262e:	1f80                	addi	s0,sp,1008
1f802630:	0adc                	addi	a5,sp,340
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
2000000c:	11d6 1f80 0000 0000 0000 0000 0000 0000     ................
2000001c:	11d6 1f80 0000 0000 0000 0000 0000 0000     ................
2000002c:	11d6 1f80 0000 0000 0000 0000 0000 0000     ................
2000003c:	0000 0000 11d6 1f80 11d6 1f80 0574 2000     ............t.. 
2000004c:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
2000005c:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
2000006c:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
2000007c:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
2000008c:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
2000009c:	11d6 1f80 1118 1f80 11d6 1f80 11d6 1f80     ................
200000ac:	11d6 1f80 11d6 1f80 11d6 1f80 11d6 1f80     ................
200000bc:	11d6 1f80                                   ....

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
200006e8:	f4c080e7          	jalr	-180(ra) # 1f801630 <omw_svc_24g_sync_end>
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
200007ea:	e46080e7          	jalr	-442(ra) # 1f80162c <omw_svc_24g_rx_end>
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
20000822:	e10080e7          	jalr	-496(ra) # 1f80162e <omw_svc_24g_tx_end>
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
