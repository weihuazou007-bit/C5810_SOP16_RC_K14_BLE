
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
1f800024:	66050513          	addi	a0,a0,1632 # 20000680 <trap_handler>
1f800028:	00356513          	ori	a0,a0,3
1f80002c:	30551073          	csrw	mtvec,a0
1f800030:	00800517          	auipc	a0,0x800
1f800034:	fd050513          	addi	a0,a0,-48 # 20000000 <__VECTOR_TABLE>
1f800038:	30751073          	csrw	mtvt,a0
1f80003c:	00804117          	auipc	sp,0x804
1f800040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
1f800044:	34011073          	csrw	mscratch,sp
1f800048:	360010ef          	jal	1f8013a8 <sys_entry>

1f80004c <__exit>:
1f80004c:	a001                	j	1f80004c <__exit>

1f80004e <Get_Rolling_Code>:
#define ROLLING_CODE_ADDR 0x1F803F10
uint8_t Tx_Rolling_Code[8] = {0};
void Get_Rolling_Code(void)
{
    uint8_t sRolling_Code[8] = {0};
    uint32_t sRolling_sum = REG_RD(ROLLING_CODE_ADDR);
1f80004e:	1f8047b7          	lui	a5,0x1f804
1f800052:	f107a683          	lw	a3,-240(a5) # 1f803f10 <__etext+0x1840>
    sRolling_Code[0] = (sRolling_sum >> 0);
    sRolling_Code[1] = (sRolling_sum >> 8);
    sRolling_Code[2] = (sRolling_sum >> 16);
    sRolling_Code[3] = (sRolling_sum >> 24);
    sRolling_sum = REG_RD(ROLLING_CODE_ADDR + 4);
1f800056:	f147a703          	lw	a4,-236(a5)
    sRolling_Code[4] = (sRolling_sum >> 0);
    sRolling_Code[5] = (sRolling_sum >> 8);
    sRolling_Code[6] = (sRolling_sum >> 16);
    sRolling_Code[7] = (sRolling_sum >> 24);

    memcpy(Tx_Rolling_Code, sRolling_Code, 8);
1f80005a:	200017b7          	lui	a5,0x20001
    sRolling_Code[0] = (sRolling_sum >> 0);
1f80005e:	22d78c23          	sb	a3,568(a5) # 20001238 <Tx_Rolling_Code>
    memcpy(Tx_Rolling_Code, sRolling_Code, 8);
1f800062:	23878793          	addi	a5,a5,568
    sRolling_Code[1] = (sRolling_sum >> 8);
1f800066:	0086d613          	srli	a2,a3,0x8
1f80006a:	00c780a3          	sb	a2,1(a5)
    sRolling_Code[2] = (sRolling_sum >> 16);
1f80006e:	0106d613          	srli	a2,a3,0x10
1f800072:	00c78123          	sb	a2,2(a5)
    sRolling_Code[3] = (sRolling_sum >> 24);
1f800076:	82e1                	srli	a3,a3,0x18
1f800078:	00d781a3          	sb	a3,3(a5)
    sRolling_Code[4] = (sRolling_sum >> 0);
1f80007c:	00e78223          	sb	a4,4(a5)
    sRolling_Code[5] = (sRolling_sum >> 8);
1f800080:	00875693          	srli	a3,a4,0x8
1f800084:	00d782a3          	sb	a3,5(a5)
    sRolling_Code[6] = (sRolling_sum >> 16);
1f800088:	01075693          	srli	a3,a4,0x10
1f80008c:	00d78323          	sb	a3,6(a5)
    sRolling_Code[7] = (sRolling_sum >> 24);
1f800090:	8361                	srli	a4,a4,0x18
1f800092:	00e783a3          	sb	a4,7(a5)
}
1f800096:	8082                	ret

1f800098 <app_check_sum>:



//CRC: 1 byte
uint8_t app_check_sum(uint8_t *buf, int len) // 获取校验和
{
1f800098:	86aa                	mv	a3,a0
    uint8_t i;
    uint8_t sum = 0;

    for (i = 0; i < len; i++)
1f80009a:	02b05163          	blez	a1,1f8000bc <app_check_sum+0x24>
    uint8_t sum = 0;
1f80009e:	4501                	li	a0,0
    for (i = 0; i < len; i++)
1f8000a0:	4781                	li	a5,0
    {
        sum += buf[i]; // sum=sum+buf[i];
1f8000a2:	00f68733          	add	a4,a3,a5
1f8000a6:	00074703          	lbu	a4,0(a4)
1f8000aa:	953a                	add	a0,a0,a4
1f8000ac:	0ff57513          	zext.b	a0,a0
    for (i = 0; i < len; i++)
1f8000b0:	0785                	addi	a5,a5,1
1f8000b2:	0ff7f793          	zext.b	a5,a5
1f8000b6:	feb7c6e3          	blt	a5,a1,1f8000a2 <app_check_sum+0xa>
1f8000ba:	8082                	ret
    uint8_t sum = 0;
1f8000bc:	4501                	li	a0,0
    }
    return (sum);
}
1f8000be:	8082                	ret

1f8000c0 <app_tx_packet_fixed_frames>:

    return 0; //not wakeup fully
}
void app_tx_packet_fixed_frames(void)
{
    g_app_rf_pkt_buf[2] = Tx_Rolling_Code[5];
1f8000c0:	200007b7          	lui	a5,0x20000
1f8000c4:	0c078793          	addi	a5,a5,192 # 200000c0 <g_app_rf_pkt_buf>
1f8000c8:	20001737          	lui	a4,0x20001
1f8000cc:	23870713          	addi	a4,a4,568 # 20001238 <Tx_Rolling_Code>
1f8000d0:	00574683          	lbu	a3,5(a4)
1f8000d4:	00d78123          	sb	a3,2(a5)
    g_app_rf_pkt_buf[3] = Tx_Rolling_Code[4];
1f8000d8:	00474683          	lbu	a3,4(a4)
1f8000dc:	00d781a3          	sb	a3,3(a5)
    g_app_rf_pkt_buf[4] = Tx_Rolling_Code[3];
1f8000e0:	00374583          	lbu	a1,3(a4)
1f8000e4:	00b78223          	sb	a1,4(a5)
    g_app_rf_pkt_buf[5] = Tx_Rolling_Code[2];
1f8000e8:	00274603          	lbu	a2,2(a4)
1f8000ec:	00c782a3          	sb	a2,5(a5)
    g_app_rf_pkt_buf[6] = Tx_Rolling_Code[1];
1f8000f0:	00174683          	lbu	a3,1(a4)
1f8000f4:	00d78323          	sb	a3,6(a5)
    g_app_rf_pkt_buf[7] = Tx_Rolling_Code[0];
1f8000f8:	00074703          	lbu	a4,0(a4)
1f8000fc:	00e783a3          	sb	a4,7(a5)

    g_app_rf_pkt_buf[RF_PKT_ID_HEADER1] = APP_PKT_HEADER1;
1f800100:	05500513          	li	a0,85
1f800104:	00a786a3          	sb	a0,13(a5)
    g_app_rf_pkt_buf[RF_PKT_ID_HEADER2] = APP_PKT_HEADER2;
1f800108:	faa00513          	li	a0,-86
1f80010c:	00a78723          	sb	a0,14(a5)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR3] =  Tx_Rolling_Code[3];
1f800110:	00b787a3          	sb	a1,15(a5)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR2] =  Tx_Rolling_Code[2];
1f800114:	00c78823          	sb	a2,16(a5)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR1] =  Tx_Rolling_Code[1];
1f800118:	00d788a3          	sb	a3,17(a5)
    g_app_rf_pkt_buf[RF_PKT_ID_ADDR0] =  Tx_Rolling_Code[0];
1f80011c:	00e78923          	sb	a4,18(a5)
}
1f800120:	8082                	ret

1f800122 <test_tx_packet>:

void test_tx_packet(void)
{
1f800122:	1161                	addi	sp,sp,-8
1f800124:	c206                	sw	ra,4(sp)
1f800126:	c022                	sw	s0,0(sp)
    app_tx_packet_fixed_frames();
1f800128:	3f61                	jal	1f8000c0 <app_tx_packet_fixed_frames>
    switch (g_key_scan_value.value)
1f80012a:	200017b7          	lui	a5,0x20001
1f80012e:	2447a783          	lw	a5,580(a5) # 20001244 <g_key_scan_value>
1f800132:	08000713          	li	a4,128
1f800136:	3ee78963          	beq	a5,a4,1f800528 <test_tx_packet+0x406>
1f80013a:	06f76563          	bltu	a4,a5,1f8001a4 <test_tx_packet+0x82>
1f80013e:	02000713          	li	a4,32
1f800142:	00f76e63          	bltu	a4,a5,1f80015e <test_tx_packet+0x3c>
1f800146:	14078563          	beqz	a5,1f800290 <test_tx_packet+0x16e>
1f80014a:	14f76363          	bltu	a4,a5,1f800290 <test_tx_packet+0x16e>
1f80014e:	078a                	slli	a5,a5,0x2
1f800150:	1f802737          	lui	a4,0x1f802
1f800154:	57470713          	addi	a4,a4,1396 # 1f802574 <memset+0x14>
1f800158:	97ba                	add	a5,a5,a4
1f80015a:	439c                	lw	a5,0(a5)
1f80015c:	8782                	jr	a5
1f80015e:	04000713          	li	a4,64
1f800162:	12e79763          	bne	a5,a4,1f800290 <test_tx_packet+0x16e>
            g_app_seq_num++;
        }
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S7://组1开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1对码键值
1f800166:	200017b7          	lui	a5,0x20001
1f80016a:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80016e:	09500713          	li	a4,149
1f800172:	32f77c63          	bgeu	a4,a5,1f8004aa <test_tx_packet+0x388>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_MATCH_ID;
1f800176:	200007b7          	lui	a5,0x20000
1f80017a:	fc600713          	li	a4,-58
1f80017e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800182:	20001737          	lui	a4,0x20001
1f800186:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80018a:	0785                	addi	a5,a5,1
1f80018c:	22f70823          	sb	a5,560(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_1;//组1开
1f800190:	4785                	li	a5,1
1f800192:	20001737          	lui	a4,0x20001
1f800196:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80019a:	20000737          	lui	a4,0x20000
1f80019e:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8001a2:	a0fd                	j	1f800290 <test_tx_packet+0x16e>
    switch (g_key_scan_value.value)
1f8001a4:	80078713          	addi	a4,a5,-2048
1f8001a8:	32070163          	beqz	a4,1f8004ca <test_tx_packet+0x3a8>
1f8001ac:	6705                	lui	a4,0x1
1f8001ae:	80070713          	addi	a4,a4,-2048 # 800 <__STACK_SIZE+0x500>
1f8001b2:	04f76d63          	bltu	a4,a5,1f80020c <test_tx_packet+0xea>
1f8001b6:	20000713          	li	a4,512
1f8001ba:	46e78563          	beq	a5,a4,1f800624 <test_tx_packet+0x502>
1f8001be:	40000713          	li	a4,1024
1f8001c2:	4ce78063          	beq	a5,a4,1f800682 <test_tx_packet+0x560>
1f8001c6:	10000713          	li	a4,256
1f8001ca:	0ce79363          	bne	a5,a4,1f800290 <test_tx_packet+0x16e>
        }
        group_temp = LED_CMD_GROUP_2;//组2关
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
        break;
    case KEY_S9://组3开
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3对码键值
1f8001ce:	200017b7          	lui	a5,0x20001
1f8001d2:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f8001d6:	09500713          	li	a4,149
1f8001da:	40f77563          	bgeu	a4,a5,1f8005e4 <test_tx_packet+0x4c2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_MATCH_ID;
1f8001de:	200007b7          	lui	a5,0x20000
1f8001e2:	fca00713          	li	a4,-54
1f8001e6:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8001ea:	20001737          	lui	a4,0x20001
1f8001ee:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8001f2:	0785                	addi	a5,a5,1
1f8001f4:	22f70823          	sb	a5,560(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
            g_app_seq_num++;
        }   
        group_temp = LED_CMD_GROUP_3;//组3开
1f8001f8:	478d                	li	a5,3
1f8001fa:	20001737          	lui	a4,0x20001
1f8001fe:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800202:	20000737          	lui	a4,0x20000
1f800206:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80020a:	a059                	j	1f800290 <test_tx_packet+0x16e>
    switch (g_key_scan_value.value)
1f80020c:	6705                	lui	a4,0x1
1f80020e:	36e78c63          	beq	a5,a4,1f800586 <test_tx_packet+0x464>
1f800212:	6709                	lui	a4,0x2
1f800214:	06e79e63          	bne	a5,a4,1f800290 <test_tx_packet+0x16e>
    case KEY_S14://组3关
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组3清码键值
1f800218:	200017b7          	lui	a5,0x20001
1f80021c:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f800220:	09500713          	li	a4,149
1f800224:	3ef77063          	bgeu	a4,a5,1f800604 <test_tx_packet+0x4e2>
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_CLEAR_ID;
1f800228:	200007b7          	lui	a5,0x20000
1f80022c:	fcb00713          	li	a4,-53
1f800230:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800234:	20001737          	lui	a4,0x20001
1f800238:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80023c:	0785                	addi	a5,a5,1
1f80023e:	22f70823          	sb	a5,560(a4)
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
        {
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
            g_app_seq_num++;
        }
        group_temp = LED_CMD_GROUP_3;//组3关
1f800242:	478d                	li	a5,3
1f800244:	20001737          	lui	a4,0x20001
1f800248:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80024c:	20000737          	lui	a4,0x20000
1f800250:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800254:	a835                	j	1f800290 <test_tx_packet+0x16e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) // 20ms*150=3s-对码键值
1f800256:	200017b7          	lui	a5,0x20001
1f80025a:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80025e:	09500713          	li	a4,149
1f800262:	06f77063          	bgeu	a4,a5,1f8002c2 <test_tx_packet+0x1a0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_MATCH_ID;
1f800266:	200007b7          	lui	a5,0x20000
1f80026a:	fc000713          	li	a4,-64
1f80026e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800272:	20001737          	lui	a4,0x20001
1f800276:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80027a:	0785                	addi	a5,a5,1
1f80027c:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_ALL;//总开的组号控制
1f800280:	200017b7          	lui	a5,0x20001
1f800284:	220788a3          	sb	zero,561(a5) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800288:	200007b7          	lui	a5,0x20000
1f80028c:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;

    default:
        break;
    }
    g_app_rf_pkt_buf[RF_PKT_ID_CNT] = g_key_scan_value.pressed_cnt; // 按键按下次数
1f800290:	20000437          	lui	s0,0x20000
1f800294:	0c040413          	addi	s0,s0,192 # 200000c0 <g_app_rf_pkt_buf>
1f800298:	200017b7          	lui	a5,0x20001
1f80029c:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f8002a0:	00f40aa3          	sb	a5,21(s0)
    g_app_rf_pkt_buf[RF_PKT_ID_KEY_SEQ] = g_app_seq_num; // 按键序列号
1f8002a4:	200017b7          	lui	a5,0x20001
1f8002a8:	2307c783          	lbu	a5,560(a5) # 20001230 <g_app_seq_num>
1f8002ac:	00f40b23          	sb	a5,22(s0)
    //计算校验和
    g_app_rf_pkt_buf[RF_PKT_ID_CHKSUM] = app_check_sum(g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf) - 1);
1f8002b0:	45dd                	li	a1,23
1f8002b2:	8522                	mv	a0,s0
1f8002b4:	33d5                	jal	1f800098 <app_check_sum>
1f8002b6:	00a40ba3          	sb	a0,23(s0)
}
1f8002ba:	4092                	lw	ra,4(sp)
1f8002bc:	4402                	lw	s0,0(sp)
1f8002be:	0121                	addi	sp,sp,8
1f8002c0:	8082                	ret
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-开灯键值
1f8002c2:	4709                	li	a4,2
1f8002c4:	fae79ee3          	bne	a5,a4,1f800280 <test_tx_packet+0x15e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_ON;
1f8002c8:	200007b7          	lui	a5,0x20000
1f8002cc:	0c078a23          	sb	zero,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002d0:	20001737          	lui	a4,0x20001
1f8002d4:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8002d8:	0785                	addi	a5,a5,1
1f8002da:	22f70823          	sb	a5,560(a4)
1f8002de:	b74d                	j	1f800280 <test_tx_packet+0x15e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-清码键值
1f8002e0:	200017b7          	lui	a5,0x20001
1f8002e4:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f8002e8:	09500713          	li	a4,149
1f8002ec:	02f77863          	bgeu	a4,a5,1f80031c <test_tx_packet+0x1fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_CLEAR_ID;
1f8002f0:	200007b7          	lui	a5,0x20000
1f8002f4:	fc100713          	li	a4,-63
1f8002f8:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8002fc:	20001737          	lui	a4,0x20001
1f800300:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800304:	0785                	addi	a5,a5,1
1f800306:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_ALL;//总关的组号控制
1f80030a:	200017b7          	lui	a5,0x20001
1f80030e:	220788a3          	sb	zero,561(a5) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800312:	200007b7          	lui	a5,0x20000
1f800316:	0c0789a3          	sb	zero,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80031a:	bf9d                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-关灯键值
1f80031c:	4709                	li	a4,2
1f80031e:	fee796e3          	bne	a5,a4,1f80030a <test_tx_packet+0x1e8>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_ALL_OFF;
1f800322:	200007b7          	lui	a5,0x20000
1f800326:	4705                	li	a4,1
1f800328:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80032c:	20001737          	lui	a4,0x20001
1f800330:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800334:	0785                	addi	a5,a5,1
1f800336:	22f70823          	sb	a5,560(a4)
1f80033a:	bfc1                	j	1f80030a <test_tx_packet+0x1e8>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f80033c:	200017b7          	lui	a5,0x20001
1f800340:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f800344:	09500713          	li	a4,149
1f800348:	02f77863          	bgeu	a4,a5,1f800378 <test_tx_packet+0x256>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_LONG;
1f80034c:	200007b7          	lui	a5,0x20000
1f800350:	04200713          	li	a4,66
1f800354:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800358:	20001737          	lui	a4,0x20001
1f80035c:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800360:	0785                	addi	a5,a5,1
1f800362:	22f70823          	sb	a5,560(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800366:	200017b7          	lui	a5,0x20001
1f80036a:	2317c703          	lbu	a4,561(a5) # 20001231 <group_temp>
1f80036e:	200007b7          	lui	a5,0x20000
1f800372:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800376:	bf29                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f800378:	4709                	li	a4,2
1f80037a:	fee796e3          	bne	a5,a4,1f800366 <test_tx_packet+0x244>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_UP_SHORT;
1f80037e:	200007b7          	lui	a5,0x20000
1f800382:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800386:	20001737          	lui	a4,0x20001
1f80038a:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80038e:	0785                	addi	a5,a5,1
1f800390:	22f70823          	sb	a5,560(a4)
1f800394:	bfc9                	j	1f800366 <test_tx_packet+0x244>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f800396:	200017b7          	lui	a5,0x20001
1f80039a:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80039e:	09500713          	li	a4,149
1f8003a2:	02f77863          	bgeu	a4,a5,1f8003d2 <test_tx_packet+0x2b0>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_LONG;
1f8003a6:	200007b7          	lui	a5,0x20000
1f8003aa:	04500713          	li	a4,69
1f8003ae:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003b2:	20001737          	lui	a4,0x20001
1f8003b6:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8003ba:	0785                	addi	a5,a5,1
1f8003bc:	22f70823          	sb	a5,560(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8003c0:	200017b7          	lui	a5,0x20001
1f8003c4:	2317c703          	lbu	a4,561(a5) # 20001231 <group_temp>
1f8003c8:	200007b7          	lui	a5,0x20000
1f8003cc:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8003d0:	b5c1                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f8003d2:	4709                	li	a4,2
1f8003d4:	fee796e3          	bne	a5,a4,1f8003c0 <test_tx_packet+0x29e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_DOWN_SHORT;
1f8003d8:	200007b7          	lui	a5,0x20000
1f8003dc:	4715                	li	a4,5
1f8003de:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8003e2:	20001737          	lui	a4,0x20001
1f8003e6:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8003ea:	0785                	addi	a5,a5,1
1f8003ec:	22f70823          	sb	a5,560(a4)
1f8003f0:	bfc1                	j	1f8003c0 <test_tx_packet+0x29e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) 
1f8003f2:	200017b7          	lui	a5,0x20001
1f8003f6:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f8003fa:	09500713          	li	a4,149
1f8003fe:	02f77863          	bgeu	a4,a5,1f80042e <test_tx_packet+0x30c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_LONG;
1f800402:	200007b7          	lui	a5,0x20000
1f800406:	04400713          	li	a4,68
1f80040a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80040e:	20001737          	lui	a4,0x20001
1f800412:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800416:	0785                	addi	a5,a5,1
1f800418:	22f70823          	sb	a5,560(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80041c:	200017b7          	lui	a5,0x20001
1f800420:	2317c703          	lbu	a4,561(a5) # 20001231 <group_temp>
1f800424:	200007b7          	lui	a5,0x20000
1f800428:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f80042c:	b595                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) 
1f80042e:	4709                	li	a4,2
1f800430:	fee796e3          	bne	a5,a4,1f80041c <test_tx_packet+0x2fa>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_COLOR_UP_SHORT;
1f800434:	200007b7          	lui	a5,0x20000
1f800438:	4711                	li	a4,4
1f80043a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80043e:	20001737          	lui	a4,0x20001
1f800442:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800446:	0785                	addi	a5,a5,1
1f800448:	22f70823          	sb	a5,560(a4)
1f80044c:	bfc1                	j	1f80041c <test_tx_packet+0x2fa>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS)
1f80044e:	200017b7          	lui	a5,0x20001
1f800452:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f800456:	09500713          	li	a4,149
1f80045a:	02f77863          	bgeu	a4,a5,1f80048a <test_tx_packet+0x368>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_LONG;
1f80045e:	200007b7          	lui	a5,0x20000
1f800462:	04300713          	li	a4,67
1f800466:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80046a:	20001737          	lui	a4,0x20001
1f80046e:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800472:	0785                	addi	a5,a5,1
1f800474:	22f70823          	sb	a5,560(a4)
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800478:	200017b7          	lui	a5,0x20001
1f80047c:	2317c703          	lbu	a4,561(a5) # 20001231 <group_temp>
1f800480:	200007b7          	lui	a5,0x20000
1f800484:	0ce789a3          	sb	a4,211(a5) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800488:	b521                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS)
1f80048a:	4709                	li	a4,2
1f80048c:	fee796e3          	bne	a5,a4,1f800478 <test_tx_packet+0x356>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_BRIGHT_DOWN_SHORT;
1f800490:	200007b7          	lui	a5,0x20000
1f800494:	470d                	li	a4,3
1f800496:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80049a:	20001737          	lui	a4,0x20001
1f80049e:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8004a2:	0785                	addi	a5,a5,1
1f8004a4:	22f70823          	sb	a5,560(a4)
1f8004a8:	bfc1                	j	1f800478 <test_tx_packet+0x356>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1开键值
1f8004aa:	4709                	li	a4,2
1f8004ac:	cee792e3          	bne	a5,a4,1f800190 <test_tx_packet+0x6e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_ON;
1f8004b0:	200007b7          	lui	a5,0x20000
1f8004b4:	4719                	li	a4,6
1f8004b6:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004ba:	20001737          	lui	a4,0x20001
1f8004be:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8004c2:	0785                	addi	a5,a5,1
1f8004c4:	22f70823          	sb	a5,560(a4)
1f8004c8:	b1e1                	j	1f800190 <test_tx_packet+0x6e>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组1清码键值
1f8004ca:	200017b7          	lui	a5,0x20001
1f8004ce:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f8004d2:	09500713          	li	a4,149
1f8004d6:	02f77963          	bgeu	a4,a5,1f800508 <test_tx_packet+0x3e6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_CLEAR_ID;
1f8004da:	200007b7          	lui	a5,0x20000
1f8004de:	fc700713          	li	a4,-57
1f8004e2:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8004e6:	20001737          	lui	a4,0x20001
1f8004ea:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8004ee:	0785                	addi	a5,a5,1
1f8004f0:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_1;//组1关
1f8004f4:	4785                	li	a5,1
1f8004f6:	20001737          	lui	a4,0x20001
1f8004fa:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8004fe:	20000737          	lui	a4,0x20000
1f800502:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;  
1f800506:	b369                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组1关键值
1f800508:	4709                	li	a4,2
1f80050a:	fee795e3          	bne	a5,a4,1f8004f4 <test_tx_packet+0x3d2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP1_OFF;
1f80050e:	200007b7          	lui	a5,0x20000
1f800512:	471d                	li	a4,7
1f800514:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800518:	20001737          	lui	a4,0x20001
1f80051c:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800520:	0785                	addi	a5,a5,1
1f800522:	22f70823          	sb	a5,560(a4)
1f800526:	b7f9                	j	1f8004f4 <test_tx_packet+0x3d2>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2对码键值
1f800528:	200017b7          	lui	a5,0x20001
1f80052c:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f800530:	09500713          	li	a4,149
1f800534:	02f77963          	bgeu	a4,a5,1f800566 <test_tx_packet+0x444>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_MATCH_ID;
1f800538:	200007b7          	lui	a5,0x20000
1f80053c:	fc800713          	li	a4,-56
1f800540:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800544:	20001737          	lui	a4,0x20001
1f800548:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80054c:	0785                	addi	a5,a5,1
1f80054e:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_2;//组2开
1f800552:	4789                	li	a5,2
1f800554:	20001737          	lui	a4,0x20001
1f800558:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f80055c:	20000737          	lui	a4,0x20000
1f800560:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800564:	b335                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2开键值
1f800566:	4709                	li	a4,2
1f800568:	fee795e3          	bne	a5,a4,1f800552 <test_tx_packet+0x430>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_ON;
1f80056c:	200007b7          	lui	a5,0x20000
1f800570:	4721                	li	a4,8
1f800572:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800576:	20001737          	lui	a4,0x20001
1f80057a:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80057e:	0785                	addi	a5,a5,1
1f800580:	22f70823          	sb	a5,560(a4)
1f800584:	b7f9                	j	1f800552 <test_tx_packet+0x430>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组2清码键值
1f800586:	200017b7          	lui	a5,0x20001
1f80058a:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80058e:	09500713          	li	a4,149
1f800592:	02f77963          	bgeu	a4,a5,1f8005c4 <test_tx_packet+0x4a2>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_CLEAR_ID;
1f800596:	200007b7          	lui	a5,0x20000
1f80059a:	fc900713          	li	a4,-55
1f80059e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005a2:	20001737          	lui	a4,0x20001
1f8005a6:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8005aa:	0785                	addi	a5,a5,1
1f8005ac:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_2;//组2关
1f8005b0:	4789                	li	a5,2
1f8005b2:	20001737          	lui	a4,0x20001
1f8005b6:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8005ba:	20000737          	lui	a4,0x20000
1f8005be:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8005c2:	b1f9                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组2关键值
1f8005c4:	4709                	li	a4,2
1f8005c6:	fee795e3          	bne	a5,a4,1f8005b0 <test_tx_packet+0x48e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP2_OFF;
1f8005ca:	200007b7          	lui	a5,0x20000
1f8005ce:	4725                	li	a4,9
1f8005d0:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005d4:	20001737          	lui	a4,0x20001
1f8005d8:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8005dc:	0785                	addi	a5,a5,1
1f8005de:	22f70823          	sb	a5,560(a4)
1f8005e2:	b7f9                	j	1f8005b0 <test_tx_packet+0x48e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3开键值
1f8005e4:	4709                	li	a4,2
1f8005e6:	c0e799e3          	bne	a5,a4,1f8001f8 <test_tx_packet+0xd6>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_ON;
1f8005ea:	200007b7          	lui	a5,0x20000
1f8005ee:	4729                	li	a4,10
1f8005f0:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8005f4:	20001737          	lui	a4,0x20001
1f8005f8:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8005fc:	0785                	addi	a5,a5,1
1f8005fe:	22f70823          	sb	a5,560(a4)
1f800602:	bedd                	j	1f8001f8 <test_tx_packet+0xd6>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组3关键值
1f800604:	4709                	li	a4,2
1f800606:	c2e79ee3          	bne	a5,a4,1f800242 <test_tx_packet+0x120>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP3_OFF;
1f80060a:	200007b7          	lui	a5,0x20000
1f80060e:	472d                	li	a4,11
1f800610:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800614:	20001737          	lui	a4,0x20001
1f800618:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80061c:	0785                	addi	a5,a5,1
1f80061e:	22f70823          	sb	a5,560(a4)
1f800622:	b105                	j	1f800242 <test_tx_packet+0x120>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4对码键值
1f800624:	200017b7          	lui	a5,0x20001
1f800628:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80062c:	09500713          	li	a4,149
1f800630:	02f77963          	bgeu	a4,a5,1f800662 <test_tx_packet+0x540>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_MATCH_ID;
1f800634:	200007b7          	lui	a5,0x20000
1f800638:	fcc00713          	li	a4,-52
1f80063c:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800640:	20001737          	lui	a4,0x20001
1f800644:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f800648:	0785                	addi	a5,a5,1
1f80064a:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_4;//组4开
1f80064e:	4791                	li	a5,4
1f800650:	20001737          	lui	a4,0x20001
1f800654:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f800658:	20000737          	lui	a4,0x20000
1f80065c:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f800660:	b905                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4开键值
1f800662:	4709                	li	a4,2
1f800664:	fee795e3          	bne	a5,a4,1f80064e <test_tx_packet+0x52c>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_ON;
1f800668:	200007b7          	lui	a5,0x20000
1f80066c:	4731                	li	a4,12
1f80066e:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f800672:	20001737          	lui	a4,0x20001
1f800676:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f80067a:	0785                	addi	a5,a5,1
1f80067c:	22f70823          	sb	a5,560(a4)
1f800680:	b7f9                	j	1f80064e <test_tx_packet+0x52c>
        if (g_key_scan_value.pressed_cnt >= G_APP_KEY_LONG_PRESS) //  // 20ms*150=3s-组4清码键值
1f800682:	200017b7          	lui	a5,0x20001
1f800686:	24c7d783          	lhu	a5,588(a5) # 2000124c <g_key_scan_value+0x8>
1f80068a:	09500713          	li	a4,149
1f80068e:	02f77963          	bgeu	a4,a5,1f8006c0 <test_tx_packet+0x59e>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_CLEAR_ID;
1f800692:	200007b7          	lui	a5,0x20000
1f800696:	fcd00713          	li	a4,-51
1f80069a:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f80069e:	20001737          	lui	a4,0x20001
1f8006a2:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8006a6:	0785                	addi	a5,a5,1
1f8006a8:	22f70823          	sb	a5,560(a4)
        group_temp = LED_CMD_GROUP_4;//组4关    
1f8006ac:	4791                	li	a5,4
1f8006ae:	20001737          	lui	a4,0x20001
1f8006b2:	22f708a3          	sb	a5,561(a4) # 20001231 <group_temp>
        g_app_rf_pkt_buf[RF_PKT_ID_CTRL_CH] = group_temp;
1f8006b6:	20000737          	lui	a4,0x20000
1f8006ba:	0cf709a3          	sb	a5,211(a4) # 200000d3 <g_app_rf_pkt_buf+0x13>
        break;
1f8006be:	bec9                	j	1f800290 <test_tx_packet+0x16e>
        else if (g_key_scan_value.pressed_cnt == G_APP_KEY_SHORT_PRESS) // 20ms*2=40ms-组4关键值
1f8006c0:	4709                	li	a4,2
1f8006c2:	fee795e3          	bne	a5,a4,1f8006ac <test_tx_packet+0x58a>
            g_app_rf_pkt_buf[RF_PKT_ID_CMD] = LED_CMD_GROUP4_OFF;
1f8006c6:	200007b7          	lui	a5,0x20000
1f8006ca:	4735                	li	a4,13
1f8006cc:	0ce78a23          	sb	a4,212(a5) # 200000d4 <g_app_rf_pkt_buf+0x14>
            g_app_seq_num++;
1f8006d0:	20001737          	lui	a4,0x20001
1f8006d4:	23074783          	lbu	a5,560(a4) # 20001230 <g_app_seq_num>
1f8006d8:	0785                	addi	a5,a5,1
1f8006da:	22f70823          	sb	a5,560(a4)
1f8006de:	b7f9                	j	1f8006ac <test_tx_packet+0x58a>

1f8006e0 <main>:

int main(void)
{
1f8006e0:	fc410113          	addi	sp,sp,-60
1f8006e4:	dc06                	sw	ra,56(sp)
1f8006e6:	da22                	sw	s0,52(sp)
    omw_dbg_init();
1f8006e8:	217d                	jal	1f800b96 <omw_dbg_init>
    omw_rf_init();
1f8006ea:	148010ef          	jal	1f801832 <omw_rf_init>

    #if (!defined(OMW_2G4_ROLE_SLAVE) && !defined(OMW_2G4_ROLE_SLAVE_NO_SLP))|| defined(OMW_2G4_RX_ON_SLEEP)
    rf_2g4_fifo = (uint8_t *)rx_ble_adv_data_buf;
    #endif

    omw_2g4_param_t tmp_rf_cfg = {
1f8006ee:	03200613          	li	a2,50
1f8006f2:	4581                	li	a1,0
1f8006f4:	00210513          	addi	a0,sp,2
1f8006f8:	669010ef          	jal	1f802560 <memset>
1f8006fc:	02600793          	li	a5,38
1f800700:	00f11023          	sh	a5,0(sp)
1f800704:	4405                	li	s0,1
1f800706:	008101a3          	sb	s0,3(sp)
1f80070a:	8e89c7b7          	lui	a5,0x8e89c
1f80070e:	ed678793          	addi	a5,a5,-298 # 8e89bed6 <__StackTop+0x6e897ed6>
1f800712:	c23e                	sw	a5,4(sp)
1f800714:	4791                	li	a5,4
1f800716:	00f10623          	sb	a5,12(sp)
1f80071a:	05000793          	li	a5,80
1f80071e:	00f10723          	sb	a5,14(sp)
1f800722:	02500793          	li	a5,37
1f800726:	00f10823          	sb	a5,16(sp)
1f80072a:	00810923          	sb	s0,18(sp)
1f80072e:	478d                	li	a5,3
1f800730:	00f109a3          	sb	a5,19(sp)
1f800734:	005557b7          	lui	a5,0x555
1f800738:	55578793          	addi	a5,a5,1365 # 555555 <__ROM_SIZE+0x515555>
1f80073c:	ca3e                	sw	a5,20(sp)
1f80073e:	010007b7          	lui	a5,0x1000
1f800742:	65b78793          	addi	a5,a5,1627 # 100065b <__ROM_SIZE+0xfc065b>
1f800746:	cc3e                	sw	a5,24(sp)
1f800748:	47e1                	li	a5,24
1f80074a:	00f11f23          	sh	a5,30(sp)
		
    };
    /**BLE广播信道为37，38，39
	 *对应的channel为38，62，116
	  以tx_data为例：omw_svc_2g4_tx_data()**/
    omw_svc_2g4_init(&tmp_rf_cfg);
1f80074e:	850a                	mv	a0,sp
1f800750:	070010ef          	jal	1f8017c0 <omw_svc_2g4_init>

    omw_rf_set_tx_power(10);   // 0 dbm, int: -25 ~ 12
1f800754:	4529                	li	a0,10
1f800756:	0d0010ef          	jal	1f801826 <omw_rf_set_tx_power>

    RF_2G4_PrepareStart();
1f80075a:	577000ef          	jal	1f8014d0 <RF_2G4_PrepareStart>
    RF_2G4_UpdateDesc_TxPkt();
1f80075e:	70f000ef          	jal	1f80166c <RF_2G4_UpdateDesc_TxPkt>
    RF_2G4_UpdateDesc_RxPkt();
1f800762:	7c7000ef          	jal	1f801728 <RF_2G4_UpdateDesc_RxPkt>

    //RETENTION RAM CFG: 0x7A=16KB,  0x3A=8KB,  0x1A=4KB
    AON_CTRL->AON_CTRL0 = 0x7A;
1f800766:	400807b7          	lui	a5,0x40080
1f80076a:	07a00713          	li	a4,122
1f80076e:	00e78023          	sb	a4,0(a5) # 40080000 <__StackTop+0x2007c000>

    omw_svc_2g4_en_whiten_tx(1);
1f800772:	8522                	mv	a0,s0
1f800774:	00800097          	auipc	ra,0x800
1f800778:	292080e7          	jalr	658(ra) # 20000a06 <omw_svc_2g4_en_whiten_tx>
    omw_svc_2g4_en_whiten_rx(1);
1f80077c:	8522                	mv	a0,s0
1f80077e:	00800097          	auipc	ra,0x800
1f800782:	2ae080e7          	jalr	686(ra) # 20000a2c <omw_svc_2g4_en_whiten_rx>
    hc_gpio_init();
1f800786:	2181                	jal	1f800bc6 <hc_gpio_init>
	hc_Timer_init();
1f800788:	2331                	jal	1f800c94 <hc_Timer_init>
    Get_Rolling_Code();
1f80078a:	30d1                	jal	1f80004e <Get_Rolling_Code>
    omw_sleep_set_sleep_len(SLEEP_ELAPSE);
1f80078c:	557d                	li	a0,-1
1f80078e:	00801097          	auipc	ra,0x801
1f800792:	83c080e7          	jalr	-1988(ra) # 20000fca <omw_sleep_set_sleep_len>
    omw_svc_2g4_set_idle(); // 2.4G进入idle模式
1f800796:	00800097          	auipc	ra,0x800
1f80079a:	2bc080e7          	jalr	700(ra) # 20000a52 <omw_svc_2g4_set_idle>
	omw_wdt_en(ENABLE);
1f80079e:	8522                	mv	a0,s0
1f8007a0:	2761                	jal	1f800f28 <omw_wdt_en>
1f8007a2:	a801                	j	1f8007b2 <main+0xd2>
                // omw_sleep_goto_sleep();
                // printf("222222222222222\n");
#if DEVELOPMENT_BOARDS_ENABLE // 开发板亮灯（负逻辑）
                omw_gpio_set_output(OMW_GPIO_PIN17, HIGH);
#else                         // 芯片亮灯（正逻辑）
                key_enter_sleep();
1f8007a4:	2705                	jal	1f800ec4 <key_enter_sleep>
                omw_sleep_goto_sleep();
1f8007a6:	227000ef          	jal	1f8011cc <omw_sleep_goto_sleep>
                omw_svc_2g4_set_idle(); // 2.4G进入idle模式
1f8007aa:	00800097          	auipc	ra,0x800
1f8007ae:	2a8080e7          	jalr	680(ra) # 20000a52 <omw_svc_2g4_set_idle>
        omw_wdt_feed(WDT_FEED_TIME); //喂狗
1f8007b2:	1f400513          	li	a0,500
1f8007b6:	2f91                	jal	1f800f0a <omw_wdt_feed>
        omw_timer_it_en(TIMER0, ENABLE);
1f8007b8:	4585                	li	a1,1
1f8007ba:	4501                	li	a0,0
1f8007bc:	2e71                	jal	1f800b58 <omw_timer_it_en>
        if (Key_status) // 中断每20ms清除一次，作为按键消抖
1f8007be:	200017b7          	lui	a5,0x20001
1f8007c2:	2337c783          	lbu	a5,563(a5) # 20001233 <Key_status>
1f8007c6:	d7f5                	beqz	a5,1f8007b2 <main+0xd2>
            Key_status = 0;
1f8007c8:	200017b7          	lui	a5,0x20001
1f8007cc:	220789a3          	sb	zero,563(a5) # 20001233 <Key_status>
            key_scan();
1f8007d0:	2b3d                	jal	1f800d0e <key_scan>
            if (key_is_pressed())
1f8007d2:	2df9                	jal	1f800eb0 <key_is_pressed>
1f8007d4:	d961                	beqz	a0,1f8007a4 <main+0xc4>
                omw_gpio_set_output(OMW_GPIO_PIN15, HIGH); 
1f8007d6:	4585                	li	a1,1
1f8007d8:	453d                	li	a0,15
1f8007da:	2421                	jal	1f8009e2 <omw_gpio_set_output>
                omw_timer_it_en(TIMER0, DISABLE);
1f8007dc:	4581                	li	a1,0
1f8007de:	4501                	li	a0,0
1f8007e0:	2ea5                	jal	1f800b58 <omw_timer_it_en>
                test_tx_packet();
1f8007e2:	3281                	jal	1f800122 <test_tx_packet>
                omw_svc_2g4_tx_data((uint8_t *)g_app_rf_pkt_buf, sizeof(g_app_rf_pkt_buf), 62, 38);
1f8007e4:	02600693          	li	a3,38
1f8007e8:	03e00613          	li	a2,62
1f8007ec:	45e1                	li	a1,24
1f8007ee:	20000537          	lui	a0,0x20000
1f8007f2:	0c050513          	addi	a0,a0,192 # 200000c0 <g_app_rf_pkt_buf>
1f8007f6:	00800097          	auipc	ra,0x800
1f8007fa:	196080e7          	jalr	406(ra) # 2000098c <omw_svc_2g4_tx_data>
                while (rf_2g4_mgr.status_WTR == 1)
1f8007fe:	200017b7          	lui	a5,0x20001
1f800802:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
1f800806:	0287c703          	lbu	a4,40(a5)
1f80080a:	4785                	li	a5,1
1f80080c:	faf713e3          	bne	a4,a5,1f8007b2 <main+0xd2>
1f800810:	200017b7          	lui	a5,0x20001
1f800814:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
1f800818:	4685                	li	a3,1
  \brief   Wait For Interrupt
  \details Wait For Interrupt is a hint instruction that suspends execution until one of a number of events occurs.
 */
__ALWAYS_STATIC_INLINE void __WFI(void)
{
    __ASM volatile("wfi");
1f80081a:	10500073          	wfi
1f80081e:	0287c703          	lbu	a4,40(a5)
1f800822:	f8d718e3          	bne	a4,a3,1f8007b2 <main+0xd2>
1f800826:	bfd5                	j	1f80081a <main+0x13a>

1f800828 <switch_uart_clk_src>:

omw_uart_it_rx_info  uart_it_rx_info[OMW_MAX_UART_NUM] = {{0}};

void switch_uart_clk_src(uint32_t new_clk_val)
{
    uint32_t  clk_val = *(volatile uint32_t *)CLK_SWITCH_ADDR;
1f800828:	400006b7          	lui	a3,0x40000
1f80082c:	52dc                	lw	a5,36(a3)

    clk_val &= (~UART_CLK_SEL_MSK);
1f80082e:	777d                	lui	a4,0xfffff
1f800830:	3ff70713          	addi	a4,a4,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1f800834:	8ff9                	and	a5,a5,a4
    clk_val |= (new_clk_val << UART_CLK_SEL_BIT_POS);
1f800836:	052a                	slli	a0,a0,0xa
1f800838:	8d5d                	or	a0,a0,a5

    *(volatile uint32_t *)CLK_SWITCH_ADDR = clk_val;
1f80083a:	d2c8                	sw	a0,36(a3)
}
1f80083c:	8082                	ret

1f80083e <wait_uart_not_busy>:

void wait_uart_not_busy(uint32_t * uart_base_addr)
{
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    while(uart_cfg_addr[OMW_UART_USR] & 0x1)
1f80083e:	5d7c                	lw	a5,124(a0)
1f800840:	8b85                	andi	a5,a5,1
1f800842:	c791                	beqz	a5,1f80084e <wait_uart_not_busy+0x10>
    {
        if (uart_cfg_addr[OMW_UART_LSR] & 0x1)
1f800844:	495c                	lw	a5,20(a0)
1f800846:	8b85                	andi	a5,a5,1
1f800848:	dbfd                	beqz	a5,1f80083e <wait_uart_not_busy>
        {
            uart_cfg_addr[OMW_UART_RBR];
1f80084a:	411c                	lw	a5,0(a0)
1f80084c:	bfcd                	j	1f80083e <wait_uart_not_busy>
        }
    }
}
1f80084e:	8082                	ret

1f800850 <omw_uart_set_baudrate>:
{
	SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = uart_clk;
}

void omw_uart_set_baudrate(uint32_t * uart_base_addr, uint32_t cfg_val)
{
1f800850:	1151                	addi	sp,sp,-12
1f800852:	c406                	sw	ra,8(sp)
1f800854:	c222                	sw	s0,4(sp)
1f800856:	c026                	sw	s1,0(sp)
1f800858:	842a                	mv	s0,a0
1f80085a:	84ae                	mv	s1,a1
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    wait_uart_not_busy(uart_base_addr);
1f80085c:	37cd                	jal	1f80083e <wait_uart_not_busy>

    //not busy
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_SET_DLAB;
1f80085e:	445c                	lw	a5,12(s0)
1f800860:	0807e793          	ori	a5,a5,128
1f800864:	c45c                	sw	a5,12(s0)

    /* DLL and DLH is lower 8-bits and higher 8-bits of cfg_val.*/
    uart_cfg_addr[OMW_UART_DLL] = cfg_val & 0xff;
1f800866:	0ff4f793          	zext.b	a5,s1
1f80086a:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = (cfg_val >> 8) & 0xff;
1f80086c:	0084d793          	srli	a5,s1,0x8
1f800870:	0ff7f793          	zext.b	a5,a5
1f800874:	c05c                	sw	a5,4(s0)

    uart_cfg_addr[OMW_UART_DLF] = ((cfg_val >> 16) & 0xF);
1f800876:	0104d793          	srli	a5,s1,0x10
1f80087a:	8bbd                	andi	a5,a5,15
1f80087c:	0cf42023          	sw	a5,192(s0)

    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_SET_DLAB);
1f800880:	445c                	lw	a5,12(s0)
1f800882:	f7f7f793          	andi	a5,a5,-129
1f800886:	c45c                	sw	a5,12(s0)

    if ((cfg_val >> 24) != 0xFF)
1f800888:	0184d513          	srli	a0,s1,0x18
1f80088c:	0ff00793          	li	a5,255
1f800890:	00f51763          	bne	a0,a5,1f80089e <omw_uart_set_baudrate+0x4e>
    {
        switch_uart_clk_src(cfg_val >> 24);
    }
}
1f800894:	40a2                	lw	ra,8(sp)
1f800896:	4412                	lw	s0,4(sp)
1f800898:	4482                	lw	s1,0(sp)
1f80089a:	0131                	addi	sp,sp,12
1f80089c:	8082                	ret
        switch_uart_clk_src(cfg_val >> 24);
1f80089e:	3769                	jal	1f800828 <switch_uart_clk_src>
}
1f8008a0:	bfd5                	j	1f800894 <omw_uart_set_baudrate+0x44>

1f8008a2 <omw_uart_init>:

void omw_uart_init(uint32_t * uart_base_addr, uint32_t baudrate, uint32_t rx_it_mode)
{
1f8008a2:	1121                	addi	sp,sp,-24
1f8008a4:	ca06                	sw	ra,20(sp)
1f8008a6:	c822                	sw	s0,16(sp)
1f8008a8:	c626                	sw	s1,12(sp)
1f8008aa:	842a                	mv	s0,a0
1f8008ac:	84ae                	mv	s1,a1
1f8008ae:	c232                	sw	a2,4(sp)
    volatile uint32_t * uart_cfg_addr = uart_base_addr;
    int divisor = ((omw_get_uart_clk() / baudrate) >> 4) | (0xFF << 24);
1f8008b0:	292d                	jal	1f800cea <omw_get_uart_clk>
1f8008b2:	02955533          	divu	a0,a0,s1
1f8008b6:	00455793          	srli	a5,a0,0x4
1f8008ba:	c03e                	sw	a5,0(sp)
	int divf = ((((omw_get_uart_clk()<<4) / baudrate)+ 0xF)>>4)&0xF;
1f8008bc:	213d                	jal	1f800cea <omw_get_uart_clk>
1f8008be:	00451793          	slli	a5,a0,0x4
1f8008c2:	0297d7b3          	divu	a5,a5,s1
1f8008c6:	07bd                	addi	a5,a5,15
    divisor |= divf<<16;
1f8008c8:	07b2                	slli	a5,a5,0xc
1f8008ca:	000f0737          	lui	a4,0xf0
1f8008ce:	00e7f5b3          	and	a1,a5,a4
    uint8_t uart_idx = (OMW_UART1 == uart_base_addr);
1f8008d2:	beffe737          	lui	a4,0xbeffe
1f8008d6:	9722                	add	a4,a4,s0
1f8008d8:	00173713          	seqz	a4,a4

    RESET_UART(uart_idx);
1f8008dc:	0729                	addi	a4,a4,10 # beffe00a <__StackTop+0x9effa00a>
1f8008de:	4785                	li	a5,1
1f8008e0:	00e797b3          	sll	a5,a5,a4
1f8008e4:	40000737          	lui	a4,0x40000
1f8008e8:	c71c                	sw	a5,8(a4)
1f8008ea:	c402                	sw	zero,8(sp)
1f8008ec:	4722                	lw	a4,8(sp)
1f8008ee:	47a5                	li	a5,9
1f8008f0:	00e7c963          	blt	a5,a4,1f800902 <omw_uart_init+0x60>
1f8008f4:	873e                	mv	a4,a5
1f8008f6:	47a2                	lw	a5,8(sp)
1f8008f8:	0785                	addi	a5,a5,1
1f8008fa:	c43e                	sw	a5,8(sp)
1f8008fc:	47a2                	lw	a5,8(sp)
1f8008fe:	fef75ce3          	bge	a4,a5,1f8008f6 <omw_uart_init+0x54>
1f800902:	400007b7          	lui	a5,0x40000
1f800906:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>

    //make uart device in idle state before starting to config
    uart_cfg_addr[OMW_UART_LCR] = 0x83;
1f80090a:	08300793          	li	a5,131
1f80090e:	c45c                	sw	a5,12(s0)
    uart_cfg_addr[OMW_UART_DLL] = 0x1;
1f800910:	4785                	li	a5,1
1f800912:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = 0x0;
1f800914:	00042223          	sw	zero,4(s0)
    uart_cfg_addr[OMW_UART_FCR] = 0x1;
1f800918:	c41c                	sw	a5,8(s0)

    /////////////////start config//////////////////
    omw_uart_set_baudrate(uart_base_addr, divisor);
1f80091a:	4782                	lw	a5,0(sp)
1f80091c:	8fcd                	or	a5,a5,a1
1f80091e:	ff0005b7          	lui	a1,0xff000
1f800922:	8ddd                	or	a1,a1,a5
1f800924:	8522                	mv	a0,s0
1f800926:	372d                	jal	1f800850 <omw_uart_set_baudrate>

    //SetParity: NONE
    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_PARITY_ENABLE);
1f800928:	445c                	lw	a5,12(s0)
1f80092a:	9bdd                	andi	a5,a5,-9
1f80092c:	c45c                	sw	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_WORD_SIZE_8;
1f80092e:	445c                	lw	a5,12(s0)
1f800930:	0037e793          	ori	a5,a5,3
1f800934:	c45c                	sw	a5,12(s0)

    //SetStopBit: LCR_STOP_BIT_1
    uart_cfg_addr[OMW_UART_LCR] &= OMW_LCR_STOP_BIT1;
1f800936:	445c                	lw	a5,12(s0)
1f800938:	0fb7f793          	andi	a5,a5,251
1f80093c:	c45c                	sw	a5,12(s0)

    if (!rx_it_mode)
1f80093e:	4792                	lw	a5,4(sp)
1f800940:	ef99                	bnez	a5,1f80095e <omw_uart_init+0xbc>
    {
        //SetRXMode: Query mode
        uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_RDA_INT_ENABLE);
1f800942:	405c                	lw	a5,4(s0)
1f800944:	9bf9                	andi	a5,a5,-2
1f800946:	c05c                	sw	a5,4(s0)
        //SetRXMode: INT mode
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
    }

    //SetTXMode: Query mode
    uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_THRE_INT_ENABLE);
1f800948:	405c                	lw	a5,4(s0)
1f80094a:	9bf5                	andi	a5,a5,-3
1f80094c:	c05c                	sw	a5,4(s0)

    //SetFIFOMode
    uart_cfg_addr[OMW_UART_FCR] =  ((UART_RCV_TRI<<6)  | 1);
1f80094e:	04100793          	li	a5,65
1f800952:	c41c                	sw	a5,8(s0)
}
1f800954:	40d2                	lw	ra,20(sp)
1f800956:	4442                	lw	s0,16(sp)
1f800958:	44b2                	lw	s1,12(sp)
1f80095a:	0161                	addi	sp,sp,24
1f80095c:	8082                	ret
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
1f80095e:	405c                	lw	a5,4(s0)
1f800960:	0017e793          	ori	a5,a5,1
1f800964:	c05c                	sw	a5,4(s0)
1f800966:	b7cd                	j	1f800948 <omw_uart_init+0xa6>

1f800968 <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
1f800968:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1f80096c:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1f80096e:	9971                	andi	a0,a0,-4
1f800970:	400107b7          	lui	a5,0x40010
1f800974:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
1f800978:	953e                	add	a0,a0,a5
1f80097a:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1f80097c:	0ff00793          	li	a5,255
1f800980:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
1f800984:	fff7c793          	not	a5,a5
1f800988:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
1f80098a:	00e595b3          	sll	a1,a1,a4
1f80098e:	8ddd                	or	a1,a1,a5

    *(pcfg + wof) = rv;
1f800990:	c10c                	sw	a1,0(a0)

}
1f800992:	8082                	ret

1f800994 <omw_gpio_init>:
}



void omw_gpio_init(OMW_ENUM_GPIO_PIN pin,OMW_ENUM_GPIO_MODE mode,OMW_ENUM_GPIO_DRIVE_STRENTH drive_strenth)
{
1f800994:	1171                	addi	sp,sp,-4
1f800996:	c006                	sw	ra,0(sp)
    uint32_t cfg = mode + (drive_strenth<<3);
1f800998:	060e                	slli	a2,a2,0x3
    omw_gpio_set_func(pin, cfg);
1f80099a:	95b2                	add	a1,a1,a2
1f80099c:	37f1                	jal	1f800968 <omw_gpio_set_func>
}
1f80099e:	4082                	lw	ra,0(sp)
1f8009a0:	0111                	addi	sp,sp,4
1f8009a2:	8082                	ret

1f8009a4 <omw_gpio_read_input_data>:

uint8_t omw_gpio_read_input_data(OMW_ENUM_GPIO_PIN pin)
{
    uint8_t bitstatus = 0x00;
	uint32_t flag = (0x01 << pin);
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f8009a4:	400107b7          	lui	a5,0x40010
1f8009a8:	5398                	lw	a4,32(a5)
	uint32_t flag = (0x01 << pin);
1f8009aa:	4785                	li	a5,1
1f8009ac:	00a79533          	sll	a0,a5,a0
	if (((GPIO_INOUT->GPIO_I) & flag) != (uint32_t)RESET)
1f8009b0:	8d79                	and	a0,a0,a4
    else
    {
        bitstatus = RESET;
    }
  return bitstatus;
}
1f8009b2:	00a03533          	snez	a0,a0
1f8009b6:	8082                	ret

1f8009b8 <omw_gpio_set_output_en>:
}


void omw_gpio_set_output_en(OMW_ENUM_GPIO_PIN pin,FunctionalState state)
{
	if(state != DISABLE)
1f8009b8:	c991                	beqz	a1,1f8009cc <omw_gpio_set_output_en+0x14>
		GPIO_INOUT ->GPIO_OE |= (ENABLE <<pin);
1f8009ba:	40010737          	lui	a4,0x40010
1f8009be:	5b14                	lw	a3,48(a4)
1f8009c0:	4785                	li	a5,1
1f8009c2:	00a797b3          	sll	a5,a5,a0
1f8009c6:	8fd5                	or	a5,a5,a3
1f8009c8:	db1c                	sw	a5,48(a4)
1f8009ca:	8082                	ret
	else
		GPIO_INOUT ->GPIO_OE &= ~(ENABLE <<pin);
1f8009cc:	40010737          	lui	a4,0x40010
1f8009d0:	5b14                	lw	a3,48(a4)
1f8009d2:	4785                	li	a5,1
1f8009d4:	00a797b3          	sll	a5,a5,a0
1f8009d8:	fff7c793          	not	a5,a5
1f8009dc:	8ff5                	and	a5,a5,a3
1f8009de:	db1c                	sw	a5,48(a4)
}
1f8009e0:	8082                	ret

1f8009e2 <omw_gpio_set_output>:

void omw_gpio_set_output(OMW_ENUM_GPIO_PIN pin, lineStatus flag)
{
	if(flag == LOW)
1f8009e2:	ed81                	bnez	a1,1f8009fa <omw_gpio_set_output+0x18>
		
        GPIO_INOUT ->GPIO_O &= ~(HIGH <<pin);
1f8009e4:	40010737          	lui	a4,0x40010
1f8009e8:	4334                	lw	a3,64(a4)
1f8009ea:	4785                	li	a5,1
1f8009ec:	00a79533          	sll	a0,a5,a0
1f8009f0:	fff54513          	not	a0,a0
1f8009f4:	8d75                	and	a0,a0,a3
1f8009f6:	c328                	sw	a0,64(a4)
1f8009f8:	8082                	ret
	else if (flag == HIGH)
1f8009fa:	4785                	li	a5,1
1f8009fc:	00f58663          	beq	a1,a5,1f800a08 <omw_gpio_set_output+0x26>
    {
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
    }
    else if (flag == TOGGLE)
1f800a00:	4789                	li	a5,2
1f800a02:	00f58b63          	beq	a1,a5,1f800a18 <omw_gpio_set_output+0x36>
    {
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
    }		
}
1f800a06:	8082                	ret
        GPIO_INOUT ->GPIO_O |= (HIGH <<pin);
1f800a08:	40010737          	lui	a4,0x40010
1f800a0c:	4334                	lw	a3,64(a4)
1f800a0e:	00a797b3          	sll	a5,a5,a0
1f800a12:	8fd5                	or	a5,a5,a3
1f800a14:	c33c                	sw	a5,64(a4)
1f800a16:	8082                	ret
        GPIO_INOUT ->GPIO_O ^= (HIGH << pin);
1f800a18:	40010737          	lui	a4,0x40010
1f800a1c:	4334                	lw	a3,64(a4)
1f800a1e:	4785                	li	a5,1
1f800a20:	00a797b3          	sll	a5,a5,a0
1f800a24:	8fb5                	xor	a5,a5,a3
1f800a26:	c33c                	sw	a5,64(a4)
}
1f800a28:	8082                	ret

1f800a2a <omw_timer_struct_init>:

}

void omw_timer_struct_init(TIMER_InitTypeDef *timer_struct)
{
  timer_struct->timer_pwm_en = OMW_TIMER_PWM_DISABLE;
1f800a2a:	00050023          	sb	zero,0(a0)
  timer_struct->timer_pwm0n100_en = OMW_TIMER_PWM0N100_DISABLE;
1f800a2e:	000500a3          	sb	zero,1(a0)
  timer_struct->timer_mode = OMW_TIMER_MODE_FREE_RUNNING;
1f800a32:	00050123          	sb	zero,2(a0)
  timer_struct->timer_loadcount = 0xffff;
1f800a36:	57fd                	li	a5,-1
1f800a38:	00f51223          	sh	a5,4(a0)
  timer_struct->timer_loadcount2= 0xffff;
1f800a3c:	00f51323          	sh	a5,6(a0)
  timer_struct->timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;
1f800a40:	00051423          	sh	zero,8(a0)
  timer_struct->timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;
1f800a44:	00052623          	sw	zero,12(a0)
}
1f800a48:	8082                	ret

1f800a4a <omw_timer_en>:


void omw_timer_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{

	if (NEWSTATE != DISABLE)
1f800a4a:	cd91                	beqz	a1,1f800a66 <omw_timer_en+0x1c>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  |= ENABLE ;
1f800a4c:	00251793          	slli	a5,a0,0x2
1f800a50:	97aa                	add	a5,a5,a0
1f800a52:	078a                	slli	a5,a5,0x2
1f800a54:	41008737          	lui	a4,0x41008
1f800a58:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800a5a:	97ba                	add	a5,a5,a4
1f800a5c:	4398                	lw	a4,0(a5)
1f800a5e:	00176713          	ori	a4,a4,1
1f800a62:	c398                	sw	a4,0(a5)
1f800a64:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx) * 0x14)  &= ~ENABLE ;
1f800a66:	00251793          	slli	a5,a0,0x2
1f800a6a:	97aa                	add	a5,a5,a0
1f800a6c:	078a                	slli	a5,a5,0x2
1f800a6e:	41008737          	lui	a4,0x41008
1f800a72:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800a74:	97ba                	add	a5,a5,a4
1f800a76:	4398                	lw	a4,0(a5)
1f800a78:	9b79                	andi	a4,a4,-2
1f800a7a:	c398                	sw	a4,0(a5)
  }
	
}
1f800a7c:	8082                	ret

1f800a7e <omw_timer_init>:
{
1f800a7e:	1151                	addi	sp,sp,-12
1f800a80:	c406                	sw	ra,8(sp)
1f800a82:	c222                	sw	s0,4(sp)
1f800a84:	c026                	sw	s1,0(sp)
1f800a86:	842a                	mv	s0,a0
1f800a88:	84ae                	mv	s1,a1
  omw_timer_en(TIMERx,DISABLE);
1f800a8a:	4581                	li	a1,0
1f800a8c:	3f7d                	jal	1f800a4a <omw_timer_en>
  uint16_t clk = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x30) ;
1f800a8e:	400006b7          	lui	a3,0x40000
1f800a92:	5a98                	lw	a4,48(a3)
  clk &= ~(0x3 << (TIMERx * 2));
1f800a94:	00141613          	slli	a2,s0,0x1
1f800a98:	478d                	li	a5,3
1f800a9a:	00c797b3          	sll	a5,a5,a2
1f800a9e:	fff7c793          	not	a5,a5
1f800aa2:	8ff9                	and	a5,a5,a4
  clk |= (timer_struct->timer_clk << (TIMERx * 2));
1f800aa4:	0084d703          	lhu	a4,8(s1)
1f800aa8:	00c71733          	sll	a4,a4,a2
1f800aac:	8fd9                	or	a5,a5,a4
1f800aae:	07c2                	slli	a5,a5,0x10
1f800ab0:	83c1                	srli	a5,a5,0x10
  *(volatile uint16_t*)(SYS_CTRL_BASE + 0x30) = clk;
1f800ab2:	02f69823          	sh	a5,48(a3) # 40000030 <__StackTop+0x1fffc030>
  if(timer_struct->timer_clk == OMW_TIMER_CLK_SEL_PLL48M)
1f800ab6:	0084d703          	lhu	a4,8(s1)
1f800aba:	4789                	li	a5,2
1f800abc:	06f70563          	beq	a4,a5,1f800b26 <omw_timer_init+0xa8>
  uint32_t divide = *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) ;
1f800ac0:	40000637          	lui	a2,0x40000
1f800ac4:	5a54                	lw	a3,52(a2)
  divide &= ~(0xf << (TIMERx * 4));
1f800ac6:	00241713          	slli	a4,s0,0x2
1f800aca:	47bd                	li	a5,15
1f800acc:	00e797b3          	sll	a5,a5,a4
1f800ad0:	fff7c793          	not	a5,a5
1f800ad4:	8ff5                	and	a5,a5,a3
  divide |= (timer_struct->timer_clk_divide << (TIMERx * 4));
1f800ad6:	44d4                	lw	a3,12(s1)
1f800ad8:	00e696b3          	sll	a3,a3,a4
1f800adc:	8fd5                	or	a5,a5,a3
  *(volatile uint32_t*)(SYS_CTRL_BASE + 0x34) = divide;
1f800ade:	da5c                	sw	a5,52(a2)
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800ae0:	943a                	add	s0,s0,a4
1f800ae2:	040a                	slli	s0,s0,0x2
1f800ae4:	410085b7          	lui	a1,0x41008
1f800ae8:	00858693          	addi	a3,a1,8 # 41008008 <__StackTop+0x21004008>
1f800aec:	96a2                	add	a3,a3,s0
1f800aee:	0006c603          	lbu	a2,0(a3)
  tmpreg = timer_struct->timer_pwm_en | timer_struct->timer_pwm0n100_en | timer_struct->timer_mode;
1f800af2:	0004c783          	lbu	a5,0(s1)
1f800af6:	0014c503          	lbu	a0,1(s1)
1f800afa:	8fc9                	or	a5,a5,a0
1f800afc:	0024c503          	lbu	a0,2(s1)
1f800b00:	8fc9                	or	a5,a5,a0
  *(volatile uint8_t*) (TIMER_BASE + 0x08 + (TIMERx)* 0x14) |= tmpreg;
1f800b02:	8fd1                	or	a5,a5,a2
1f800b04:	00f68023          	sb	a5,0(a3)
  *(volatile uint16_t*)(TIMER_BASE + 0x00 + (TIMERx)* 0x14) = timer_struct->timer_loadcount;
1f800b08:	942e                	add	s0,s0,a1
1f800b0a:	0044d783          	lhu	a5,4(s1)
1f800b0e:	00f41023          	sh	a5,0(s0)
  if(timer_struct->timer_pwm_en == OMW_TIMER_PWM_ENABLE) 
1f800b12:	0004c683          	lbu	a3,0(s1)
1f800b16:	47a1                	li	a5,8
1f800b18:	02f68863          	beq	a3,a5,1f800b48 <omw_timer_init+0xca>
}
1f800b1c:	40a2                	lw	ra,8(sp)
1f800b1e:	4412                	lw	s0,4(sp)
1f800b20:	4482                	lw	s1,0(sp)
1f800b22:	0131                	addi	sp,sp,12
1f800b24:	8082                	ret
	  *(volatile uint8_t*)(0x42002000) |= 2;
1f800b26:	42002737          	lui	a4,0x42002
1f800b2a:	00074783          	lbu	a5,0(a4) # 42002000 <__StackTop+0x21ffe000>
1f800b2e:	0027e793          	ori	a5,a5,2
1f800b32:	00f70023          	sb	a5,0(a4)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) &= ~(0X37 << 4);
1f800b36:	52d8                	lw	a4,36(a3)
1f800b38:	c8f77713          	andi	a4,a4,-881
1f800b3c:	d2d8                	sw	a4,36(a3)
      *(volatile uint32_t*)(SYS_CTRL_BASE + 0x24) |= (0X23 << 4);
1f800b3e:	52d8                	lw	a4,36(a3)
1f800b40:	23076713          	ori	a4,a4,560
1f800b44:	d2d8                	sw	a4,36(a3)
1f800b46:	bfad                	j	1f800ac0 <omw_timer_init+0x42>
      *(volatile uint16_t*)(TIMER_BASE + 0xB0 + (TIMERx) * 0x4) = timer_struct->timer_loadcount2;
1f800b48:	0b058793          	addi	a5,a1,176
1f800b4c:	973e                	add	a4,a4,a5
1f800b4e:	0064d783          	lhu	a5,6(s1)
1f800b52:	00f71023          	sh	a5,0(a4)
}
1f800b56:	b7d9                	j	1f800b1c <omw_timer_init+0x9e>

1f800b58 <omw_timer_it_en>:


void omw_timer_it_en(OMW_ENUM_TIMER TIMERx,FunctionalState NEWSTATE)
{
    
  if (NEWSTATE != DISABLE)
1f800b58:	cd89                	beqz	a1,1f800b72 <omw_timer_it_en+0x1a>
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  &= ~(OMW_TIMER_INTR_DISABLE);
1f800b5a:	00251793          	slli	a5,a0,0x2
1f800b5e:	97aa                	add	a5,a5,a0
1f800b60:	078a                	slli	a5,a5,0x2
1f800b62:	41008737          	lui	a4,0x41008
1f800b66:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800b68:	97ba                	add	a5,a5,a4
1f800b6a:	4398                	lw	a4,0(a5)
1f800b6c:	9b6d                	andi	a4,a4,-5
1f800b6e:	c398                	sw	a4,0(a5)
1f800b70:	8082                	ret
  }
  else
  {
    *(volatile uint32_t*)(TIMER_BASE + 0x08 + (TIMERx * 0x14))  |= (OMW_TIMER_INTR_DISABLE) ;
1f800b72:	00251793          	slli	a5,a0,0x2
1f800b76:	97aa                	add	a5,a5,a0
1f800b78:	078a                	slli	a5,a5,0x2
1f800b7a:	41008737          	lui	a4,0x41008
1f800b7e:	0721                	addi	a4,a4,8 # 41008008 <__StackTop+0x21004008>
1f800b80:	97ba                	add	a5,a5,a4
1f800b82:	4398                	lw	a4,0(a5)
1f800b84:	00476713          	ori	a4,a4,4
1f800b88:	c398                	sw	a4,0(a5)
  }
}
1f800b8a:	8082                	ret

1f800b8c <omw_timer_it_clr>:
  return bitstatus;
}

void omw_timer_it_clr(void)
{
	*(volatile uint8_t*)(TIMER_BASE + 0xA4);
1f800b8c:	410087b7          	lui	a5,0x41008
1f800b90:	0a47c783          	lbu	a5,164(a5) # 410080a4 <__StackTop+0x210040a4>
}
1f800b94:	8082                	ret

1f800b96 <omw_dbg_init>:
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}

void omw_dbg_init(void)
{
1f800b96:	1171                	addi	sp,sp,-4
1f800b98:	c006                	sw	ra,0(sp)
    //de-init uart gpio
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, 0);
1f800b9a:	4581                	li	a1,0
1f800b9c:	4551                	li	a0,20
1f800b9e:	33e9                	jal	1f800968 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, 0);
1f800ba0:	4581                	li	a1,0
1f800ba2:	4555                	li	a0,21
1f800ba4:	33d1                	jal	1f800968 <omw_gpio_set_func>

    omw_uart_init(OMW_LOG_UART, OMW_LOG_UART_BAUDRATE, 0);
1f800ba6:	4601                	li	a2,0
1f800ba8:	65f1                	lui	a1,0x1c
1f800baa:	20058593          	addi	a1,a1,512 # 1c200 <__RAM_SIZE+0x18200>
1f800bae:	41001537          	lui	a0,0x41001
1f800bb2:	39c5                	jal	1f8008a2 <omw_uart_init>
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
1f800bb4:	45e9                	li	a1,26
1f800bb6:	4551                	li	a0,20
1f800bb8:	3b45                	jal	1f800968 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
1f800bba:	45e9                	li	a1,26
1f800bbc:	4555                	li	a0,21
1f800bbe:	336d                	jal	1f800968 <omw_gpio_set_func>
}
1f800bc0:	4082                	lw	ra,0(sp)
1f800bc2:	0111                	addi	sp,sp,4
1f800bc4:	8082                	ret

1f800bc6 <hc_gpio_init>:
#define NVIC_SetPriority(IRQn, priority) csi_vic_set_prio(IRQn, priority)

uint8_t Key_num[4] = {0};

void hc_gpio_init(void)
{
1f800bc6:	1171                	addi	sp,sp,-4
1f800bc8:	c006                	sw	ra,0(sp)
	omw_gpio_init(OMW_GPIO_PIN5, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);

#else // 芯片
//设置列IO的输出使能，10，11，12，14
omw_gpio_init(OMW_GPIO_PIN10,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO10推挽输出：状态floating，output使能，默认输出低	
1f800bca:	460d                	li	a2,3
1f800bcc:	4581                	li	a1,0
1f800bce:	4529                	li	a0,10
1f800bd0:	33d1                	jal	1f800994 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN10,ENABLE);
1f800bd2:	4585                	li	a1,1
1f800bd4:	4529                	li	a0,10
1f800bd6:	33cd                	jal	1f8009b8 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800bd8:	4581                	li	a1,0
1f800bda:	4529                	li	a0,10
1f800bdc:	3519                	jal	1f8009e2 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN11,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO11推挽输出：状态floating，output使能，默认输出低	
1f800bde:	460d                	li	a2,3
1f800be0:	4581                	li	a1,0
1f800be2:	452d                	li	a0,11
1f800be4:	3b45                	jal	1f800994 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN11,ENABLE);
1f800be6:	4585                	li	a1,1
1f800be8:	452d                	li	a0,11
1f800bea:	33f9                	jal	1f8009b8 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800bec:	4581                	li	a1,0
1f800bee:	452d                	li	a0,11
1f800bf0:	3bcd                	jal	1f8009e2 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN12,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO12推挽输出：状态floating，output使能，默认输出低	
1f800bf2:	460d                	li	a2,3
1f800bf4:	4581                	li	a1,0
1f800bf6:	4531                	li	a0,12
1f800bf8:	3b71                	jal	1f800994 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN12,ENABLE);
1f800bfa:	4585                	li	a1,1
1f800bfc:	4531                	li	a0,12
1f800bfe:	3b6d                	jal	1f8009b8 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800c00:	4581                	li	a1,0
1f800c02:	4531                	li	a0,12
1f800c04:	3bf9                	jal	1f8009e2 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN14,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO14推挽输出：状态floating，output使能，默认输出低	
1f800c06:	460d                	li	a2,3
1f800c08:	4581                	li	a1,0
1f800c0a:	4539                	li	a0,14
1f800c0c:	3361                	jal	1f800994 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN14,ENABLE);
1f800c0e:	4585                	li	a1,1
1f800c10:	4539                	li	a0,14
1f800c12:	335d                	jal	1f8009b8 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800c14:	4581                	li	a1,0
1f800c16:	4539                	li	a0,14
1f800c18:	33e9                	jal	1f8009e2 <omw_gpio_set_output>

omw_gpio_init(OMW_GPIO_PIN15,OMW_GPIO_MODE_IN_FLOATING,OMW_GPIO_DRIVE_STRENTH3);//GPIO15推挽输出：状态floating，output使能，默认输出低	
1f800c1a:	460d                	li	a2,3
1f800c1c:	4581                	li	a1,0
1f800c1e:	453d                	li	a0,15
1f800c20:	3b95                	jal	1f800994 <omw_gpio_init>
omw_gpio_set_output_en(OMW_GPIO_PIN15,ENABLE);
1f800c22:	4585                	li	a1,1
1f800c24:	453d                	li	a0,15
1f800c26:	3b49                	jal	1f8009b8 <omw_gpio_set_output_en>
omw_gpio_set_output(OMW_GPIO_PIN15,LOW);
1f800c28:	4581                	li	a1,0
1f800c2a:	453d                	li	a0,15
1f800c2c:	3b5d                	jal	1f8009e2 <omw_gpio_set_output>
	// 使能LED的IO
	// 设置0、1、2为输入上拉高电平
	omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800c2e:	4601                	li	a2,0
1f800c30:	02000593          	li	a1,32
1f800c34:	4501                	li	a0,0
1f800c36:	3bb9                	jal	1f800994 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800c38:	4601                	li	a2,0
1f800c3a:	02000593          	li	a1,32
1f800c3e:	4505                	li	a0,1
1f800c40:	3b91                	jal	1f800994 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800c42:	4601                	li	a2,0
1f800c44:	02000593          	li	a1,32
1f800c48:	4509                	li	a0,2
1f800c4a:	33a9                	jal	1f800994 <omw_gpio_init>
#endif
}
1f800c4c:	4082                	lw	ra,0(sp)
1f800c4e:	0111                	addi	sp,sp,4
1f800c50:	8082                	ret

1f800c52 <hc_irq_init>:
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
1f800c52:	e08007b7          	lui	a5,0xe0800
1f800c56:	43dc                	lw	a5,4(a5)
1f800c58:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800c5a:	8bbd                	andi	a5,a5,15
1f800c5c:	4621                	li	a2,8
1f800c5e:	8e1d                	sub	a2,a2,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800c60:	e08016b7          	lui	a3,0xe0801
1f800c64:	0a36c783          	lbu	a5,163(a3) # e08010a3 <__StackTop+0xc07fd0a3>
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
1f800c68:	0ff00713          	li	a4,255
1f800c6c:	00c71733          	sll	a4,a4,a2
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
1f800c70:	fff74713          	not	a4,a4
1f800c74:	8ff9                	and	a5,a5,a4
1f800c76:	4711                	li	a4,4
1f800c78:	00c71733          	sll	a4,a4,a2
1f800c7c:	8fd9                	or	a5,a5,a4
1f800c7e:	0ff7f793          	zext.b	a5,a5
1f800c82:	0af681a3          	sb	a5,163(a3)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
1f800c86:	0a16c783          	lbu	a5,161(a3)
1f800c8a:	0017e793          	ori	a5,a5,1
1f800c8e:	0af680a3          	sb	a5,161(a3)

void hc_irq_init(void)
{
	NVIC_SetPriority(TIMER0_IRQn,IRQ_CRITICAL_PRIORITY);
	NVIC_EnableIRQ(TIMER0_IRQn);								//总中断开启  
}
1f800c92:	8082                	ret

1f800c94 <hc_Timer_init>:

void hc_Timer_init(void)
{
1f800c94:	1121                	addi	sp,sp,-24
1f800c96:	ca06                	sw	ra,20(sp)
1f800c98:	c822                	sw	s0,16(sp)
	num_timer1 = 0;
1f800c9a:	200017b7          	lui	a5,0x20001
1f800c9e:	22078aa3          	sb	zero,565(a5) # 20001235 <num_timer1>
	num_timer2 = 0;
1f800ca2:	200017b7          	lui	a5,0x20001
1f800ca6:	22078a23          	sb	zero,564(a5) # 20001234 <num_timer2>
	
	hc_irq_init();
1f800caa:	3765                	jal	1f800c52 <hc_irq_init>
		
	TIMER_InitTypeDef timer_struct_0;
	omw_timer_struct_init(&timer_struct_0);
1f800cac:	850a                	mv	a0,sp
1f800cae:	3bb5                	jal	1f800a2a <omw_timer_struct_init>
	timer_struct_0.timer_mode = OMW_TIMER_MODE_USER_DEFINED;	//自由定义count数值，free_mode模式下，计数器数值最大为65535
1f800cb0:	4789                	li	a5,2
1f800cb2:	00f10123          	sb	a5,2(sp)
	timer_struct_0.timer_clk_divide = OMW_TIMER_CLK_DIVIDE_2;	//时钟分频，默认二分频
1f800cb6:	c602                	sw	zero,12(sp)
	timer_struct_0.timer_clk = OMW_TIMER_CLK_SEL_XTAL24M;		//时钟选择
1f800cb8:	00011423          	sh	zero,8(sp)
	timer_struct_0.timer_loadcount = 6000;						//定义count数值，当前设定下以12M时钟计数自减,0.5ms进入中断一次
1f800cbc:	6785                	lui	a5,0x1
1f800cbe:	77078793          	addi	a5,a5,1904 # 1770 <__STACK_SIZE+0x1470>
1f800cc2:	00f11223          	sh	a5,4(sp)
	timer_struct_0.timer_pwm_en = OMW_TIMER_PWM_DISABLE;		//PWM使能位
1f800cc6:	00010023          	sb	zero,0(sp)
	omw_timer_en(TIMER0,DISABLE);
1f800cca:	4581                	li	a1,0
1f800ccc:	4501                	li	a0,0
1f800cce:	3bb5                	jal	1f800a4a <omw_timer_en>
	omw_timer_init(TIMER0,&timer_struct_0);
1f800cd0:	858a                	mv	a1,sp
1f800cd2:	4501                	li	a0,0
1f800cd4:	336d                	jal	1f800a7e <omw_timer_init>
	omw_timer_it_en(TIMER0,ENABLE);
1f800cd6:	4585                	li	a1,1
1f800cd8:	4501                	li	a0,0
1f800cda:	3dbd                	jal	1f800b58 <omw_timer_it_en>
	omw_timer_en(TIMER0,ENABLE);
1f800cdc:	4585                	li	a1,1
1f800cde:	4501                	li	a0,0
1f800ce0:	33ad                	jal	1f800a4a <omw_timer_en>
}
1f800ce2:	40d2                	lw	ra,20(sp)
1f800ce4:	4442                	lw	s0,16(sp)
1f800ce6:	0161                	addi	sp,sp,24
1f800ce8:	8082                	ret

1f800cea <omw_get_uart_clk>:

uint8_t  uart_irq_id[OMW_MAX_UART_NUM] = {UART0_IRQn, UART1_IRQn};

uint32_t omw_get_uart_clk()
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1f800cea:	400007b7          	lui	a5,0x40000
1f800cee:	53dc                	lw	a5,36(a5)
1f800cf0:	83a9                	srli	a5,a5,0xa
1f800cf2:	8b8d                	andi	a5,a5,3
1f800cf4:	4709                	li	a4,2
    {
        return 48000000;
    }
    else
    {
        return 24000000;
1f800cf6:	016e3537          	lui	a0,0x16e3
1f800cfa:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16a3600>
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
1f800cfe:	00e78363          	beq	a5,a4,1f800d04 <omw_get_uart_clk+0x1a>
    }
}
1f800d02:	8082                	ret
        return 48000000;
1f800d04:	02dc7537          	lui	a0,0x2dc7
1f800d08:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2d86c00>
1f800d0c:	8082                	ret

1f800d0e <key_scan>:
// /******************************************************
//  *               Function Definitions
//  ******************************************************/

void key_scan(void)
{
1f800d0e:	1151                	addi	sp,sp,-12
1f800d10:	c406                	sw	ra,8(sp)
1f800d12:	c222                	sw	s0,4(sp)
1f800d14:	c026                	sw	s1,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN10, HIGH);
1f800d16:	4585                	li	a1,1
1f800d18:	4529                	li	a0,10
1f800d1a:	31e1                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN11, HIGH);
1f800d1c:	4585                	li	a1,1
1f800d1e:	452d                	li	a0,11
1f800d20:	31c9                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN12, HIGH);
1f800d22:	4585                	li	a1,1
1f800d24:	4531                	li	a0,12
1f800d26:	3975                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN14, HIGH);
1f800d28:	4585                	li	a1,1
1f800d2a:	4539                	li	a0,14
1f800d2c:	395d                	jal	1f8009e2 <omw_gpio_set_output>
    if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800d2e:	4501                	li	a0,0
1f800d30:	3995                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800d32:	84aa                	mv	s1,a0
1f800d34:	00153413          	seqz	s0,a0
1f800d38:	0432                	slli	s0,s0,0xc
    if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800d3a:	4505                	li	a0,1
1f800d3c:	31a5                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800d3e:	ed0d                	bnez	a0,1f800d78 <key_scan+0x6a>
        key_value |= KEY_S14;
1f800d40:	6709                	lui	a4,0x2
1f800d42:	8f41                	or	a4,a4,s0
    uint32_t key_value_temp;

    key_value_temp = s_key_scan_get_bitmap_value();
    key_value_temp = key_value_temp ^ S_KEY_IDLE_VALUE; 

    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800d44:	20001637          	lui	a2,0x20001
1f800d48:	24062783          	lw	a5,576(a2) # 20001240 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800d4c:	200016b7          	lui	a3,0x20001
1f800d50:	24468693          	addi	a3,a3,580 # 20001244 <g_key_scan_value>
1f800d54:	c29c                	sw	a5,0(a3)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800d56:	00f745b3          	xor	a1,a4,a5
    else
    {
        g_key_scan_value.value = key_value_temp;
    }

    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800d5a:	c2cc                	sw	a1,4(a3)
    last_key_value_temp = key_value_temp;
1f800d5c:	24e62023          	sw	a4,576(a2)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800d60:	02f70f63          	beq	a4,a5,1f800d9e <key_scan+0x90>
    {
        g_key_scan_value.pressed_cnt++;
    }
    else
    {
        g_key_scan_value.pressed_cnt = 0;
1f800d64:	4701                	li	a4,0
1f800d66:	200017b7          	lui	a5,0x20001
1f800d6a:	24e79623          	sh	a4,588(a5) # 2000124c <g_key_scan_value+0x8>
    }
}
1f800d6e:	40a2                	lw	ra,8(sp)
1f800d70:	4412                	lw	s0,4(sp)
1f800d72:	4482                	lw	s1,0(sp)
1f800d74:	0131                	addi	sp,sp,12
1f800d76:	8082                	ret
    if (key_value == KEY_NONE)
1f800d78:	ec8d                	bnez	s1,1f800db2 <key_scan+0xa4>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800d7a:	200016b7          	lui	a3,0x20001
1f800d7e:	2406a783          	lw	a5,576(a3) # 20001240 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800d82:	20001737          	lui	a4,0x20001
1f800d86:	24470713          	addi	a4,a4,580 # 20001244 <g_key_scan_value>
1f800d8a:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800d8c:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800d90:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f800d92:	2486a023          	sw	s0,576(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800d96:	00878663          	beq	a5,s0,1f800da2 <key_scan+0x94>
        g_key_scan_value.pressed_cnt = 0;
1f800d9a:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800d9c:	f469                	bnez	s0,1f800d66 <key_scan+0x58>
        g_key_scan_value.pressed_cnt = 0;
1f800d9e:	4701                	li	a4,0
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800da0:	d3f9                	beqz	a5,1f800d66 <key_scan+0x58>
        g_key_scan_value.pressed_cnt++;
1f800da2:	200017b7          	lui	a5,0x20001
1f800da6:	24c7d703          	lhu	a4,588(a5) # 2000124c <g_key_scan_value+0x8>
1f800daa:	0705                	addi	a4,a4,1
1f800dac:	0742                	slli	a4,a4,0x10
1f800dae:	8341                	srli	a4,a4,0x10
1f800db0:	bf5d                	j	1f800d66 <key_scan+0x58>
        omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800db2:	4581                	li	a1,0
1f800db4:	4529                	li	a0,10
1f800db6:	3135                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800db8:	4585                	li	a1,1
1f800dba:	452d                	li	a0,11
1f800dbc:	311d                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800dbe:	4585                	li	a1,1
1f800dc0:	4531                	li	a0,12
1f800dc2:	3105                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800dc4:	4585                	li	a1,1
1f800dc6:	4539                	li	a0,14
1f800dc8:	3929                	jal	1f8009e2 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800dca:	4501                	li	a0,0
1f800dcc:	3ee1                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800dce:	00153413          	seqz	s0,a0
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800dd2:	4505                	li	a0,1
1f800dd4:	3ec1                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800dd6:	e119                	bnez	a0,1f800ddc <key_scan+0xce>
            key_value |= KEY_S5;
1f800dd8:	01046413          	ori	s0,s0,16
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800ddc:	4509                	li	a0,2
1f800dde:	36d9                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800de0:	e119                	bnez	a0,1f800de6 <key_scan+0xd8>
            key_value |= KEY_S9;
1f800de2:	10046413          	ori	s0,s0,256
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800de6:	4585                	li	a1,1
1f800de8:	4529                	li	a0,10
1f800dea:	3ee5                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800dec:	4581                	li	a1,0
1f800dee:	452d                	li	a0,11
1f800df0:	3ecd                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800df2:	4585                	li	a1,1
1f800df4:	4531                	li	a0,12
1f800df6:	36f5                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800df8:	4585                	li	a1,1
1f800dfa:	4539                	li	a0,14
1f800dfc:	36dd                	jal	1f8009e2 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800dfe:	4501                	li	a0,0
1f800e00:	3655                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e02:	e119                	bnez	a0,1f800e08 <key_scan+0xfa>
            key_value |= KEY_S2;
1f800e04:	00246413          	ori	s0,s0,2
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800e08:	4505                	li	a0,1
1f800e0a:	3e69                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e0c:	e119                	bnez	a0,1f800e12 <key_scan+0x104>
            key_value |= KEY_S6;
1f800e0e:	02046413          	ori	s0,s0,32
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800e12:	4509                	li	a0,2
1f800e14:	3e41                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e16:	e119                	bnez	a0,1f800e1c <key_scan+0x10e>
            key_value |= KEY_S10;
1f800e18:	20046413          	ori	s0,s0,512
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800e1c:	4585                	li	a1,1
1f800e1e:	4529                	li	a0,10
1f800e20:	36c9                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800e22:	4585                	li	a1,1
1f800e24:	452d                	li	a0,11
1f800e26:	3e75                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800e28:	4581                	li	a1,0
1f800e2a:	4531                	li	a0,12
1f800e2c:	3e5d                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,HIGH);
1f800e2e:	4585                	li	a1,1
1f800e30:	4539                	li	a0,14
1f800e32:	3e45                	jal	1f8009e2 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800e34:	4501                	li	a0,0
1f800e36:	36bd                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e38:	e119                	bnez	a0,1f800e3e <key_scan+0x130>
            key_value |= KEY_S3;
1f800e3a:	00446413          	ori	s0,s0,4
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800e3e:	4505                	li	a0,1
1f800e40:	3695                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e42:	e119                	bnez	a0,1f800e48 <key_scan+0x13a>
            key_value |= KEY_S7;
1f800e44:	04046413          	ori	s0,s0,64
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800e48:	4509                	li	a0,2
1f800e4a:	3ea9                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e4c:	e119                	bnez	a0,1f800e52 <key_scan+0x144>
            key_value |= KEY_S11;
1f800e4e:	40046413          	ori	s0,s0,1024
        omw_gpio_set_output(OMW_GPIO_PIN10,HIGH);
1f800e52:	4585                	li	a1,1
1f800e54:	4529                	li	a0,10
1f800e56:	3671                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN11,HIGH);
1f800e58:	4585                	li	a1,1
1f800e5a:	452d                	li	a0,11
1f800e5c:	3659                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN12,HIGH);
1f800e5e:	4585                	li	a1,1
1f800e60:	4531                	li	a0,12
1f800e62:	3641                	jal	1f8009e2 <omw_gpio_set_output>
        omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800e64:	4581                	li	a1,0
1f800e66:	4539                	li	a0,14
1f800e68:	3ead                	jal	1f8009e2 <omw_gpio_set_output>
        if (omw_gpio_read_input_data(OMW_GPIO_PIN0) == LOW)
1f800e6a:	4501                	li	a0,0
1f800e6c:	3e25                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e6e:	e119                	bnez	a0,1f800e74 <key_scan+0x166>
            key_value |= KEY_S4;
1f800e70:	00846413          	ori	s0,s0,8
        if (omw_gpio_read_input_data(OMW_GPIO_PIN1) == LOW)
1f800e74:	4505                	li	a0,1
1f800e76:	363d                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e78:	e119                	bnez	a0,1f800e7e <key_scan+0x170>
            key_value |= KEY_S8;
1f800e7a:	08046413          	ori	s0,s0,128
        if (omw_gpio_read_input_data(OMW_GPIO_PIN2) == LOW)
1f800e7e:	4509                	li	a0,2
1f800e80:	3615                	jal	1f8009a4 <omw_gpio_read_input_data>
1f800e82:	e511                	bnez	a0,1f800e8e <key_scan+0x180>
            key_value |= KEY_S12;
1f800e84:	6785                	lui	a5,0x1
1f800e86:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f800e8a:	8c5d                	or	s0,s0,a5
1f800e8c:	b5fd                	j	1f800d7a <key_scan+0x6c>
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800e8e:	200016b7          	lui	a3,0x20001
1f800e92:	2406a783          	lw	a5,576(a3) # 20001240 <last_key_value_temp.1>
    if (key_unstable_flag != 0)
1f800e96:	20001737          	lui	a4,0x20001
1f800e9a:	24470713          	addi	a4,a4,580 # 20001244 <g_key_scan_value>
1f800e9e:	c31c                	sw	a5,0(a4)
    key_unstable_flag = key_value_temp ^ last_key_value_temp;
1f800ea0:	0087c633          	xor	a2,a5,s0
    g_key_scan_value.change_flg = last_key_value_temp ^ key_value_temp;
1f800ea4:	c350                	sw	a2,4(a4)
    last_key_value_temp = key_value_temp;
1f800ea6:	2486a023          	sw	s0,576(a3)
    if (((g_key_scan_value.change_flg == 0x00) || (g_key_scan_value.value == g_key_scan_value.change_flg)) && (g_key_scan_value.value != 0x00))
1f800eaa:	ee8798e3          	bne	a5,s0,1f800d9a <key_scan+0x8c>
1f800eae:	bdc5                	j	1f800d9e <key_scan+0x90>

1f800eb0 <key_is_pressed>:



uint8_t key_is_pressed()
{
    if((g_key_scan_value.value != 0x00) || (g_key_scan_value.change_flg != 0x00))
1f800eb0:	200017b7          	lui	a5,0x20001
1f800eb4:	24478793          	addi	a5,a5,580 # 20001244 <g_key_scan_value>
1f800eb8:	4388                	lw	a0,0(a5)
1f800eba:	43dc                	lw	a5,4(a5)
1f800ebc:	8d5d                	or	a0,a0,a5
    {
        return 1;
    }
    return 0;
}
1f800ebe:	00a03533          	snez	a0,a0
1f800ec2:	8082                	ret

1f800ec4 <key_enter_sleep>:

    FPBIE = 0; 
}
#else
void key_enter_sleep(void)
{
1f800ec4:	1171                	addi	sp,sp,-4
1f800ec6:	c006                	sw	ra,0(sp)
    omw_gpio_set_output(OMW_GPIO_PIN10,LOW);
1f800ec8:	4581                	li	a1,0
1f800eca:	4529                	li	a0,10
1f800ecc:	3e19                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN11,LOW);
1f800ece:	4581                	li	a1,0
1f800ed0:	452d                	li	a0,11
1f800ed2:	3e01                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN12,LOW);
1f800ed4:	4581                	li	a1,0
1f800ed6:	4531                	li	a0,12
1f800ed8:	3629                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN14,LOW);
1f800eda:	4581                	li	a1,0
1f800edc:	4539                	li	a0,14
1f800ede:	3611                	jal	1f8009e2 <omw_gpio_set_output>
    omw_gpio_set_output(OMW_GPIO_PIN15,LOW);
1f800ee0:	4581                	li	a1,0
1f800ee2:	453d                	li	a0,15
1f800ee4:	3cfd                	jal	1f8009e2 <omw_gpio_set_output>

    omw_gpio_init(OMW_GPIO_PIN0, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800ee6:	4601                	li	a2,0
1f800ee8:	02000593          	li	a1,32
1f800eec:	4501                	li	a0,0
1f800eee:	345d                	jal	1f800994 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN1, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800ef0:	4601                	li	a2,0
1f800ef2:	02000593          	li	a1,32
1f800ef6:	4505                	li	a0,1
1f800ef8:	3c71                	jal	1f800994 <omw_gpio_init>
	omw_gpio_init(OMW_GPIO_PIN2, OMW_GPIO_MODE_IN_PULL_UP, OMW_GPIO_DRIVE_STRENTH0);
1f800efa:	4601                	li	a2,0
1f800efc:	02000593          	li	a1,32
1f800f00:	4509                	li	a0,2
1f800f02:	3c49                	jal	1f800994 <omw_gpio_init>
}
1f800f04:	4082                	lw	ra,0(sp)
1f800f06:	0111                	addi	sp,sp,4
1f800f08:	8082                	ret

1f800f0a <omw_wdt_feed>:
#include "omw_wdt.h"
//#include "math.h"

void omw_wdt_feed(uint16_t ms)
{
	uint16_t time = (32000 - ms)/125;
1f800f0a:	67a1                	lui	a5,0x8
1f800f0c:	d0078793          	addi	a5,a5,-768 # 7d00 <__RAM_SIZE+0x3d00>
1f800f10:	8f89                	sub	a5,a5,a0
1f800f12:	07d00713          	li	a4,125
1f800f16:	02e7c7b3          	div	a5,a5,a4
//	uint16_t time = 256-ceil(ms/125);
	SYS_CTRL->WDT_SET = time;
1f800f1a:	0ff7f793          	zext.b	a5,a5
1f800f1e:	40000737          	lui	a4,0x40000
1f800f22:	10f70023          	sb	a5,256(a4) # 40000100 <__StackTop+0x1fffc100>
}
1f800f26:	8082                	ret

1f800f28 <omw_wdt_en>:


void omw_wdt_en(FunctionalState NEWSTATE)
{
//	assert_param(IS_FUNCTIONAL_STATE(NEWSTATE));
	if(NEWSTATE != DISABLE)
1f800f28:	c911                	beqz	a0,1f800f3c <omw_wdt_en+0x14>
		SYS_CTRL->WDT_CFG |= ENABLE;
1f800f2a:	40000737          	lui	a4,0x40000
1f800f2e:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
1f800f32:	0017e793          	ori	a5,a5,1
1f800f36:	10f70223          	sb	a5,260(a4)
1f800f3a:	8082                	ret
	else
		SYS_CTRL->WDT_CFG &= ~ENABLE;
1f800f3c:	40000737          	lui	a4,0x40000
1f800f40:	10474783          	lbu	a5,260(a4) # 40000104 <__StackTop+0x1fffc104>
1f800f44:	0fe7f793          	andi	a5,a5,254
1f800f48:	10f70223          	sb	a5,260(a4)
}
1f800f4c:	8082                	ret

1f800f4e <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f800f4e:	1f802737          	lui	a4,0x1f802
1f800f52:	6bc70713          	addi	a4,a4,1724 # 1f8026bc <__copy_table_start__>
1f800f56:	1f8027b7          	lui	a5,0x1f802
1f800f5a:	6c878793          	addi	a5,a5,1736 # 1f8026c8 <__copy_table_end__>
1f800f5e:	86ba                	mv	a3,a4
1f800f60:	853e                	mv	a0,a5
1f800f62:	04f76563          	bltu	a4,a5,1f800fac <ram_init+0x5e>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f800f66:	1f802737          	lui	a4,0x1f802
1f800f6a:	6c870713          	addi	a4,a4,1736 # 1f8026c8 <__copy_table_end__>
1f800f6e:	1f8027b7          	lui	a5,0x1f802
1f800f72:	6d078793          	addi	a5,a5,1744 # 1f8026d0 <__etext>
1f800f76:	06f77063          	bgeu	a4,a5,1f800fd6 <ram_init+0x88>
1f800f7a:	86ba                	mv	a3,a4
1f800f7c:	1f8025b7          	lui	a1,0x1f802
1f800f80:	6cf58593          	addi	a1,a1,1743 # 1f8026cf <__copy_table_end__+0x7>
1f800f84:	8d99                	sub	a1,a1,a4
1f800f86:	99e1                	andi	a1,a1,-8
1f800f88:	05a1                	addi	a1,a1,8
1f800f8a:	95ba                	add	a1,a1,a4
1f800f8c:	a089                	j	1f800fce <ram_init+0x80>
            pTable->dest[i] = pTable->src[i];
1f800f8e:	00279613          	slli	a2,a5,0x2
1f800f92:	4298                	lw	a4,0(a3)
1f800f94:	9732                	add	a4,a4,a2
1f800f96:	430c                	lw	a1,0(a4)
1f800f98:	42d8                	lw	a4,4(a3)
1f800f9a:	9732                	add	a4,a4,a2
1f800f9c:	c30c                	sw	a1,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f800f9e:	0785                	addi	a5,a5,1
1f800fa0:	4698                	lw	a4,8(a3)
1f800fa2:	fee7e6e3          	bltu	a5,a4,1f800f8e <ram_init+0x40>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
1f800fa6:	06b1                	addi	a3,a3,12
1f800fa8:	faa6ffe3          	bgeu	a3,a0,1f800f66 <ram_init+0x18>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f800fac:	4698                	lw	a4,8(a3)
1f800fae:	4781                	li	a5,0
1f800fb0:	ff79                	bnez	a4,1f800f8e <ram_init+0x40>
1f800fb2:	bfd5                	j	1f800fa6 <ram_init+0x58>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
1f800fb4:	4298                	lw	a4,0(a3)
1f800fb6:	00279613          	slli	a2,a5,0x2
1f800fba:	9732                	add	a4,a4,a2
1f800fbc:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f800fc0:	0785                	addi	a5,a5,1
1f800fc2:	42d8                	lw	a4,4(a3)
1f800fc4:	fee7e8e3          	bltu	a5,a4,1f800fb4 <ram_init+0x66>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1f800fc8:	06a1                	addi	a3,a3,8
1f800fca:	00b68663          	beq	a3,a1,1f800fd6 <ram_init+0x88>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1f800fce:	42d8                	lw	a4,4(a3)
1f800fd0:	4781                	li	a5,0
1f800fd2:	f36d                	bnez	a4,1f800fb4 <ram_init+0x66>
1f800fd4:	bfd5                	j	1f800fc8 <ram_init+0x7a>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
1f800fd6:	8082                	ret

1f800fd8 <SystemInit>:

void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
1f800fd8:	1161                	addi	sp,sp,-8
1f800fda:	c206                	sw	ra,4(sp)
1f800fdc:	c022                	sw	s0,0(sp)
    EN_RTC();
1f800fde:	40080437          	lui	s0,0x40080
1f800fe2:	4785                	li	a5,1
1f800fe4:	c83c                	sw	a5,80(s0)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
1f800fe6:	42000737          	lui	a4,0x42000
1f800fea:	6785                	lui	a5,0x1
1f800fec:	70178793          	addi	a5,a5,1793 # 1701 <__STACK_SIZE+0x1401>
1f800ff0:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>

    #ifndef OMW_ON_FPGA
    #ifndef OMW_MCU_ONLY
    PMU_OnChip_Init();
1f800ff4:	265000ef          	jal	1f801a58 <PMU_OnChip_Init>
    #endif
    #endif

	#ifdef OMW_EN_DEEP_SLEEP
    #ifndef OMW_OTP_ROM_TEST
    AON_CTRL->AON_CTRL0 = 0x7A;
1f800ff8:	07a00793          	li	a5,122
1f800ffc:	00f40023          	sb	a5,0(s0) # 40080000 <__StackTop+0x2007c000>
    #else
    AON_CTRL->AON_CTRL0 = 0xFA;
    #endif
    AON_CTRL->GOSLEEP   = 0;
1f801000:	04040423          	sb	zero,72(s0)

    #ifdef OMW_EN_FORCE_SLEEP
    force_sleep_wakeup_check();
    #endif

    (void)omw_sleep_clr_wkup_rec();
1f801004:	2a51                	jal	1f801198 <omw_sleep_clr_wkup_rec>
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
1f801006:	400007b7          	lui	a5,0x40000
1f80100a:	53d8                	lw	a4,36(a5)
1f80100c:	22076713          	ori	a4,a4,544
1f801010:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
1f801012:	53d8                	lw	a4,36(a5)
1f801014:	fffd06b7          	lui	a3,0xfffd0
1f801018:	16fd                	addi	a3,a3,-1 # fffcffff <__StackTop+0xdffcbfff>
1f80101a:	8f75                	and	a4,a4,a3
1f80101c:	66c1                	lui	a3,0x10
1f80101e:	8f55                	or	a4,a4,a3
1f801020:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
1f801022:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // int t = *(volatile int *)(0x40000024);
    // t = t + (0x02<<18);
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
1f801026:	00c72537          	lui	a0,0xc72
1f80102a:	3f850513          	addi	a0,a0,1016 # c723f8 <__ROM_SIZE+0xc323f8>
1f80102e:	007ff097          	auipc	ra,0x7ff
1f801032:	554080e7          	jalr	1364(ra) # 20000582 <unused_gpio_mask_parse_and_set>
    #endif
}
1f801036:	4092                	lw	ra,4(sp)
1f801038:	4402                	lw	s0,0(sp)
1f80103a:	0121                	addi	sp,sp,8
1f80103c:	8082                	ret

1f80103e <TIMER0_Handler>:
    RF_2G4_RADIO_Handler();
}
#endif

ATTRIBUTE_ISR void  TIMER0_Handler(void)
{
1f80103e:	fd810113          	addi	sp,sp,-40
1f801042:	d206                	sw	ra,36(sp)
1f801044:	d016                	sw	t0,32(sp)
1f801046:	ce1a                	sw	t1,28(sp)
1f801048:	cc1e                	sw	t2,24(sp)
1f80104a:	ca2a                	sw	a0,20(sp)
1f80104c:	c82e                	sw	a1,16(sp)
1f80104e:	c632                	sw	a2,12(sp)
1f801050:	c436                	sw	a3,8(sp)
1f801052:	c23a                	sw	a4,4(sp)
1f801054:	c03e                	sw	a5,0(sp)
    omw_timer_it_clr();
1f801056:	3e1d                	jal	1f800b8c <omw_timer_it_clr>
	num_timer1++;
1f801058:	200017b7          	lui	a5,0x20001
1f80105c:	2357c703          	lbu	a4,565(a5) # 20001235 <num_timer1>
1f801060:	0705                	addi	a4,a4,1
1f801062:	0ff77713          	zext.b	a4,a4
1f801066:	22e78aa3          	sb	a4,565(a5)
	num_timer2++;
1f80106a:	200016b7          	lui	a3,0x20001
1f80106e:	2346c783          	lbu	a5,564(a3) # 20001234 <num_timer2>
1f801072:	0785                	addi	a5,a5,1
1f801074:	0ff7f793          	zext.b	a5,a5
1f801078:	22f68a23          	sb	a5,564(a3)
	if (num_timer1>=20) {
1f80107c:	46cd                	li	a3,19
1f80107e:	00e6fb63          	bgeu	a3,a4,1f801094 <TIMER0_Handler+0x56>
		num_timer1 = 0;
1f801082:	20001737          	lui	a4,0x20001
1f801086:	22070aa3          	sb	zero,565(a4) # 20001235 <num_timer1>
		Key_status = 1;
1f80108a:	20001737          	lui	a4,0x20001
1f80108e:	4685                	li	a3,1
1f801090:	22d709a3          	sb	a3,563(a4) # 20001233 <Key_status>
	}
	
	if (num_timer2>=20) {
1f801094:	474d                	li	a4,19
1f801096:	00f77b63          	bgeu	a4,a5,1f8010ac <TIMER0_Handler+0x6e>
		num_timer2 = 0;
1f80109a:	200017b7          	lui	a5,0x20001
1f80109e:	22078a23          	sb	zero,564(a5) # 20001234 <num_timer2>
		Sleep_flg = 1;
1f8010a2:	200017b7          	lui	a5,0x20001
1f8010a6:	4705                	li	a4,1
1f8010a8:	22e78923          	sb	a4,562(a5) # 20001232 <Sleep_flg>
	}
}
1f8010ac:	5092                	lw	ra,36(sp)
1f8010ae:	5282                	lw	t0,32(sp)
1f8010b0:	4372                	lw	t1,28(sp)
1f8010b2:	43e2                	lw	t2,24(sp)
1f8010b4:	4552                	lw	a0,20(sp)
1f8010b6:	45c2                	lw	a1,16(sp)
1f8010b8:	4632                	lw	a2,12(sp)
1f8010ba:	46a2                	lw	a3,8(sp)
1f8010bc:	4712                	lw	a4,4(sp)
1f8010be:	4782                	lw	a5,0(sp)
1f8010c0:	02810113          	addi	sp,sp,40
1f8010c4:	30200073          	mret

1f8010c8 <t1001_sleep_restore_uart_reg_info>:
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
    }
}

void t1001_sleep_restore_uart_reg_info(uint32_t * uart, uint32_t * save_buf)
{
1f8010c8:	1141                	addi	sp,sp,-16
1f8010ca:	c606                	sw	ra,12(sp)
1f8010cc:	c422                	sw	s0,8(sp)
1f8010ce:	c226                	sw	s1,4(sp)
1f8010d0:	c02a                	sw	a0,0(sp)
1f8010d2:	84ae                	mv	s1,a1
    volatile uint32_t * uart_reg_base = (volatile uint32_t *)uart;

    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f8010d4:	4401                	li	s0,0
1f8010d6:	a01d                	j	1f8010fc <t1001_sleep_restore_uart_reg_info+0x34>
    {
        if (i == IER_DLL)
        {
            wait_uart_not_busy(uart);
1f8010d8:	4502                	lw	a0,0(sp)
1f8010da:	f64ff0ef          	jal	1f80083e <wait_uart_not_busy>

            uart_reg_base[OMW_UART_LCR] |= 0x80; //LCR_DLAB
1f8010de:	4702                	lw	a4,0(sp)
1f8010e0:	475c                	lw	a5,12(a4)
1f8010e2:	0807e793          	ori	a5,a5,128
1f8010e6:	c75c                	sw	a5,12(a4)
        }

        uart_reg_base[uart_addr_idx_list[i]] = save_buf[i];
1f8010e8:	200007b7          	lui	a5,0x20000
1f8010ec:	0e17c783          	lbu	a5,225(a5) # 200000e1 <uart_addr_idx_list+0x5>
1f8010f0:	078a                	slli	a5,a5,0x2
1f8010f2:	97ba                	add	a5,a5,a4
1f8010f4:	4098                	lw	a4,0(s1)
1f8010f6:	c398                	sw	a4,0(a5)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f8010f8:	0405                	addi	s0,s0,1
1f8010fa:	0491                	addi	s1,s1,4
        if (i == IER_DLL)
1f8010fc:	4795                	li	a5,5
1f8010fe:	fcf40de3          	beq	s0,a5,1f8010d8 <t1001_sleep_restore_uart_reg_info+0x10>
        uart_reg_base[uart_addr_idx_list[i]] = save_buf[i];
1f801102:	200007b7          	lui	a5,0x20000
1f801106:	0dc78793          	addi	a5,a5,220 # 200000dc <uart_addr_idx_list>
1f80110a:	97a2                	add	a5,a5,s0
1f80110c:	0007c783          	lbu	a5,0(a5)
1f801110:	078a                	slli	a5,a5,0x2
1f801112:	4702                	lw	a4,0(sp)
1f801114:	97ba                	add	a5,a5,a4
1f801116:	4098                	lw	a4,0(s1)
1f801118:	c398                	sw	a4,0(a5)

        if (i == IER_DLF)
1f80111a:	479d                	li	a5,7
1f80111c:	fcf41ee3          	bne	s0,a5,1f8010f8 <t1001_sleep_restore_uart_reg_info+0x30>
        {
            uart_reg_base[OMW_UART_LCR] &= (~0x80); //LCR_DLAB
1f801120:	4702                	lw	a4,0(sp)
1f801122:	475c                	lw	a5,12(a4)
1f801124:	f7f7f793          	andi	a5,a5,-129
1f801128:	c75c                	sw	a5,12(a4)
        }
    }
}
1f80112a:	40b2                	lw	ra,12(sp)
1f80112c:	4422                	lw	s0,8(sp)
1f80112e:	4492                	lw	s1,4(sp)
1f801130:	0141                	addi	sp,sp,16
1f801132:	8082                	ret

1f801134 <t1001_cfg_wakeup_gpio>:

#define MAX_GPIO_NR  24
uint32_t   unused_gpio_mask_when_sleep;

void t1001_cfg_wakeup_gpio(uint32_t gpio_mask, uint8_t is_n_wakeup)
{
1f801134:	1131                	addi	sp,sp,-20
1f801136:	c806                	sw	ra,16(sp)
1f801138:	c622                	sw	s0,12(sp)
1f80113a:	c426                	sw	s1,8(sp)
1f80113c:	84aa                	mv	s1,a0
1f80113e:	c22e                	sw	a1,4(sp)
    unused_gpio_mask_when_sleep &= ~gpio_mask;
1f801140:	20001737          	lui	a4,0x20001
1f801144:	fff54793          	not	a5,a0
1f801148:	25072683          	lw	a3,592(a4) # 20001250 <unused_gpio_mask_when_sleep>
1f80114c:	8ff5                	and	a5,a5,a3
1f80114e:	24f72823          	sw	a5,592(a4)

    for (int i = 0; i < MAX_GPIO_NR; i++)
1f801152:	0015b793          	seqz	a5,a1
1f801156:	0796                	slli	a5,a5,0x5
1f801158:	02078793          	addi	a5,a5,32
1f80115c:	c03e                	sw	a5,0(sp)
1f80115e:	4401                	li	s0,0
1f801160:	a029                	j	1f80116a <t1001_cfg_wakeup_gpio+0x36>
1f801162:	0405                	addi	s0,s0,1
1f801164:	47e1                	li	a5,24
1f801166:	00f40b63          	beq	s0,a5,1f80117c <t1001_cfg_wakeup_gpio+0x48>
    {
        if ((gpio_mask >> i) & 0x1)
1f80116a:	0084d7b3          	srl	a5,s1,s0
1f80116e:	8b85                	andi	a5,a5,1
1f801170:	dbed                	beqz	a5,1f801162 <t1001_cfg_wakeup_gpio+0x2e>
        {
            uint32_t func_val = is_n_wakeup ? 0x20 : 0x40;
            //TODO: if has remap, need to cfg remap regs
            omw_gpio_set_func(i, func_val);
1f801172:	4582                	lw	a1,0(sp)
1f801174:	8522                	mv	a0,s0
1f801176:	ff2ff0ef          	jal	1f800968 <omw_gpio_set_func>
1f80117a:	b7e5                	j	1f801162 <t1001_cfg_wakeup_gpio+0x2e>
        }
    }

    /* Setup the Wakeup Source */
    if (!is_n_wakeup)
1f80117c:	4792                	lw	a5,4(sp)
1f80117e:	eb89                	bnez	a5,1f801190 <t1001_cfg_wakeup_gpio+0x5c>
    {
        AON_CTRL->WAKEUP_CTRL0 = gpio_mask;
1f801180:	400807b7          	lui	a5,0x40080
1f801184:	cb84                	sw	s1,16(a5)
    }
    else
    {
        AON_CTRL->WAKEUP_CTRL1 = gpio_mask;
    }
}
1f801186:	40c2                	lw	ra,16(sp)
1f801188:	4432                	lw	s0,12(sp)
1f80118a:	44a2                	lw	s1,8(sp)
1f80118c:	0151                	addi	sp,sp,20
1f80118e:	8082                	ret
        AON_CTRL->WAKEUP_CTRL1 = gpio_mask;
1f801190:	400807b7          	lui	a5,0x40080
1f801194:	cbc4                	sw	s1,20(a5)
}
1f801196:	bfc5                	j	1f801186 <t1001_cfg_wakeup_gpio+0x52>

1f801198 <omw_sleep_clr_wkup_rec>:

}

uint32_t omw_sleep_clr_wkup_rec()
{
    uint32_t  w_rec = AON_CTRL->WAKEUP_RECORD;
1f801198:	400807b7          	lui	a5,0x40080
1f80119c:	4fc8                	lw	a0,28(a5)

    if (w_rec)
1f80119e:	c515                	beqz	a0,1f8011ca <omw_sleep_clr_wkup_rec+0x32>
{
1f8011a0:	1171                	addi	sp,sp,-4
    {
        AON_CTRL->WAKEUP_CLEAR = w_rec;
1f8011a2:	cf88                	sw	a0,24(a5)
        for (volatile int i = 0; i < 500; i++);
1f8011a4:	c002                	sw	zero,0(sp)
1f8011a6:	4702                	lw	a4,0(sp)
1f8011a8:	1f300793          	li	a5,499
1f8011ac:	00e7c963          	blt	a5,a4,1f8011be <omw_sleep_clr_wkup_rec+0x26>
1f8011b0:	873e                	mv	a4,a5
1f8011b2:	4782                	lw	a5,0(sp)
1f8011b4:	0785                	addi	a5,a5,1 # 40080001 <__StackTop+0x2007c001>
1f8011b6:	c03e                	sw	a5,0(sp)
1f8011b8:	4782                	lw	a5,0(sp)
1f8011ba:	fef75ce3          	bge	a4,a5,1f8011b2 <omw_sleep_clr_wkup_rec+0x1a>
        AON_CTRL->WAKEUP_CLEAR = 0;
1f8011be:	400807b7          	lui	a5,0x40080
1f8011c2:	0007ac23          	sw	zero,24(a5) # 40080018 <__StackTop+0x2007c018>
    }

    return w_rec;
}
1f8011c6:	0111                	addi	sp,sp,4
1f8011c8:	8082                	ret
1f8011ca:	8082                	ret

1f8011cc <omw_sleep_goto_sleep>:
#ifdef CONFIG_OTP_PROGRAM
extern uint8_t has_otp;
#endif

uint32_t omw_sleep_goto_sleep()
{
1f8011cc:	f6c10113          	addi	sp,sp,-148
1f8011d0:	c906                	sw	ra,144(sp)
1f8011d2:	c722                	sw	s0,140(sp)
1f8011d4:	c526                	sw	s1,136(sp)
    #ifdef CONFIG_FLASH_PROGRAM
    has_flash = CONFIG_FLASH_PROGRAM;
1f8011d6:	4405                	li	s0,1
1f8011d8:	200017b7          	lui	a5,0x20001
1f8011dc:	3c878623          	sb	s0,972(a5) # 200013cc <has_flash>
    gpio_vdd_pin1 = OMW_FLASH_VDDIO_PIN1;
1f8011e0:	57fd                	li	a5,-1
1f8011e2:	20000737          	lui	a4,0x20000
1f8011e6:	54f70a23          	sb	a5,1364(a4) # 20000554 <gpio_vdd_pin1>
    gpio_vdd_pin2 = OMW_FLASH_VDDIO_PIN2;
1f8011ea:	20000737          	lui	a4,0x20000
1f8011ee:	54f70aa3          	sb	a5,1365(a4) # 20000555 <gpio_vdd_pin2>
    #endif

    #ifdef CONFIG_OTP_PROGRAM
    has_otp = CONFIG_OTP_PROGRAM;
1f8011f2:	200017b7          	lui	a5,0x20001
1f8011f6:	3c8786a3          	sb	s0,973(a5) # 200013cd <has_otp>
    g_save_buf = reg_save_buf;
1f8011fa:	200014b7          	lui	s1,0x20001
1f8011fe:	103c                	addi	a5,sp,40
1f801200:	26f4a023          	sw	a5,608(s1) # 20001260 <g_save_buf>
    unused_gpio_mask_when_sleep = OMW_WHEN_SLEEP_GPIO_MASK;
1f801204:	20001737          	lui	a4,0x20001
1f801208:	00ffa7b7          	lui	a5,0xffa
1f80120c:	3f878793          	addi	a5,a5,1016 # ffa3f8 <__ROM_SIZE+0xfba3f8>
1f801210:	24f72823          	sw	a5,592(a4) # 20001250 <unused_gpio_mask_when_sleep>
        t1001_cfg_wakeup_gpio(gpioWakeBitMask, 0);
1f801214:	4581                	li	a1,0
1f801216:	4501                	li	a0,0
1f801218:	3f31                	jal	1f801134 <t1001_cfg_wakeup_gpio>
        t1001_cfg_wakeup_gpio(gpionWakeBitMask, 1);
1f80121a:	85a2                	mv	a1,s0
1f80121c:	451d                	li	a0,7
1f80121e:	3f19                	jal	1f801134 <t1001_cfg_wakeup_gpio>
    uart0_save_buf = uart0_save_buf_lc;
1f801220:	200017b7          	lui	a5,0x20001
1f801224:	0038                	addi	a4,sp,8
1f801226:	24e7ae23          	sw	a4,604(a5) # 2000125c <uart0_save_buf>
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f80122a:	1f802437          	lui	s0,0x1f802
1f80122e:	5f840413          	addi	s0,s0,1528 # 1f8025f8 <addr_list>
1f801232:	2604a703          	lw	a4,608(s1)
1f801236:	06040493          	addi	s1,s0,96
        g_save_buf[i] = *(uint32_t *)addr_list[i];
1f80123a:	87a2                	mv	a5,s0
1f80123c:	4394                	lw	a3,0(a5)
1f80123e:	4294                	lw	a3,0(a3)
1f801240:	c314                	sw	a3,0(a4)
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f801242:	0791                	addi	a5,a5,4
1f801244:	0711                	addi	a4,a4,4
1f801246:	fe979be3          	bne	a5,s1,1f80123c <omw_sleep_goto_sleep+0x70>
1f80124a:	003c                	addi	a5,sp,8
1f80124c:	c23e                	sw	a5,4(sp)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f80124e:	c002                	sw	zero,0(sp)
        if (i == IER_DLL)
1f801250:	4795                	li	a5,5
1f801252:	4702                	lw	a4,0(sp)
1f801254:	0cf70d63          	beq	a4,a5,1f80132e <omw_sleep_goto_sleep+0x162>
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
1f801258:	200007b7          	lui	a5,0x20000
1f80125c:	0dc78793          	addi	a5,a5,220 # 200000dc <uart_addr_idx_list>
1f801260:	4682                	lw	a3,0(sp)
1f801262:	97b6                	add	a5,a5,a3
1f801264:	0007c783          	lbu	a5,0(a5)
1f801268:	078a                	slli	a5,a5,0x2
1f80126a:	41001737          	lui	a4,0x41001
1f80126e:	97ba                	add	a5,a5,a4
1f801270:	439c                	lw	a5,0(a5)
1f801272:	4712                	lw	a4,4(sp)
1f801274:	c31c                	sw	a5,0(a4)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f801276:	0685                	addi	a3,a3,1
1f801278:	c036                	sw	a3,0(sp)
1f80127a:	00470793          	addi	a5,a4,4 # 41001004 <__StackTop+0x20ffd004>
1f80127e:	c23e                	sw	a5,4(sp)
1f801280:	47a1                	li	a5,8
1f801282:	fcf697e3          	bne	a3,a5,1f801250 <omw_sleep_goto_sleep+0x84>
	Timer_load_Count = *(volatile uint32_t *)(0x41008000);	//计数寄存器保存
1f801286:	410087b7          	lui	a5,0x41008
1f80128a:	4398                	lw	a4,0(a5)
1f80128c:	200017b7          	lui	a5,0x20001
1f801290:	24e7aa23          	sw	a4,596(a5) # 20001254 <Timer_load_Count>
	omw_timer_en(TIMER0,DISABLE);
1f801294:	4581                	li	a1,0
1f801296:	4501                	li	a0,0
1f801298:	fb2ff0ef          	jal	1f800a4a <omw_timer_en>
	omw_timer_it_en(TIMER0,DISABLE);
1f80129c:	4581                	li	a1,0
1f80129e:	4501                	li	a0,0
1f8012a0:	3865                	jal	1f800b58 <omw_timer_it_en>
	omw_timer_it_clr();
1f8012a2:	30ed                	jal	1f800b8c <omw_timer_it_clr>
    AON_CTRL->CPU_RST_CLR = 0x3ff;
1f8012a4:	400807b7          	lui	a5,0x40080
1f8012a8:	3ff00713          	li	a4,1023
1f8012ac:	08e79223          	sh	a4,132(a5) # 40080084 <__StackTop+0x2007c084>
    AON_CTRL->WAKEUP_CLEAR = 0x1000000;
1f8012b0:	01000737          	lui	a4,0x1000
1f8012b4:	cf98                	sw	a4,24(a5)
    T1001_ChipSleepCriticalWork();
1f8012b6:	00800097          	auipc	ra,0x800
1f8012ba:	d2c080e7          	jalr	-724(ra) # 20000fe2 <T1001_ChipSleepCriticalWork>
    __ASM volatile("csrc mstatus, 8");
1f8012be:	30047073          	csrci	mstatus,8
    t1001_sleep_restore_uart_reg_info(OMW_UART0, uart0_save_buf);
1f8012c2:	200017b7          	lui	a5,0x20001
1f8012c6:	25c7a583          	lw	a1,604(a5) # 2000125c <uart0_save_buf>
1f8012ca:	41001537          	lui	a0,0x41001
1f8012ce:	3bed                	jal	1f8010c8 <t1001_sleep_restore_uart_reg_info>
        *(uint32_t *)addr_list[i] = g_save_buf[i];
1f8012d0:	200017b7          	lui	a5,0x20001
1f8012d4:	2607a783          	lw	a5,608(a5) # 20001260 <g_save_buf>
1f8012d8:	4394                	lw	a3,0(a5)
1f8012da:	4018                	lw	a4,0(s0)
1f8012dc:	c314                	sw	a3,0(a4)
    for (uint8_t i = 0; i < T1001_SLEEP_MAX_ADDR_NR_EXT; i++)
1f8012de:	0411                	addi	s0,s0,4
1f8012e0:	0791                	addi	a5,a5,4
1f8012e2:	fe941be3          	bne	s0,s1,1f8012d8 <omw_sleep_goto_sleep+0x10c>
	*(volatile uint32_t *)(0x41008000) = Timer_load_Count;
1f8012e6:	200017b7          	lui	a5,0x20001
1f8012ea:	2547a703          	lw	a4,596(a5) # 20001254 <Timer_load_Count>
1f8012ee:	410087b7          	lui	a5,0x41008
1f8012f2:	c398                	sw	a4,0(a5)
	omw_timer_it_clr();
1f8012f4:	3861                	jal	1f800b8c <omw_timer_it_clr>
	omw_timer_en(TIMER0,ENABLE);
1f8012f6:	4585                	li	a1,1
1f8012f8:	4501                	li	a0,0
1f8012fa:	f50ff0ef          	jal	1f800a4a <omw_timer_en>
	omw_timer_it_en(TIMER0,ENABLE);
1f8012fe:	4585                	li	a1,1
1f801300:	4501                	li	a0,0
1f801302:	3899                	jal	1f800b58 <omw_timer_it_en>
    sleep_wakeup_reason = AON_CTRL->CPU_RST_RCD;
1f801304:	400807b7          	lui	a5,0x40080
1f801308:	0807d683          	lhu	a3,128(a5) # 40080080 <__StackTop+0x2007c080>
1f80130c:	20001737          	lui	a4,0x20001
1f801310:	24d72c23          	sw	a3,600(a4) # 20001258 <sleep_wakeup_reason>
    AON_CTRL->CPU_RST_CLR = 0x3ff;
1f801314:	3ff00713          	li	a4,1023
1f801318:	08e79223          	sh	a4,132(a5)
    __ASM volatile("csrs mstatus, 8");
1f80131c:	30046073          	csrsi	mstatus,8
    #endif

    T1001_InternalSleep(OMW_GPIO_WAKEUP_MASK, OMW_GPIO_nWAKEUP_MASK);

    return AON_CTRL->WAKEUP_RECORD;
1f801320:	4fc8                	lw	a0,28(a5)
}
1f801322:	40ca                	lw	ra,144(sp)
1f801324:	443a                	lw	s0,140(sp)
1f801326:	44aa                	lw	s1,136(sp)
1f801328:	09410113          	addi	sp,sp,148
1f80132c:	8082                	ret
            wait_uart_not_busy(uart);
1f80132e:	41001537          	lui	a0,0x41001
1f801332:	d0cff0ef          	jal	1f80083e <wait_uart_not_busy>
            uart_reg_base[OMW_UART_LCR] |= 0x80; //LCR_DLAB
1f801336:	41001737          	lui	a4,0x41001
1f80133a:	475c                	lw	a5,12(a4)
1f80133c:	0807e793          	ori	a5,a5,128
1f801340:	c75c                	sw	a5,12(a4)
        save_buf[i] = uart_reg_base[uart_addr_idx_list[i]];
1f801342:	200007b7          	lui	a5,0x20000
1f801346:	0dc78793          	addi	a5,a5,220 # 200000dc <uart_addr_idx_list>
1f80134a:	4682                	lw	a3,0(sp)
1f80134c:	97b6                	add	a5,a5,a3
1f80134e:	0007c783          	lbu	a5,0(a5)
1f801352:	078a                	slli	a5,a5,0x2
1f801354:	97ba                	add	a5,a5,a4
1f801356:	439c                	lw	a5,0(a5)
1f801358:	4712                	lw	a4,4(sp)
1f80135a:	c31c                	sw	a5,0(a4)
    for (int i = 0; i < sizeof(uart_addr_idx_list); i++)
1f80135c:	00168793          	addi	a5,a3,1
1f801360:	c03e                	sw	a5,0(sp)
1f801362:	00470793          	addi	a5,a4,4 # 41001004 <__StackTop+0x20ffd004>
1f801366:	c23e                	sw	a5,4(sp)
1f801368:	b5e5                	j	1f801250 <omw_sleep_goto_sleep+0x84>

1f80136a <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
1f80136a:	300477f3          	csrrci	a5,mstatus,8

    while(1);
1f80136e:	a001                	j	1f80136e <Default_Handler+0x4>

1f801370 <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
1f801370:	e0800737          	lui	a4,0xe0800
1f801374:	435c                	lw	a5,4(a4)
1f801376:	83d1                	srli	a5,a5,0x14
1f801378:	8bf9                	andi	a5,a5,30
1f80137a:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
1f80137e:	4701                	li	a4,0
1f801380:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
1f801384:	6585                	lui	a1,0x1
1f801386:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
1f801388:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
1f80138c:	00271793          	slli	a5,a4,0x2
1f801390:	97aa                	add	a5,a5,a0
1f801392:	97ae                	add	a5,a5,a1
1f801394:	00d78023          	sb	a3,0(a5)
        CLIC->CLICINT[i].IE = 0;
1f801398:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
1f80139c:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
1f8013a0:	0705                	addi	a4,a4,1
1f8013a2:	fec715e3          	bne	a4,a2,1f80138c <clic_init+0x1c>
}
1f8013a6:	8082                	ret

1f8013a8 <sys_entry>:
{
1f8013a8:	1171                	addi	sp,sp,-4
1f8013aa:	c006                	sw	ra,0(sp)
    ram_init();
1f8013ac:	364d                	jal	1f800f4e <ram_init>
    clic_init();
1f8013ae:	37c9                	jal	1f801370 <clic_init>
    SystemInit();
1f8013b0:	3125                	jal	1f800fd8 <SystemInit>
    GLOBAL_INT_START();
1f8013b2:	300467f3          	csrrsi	a5,mstatus,8
    main();
1f8013b6:	b2aff0ef          	jal	1f8006e0 <main>
}
1f8013ba:	4082                	lw	ra,0(sp)
1f8013bc:	0111                	addi	sp,sp,4
1f8013be:	8082                	ret

1f8013c0 <RF_2G4_DescInit_Mode>:
1f8013c0:	200017b7          	lui	a5,0x20001
1f8013c4:	2f67c703          	lbu	a4,758(a5) # 200012f6 <rf_2g4_thld+0x2>
1f8013c8:	420027b7          	lui	a5,0x42002
1f8013cc:	0c07a683          	lw	a3,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f8013d0:	07f6f693          	andi	a3,a3,127
1f8013d4:	0cd7a023          	sw	a3,192(a5)
1f8013d8:	0cc7a683          	lw	a3,204(a5)
1f8013dc:	ffd00637          	lui	a2,0xffd00
1f8013e0:	167d                	addi	a2,a2,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f8013e2:	8ef1                	and	a3,a3,a2
1f8013e4:	0cd7a623          	sw	a3,204(a5)
1f8013e8:	0cc7a683          	lw	a3,204(a5)
1f8013ec:	00100637          	lui	a2,0x100
1f8013f0:	8ed1                	or	a3,a3,a2
1f8013f2:	0cd7a623          	sw	a3,204(a5)
1f8013f6:	0cc7a683          	lw	a3,204(a5)
1f8013fa:	cff6f693          	andi	a3,a3,-769
1f8013fe:	0cd7a623          	sw	a3,204(a5)
1f801402:	0cc7a683          	lw	a3,204(a5)
1f801406:	1006e693          	ori	a3,a3,256
1f80140a:	0cd7a623          	sw	a3,204(a5)
1f80140e:	420017b7          	lui	a5,0x42001
1f801412:	53f4                	lw	a3,100(a5)
1f801414:	0607a223          	sw	zero,100(a5) # 42001064 <__StackTop+0x21ffd064>
1f801418:	200017b7          	lui	a5,0x20001
1f80141c:	2727c783          	lbu	a5,626(a5) # 20001272 <rf_2g4_mgr+0x2>
1f801420:	cf9d                	beqz	a5,1f80145e <RF_2G4_DescInit_Mode+0x9e>
1f801422:	4685                	li	a3,1
1f801424:	04d78563          	beq	a5,a3,1f80146e <RF_2G4_DescInit_Mode+0xae>
1f801428:	08000793          	li	a5,128
1f80142c:	46c5                	li	a3,17
1f80142e:	42001637          	lui	a2,0x42001
1f801432:	00460593          	addi	a1,a2,4 # 42001004 <__StackTop+0x21ffd004>
1f801436:	c10c                	sw	a1,0(a0)
1f801438:	06c2                	slli	a3,a3,0x10
1f80143a:	6589                	lui	a1,0x2
1f80143c:	8ecd                	or	a3,a3,a1
1f80143e:	c154                	sw	a3,4(a0)
1f801440:	08c60693          	addi	a3,a2,140
1f801444:	c514                	sw	a3,8(a0)
1f801446:	0742                	slli	a4,a4,0x10
1f801448:	8f4d                	or	a4,a4,a1
1f80144a:	c558                	sw	a4,12(a0)
1f80144c:	05060613          	addi	a2,a2,80
1f801450:	c910                	sw	a2,16(a0)
1f801452:	07c2                	slli	a5,a5,0x10
1f801454:	8fcd                	or	a5,a5,a1
1f801456:	0087e793          	ori	a5,a5,8
1f80145a:	c95c                	sw	a5,20(a0)
1f80145c:	8082                	ret
1f80145e:	200017b7          	lui	a5,0x20001
1f801462:	2f47c703          	lbu	a4,756(a5) # 200012f4 <rf_2g4_thld>
1f801466:	08000793          	li	a5,128
1f80146a:	4685                	li	a3,1
1f80146c:	b7c9                	j	1f80142e <RF_2G4_DescInit_Mode+0x6e>
1f80146e:	420027b7          	lui	a5,0x42002
1f801472:	0c07a703          	lw	a4,192(a5) # 420020c0 <__StackTop+0x21ffe0c0>
1f801476:	08076713          	ori	a4,a4,128
1f80147a:	0ce7a023          	sw	a4,192(a5)
1f80147e:	0cc7a703          	lw	a4,204(a5)
1f801482:	ffd006b7          	lui	a3,0xffd00
1f801486:	16fd                	addi	a3,a3,-1 # ffcfffff <__StackTop+0xdfcfbfff>
1f801488:	8f75                	and	a4,a4,a3
1f80148a:	0ce7a623          	sw	a4,204(a5)
1f80148e:	0cc7a703          	lw	a4,204(a5)
1f801492:	002006b7          	lui	a3,0x200
1f801496:	8f55                	or	a4,a4,a3
1f801498:	0ce7a623          	sw	a4,204(a5)
1f80149c:	0cc7a703          	lw	a4,204(a5)
1f8014a0:	cff77713          	andi	a4,a4,-769
1f8014a4:	0ce7a623          	sw	a4,204(a5)
1f8014a8:	0cc7a703          	lw	a4,204(a5)
1f8014ac:	20076713          	ori	a4,a4,512
1f8014b0:	0ce7a623          	sw	a4,204(a5)
1f8014b4:	42001737          	lui	a4,0x42001
1f8014b8:	537c                	lw	a5,100(a4)
1f8014ba:	0017e793          	ori	a5,a5,1
1f8014be:	d37c                	sw	a5,100(a4)
1f8014c0:	200017b7          	lui	a5,0x20001
1f8014c4:	2f57c703          	lbu	a4,757(a5) # 200012f5 <rf_2g4_thld+0x1>
1f8014c8:	08400793          	li	a5,132
1f8014cc:	468d                	li	a3,3
1f8014ce:	b785                	j	1f80142e <RF_2G4_DescInit_Mode+0x6e>

1f8014d0 <RF_2G4_PrepareStart>:
1f8014d0:	1151                	addi	sp,sp,-12
1f8014d2:	c406                	sw	ra,8(sp)
1f8014d4:	c222                	sw	s0,4(sp)
1f8014d6:	c026                	sw	s1,0(sp)
1f8014d8:	20001437          	lui	s0,0x20001
1f8014dc:	27040413          	addi	s0,s0,624 # 20001270 <rf_2g4_mgr>
1f8014e0:	00244703          	lbu	a4,2(s0)
1f8014e4:	1f8027b7          	lui	a5,0x1f802
1f8014e8:	65878793          	addi	a5,a5,1624 # 1f802658 <freq_ratios>
1f8014ec:	97ba                	add	a5,a5,a4
1f8014ee:	0007c483          	lbu	s1,0(a5)
1f8014f2:	00249793          	slli	a5,s1,0x2
1f8014f6:	97a6                	add	a5,a5,s1
1f8014f8:	07c2                	slli	a5,a5,0x10
1f8014fa:	6715                	lui	a4,0x5
1f8014fc:	8fd9                	or	a5,a5,a4
1f8014fe:	0087e793          	ori	a5,a5,8
1f801502:	20000737          	lui	a4,0x20000
1f801506:	26f72223          	sw	a5,612(a4) # 20000264 <rf_common_desc_tx_end_delay+0x4>
1f80150a:	4058                	lw	a4,4(s0)
1f80150c:	420007b7          	lui	a5,0x42000
1f801510:	08e7a023          	sw	a4,128(a5) # 42000080 <__StackTop+0x21ffc080>
1f801514:	01344703          	lbu	a4,19(s0)
1f801518:	cfd8                	sw	a4,28(a5)
1f80151a:	4858                	lw	a4,20(s0)
1f80151c:	d398                	sw	a4,32(a5)
1f80151e:	4c18                	lw	a4,24(s0)
1f801520:	d3d8                	sw	a4,36(a5)
1f801522:	01044703          	lbu	a4,16(s0)
1f801526:	00e79a23          	sh	a4,20(a5)
1f80152a:	00045583          	lhu	a1,0(s0)
1f80152e:	20000537          	lui	a0,0x20000
1f801532:	41c50513          	addi	a0,a0,1052 # 2000041c <rf_common_desc_tx_setfreq>
1f801536:	007ff097          	auipc	ra,0x7ff
1f80153a:	630080e7          	jalr	1584(ra) # 20000b66 <RADIO_CommonDescInit_SetFreq>
1f80153e:	00045583          	lhu	a1,0(s0)
1f801542:	20000537          	lui	a0,0x20000
1f801546:	38c50513          	addi	a0,a0,908 # 2000038c <rf_common_desc_rx_setfreq>
1f80154a:	007ff097          	auipc	ra,0x7ff
1f80154e:	61c080e7          	jalr	1564(ra) # 20000b66 <RADIO_CommonDescInit_SetFreq>
1f801552:	20001537          	lui	a0,0x20001
1f801556:	37050513          	addi	a0,a0,880 # 20001370 <rf_common_desc_modem_tx>
1f80155a:	359d                	jal	1f8013c0 <RF_2G4_DescInit_Mode>
1f80155c:	20001537          	lui	a0,0x20001
1f801560:	35850513          	addi	a0,a0,856 # 20001358 <rf_common_desc_modem_rx>
1f801564:	3db1                	jal	1f8013c0 <RF_2G4_DescInit_Mode>
1f801566:	4785                	li	a5,1
1f801568:	0a97f563          	bgeu	a5,s1,1f801612 <RF_2G4_PrepareStart+0x142>
1f80156c:	0ff48713          	addi	a4,s1,255
1f801570:	420017b7          	lui	a5,0x42001
1f801574:	06e79823          	sh	a4,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f801578:	420007b7          	lui	a5,0x42000
1f80157c:	4705                	li	a4,1
1f80157e:	0ce787a3          	sb	a4,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f801582:	67c1                	lui	a5,0x10
1f801584:	94be                	add	s1,s1,a5
1f801586:	420006b7          	lui	a3,0x42000
1f80158a:	cee4                	sw	s1,92(a3)
1f80158c:	200007b7          	lui	a5,0x20000
1f801590:	11878793          	addi	a5,a5,280 # 20000118 <rf_2g4_common_desc_pll_delay>
1f801594:	0047d703          	lhu	a4,4(a5)
1f801598:	001e0637          	lui	a2,0x1e0
1f80159c:	8f51                	or	a4,a4,a2
1f80159e:	c3d8                	sw	a4,4(a5)
1f8015a0:	20000737          	lui	a4,0x20000
1f8015a4:	200017b7          	lui	a5,0x20001
1f8015a8:	2f878793          	addi	a5,a5,760 # 200012f8 <rf_2g4_tx_pkt_desc>
1f8015ac:	1af72423          	sw	a5,424(a4) # 200001a8 <rf_call_desc_list_tx_process+0x38>
1f8015b0:	20000737          	lui	a4,0x20000
1f8015b4:	200017b7          	lui	a5,0x20001
1f8015b8:	2b478793          	addi	a5,a5,692 # 200012b4 <rf_2g4_rx_pkt_desc>
1f8015bc:	14f72823          	sw	a5,336(a4) # 20000150 <rf_call_desc_list_rx_process+0x30>
1f8015c0:	4ebc                	lw	a5,88(a3)
1f8015c2:	83a1                	srli	a5,a5,0x8
1f8015c4:	8b85                	andi	a5,a5,1
1f8015c6:	20001737          	lui	a4,0x20001
1f8015ca:	27474703          	lbu	a4,628(a4) # 20001274 <rf_2g4_mgr+0x4>
1f8015ce:	8b05                	andi	a4,a4,1
1f8015d0:	05500693          	li	a3,85
1f8015d4:	04e78863          	beq	a5,a4,1f801624 <RF_2G4_PrepareStart+0x154>
1f8015d8:	200017b7          	lui	a5,0x20001
1f8015dc:	2737c703          	lbu	a4,627(a5) # 20001273 <rf_2g4_mgr+0x3>
1f8015e0:	cb19                	beqz	a4,1f8015f6 <RF_2G4_PrepareStart+0x126>
1f8015e2:	200017b7          	lui	a5,0x20001
1f8015e6:	2a478793          	addi	a5,a5,676 # 200012a4 <rf_2g4_preamble>
1f8015ea:	973e                	add	a4,a4,a5
1f8015ec:	00d78023          	sb	a3,0(a5)
1f8015f0:	0785                	addi	a5,a5,1
1f8015f2:	fee79de3          	bne	a5,a4,1f8015ec <RF_2G4_PrepareStart+0x11c>
1f8015f6:	200017b7          	lui	a5,0x20001
1f8015fa:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
1f8015fe:	4705                	li	a4,1
1f801600:	02e78423          	sb	a4,40(a5)
1f801604:	020784a3          	sb	zero,41(a5)
1f801608:	40a2                	lw	ra,8(sp)
1f80160a:	4412                	lw	s0,4(sp)
1f80160c:	4482                	lw	s1,0(sp)
1f80160e:	0131                	addi	sp,sp,12
1f801610:	8082                	ret
1f801612:	420017b7          	lui	a5,0x42001
1f801616:	06079823          	sh	zero,112(a5) # 42001070 <__StackTop+0x21ffd070>
1f80161a:	420007b7          	lui	a5,0x42000
1f80161e:	0c0787a3          	sb	zero,207(a5) # 420000cf <__StackTop+0x21ffc0cf>
1f801622:	b785                	j	1f801582 <RF_2G4_PrepareStart+0xb2>
1f801624:	0aa00693          	li	a3,170
1f801628:	bf45                	j	1f8015d8 <RF_2G4_PrepareStart+0x108>

1f80162a <RF_2G4_UpdateDesc_TxCommon>:
1f80162a:	20001537          	lui	a0,0x20001
1f80162e:	2f850513          	addi	a0,a0,760 # 200012f8 <rf_2g4_tx_pkt_desc>
1f801632:	200017b7          	lui	a5,0x20001
1f801636:	2a478793          	addi	a5,a5,676 # 200012a4 <rf_2g4_preamble>
1f80163a:	c11c                	sw	a5,0(a0)
1f80163c:	200016b7          	lui	a3,0x20001
1f801640:	27068693          	addi	a3,a3,624 # 20001270 <rf_2g4_mgr>
1f801644:	0036c703          	lbu	a4,3(a3)
1f801648:	070e                	slli	a4,a4,0x3
1f80164a:	177d                	addi	a4,a4,-1
1f80164c:	0742                	slli	a4,a4,0x10
1f80164e:	6605                	lui	a2,0x1
1f801650:	8f51                	or	a4,a4,a2
1f801652:	c158                	sw	a4,4(a0)
1f801654:	00468793          	addi	a5,a3,4
1f801658:	c51c                	sw	a5,8(a0)
1f80165a:	00c6c783          	lbu	a5,12(a3)
1f80165e:	078e                	slli	a5,a5,0x3
1f801660:	17fd                	addi	a5,a5,-1
1f801662:	07c2                	slli	a5,a5,0x10
1f801664:	8fd1                	or	a5,a5,a2
1f801666:	c55c                	sw	a5,12(a0)
1f801668:	0521                	addi	a0,a0,8
1f80166a:	8082                	ret

1f80166c <RF_2G4_UpdateDesc_TxPkt>:
1f80166c:	1141                	addi	sp,sp,-16
1f80166e:	c606                	sw	ra,12(sp)
1f801670:	c422                	sw	s0,8(sp)
1f801672:	c226                	sw	s1,4(sp)
1f801674:	200017b7          	lui	a5,0x20001
1f801678:	27f7c403          	lbu	s0,639(a5) # 2000127f <rf_2g4_mgr+0xf>
1f80167c:	00803433          	snez	s0,s0
1f801680:	041a                	slli	s0,s0,0x6
1f801682:	200017b7          	lui	a5,0x20001
1f801686:	2827c783          	lbu	a5,642(a5) # 20001282 <rf_2g4_mgr+0x12>
1f80168a:	ebbd                	bnez	a5,1f801700 <RF_2G4_UpdateDesc_TxPkt+0x94>
1f80168c:	c002                	sw	zero,0(sp)
1f80168e:	4481                	li	s1,0
1f801690:	3f69                	jal	1f80162a <RF_2G4_UpdateDesc_TxCommon>
1f801692:	200016b7          	lui	a3,0x20001
1f801696:	27068693          	addi	a3,a3,624 # 20001270 <rf_2g4_mgr>
1f80169a:	01c6d583          	lhu	a1,28(a3)
1f80169e:	01e6d783          	lhu	a5,30(a3)
1f8016a2:	8f8d                	sub	a5,a5,a1
1f8016a4:	07c2                	slli	a5,a5,0x10
1f8016a6:	83c1                	srli	a5,a5,0x10
1f8016a8:	00850713          	addi	a4,a0,8
1f8016ac:	20001637          	lui	a2,0x20001
1f8016b0:	2f860613          	addi	a2,a2,760 # 200012f8 <rf_2g4_tx_pkt_desc>
1f8016b4:	8f11                	sub	a4,a4,a2
1f8016b6:	870d                	srai	a4,a4,0x3
1f8016b8:	0ff77713          	zext.b	a4,a4
1f8016bc:	20001637          	lui	a2,0x20001
1f8016c0:	26e603a3          	sb	a4,615(a2) # 20001267 <cur_whiten_desc_tx_st>
1f8016c4:	20001637          	lui	a2,0x20001
1f8016c8:	26c62603          	lw	a2,620(a2) # 2000126c <rf_2g4_fifo>
1f8016cc:	962e                	add	a2,a2,a1
1f8016ce:	c510                	sw	a2,8(a0)
1f8016d0:	078e                	slli	a5,a5,0x3
1f8016d2:	17fd                	addi	a5,a5,-1
1f8016d4:	07c2                	slli	a5,a5,0x10
1f8016d6:	0116c683          	lbu	a3,17(a3)
1f8016da:	8cd5                	or	s1,s1,a3
1f8016dc:	8cdd                	or	s1,s1,a5
1f8016de:	8c45                	or	s0,s0,s1
1f8016e0:	4782                	lw	a5,0(sp)
1f8016e2:	8c5d                	or	s0,s0,a5
1f8016e4:	6785                	lui	a5,0x1
1f8016e6:	8c5d                	or	s0,s0,a5
1f8016e8:	200017b7          	lui	a5,0x20001
1f8016ec:	26e78323          	sb	a4,614(a5) # 20001266 <cur_whiten_desc_tx_ed>
1f8016f0:	00846413          	ori	s0,s0,8
1f8016f4:	c540                	sw	s0,12(a0)
1f8016f6:	40b2                	lw	ra,12(sp)
1f8016f8:	4422                	lw	s0,8(sp)
1f8016fa:	4492                	lw	s1,4(sp)
1f8016fc:	0141                	addi	sp,sp,16
1f8016fe:	8082                	ret
1f801700:	47c1                	li	a5,16
1f801702:	c03e                	sw	a5,0(sp)
1f801704:	02000493          	li	s1,32
1f801708:	b761                	j	1f801690 <RF_2G4_UpdateDesc_TxPkt+0x24>

1f80170a <RF_2G4_UpdateDesc_RxCommon>:
1f80170a:	200017b7          	lui	a5,0x20001
1f80170e:	2b478793          	addi	a5,a5,692 # 200012b4 <rf_2g4_rx_pkt_desc>
1f801712:	0007a023          	sw	zero,0(a5)
1f801716:	0542                	slli	a0,a0,0x10
1f801718:	09056513          	ori	a0,a0,144
1f80171c:	c3c8                	sw	a0,4(a5)
1f80171e:	6711                	lui	a4,0x4
1f801720:	c7d8                	sw	a4,12(a5)
1f801722:	01078513          	addi	a0,a5,16
1f801726:	8082                	ret

1f801728 <RF_2G4_UpdateDesc_RxPkt>:
1f801728:	1131                	addi	sp,sp,-20
1f80172a:	c806                	sw	ra,16(sp)
1f80172c:	c622                	sw	s0,12(sp)
1f80172e:	c426                	sw	s1,8(sp)
1f801730:	200017b7          	lui	a5,0x20001
1f801734:	27f7c403          	lbu	s0,639(a5) # 2000127f <rf_2g4_mgr+0xf>
1f801738:	00803433          	snez	s0,s0
1f80173c:	041a                	slli	s0,s0,0x6
1f80173e:	200017b7          	lui	a5,0x20001
1f801742:	2827c783          	lbu	a5,642(a5) # 20001282 <rf_2g4_mgr+0x12>
1f801746:	e7bd                	bnez	a5,1f8017b4 <RF_2G4_UpdateDesc_RxPkt+0x8c>
1f801748:	c202                	sw	zero,4(sp)
1f80174a:	c002                	sw	zero,0(sp)
1f80174c:	200014b7          	lui	s1,0x20001
1f801750:	27048493          	addi	s1,s1,624 # 20001270 <rf_2g4_mgr>
1f801754:	44c8                	lw	a0,12(s1)
1f801756:	8121                	srli	a0,a0,0x8
1f801758:	0542                	slli	a0,a0,0x10
1f80175a:	8141                	srli	a0,a0,0x10
1f80175c:	377d                	jal	1f80170a <RF_2G4_UpdateDesc_RxCommon>
1f80175e:	20001737          	lui	a4,0x20001
1f801762:	2b470713          	addi	a4,a4,692 # 200012b4 <rf_2g4_rx_pkt_desc>
1f801766:	40e50733          	sub	a4,a0,a4
1f80176a:	870d                	srai	a4,a4,0x3
1f80176c:	0ff77713          	zext.b	a4,a4
1f801770:	200017b7          	lui	a5,0x20001
1f801774:	26e782a3          	sb	a4,613(a5) # 20001265 <cur_whiten_desc_rx_st>
1f801778:	200017b7          	lui	a5,0x20001
1f80177c:	26c7a783          	lw	a5,620(a5) # 2000126c <rf_2g4_fifo>
1f801780:	c11c                	sw	a5,0(a0)
1f801782:	01e4d783          	lhu	a5,30(s1)
1f801786:	078e                	slli	a5,a5,0x3
1f801788:	17fd                	addi	a5,a5,-1
1f80178a:	07c2                	slli	a5,a5,0x10
1f80178c:	0114c683          	lbu	a3,17(s1)
1f801790:	8fd5                	or	a5,a5,a3
1f801792:	8c5d                	or	s0,s0,a5
1f801794:	4792                	lw	a5,4(sp)
1f801796:	8c5d                	or	s0,s0,a5
1f801798:	4782                	lw	a5,0(sp)
1f80179a:	8c5d                	or	s0,s0,a5
1f80179c:	200017b7          	lui	a5,0x20001
1f8017a0:	26e78223          	sb	a4,612(a5) # 20001264 <cur_whiten_desc_rx_ed>
1f8017a4:	00846413          	ori	s0,s0,8
1f8017a8:	c140                	sw	s0,4(a0)
1f8017aa:	40c2                	lw	ra,16(sp)
1f8017ac:	4432                	lw	s0,12(sp)
1f8017ae:	44a2                	lw	s1,8(sp)
1f8017b0:	0151                	addi	sp,sp,20
1f8017b2:	8082                	ret
1f8017b4:	47c1                	li	a5,16
1f8017b6:	c23e                	sw	a5,4(sp)
1f8017b8:	02000793          	li	a5,32
1f8017bc:	c03e                	sw	a5,0(sp)
1f8017be:	b779                	j	1f80174c <RF_2G4_UpdateDesc_RxPkt+0x24>

1f8017c0 <omw_svc_2g4_init>:
1f8017c0:	1151                	addi	sp,sp,-12
1f8017c2:	c406                	sw	ra,8(sp)
1f8017c4:	85aa                	mv	a1,a0
1f8017c6:	200017b7          	lui	a5,0x20001
1f8017ca:	2f478793          	addi	a5,a5,756 # 200012f4 <rf_2g4_thld>
1f8017ce:	4709                	li	a4,2
1f8017d0:	00e78023          	sb	a4,0(a5)
1f8017d4:	00e780a3          	sb	a4,1(a5)
1f8017d8:	00e78123          	sb	a4,2(a5)
1f8017dc:	00e781a3          	sb	a4,3(a5)
1f8017e0:	200017b7          	lui	a5,0x20001
1f8017e4:	34878793          	addi	a5,a5,840 # 20001348 <rf_common_desc_coded_recal>
1f8017e8:	6755                	lui	a4,0x15
1f8017ea:	c3d8                	sw	a4,4(a5)
1f8017ec:	0721                	addi	a4,a4,8 # 15008 <__RAM_SIZE+0x11008>
1f8017ee:	c7d8                	sw	a4,12(a5)
1f8017f0:	03400613          	li	a2,52
1f8017f4:	20001537          	lui	a0,0x20001
1f8017f8:	27050513          	addi	a0,a0,624 # 20001270 <rf_2g4_mgr>
1f8017fc:	54d000ef          	jal	1f802548 <memcpy>
1f801800:	20000737          	lui	a4,0x20000
1f801804:	200007b7          	lui	a5,0x20000
1f801808:	41c78793          	addi	a5,a5,1052 # 2000041c <rf_common_desc_tx_setfreq>
1f80180c:	10f72023          	sw	a5,256(a4) # 20000100 <rf_2g4_call_desc_list_tx>
1f801810:	20000737          	lui	a4,0x20000
1f801814:	200007b7          	lui	a5,0x20000
1f801818:	38c78793          	addi	a5,a5,908 # 2000038c <rf_common_desc_rx_setfreq>
1f80181c:	0ef72423          	sw	a5,232(a4) # 200000e8 <rf_2g4_call_desc_list_rx>
1f801820:	40a2                	lw	ra,8(sp)
1f801822:	0131                	addi	sp,sp,12
1f801824:	8082                	ret

1f801826 <omw_rf_set_tx_power>:
1f801826:	1151                	addi	sp,sp,-12
1f801828:	c406                	sw	ra,8(sp)
1f80182a:	2225                	jal	1f801952 <omw_rf_set_tx_pwr_lvl>
1f80182c:	40a2                	lw	ra,8(sp)
1f80182e:	0131                	addi	sp,sp,12
1f801830:	8082                	ret

1f801832 <omw_rf_init>:
1f801832:	1151                	addi	sp,sp,-12
1f801834:	c406                	sw	ra,8(sp)
1f801836:	420006b7          	lui	a3,0x42000
1f80183a:	6605                	lui	a2,0x1
1f80183c:	70160793          	addi	a5,a2,1793 # 1701 <__STACK_SIZE+0x1401>
1f801840:	10f69023          	sh	a5,256(a3) # 42000100 <__StackTop+0x21ffc100>
1f801844:	478d                	li	a5,3
1f801846:	06f68023          	sb	a5,96(a3)
1f80184a:	e08007b7          	lui	a5,0xe0800
1f80184e:	43d8                	lw	a4,4(a5)
1f801850:	8355                	srli	a4,a4,0x15
1f801852:	00f77793          	andi	a5,a4,15
1f801856:	4721                	li	a4,8
1f801858:	8f1d                	sub	a4,a4,a5
1f80185a:	e08015b7          	lui	a1,0xe0801
1f80185e:	04b5c783          	lbu	a5,75(a1) # e080104b <__StackTop+0xc07fd04b>
1f801862:	0ff7f513          	zext.b	a0,a5
1f801866:	0ff00793          	li	a5,255
1f80186a:	00e797b3          	sll	a5,a5,a4
1f80186e:	fff7c793          	not	a5,a5
1f801872:	8fe9                	and	a5,a5,a0
1f801874:	4511                	li	a0,4
1f801876:	00e51733          	sll	a4,a0,a4
1f80187a:	8fd9                	or	a5,a5,a4
1f80187c:	0ff7f793          	zext.b	a5,a5
1f801880:	04f585a3          	sb	a5,75(a1)
1f801884:	0495c783          	lbu	a5,73(a1)
1f801888:	0ff7f793          	zext.b	a5,a5
1f80188c:	0017e793          	ori	a5,a5,1
1f801890:	04f584a3          	sb	a5,73(a1)
1f801894:	02f00713          	li	a4,47
1f801898:	0ce6a623          	sw	a4,204(a3)
1f80189c:	77fd                	lui	a5,0xfffff
1f80189e:	70078793          	addi	a5,a5,1792 # fffff700 <__StackTop+0xdfffb700>
1f8018a2:	00f69423          	sh	a5,8(a3)
1f8018a6:	420017b7          	lui	a5,0x42001
1f8018aa:	30160613          	addi	a2,a2,769
1f8018ae:	db90                	sw	a2,48(a5)
1f8018b0:	0ca68723          	sb	a0,206(a3)
1f8018b4:	02c00713          	li	a4,44
1f8018b8:	10e79023          	sh	a4,256(a5) # 42001100 <__StackTop+0x21ffd100>
1f8018bc:	2421                	jal	1f801ac4 <RF_OnChip_Init>
1f8018be:	200007b7          	lui	a5,0x20000
1f8018c2:	17078793          	addi	a5,a5,368 # 20000170 <rf_call_desc_list_tx_process>
1f8018c6:	20000737          	lui	a4,0x20000
1f8018ca:	26c70713          	addi	a4,a4,620 # 2000026c <rf_common_desc_mdm_txon_ext>
1f8018ce:	db98                	sw	a4,48(a5)
1f8018d0:	20000737          	lui	a4,0x20000
1f8018d4:	37470713          	addi	a4,a4,884 # 20000374 <rf_common_desc_rftx_on>
1f8018d8:	c798                	sw	a4,8(a5)
1f8018da:	20000737          	lui	a4,0x20000
1f8018de:	35c70713          	addi	a4,a4,860 # 2000035c <rf_common_desc_rftx_off>
1f8018e2:	d7b8                	sw	a4,104(a5)
1f8018e4:	200007b7          	lui	a5,0x20000
1f8018e8:	12078793          	addi	a5,a5,288 # 20000120 <rf_call_desc_list_rx_process>
1f8018ec:	20000737          	lui	a4,0x20000
1f8018f0:	33470713          	addi	a4,a4,820 # 20000334 <rf_common_desc_rfrx_on>
1f8018f4:	c798                	sw	a4,8(a5)
1f8018f6:	20000737          	lui	a4,0x20000
1f8018fa:	30c70713          	addi	a4,a4,780 # 2000030c <rf_common_desc_rfrx_off>
1f8018fe:	c7b8                	sw	a4,72(a5)
1f801900:	40a2                	lw	ra,8(sp)
1f801902:	0131                	addi	sp,sp,12
1f801904:	8082                	ret

1f801906 <RF_OnChip_KVCO_CAL_Trig>:
1f801906:	420027b7          	lui	a5,0x42002
1f80190a:	0cc7a703          	lw	a4,204(a5) # 420020cc <__StackTop+0x21ffe0cc>
1f80190e:	100006b7          	lui	a3,0x10000
1f801912:	8f55                	or	a4,a4,a3
1f801914:	0ce7a623          	sw	a4,204(a5)
1f801918:	0cc7a703          	lw	a4,204(a5)
1f80191c:	f00006b7          	lui	a3,0xf0000
1f801920:	16fd                	addi	a3,a3,-1 # efffffff <__StackTop+0xcfffbfff>
1f801922:	8f75                	and	a4,a4,a3
1f801924:	0ce7a623          	sw	a4,204(a5)
1f801928:	4705                	li	a4,1
1f80192a:	cf98                	sw	a4,24(a5)
1f80192c:	4715                	li	a4,5
1f80192e:	cf98                	sw	a4,24(a5)
1f801930:	8082                	ret

1f801932 <RF_BT_update_rfpll_off_bit1_val>:
1f801932:	20000737          	lui	a4,0x20000
1f801936:	2d470713          	addi	a4,a4,724 # 200002d4 <rf_common_desc_rfpll_off>
1f80193a:	535c                	lw	a5,36(a4)
1f80193c:	ff0106b7          	lui	a3,0xff010
1f801940:	16fd                	addi	a3,a3,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801942:	8ff5                	and	a5,a5,a3
1f801944:	0506                	slli	a0,a0,0x1
1f801946:	0ff57513          	zext.b	a0,a0
1f80194a:	0542                	slli	a0,a0,0x10
1f80194c:	8d5d                	or	a0,a0,a5
1f80194e:	d348                	sw	a0,36(a4)
1f801950:	8082                	ret

1f801952 <omw_rf_set_tx_pwr_lvl>:
1f801952:	01950713          	addi	a4,a0,25
1f801956:	02500793          	li	a5,37
1f80195a:	0ee7ed63          	bltu	a5,a4,1f801a54 <omw_rf_set_tx_pwr_lvl+0x102>
1f80195e:	200017b7          	lui	a5,0x20001
1f801962:	3c678783          	lb	a5,966(a5) # 200013c6 <rf_tx_power_offset>
1f801966:	953e                	add	a0,a0,a5
1f801968:	579d                	li	a5,-25
1f80196a:	00f55363          	bge	a0,a5,1f801970 <omw_rf_set_tx_pwr_lvl+0x1e>
1f80196e:	551d                	li	a0,-25
1f801970:	200017b7          	lui	a5,0x20001
1f801974:	3c37c683          	lbu	a3,963(a5) # 200013c3 <rf_rg_ldo_sx_vc>
1f801978:	01968593          	addi	a1,a3,25
1f80197c:	0ff5f593          	zext.b	a1,a1
1f801980:	47b1                	li	a5,12
1f801982:	00a7d363          	bge	a5,a0,1f801988 <omw_rf_set_tx_pwr_lvl+0x36>
1f801986:	4531                	li	a0,12
1f801988:	01950793          	addi	a5,a0,25
1f80198c:	0ff7f793          	zext.b	a5,a5
1f801990:	02000713          	li	a4,32
1f801994:	4601                	li	a2,0
1f801996:	00f77d63          	bgeu	a4,a5,1f8019b0 <omw_rf_set_tx_pwr_lvl+0x5e>
1f80199a:	fdf78713          	addi	a4,a5,-33
1f80199e:	00171613          	slli	a2,a4,0x1
1f8019a2:	1f802737          	lui	a4,0x1f802
1f8019a6:	6b070713          	addi	a4,a4,1712 # 1f8026b0 <rf_pwr_lvl_map_1>
1f8019aa:	9732                	add	a4,a4,a2
1f8019ac:	00075603          	lhu	a2,0(a4)
1f8019b0:	00561713          	slli	a4,a2,0x5
1f8019b4:	80077713          	andi	a4,a4,-2048
1f8019b8:	03f67613          	andi	a2,a2,63
1f8019bc:	8e59                	or	a2,a2,a4
1f8019be:	00168713          	addi	a4,a3,1
1f8019c2:	072e                	slli	a4,a4,0xb
1f8019c4:	06be                	slli	a3,a3,0xf
1f8019c6:	8ecd                	or	a3,a3,a1
1f8019c8:	8ed9                	or	a3,a3,a4
1f8019ca:	00c68733          	add	a4,a3,a2
1f8019ce:	00179693          	slli	a3,a5,0x1
1f8019d2:	1f8027b7          	lui	a5,0x1f802
1f8019d6:	66478793          	addi	a5,a5,1636 # 1f802664 <rf_pwr_lvl_map_0>
1f8019da:	97b6                	add	a5,a5,a3
1f8019dc:	0007d783          	lhu	a5,0(a5)
1f8019e0:	420026b7          	lui	a3,0x42002
1f8019e4:	08c6a583          	lw	a1,140(a3) # 4200208c <__StackTop+0x21ffe08c>
1f8019e8:	03f7f613          	andi	a2,a5,63
1f8019ec:	fffc0537          	lui	a0,0xfffc0
1f8019f0:	7c050513          	addi	a0,a0,1984 # fffc07c0 <__StackTop+0xdffbc7c0>
1f8019f4:	8de9                	and	a1,a1,a0
1f8019f6:	8e4d                	or	a2,a2,a1
1f8019f8:	0796                	slli	a5,a5,0x5
1f8019fa:	8007f793          	andi	a5,a5,-2048
1f8019fe:	8fd1                	or	a5,a5,a2
1f801a00:	08f6a623          	sw	a5,140(a3)
1f801a04:	469c                	lw	a5,8(a3)
1f801a06:	fff80637          	lui	a2,0xfff80
1f801a0a:	7c060613          	addi	a2,a2,1984 # fff807c0 <__StackTop+0xdff7c7c0>
1f801a0e:	8ff1                	and	a5,a5,a2
1f801a10:	8fd9                	or	a5,a5,a4
1f801a12:	c69c                	sw	a5,8(a3)
1f801a14:	200007b7          	lui	a5,0x20000
1f801a18:	41c78793          	addi	a5,a5,1052 # 2000041c <rf_common_desc_tx_setfreq>
1f801a1c:	00b75693          	srli	a3,a4,0xb
1f801a20:	8abd                	andi	a3,a3,15
1f801a22:	06ce                	slli	a3,a3,0x13
1f801a24:	5bcc                	lw	a1,52(a5)
1f801a26:	ff010637          	lui	a2,0xff010
1f801a2a:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801a2c:	8df1                	and	a1,a1,a2
1f801a2e:	8ecd                	or	a3,a3,a1
1f801a30:	dbd4                	sw	a3,52(a5)
1f801a32:	00f75693          	srli	a3,a4,0xf
1f801a36:	8a85                	andi	a3,a3,1
1f801a38:	06de                	slli	a3,a3,0x17
1f801a3a:	5fcc                	lw	a1,60(a5)
1f801a3c:	8df1                	and	a1,a1,a2
1f801a3e:	8ecd                	or	a3,a3,a1
1f801a40:	dfd4                	sw	a3,60(a5)
1f801a42:	000706b7          	lui	a3,0x70
1f801a46:	8f75                	and	a4,a4,a3
1f801a48:	43f4                	lw	a3,68(a5)
1f801a4a:	8e75                	and	a2,a2,a3
1f801a4c:	8f51                	or	a4,a4,a2
1f801a4e:	c3f8                	sw	a4,68(a5)
1f801a50:	4501                	li	a0,0
1f801a52:	8082                	ret
1f801a54:	557d                	li	a0,-1
1f801a56:	8082                	ret

1f801a58 <PMU_OnChip_Init>:
1f801a58:	1151                	addi	sp,sp,-12
1f801a5a:	c406                	sw	ra,8(sp)
1f801a5c:	2fc5                	jal	1f80224c <otp_per_chip_calib>
1f801a5e:	400807b7          	lui	a5,0x40080
1f801a62:	6725                	lui	a4,0x9
1f801a64:	64270713          	addi	a4,a4,1602 # 9642 <__RAM_SIZE+0x5642>
1f801a68:	d3b8                	sw	a4,96(a5)
1f801a6a:	6719                	lui	a4,0x6
1f801a6c:	bab70713          	addi	a4,a4,-1109 # 5bab <__RAM_SIZE+0x1bab>
1f801a70:	10e7a623          	sw	a4,268(a5) # 4008010c <__StackTop+0x2007c10c>
1f801a74:	670d                	lui	a4,0x3
1f801a76:	08270713          	addi	a4,a4,130 # 3082 <__STACK_SIZE+0x2d82>
1f801a7a:	10e7a223          	sw	a4,260(a5)
1f801a7e:	1087a703          	lw	a4,264(a5)
1f801a82:	f7f77713          	andi	a4,a4,-129
1f801a86:	10e7a423          	sw	a4,264(a5)
1f801a8a:	11020737          	lui	a4,0x11020
1f801a8e:	177d                	addi	a4,a4,-1 # 1101ffff <__ROM_SIZE+0x10fdffff>
1f801a90:	c798                	sw	a4,8(a5)
1f801a92:	40a2                	lw	ra,8(sp)
1f801a94:	0131                	addi	sp,sp,12
1f801a96:	8082                	ret

1f801a98 <Radio_OnChip_Set_Freq_Sw>:
1f801a98:	4719                	li	a4,6
1f801a9a:	02e547b3          	div	a5,a0,a4
1f801a9e:	0c878793          	addi	a5,a5,200
1f801aa2:	07d2                	slli	a5,a5,0x14
1f801aa4:	02e57533          	remu	a0,a0,a4
1f801aa8:	0002b737          	lui	a4,0x2b
1f801aac:	aaa70713          	addi	a4,a4,-1366 # 2aaaa <__RAM_SIZE+0x26aaa>
1f801ab0:	02e50533          	mul	a0,a0,a4
1f801ab4:	8fc9                	or	a5,a5,a0
1f801ab6:	80000737          	lui	a4,0x80000
1f801aba:	8fd9                	or	a5,a5,a4
1f801abc:	42001737          	lui	a4,0x42001
1f801ac0:	d35c                	sw	a5,36(a4)
1f801ac2:	8082                	ret

1f801ac4 <RF_OnChip_Init>:
1f801ac4:	fd810113          	addi	sp,sp,-40
1f801ac8:	d206                	sw	ra,36(sp)
1f801aca:	d022                	sw	s0,32(sp)
1f801acc:	ce26                	sw	s1,28(sp)
1f801ace:	4505                	li	a0,1
1f801ad0:	358d                	jal	1f801932 <RF_BT_update_rfpll_off_bit1_val>
1f801ad2:	007ff097          	auipc	ra,0x7ff
1f801ad6:	300080e7          	jalr	768(ra) # 20000dd2 <RF_OnChip_Base_Init>
1f801ada:	200017b7          	lui	a5,0x20001
1f801ade:	3c37c603          	lbu	a2,963(a5) # 200013c3 <rf_rg_ldo_sx_vc>
1f801ae2:	200004b7          	lui	s1,0x20000
1f801ae6:	37448593          	addi	a1,s1,884 # 20000374 <rf_common_desc_rftx_on>
1f801aea:	41d8                	lw	a4,4(a1)
1f801aec:	ff0107b7          	lui	a5,0xff010
1f801af0:	17fd                	addi	a5,a5,-1 # ff00ffff <__StackTop+0xdf00bfff>
1f801af2:	8f7d                	and	a4,a4,a5
1f801af4:	01960693          	addi	a3,a2,25
1f801af8:	0ff6f693          	zext.b	a3,a3
1f801afc:	06c2                	slli	a3,a3,0x10
1f801afe:	8f55                	or	a4,a4,a3
1f801b00:	c1d8                	sw	a4,4(a1)
1f801b02:	200006b7          	lui	a3,0x20000
1f801b06:	35c68693          	addi	a3,a3,860 # 2000035c <rf_common_desc_rftx_off>
1f801b0a:	42d8                	lw	a4,4(a3)
1f801b0c:	8f7d                	and	a4,a4,a5
1f801b0e:	200015b7          	lui	a1,0x20001
1f801b12:	3bf5c583          	lbu	a1,959(a1) # 200013bf <rf_aon_adda_vc>
1f801b16:	05c2                	slli	a1,a1,0x10
1f801b18:	8f4d                	or	a4,a4,a1
1f801b1a:	c2d8                	sw	a4,4(a3)
1f801b1c:	20000737          	lui	a4,0x20000
1f801b20:	41c70413          	addi	s0,a4,1052 # 2000041c <rf_common_desc_tx_setfreq>
1f801b24:	4478                	lw	a4,76(s0)
1f801b26:	8f7d                	and	a4,a4,a5
1f801b28:	200016b7          	lui	a3,0x20001
1f801b2c:	3c06c683          	lbu	a3,960(a3) # 200013c0 <rf_aon_adda_vc_tx>
1f801b30:	06c2                	slli	a3,a3,0x10
1f801b32:	8f55                	or	a4,a4,a3
1f801b34:	c478                	sw	a4,76(s0)
1f801b36:	5858                	lw	a4,52(s0)
1f801b38:	8f7d                	and	a4,a4,a5
1f801b3a:	00160693          	addi	a3,a2,1
1f801b3e:	0ff6f693          	zext.b	a3,a3
1f801b42:	06ce                	slli	a3,a3,0x13
1f801b44:	8f55                	or	a4,a4,a3
1f801b46:	d858                	sw	a4,52(s0)
1f801b48:	01761513          	slli	a0,a2,0x17
1f801b4c:	00ff0337          	lui	t1,0xff0
1f801b50:	00657533          	and	a0,a0,t1
1f801b54:	5c58                	lw	a4,60(s0)
1f801b56:	8f7d                	and	a4,a4,a5
1f801b58:	8f49                	or	a4,a4,a0
1f801b5a:	dc58                	sw	a4,60(s0)
1f801b5c:	00165593          	srli	a1,a2,0x1
1f801b60:	05c2                	slli	a1,a1,0x10
1f801b62:	4078                	lw	a4,68(s0)
1f801b64:	8f7d                	and	a4,a4,a5
1f801b66:	8f4d                	or	a4,a4,a1
1f801b68:	c078                	sw	a4,68(s0)
1f801b6a:	fff60713          	addi	a4,a2,-1
1f801b6e:	0ff77713          	zext.b	a4,a4
1f801b72:	200002b7          	lui	t0,0x20000
1f801b76:	38c28293          	addi	t0,t0,908 # 2000038c <rf_common_desc_rx_setfreq>
1f801b7a:	0342a683          	lw	a3,52(t0)
1f801b7e:	8efd                	and	a3,a3,a5
1f801b80:	01371393          	slli	t2,a4,0x13
1f801b84:	0076e6b3          	or	a3,a3,t2
1f801b88:	02d2aa23          	sw	a3,52(t0)
1f801b8c:	03c2a683          	lw	a3,60(t0)
1f801b90:	8efd                	and	a3,a3,a5
1f801b92:	01771393          	slli	t2,a4,0x17
1f801b96:	0063f3b3          	and	t2,t2,t1
1f801b9a:	0076e6b3          	or	a3,a3,t2
1f801b9e:	02d2ae23          	sw	a3,60(t0)
1f801ba2:	0442a683          	lw	a3,68(t0)
1f801ba6:	00f6f3b3          	and	t2,a3,a5
1f801baa:	00175693          	srli	a3,a4,0x1
1f801bae:	06c2                	slli	a3,a3,0x10
1f801bb0:	00d3e6b3          	or	a3,t2,a3
1f801bb4:	04d2a223          	sw	a3,68(t0)
1f801bb8:	ffe60713          	addi	a4,a2,-2
1f801bbc:	0ff77713          	zext.b	a4,a4
1f801bc0:	200006b7          	lui	a3,0x20000
1f801bc4:	33468693          	addi	a3,a3,820 # 20000334 <rf_common_desc_rfrx_on>
1f801bc8:	46d0                	lw	a2,12(a3)
1f801bca:	8e7d                	and	a2,a2,a5
1f801bcc:	01771293          	slli	t0,a4,0x17
1f801bd0:	0062f333          	and	t1,t0,t1
1f801bd4:	00666333          	or	t1,a2,t1
1f801bd8:	0066a623          	sw	t1,12(a3)
1f801bdc:	4ad0                	lw	a2,20(a3)
1f801bde:	8e7d                	and	a2,a2,a5
1f801be0:	8305                	srli	a4,a4,0x1
1f801be2:	0742                	slli	a4,a4,0x10
1f801be4:	8f51                	or	a4,a4,a2
1f801be6:	cad8                	sw	a4,20(a3)
1f801be8:	20000737          	lui	a4,0x20000
1f801bec:	30c70713          	addi	a4,a4,780 # 2000030c <rf_common_desc_rfrx_off>
1f801bf0:	4354                	lw	a3,4(a4)
1f801bf2:	8efd                	and	a3,a3,a5
1f801bf4:	8d55                	or	a0,a0,a3
1f801bf6:	c348                	sw	a0,4(a4)
1f801bf8:	4754                	lw	a3,12(a4)
1f801bfa:	8ff5                	and	a5,a5,a3
1f801bfc:	8ddd                	or	a1,a1,a5
1f801bfe:	c74c                	sw	a1,12(a4)
1f801c00:	21e1                	jal	1f8020c8 <rf_dcoc_calib>
1f801c02:	6785                	lui	a5,0x1
1f801c04:	50878793          	addi	a5,a5,1288 # 1508 <__STACK_SIZE+0x1208>
1f801c08:	00f11c23          	sh	a5,24(sp)
1f801c0c:	02200793          	li	a5,34
1f801c10:	00f10d23          	sb	a5,26(sp)
1f801c14:	420027b7          	lui	a5,0x42002
1f801c18:	20200713          	li	a4,514
1f801c1c:	cbd8                	sw	a4,20(a5)
1f801c1e:	400006b7          	lui	a3,0x40000
1f801c22:	1846a783          	lw	a5,388(a3) # 40000184 <__StackTop+0x1fffc184>
1f801c26:	7701                	lui	a4,0xfffe0
1f801c28:	8ff9                	and	a5,a5,a4
1f801c2a:	6741                	lui	a4,0x10
1f801c2c:	20070713          	addi	a4,a4,512 # 10200 <__RAM_SIZE+0xc200>
1f801c30:	8fd9                	or	a5,a5,a4
1f801c32:	18f6a223          	sw	a5,388(a3)
1f801c36:	8660b7b7          	lui	a5,0x8660b
1f801c3a:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f801c3e:	c01c                	sw	a5,0(s0)
1f801c40:	20000737          	lui	a4,0x20000
1f801c44:	41c70513          	addi	a0,a4,1052 # 2000041c <rf_common_desc_tx_setfreq>
1f801c48:	007ff097          	auipc	ra,0x7ff
1f801c4c:	f78080e7          	jalr	-136(ra) # 20000bc0 <start_await_dma>
1f801c50:	37448513          	addi	a0,s1,884
1f801c54:	007ff097          	auipc	ra,0x7ff
1f801c58:	f6c080e7          	jalr	-148(ra) # 20000bc0 <start_await_dma>
1f801c5c:	083c                	addi	a5,sp,24
1f801c5e:	c03e                	sw	a5,0(sp)
1f801c60:	200017b7          	lui	a5,0x20001
1f801c64:	39478793          	addi	a5,a5,916 # 20001394 <g_hp>
1f801c68:	c23e                	sw	a5,4(sp)
1f801c6a:	6785                	lui	a5,0x1
1f801c6c:	80078793          	addi	a5,a5,-2048 # 800 <__STACK_SIZE+0x500>
1f801c70:	ca3e                	sw	a5,20(sp)
1f801c72:	4782                	lw	a5,0(sp)
1f801c74:	0007c503          	lbu	a0,0(a5)
1f801c78:	3505                	jal	1f801a98 <Radio_OnChip_Set_Freq_Sw>
1f801c7a:	42002437          	lui	s0,0x42002
1f801c7e:	00042c23          	sw	zero,24(s0) # 42002018 <__StackTop+0x21ffe018>
1f801c82:	4785                	li	a5,1
1f801c84:	cc1c                	sw	a5,24(s0)
1f801c86:	470d                	li	a4,3
1f801c88:	cc18                	sw	a4,24(s0)
1f801c8a:	cc1c                	sw	a5,24(s0)
1f801c8c:	0c800513          	li	a0,200
1f801c90:	007ff097          	auipc	ra,0x7ff
1f801c94:	956080e7          	jalr	-1706(ra) # 200005e6 <delay_us>
1f801c98:	4c5c                	lw	a5,28(s0)
1f801c9a:	0002c737          	lui	a4,0x2c
1f801c9e:	8fd9                	or	a5,a5,a4
1f801ca0:	cc5c                	sw	a5,28(s0)
1f801ca2:	6725                	lui	a4,0x9
1f801ca4:	80270793          	addi	a5,a4,-2046 # 8802 <__RAM_SIZE+0x4802>
1f801ca8:	0cf42a23          	sw	a5,212(s0)
1f801cac:	400004b7          	lui	s1,0x40000
1f801cb0:	1844a783          	lw	a5,388(s1) # 40000184 <__StackTop+0x1fffc184>
1f801cb4:	7741                	lui	a4,0xffff0
1f801cb6:	8ff9                	and	a5,a5,a4
1f801cb8:	19c7e793          	ori	a5,a5,412
1f801cbc:	18f4a223          	sw	a5,388(s1)
1f801cc0:	3199                	jal	1f801906 <RF_OnChip_KVCO_CAL_Trig>
1f801cc2:	4c5c                	lw	a5,28(s0)
1f801cc4:	83b9                	srli	a5,a5,0xe
1f801cc6:	8b8d                	andi	a5,a5,3
1f801cc8:	46d2                	lw	a3,20(sp)
1f801cca:	00f695b3          	sll	a1,a3,a5
1f801cce:	47e1                	li	a5,24
1f801cd0:	c42e                	sw	a1,8(sp)
1f801cd2:	02f5d7b3          	divu	a5,a1,a5
1f801cd6:	03278693          	addi	a3,a5,50
1f801cda:	c636                	sw	a3,12(sp)
1f801cdc:	8536                	mv	a0,a3
1f801cde:	007ff097          	auipc	ra,0x7ff
1f801ce2:	908080e7          	jalr	-1784(ra) # 200005e6 <delay_us>
1f801ce6:	0f042603          	lw	a2,240(s0)
1f801cea:	c832                	sw	a2,16(sp)
1f801cec:	1844a783          	lw	a5,388(s1)
1f801cf0:	7741                	lui	a4,0xffff0
1f801cf2:	8ff9                	and	a5,a5,a4
1f801cf4:	2647e793          	ori	a5,a5,612
1f801cf8:	18f4a223          	sw	a5,388(s1)
1f801cfc:	3129                	jal	1f801906 <RF_OnChip_KVCO_CAL_Trig>
1f801cfe:	4532                	lw	a0,12(sp)
1f801d00:	007ff097          	auipc	ra,0x7ff
1f801d04:	8e6080e7          	jalr	-1818(ra) # 200005e6 <delay_us>
1f801d08:	0f042783          	lw	a5,240(s0)
1f801d0c:	1844a703          	lw	a4,388(s1)
1f801d10:	76c1                	lui	a3,0xffff0
1f801d12:	8f75                	and	a4,a4,a3
1f801d14:	20076713          	ori	a4,a4,512
1f801d18:	18e4a223          	sw	a4,388(s1)
1f801d1c:	4c58                	lw	a4,28(s0)
1f801d1e:	7681                	lui	a3,0xfffe0
1f801d20:	16fd                	addi	a3,a3,-1 # fffdffff <__StackTop+0xdffdbfff>
1f801d22:	8f75                	and	a4,a4,a3
1f801d24:	cc58                	sw	a4,28(s0)
1f801d26:	6725                	lui	a4,0x9
1f801d28:	81970713          	addi	a4,a4,-2023 # 8819 <__RAM_SIZE+0x4819>
1f801d2c:	0ce42a23          	sw	a4,212(s0)
1f801d30:	00200737          	lui	a4,0x200
1f801d34:	177d                	addi	a4,a4,-1 # 1fffff <__ROM_SIZE+0x1bffff>
1f801d36:	8ff9                	and	a5,a5,a4
1f801d38:	4642                	lw	a2,16(sp)
1f801d3a:	8f71                	and	a4,a4,a2
1f801d3c:	8f99                	sub	a5,a5,a4
1f801d3e:	00179713          	slli	a4,a5,0x1
1f801d42:	97ba                	add	a5,a5,a4
1f801d44:	0786                	slli	a5,a5,0x1
1f801d46:	45a2                	lw	a1,8(sp)
1f801d48:	00559713          	slli	a4,a1,0x5
1f801d4c:	8f0d                	sub	a4,a4,a1
1f801d4e:	070a                	slli	a4,a4,0x2
1f801d50:	972e                	add	a4,a4,a1
1f801d52:	02f75733          	divu	a4,a4,a5
1f801d56:	46a9                	li	a3,10
1f801d58:	02d77633          	remu	a2,a4,a3
1f801d5c:	00563613          	sltiu	a2,a2,5
1f801d60:	00164613          	xori	a2,a2,1
1f801d64:	02d75733          	divu	a4,a4,a3
1f801d68:	0705                	addi	a4,a4,1
1f801d6a:	9732                	add	a4,a4,a2
1f801d6c:	4512                	lw	a0,4(sp)
1f801d6e:	00e50123          	sb	a4,2(a0)
1f801d72:	0fa00713          	li	a4,250
1f801d76:	02e58733          	mul	a4,a1,a4
1f801d7a:	02f75733          	divu	a4,a4,a5
1f801d7e:	02d75633          	divu	a2,a4,a3
1f801d82:	060d                	addi	a2,a2,3
1f801d84:	02d77733          	remu	a4,a4,a3
1f801d88:	00573713          	sltiu	a4,a4,5
1f801d8c:	00174713          	xori	a4,a4,1
1f801d90:	9732                	add	a4,a4,a2
1f801d92:	00e50023          	sb	a4,0(a0)
1f801d96:	1f400713          	li	a4,500
1f801d9a:	02e58733          	mul	a4,a1,a4
1f801d9e:	02f757b3          	divu	a5,a4,a5
1f801da2:	02d7f733          	remu	a4,a5,a3
1f801da6:	00573713          	sltiu	a4,a4,5
1f801daa:	00174713          	xori	a4,a4,1
1f801dae:	02d7d7b3          	divu	a5,a5,a3
1f801db2:	0799                	addi	a5,a5,6
1f801db4:	97ba                	add	a5,a5,a4
1f801db6:	00f500a3          	sb	a5,1(a0)
1f801dba:	4782                	lw	a5,0(sp)
1f801dbc:	0785                	addi	a5,a5,1
1f801dbe:	c03e                	sw	a5,0(sp)
1f801dc0:	00350793          	addi	a5,a0,3
1f801dc4:	c23e                	sw	a5,4(sp)
1f801dc6:	20001737          	lui	a4,0x20001
1f801dca:	39d70713          	addi	a4,a4,925 # 2000139d <g_hp+0x9>
1f801dce:	eae792e3          	bne	a5,a4,1f801c72 <RF_OnChip_Init+0x1ae>
1f801dd2:	20000537          	lui	a0,0x20000
1f801dd6:	35c50513          	addi	a0,a0,860 # 2000035c <rf_common_desc_rftx_off>
1f801dda:	007ff097          	auipc	ra,0x7ff
1f801dde:	de6080e7          	jalr	-538(ra) # 20000bc0 <start_await_dma>
1f801de2:	40000737          	lui	a4,0x40000
1f801de6:	18472783          	lw	a5,388(a4) # 40000184 <__StackTop+0x1fffc184>
1f801dea:	7681                	lui	a3,0xfffe0
1f801dec:	8ff5                	and	a5,a5,a3
1f801dee:	2007e793          	ori	a5,a5,512
1f801df2:	18f72223          	sw	a5,388(a4)
1f801df6:	00042a23          	sw	zero,20(s0)
1f801dfa:	007ff097          	auipc	ra,0x7ff
1f801dfe:	d7a080e7          	jalr	-646(ra) # 20000b74 <trigger_gpadc_temp_sampling>
1f801e02:	4529                	li	a0,10
1f801e04:	007fe097          	auipc	ra,0x7fe
1f801e08:	7e2080e7          	jalr	2018(ra) # 200005e6 <delay_us>
1f801e0c:	40040737          	lui	a4,0x40040
1f801e10:	5774                	lw	a3,108(a4)
1f801e12:	200017b7          	lui	a5,0x20001
1f801e16:	3ad79223          	sh	a3,932(a5) # 200013a4 <gpadc_temp_norm>
1f801e1a:	0e842783          	lw	a5,232(s0)
1f801e1e:	9bf9                	andi	a5,a5,-2
1f801e20:	0ef42423          	sw	a5,232(s0)
1f801e24:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
1f801e28:	405c                	lw	a5,4(s0)
1f801e2a:	9bf9                	andi	a5,a5,-2
1f801e2c:	c05c                	sw	a5,4(s0)
1f801e2e:	007ff097          	auipc	ra,0x7ff
1f801e32:	0b8080e7          	jalr	184(ra) # 20000ee6 <RF_OnChip_Cali_Cfg>
1f801e36:	4501                	li	a0,0
1f801e38:	3e29                	jal	1f801952 <omw_rf_set_tx_pwr_lvl>
1f801e3a:	5092                	lw	ra,36(sp)
1f801e3c:	5402                	lw	s0,32(sp)
1f801e3e:	44f2                	lw	s1,28(sp)
1f801e40:	02810113          	addi	sp,sp,40
1f801e44:	8082                	ret

1f801e46 <start_adc_cap>:
1f801e46:	1161                	addi	sp,sp,-8
1f801e48:	400007b7          	lui	a5,0x40000
1f801e4c:	4705                	li	a4,1
1f801e4e:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801e52:	420007b7          	lui	a5,0x42000
1f801e56:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801e5a:	c23e                	sw	a5,4(sp)
1f801e5c:	42000637          	lui	a2,0x42000
1f801e60:	46cd                	li	a3,19
1f801e62:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801e66:	4712                	lw	a4,4(sp)
1f801e68:	8f99                	sub	a5,a5,a4
1f801e6a:	fef6fce3          	bgeu	a3,a5,1f801e62 <start_adc_cap+0x1c>
1f801e6e:	400007b7          	lui	a5,0x40000
1f801e72:	470d                	li	a4,3
1f801e74:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801e78:	420007b7          	lui	a5,0x42000
1f801e7c:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
1f801e80:	c03e                	sw	a5,0(sp)
1f801e82:	42000637          	lui	a2,0x42000
1f801e86:	46cd                	li	a3,19
1f801e88:	10462783          	lw	a5,260(a2) # 42000104 <__StackTop+0x21ffc104>
1f801e8c:	4702                	lw	a4,0(sp)
1f801e8e:	8f99                	sub	a5,a5,a4
1f801e90:	fef6fce3          	bgeu	a3,a5,1f801e88 <start_adc_cap+0x42>
1f801e94:	400007b7          	lui	a5,0x40000
1f801e98:	4705                	li	a4,1
1f801e9a:	16e7a223          	sw	a4,356(a5) # 40000164 <__StackTop+0x1fffc164>
1f801e9e:	40000737          	lui	a4,0x40000
1f801ea2:	16872783          	lw	a5,360(a4) # 40000168 <__StackTop+0x1fffc168>
1f801ea6:	8b9d                	andi	a5,a5,7
1f801ea8:	ffed                	bnez	a5,1f801ea2 <start_adc_cap+0x5c>
1f801eaa:	40000737          	lui	a4,0x40000
1f801eae:	16072223          	sw	zero,356(a4) # 40000164 <__StackTop+0x1fffc164>
1f801eb2:	000907b7          	lui	a5,0x90
1f801eb6:	079d                	addi	a5,a5,7 # 90007 <__ROM_SIZE+0x50007>
1f801eb8:	16f72823          	sw	a5,368(a4)
1f801ebc:	0121                	addi	sp,sp,8
1f801ebe:	8082                	ret

1f801ec0 <get_dc_info_iq>:
1f801ec0:	fcc10113          	addi	sp,sp,-52
1f801ec4:	d806                	sw	ra,48(sp)
1f801ec6:	d622                	sw	s0,44(sp)
1f801ec8:	d426                	sw	s1,40(sp)
1f801eca:	200007b7          	lui	a5,0x20000
1f801ece:	0007a283          	lw	t0,0(a5) # 20000000 <__VECTOR_TABLE>
1f801ed2:	0047a303          	lw	t1,4(a5)
1f801ed6:	4788                	lw	a0,8(a5)
1f801ed8:	47cc                	lw	a1,12(a5)
1f801eda:	4b90                	lw	a2,16(a5)
1f801edc:	4bd4                	lw	a3,20(a5)
1f801ede:	4f98                	lw	a4,24(a5)
1f801ee0:	4fdc                	lw	a5,28(a5)
1f801ee2:	c416                	sw	t0,8(sp)
1f801ee4:	c61a                	sw	t1,12(sp)
1f801ee6:	c82a                	sw	a0,16(sp)
1f801ee8:	ca2e                	sw	a1,20(sp)
1f801eea:	cc32                	sw	a2,24(sp)
1f801eec:	ce36                	sw	a3,28(sp)
1f801eee:	d03a                	sw	a4,32(sp)
1f801ef0:	d23e                	sw	a5,36(sp)
1f801ef2:	400007b7          	lui	a5,0x40000
1f801ef6:	00110737          	lui	a4,0x110
1f801efa:	16e7a023          	sw	a4,352(a5) # 40000160 <__StackTop+0x1fffc160>
1f801efe:	01090737          	lui	a4,0x1090
1f801f02:	071d                	addi	a4,a4,7 # 1090007 <__ROM_SIZE+0x1050007>
1f801f04:	16e7a823          	sw	a4,368(a5)
1f801f08:	53d8                	lw	a4,36(a5)
1f801f0a:	6689                	lui	a3,0x2
1f801f0c:	8f55                	or	a4,a4,a3
1f801f0e:	d3d8                	sw	a4,36(a5)
1f801f10:	47a1                	li	a5,8
1f801f12:	c23e                	sw	a5,4(sp)
1f801f14:	4401                	li	s0,0
1f801f16:	4481                	li	s1,0
1f801f18:	200007b7          	lui	a5,0x20000
1f801f1c:	02078793          	addi	a5,a5,32 # 20000020 <__VECTOR_TABLE+0x20>
1f801f20:	c03e                	sw	a5,0(sp)
1f801f22:	a82d                	j	1f801f5c <get_dc_info_iq+0x9c>
1f801f24:	943a                	add	s0,s0,a4
1f801f26:	0691                	addi	a3,a3,4 # 2004 <__STACK_SIZE+0x1d04>
1f801f28:	4782                	lw	a5,0(sp)
1f801f2a:	02f68563          	beq	a3,a5,1f801f54 <get_dc_info_iq+0x94>
1f801f2e:	429c                	lw	a5,0(a3)
1f801f30:	00a7d713          	srli	a4,a5,0xa
1f801f34:	3ff77613          	andi	a2,a4,1023
1f801f38:	20077713          	andi	a4,a4,512
1f801f3c:	c319                	beqz	a4,1f801f42 <get_dc_info_iq+0x82>
1f801f3e:	c0060613          	addi	a2,a2,-1024
1f801f42:	94b2                	add	s1,s1,a2
1f801f44:	3ff7f713          	andi	a4,a5,1023
1f801f48:	2007f793          	andi	a5,a5,512
1f801f4c:	dfe1                	beqz	a5,1f801f24 <get_dc_info_iq+0x64>
1f801f4e:	c0070713          	addi	a4,a4,-1024
1f801f52:	bfc9                	j	1f801f24 <get_dc_info_iq+0x64>
1f801f54:	4792                	lw	a5,4(sp)
1f801f56:	17fd                	addi	a5,a5,-1
1f801f58:	c23e                	sw	a5,4(sp)
1f801f5a:	c789                	beqz	a5,1f801f64 <get_dc_info_iq+0xa4>
1f801f5c:	35ed                	jal	1f801e46 <start_adc_cap>
1f801f5e:	200006b7          	lui	a3,0x20000
1f801f62:	b7f1                	j	1f801f2e <get_dc_info_iq+0x6e>
1f801f64:	200007b7          	lui	a5,0x20000
1f801f68:	42b2                	lw	t0,12(sp)
1f801f6a:	4342                	lw	t1,16(sp)
1f801f6c:	4552                	lw	a0,20(sp)
1f801f6e:	45e2                	lw	a1,24(sp)
1f801f70:	4672                	lw	a2,28(sp)
1f801f72:	5682                	lw	a3,32(sp)
1f801f74:	5712                	lw	a4,36(sp)
1f801f76:	43a2                	lw	t2,8(sp)
1f801f78:	0077a023          	sw	t2,0(a5) # 20000000 <__VECTOR_TABLE>
1f801f7c:	0057a223          	sw	t0,4(a5)
1f801f80:	0067a423          	sw	t1,8(a5)
1f801f84:	c7c8                	sw	a0,12(a5)
1f801f86:	cb8c                	sw	a1,16(a5)
1f801f88:	cbd0                	sw	a2,20(a5)
1f801f8a:	cf94                	sw	a3,24(a5)
1f801f8c:	cfd8                	sw	a4,28(a5)
1f801f8e:	41f4d513          	srai	a0,s1,0x1f
1f801f92:	0ff57513          	zext.b	a0,a0
1f801f96:	9526                	add	a0,a0,s1
1f801f98:	8521                	srai	a0,a0,0x8
1f801f9a:	0542                	slli	a0,a0,0x10
1f801f9c:	41f45793          	srai	a5,s0,0x1f
1f801fa0:	0ff7f793          	zext.b	a5,a5
1f801fa4:	97a2                	add	a5,a5,s0
1f801fa6:	87a1                	srai	a5,a5,0x8
1f801fa8:	07c2                	slli	a5,a5,0x10
1f801faa:	83c1                	srli	a5,a5,0x10
1f801fac:	8d5d                	or	a0,a0,a5
1f801fae:	50c2                	lw	ra,48(sp)
1f801fb0:	5432                	lw	s0,44(sp)
1f801fb2:	54a2                	lw	s1,40(sp)
1f801fb4:	03410113          	addi	sp,sp,52
1f801fb8:	8082                	ret

1f801fba <rf_dcoc_calib_iq_bq>:
1f801fba:	1101                	addi	sp,sp,-32
1f801fbc:	ce06                	sw	ra,28(sp)
1f801fbe:	cc22                	sw	s0,24(sp)
1f801fc0:	ca26                	sw	s1,20(sp)
1f801fc2:	108017b7          	lui	a5,0x10801
1f801fc6:	81078793          	addi	a5,a5,-2032 # 10800810 <__ROM_SIZE+0x107c0810>
1f801fca:	8f89                	sub	a5,a5,a0
1f801fcc:	078a                	slli	a5,a5,0x2
1f801fce:	c83e                	sw	a5,16(sp)
1f801fd0:	0512                	slli	a0,a0,0x4
1f801fd2:	08800793          	li	a5,136
1f801fd6:	40a78533          	sub	a0,a5,a0
1f801fda:	420017b7          	lui	a5,0x42001
1f801fde:	10a7a223          	sw	a0,260(a5) # 42001104 <__StackTop+0x21ffd104>
1f801fe2:	3df9                	jal	1f801ec0 <get_dc_info_iq>
1f801fe4:	41055493          	srai	s1,a0,0x10
1f801fe8:	01051413          	slli	s0,a0,0x10
1f801fec:	8441                	srai	s0,s0,0x10
1f801fee:	0c000793          	li	a5,192
1f801ff2:	c23e                	sw	a5,4(sp)
1f801ff4:	fc000793          	li	a5,-64
1f801ff8:	c03e                	sw	a5,0(sp)
1f801ffa:	02905163          	blez	s1,1f80201c <rf_dcoc_calib_iq_bq+0x62>
1f801ffe:	0c000793          	li	a5,192
1f802002:	c63e                	sw	a5,12(sp)
1f802004:	fc000793          	li	a5,-64
1f802008:	c43e                	sw	a5,8(sp)
1f80200a:	00805e63          	blez	s0,1f802026 <rf_dcoc_calib_iq_bq+0x6c>
1f80200e:	04d1                	addi	s1,s1,20
1f802010:	0294b493          	sltiu	s1,s1,41
1f802014:	0451                	addi	s0,s0,20
1f802016:	02943413          	sltiu	s0,s0,41
1f80201a:	a0b1                	j	1f802066 <rf_dcoc_calib_iq_bq+0xac>
1f80201c:	04000793          	li	a5,64
1f802020:	c23e                	sw	a5,4(sp)
1f802022:	c03e                	sw	a5,0(sp)
1f802024:	bfe9                	j	1f801ffe <rf_dcoc_calib_iq_bq+0x44>
1f802026:	04000793          	li	a5,64
1f80202a:	c63e                	sw	a5,12(sp)
1f80202c:	c43e                	sw	a5,8(sp)
1f80202e:	b7c5                	j	1f80200e <rf_dcoc_calib_iq_bq+0x54>
1f802030:	46c2                	lw	a3,16(sp)
1f802032:	429c                	lw	a5,0(a3)
1f802034:	fff01737          	lui	a4,0xfff01
1f802038:	177d                	addi	a4,a4,-1 # fff00fff <__StackTop+0xdfefcfff>
1f80203a:	8f7d                	and	a4,a4,a5
1f80203c:	4792                	lw	a5,4(sp)
1f80203e:	07b2                	slli	a5,a5,0xc
1f802040:	8fd9                	or	a5,a5,a4
1f802042:	c29c                	sw	a5,0(a3)
1f802044:	ec0d                	bnez	s0,1f80207e <rf_dcoc_calib_iq_bq+0xc4>
1f802046:	a01d                	j	1f80206c <rf_dcoc_calib_iq_bq+0xb2>
1f802048:	4592                	lw	a1,4(sp)
1f80204a:	95b6                	add	a1,a1,a3
1f80204c:	c22e                	sw	a1,4(sp)
1f80204e:	c036                	sw	a3,0(sp)
1f802050:	a8b9                	j	1f8020ae <rf_dcoc_calib_iq_bq+0xf4>
1f802052:	46b2                	lw	a3,12(sp)
1f802054:	96b2                	add	a3,a3,a2
1f802056:	c636                	sw	a3,12(sp)
1f802058:	c432                	sw	a2,8(sp)
1f80205a:	0751                	addi	a4,a4,20
1f80205c:	02973493          	sltiu	s1,a4,41
1f802060:	07d1                	addi	a5,a5,20
1f802062:	0297b413          	sltiu	s0,a5,41
1f802066:	d4e9                	beqz	s1,1f802030 <rf_dcoc_calib_iq_bq+0x76>
1f802068:	04041b63          	bnez	s0,1f8020be <rf_dcoc_calib_iq_bq+0x104>
1f80206c:	46c2                	lw	a3,16(sp)
1f80206e:	429c                	lw	a5,0(a3)
1f802070:	777d                	lui	a4,0xfffff
1f802072:	073d                	addi	a4,a4,15 # fffff00f <__StackTop+0xdfffb00f>
1f802074:	8f7d                	and	a4,a4,a5
1f802076:	47b2                	lw	a5,12(sp)
1f802078:	0792                	slli	a5,a5,0x4
1f80207a:	8fd9                	or	a5,a5,a4
1f80207c:	c29c                	sw	a5,0(a3)
1f80207e:	3589                	jal	1f801ec0 <get_dc_info_iq>
1f802080:	41055713          	srai	a4,a0,0x10
1f802084:	01051793          	slli	a5,a0,0x10
1f802088:	87c1                	srai	a5,a5,0x10
1f80208a:	4602                	lw	a2,0(sp)
1f80208c:	40165693          	srai	a3,a2,0x1
1f802090:	02c68763          	beq	a3,a2,1f8020be <rf_dcoc_calib_iq_bq+0x104>
1f802094:	45a2                	lw	a1,8(sp)
1f802096:	4015d613          	srai	a2,a1,0x1
1f80209a:	02b60263          	beq	a2,a1,1f8020be <rf_dcoc_calib_iq_bq+0x104>
1f80209e:	00049863          	bnez	s1,1f8020ae <rf_dcoc_calib_iq_bq+0xf4>
1f8020a2:	fa0743e3          	bltz	a4,1f802048 <rf_dcoc_calib_iq_bq+0x8e>
1f8020a6:	4592                	lw	a1,4(sp)
1f8020a8:	8d95                	sub	a1,a1,a3
1f8020aa:	c22e                	sw	a1,4(sp)
1f8020ac:	c036                	sw	a3,0(sp)
1f8020ae:	f455                	bnez	s0,1f80205a <rf_dcoc_calib_iq_bq+0xa0>
1f8020b0:	fa07c1e3          	bltz	a5,1f802052 <rf_dcoc_calib_iq_bq+0x98>
1f8020b4:	46b2                	lw	a3,12(sp)
1f8020b6:	8e91                	sub	a3,a3,a2
1f8020b8:	c636                	sw	a3,12(sp)
1f8020ba:	c432                	sw	a2,8(sp)
1f8020bc:	bf79                	j	1f80205a <rf_dcoc_calib_iq_bq+0xa0>
1f8020be:	40f2                	lw	ra,28(sp)
1f8020c0:	4462                	lw	s0,24(sp)
1f8020c2:	44d2                	lw	s1,20(sp)
1f8020c4:	6105                	addi	sp,sp,32
1f8020c6:	8082                	ret

1f8020c8 <rf_dcoc_calib>:
1f8020c8:	1151                	addi	sp,sp,-12
1f8020ca:	c406                	sw	ra,8(sp)
1f8020cc:	c222                	sw	s0,4(sp)
1f8020ce:	c026                	sw	s1,0(sp)
1f8020d0:	20000737          	lui	a4,0x20000
1f8020d4:	8660b7b7          	lui	a5,0x8660b
1f8020d8:	53878793          	addi	a5,a5,1336 # 8660b538 <__StackTop+0x66607538>
1f8020dc:	38f72623          	sw	a5,908(a4) # 2000038c <rf_common_desc_rx_setfreq>
1f8020e0:	20000537          	lui	a0,0x20000
1f8020e4:	4c450513          	addi	a0,a0,1220 # 200004c4 <rf_desc_dcoc_calib_rx_on>
1f8020e8:	007ff097          	auipc	ra,0x7ff
1f8020ec:	ad8080e7          	jalr	-1320(ra) # 20000bc0 <start_await_dma>
1f8020f0:	42002737          	lui	a4,0x42002
1f8020f4:	0c472783          	lw	a5,196(a4) # 420020c4 <__StackTop+0x21ffe0c4>
1f8020f8:	f40006b7          	lui	a3,0xf4000
1f8020fc:	16fd                	addi	a3,a3,-1 # f3ffffff <__StackTop+0xd3ffbfff>
1f8020fe:	8ff5                	and	a5,a5,a3
1f802100:	080006b7          	lui	a3,0x8000
1f802104:	8fd5                	or	a5,a5,a3
1f802106:	0cf72223          	sw	a5,196(a4)
1f80210a:	420016b7          	lui	a3,0x42001
1f80210e:	1006a783          	lw	a5,256(a3) # 42001100 <__StackTop+0x21ffd100>
1f802112:	0017e793          	ori	a5,a5,1
1f802116:	10f6a023          	sw	a5,256(a3)
1f80211a:	0c072783          	lw	a5,192(a4)
1f80211e:	9bbd                	andi	a5,a5,-17
1f802120:	0cf72023          	sw	a5,192(a4)
1f802124:	4401                	li	s0,0
1f802126:	44a5                	li	s1,9
1f802128:	0ff47513          	zext.b	a0,s0
1f80212c:	3579                	jal	1f801fba <rf_dcoc_calib_iq_bq>
1f80212e:	0405                	addi	s0,s0,1
1f802130:	fe941ce3          	bne	s0,s1,1f802128 <rf_dcoc_calib+0x60>
1f802134:	200016b7          	lui	a3,0x20001
1f802138:	3a868693          	addi	a3,a3,936 # 200013a8 <rf_rx_abb_bq_dcoc>
1f80213c:	420027b7          	lui	a5,0x42002
1f802140:	02078793          	addi	a5,a5,32 # 42002020 <__StackTop+0x21ffe020>
1f802144:	42002637          	lui	a2,0x42002
1f802148:	04460613          	addi	a2,a2,68 # 42002044 <__StackTop+0x21ffe044>
1f80214c:	4398                	lw	a4,0(a5)
1f80214e:	8311                	srli	a4,a4,0x4
1f802150:	00e69023          	sh	a4,0(a3)
1f802154:	0791                	addi	a5,a5,4
1f802156:	0689                	addi	a3,a3,2
1f802158:	fec79ae3          	bne	a5,a2,1f80214c <rf_dcoc_calib+0x84>
1f80215c:	42002737          	lui	a4,0x42002
1f802160:	0c072783          	lw	a5,192(a4) # 420020c0 <__StackTop+0x21ffe0c0>
1f802164:	0107e793          	ori	a5,a5,16
1f802168:	0cf72023          	sw	a5,192(a4)
1f80216c:	42001737          	lui	a4,0x42001
1f802170:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
1f802174:	9bf9                	andi	a5,a5,-2
1f802176:	10f72023          	sw	a5,256(a4)
1f80217a:	20000537          	lui	a0,0x20000
1f80217e:	4ac50513          	addi	a0,a0,1196 # 200004ac <rf_desc_dcoc_calib_rx_off>
1f802182:	007ff097          	auipc	ra,0x7ff
1f802186:	a3e080e7          	jalr	-1474(ra) # 20000bc0 <start_await_dma>
1f80218a:	40a2                	lw	ra,8(sp)
1f80218c:	4412                	lw	s0,4(sp)
1f80218e:	4482                	lw	s1,0(sp)
1f802190:	0131                	addi	sp,sp,12
1f802192:	8082                	ret

1f802194 <omw_clkcal_poll_corner>:
1f802194:	1151                	addi	sp,sp,-12
1f802196:	c406                	sw	ra,8(sp)
1f802198:	c222                	sw	s0,4(sp)
1f80219a:	c026                	sw	s1,0(sp)
1f80219c:	40000437          	lui	s0,0x40000
1f8021a0:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f8021a4:	0fe7f793          	andi	a5,a5,254
1f8021a8:	06f40823          	sb	a5,112(s0)
1f8021ac:	6785                	lui	a5,0x1
1f8021ae:	07a1                	addi	a5,a5,8 # 1008 <__STACK_SIZE+0xd08>
1f8021b0:	06f41a23          	sh	a5,116(s0)
1f8021b4:	47a9                	li	a5,10
1f8021b6:	dc3c                	sw	a5,120(s0)
1f8021b8:	07044783          	lbu	a5,112(s0)
1f8021bc:	0ff7f793          	zext.b	a5,a5
1f8021c0:	0027e793          	ori	a5,a5,2
1f8021c4:	06f40823          	sb	a5,112(s0)
1f8021c8:	06400513          	li	a0,100
1f8021cc:	007fe097          	auipc	ra,0x7fe
1f8021d0:	41a080e7          	jalr	1050(ra) # 200005e6 <delay_us>
1f8021d4:	07044783          	lbu	a5,112(s0)
1f8021d8:	0fd7f793          	andi	a5,a5,253
1f8021dc:	06f40823          	sb	a5,112(s0)
1f8021e0:	06400513          	li	a0,100
1f8021e4:	007fe097          	auipc	ra,0x7fe
1f8021e8:	402080e7          	jalr	1026(ra) # 200005e6 <delay_us>
1f8021ec:	583c                	lw	a5,112(s0)
1f8021ee:	0017e793          	ori	a5,a5,1
1f8021f2:	d83c                	sw	a5,112(s0)
1f8021f4:	40000737          	lui	a4,0x40000
1f8021f8:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
1f8021fc:	8bc1                	andi	a5,a5,16
1f8021fe:	dfed                	beqz	a5,1f8021f8 <omw_clkcal_poll_corner+0x64>
1f802200:	40000437          	lui	s0,0x40000
1f802204:	5c64                	lw	s1,124(s0)
1f802206:	583c                	lw	a5,112(s0)
1f802208:	9bf9                	andi	a5,a5,-2
1f80220a:	d83c                	sw	a5,112(s0)
1f80220c:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
1f802210:	0ff7f793          	zext.b	a5,a5
1f802214:	0027e793          	ori	a5,a5,2
1f802218:	06f40823          	sb	a5,112(s0)
1f80221c:	06400513          	li	a0,100
1f802220:	007fe097          	auipc	ra,0x7fe
1f802224:	3c6080e7          	jalr	966(ra) # 200005e6 <delay_us>
1f802228:	07044783          	lbu	a5,112(s0)
1f80222c:	0fd7f793          	andi	a5,a5,253
1f802230:	06f40823          	sb	a5,112(s0)
1f802234:	06400513          	li	a0,100
1f802238:	007fe097          	auipc	ra,0x7fe
1f80223c:	3ae080e7          	jalr	942(ra) # 200005e6 <delay_us>
1f802240:	8526                	mv	a0,s1
1f802242:	40a2                	lw	ra,8(sp)
1f802244:	4412                	lw	s0,4(sp)
1f802246:	4482                	lw	s1,0(sp)
1f802248:	0131                	addi	sp,sp,12
1f80224a:	8082                	ret

1f80224c <otp_per_chip_calib>:
1f80224c:	1151                	addi	sp,sp,-12
1f80224e:	c406                	sw	ra,8(sp)
1f802250:	c222                	sw	s0,4(sp)
1f802252:	c026                	sw	s1,0(sp)
1f802254:	1f804737          	lui	a4,0x1f804
1f802258:	f3074783          	lbu	a5,-208(a4) # 1f803f30 <__etext+0x1860>
1f80225c:	0ff7f793          	zext.b	a5,a5
1f802260:	200016b7          	lui	a3,0x20001
1f802264:	3cf68123          	sb	a5,962(a3) # 200013c2 <rf_bg_vtrim>
1f802268:	f3274603          	lbu	a2,-206(a4)
1f80226c:	200016b7          	lui	a3,0x20001
1f802270:	3ac68f23          	sb	a2,958(a3) # 200013be <aon_rg_bg_vref_trim>
1f802274:	f3475603          	lhu	a2,-204(a4)
1f802278:	200016b7          	lui	a3,0x20001
1f80227c:	3ac69d23          	sh	a2,954(a3) # 200013ba <aon_rco24m_cc>
1f802280:	f3675603          	lhu	a2,-202(a4)
1f802284:	200016b7          	lui	a3,0x20001
1f802288:	3ac69e23          	sh	a2,956(a3) # 200013bc <aon_rco32k_cc>
1f80228c:	f3875603          	lhu	a2,-200(a4)
1f802290:	200016b7          	lui	a3,0x20001
1f802294:	3cc69223          	sh	a2,964(a3) # 200013c4 <rf_tgt_freq>
1f802298:	f6475703          	lhu	a4,-156(a4)
1f80229c:	0742                	slli	a4,a4,0x10
1f80229e:	8341                	srli	a4,a4,0x10
1f8022a0:	66c1                	lui	a3,0x10
1f8022a2:	16fd                	addi	a3,a3,-1 # ffff <__RAM_SIZE+0xbfff>
1f8022a4:	00d70d63          	beq	a4,a3,1f8022be <otp_per_chip_calib+0x72>
1f8022a8:	0752                	slli	a4,a4,0x14
1f8022aa:	8351                	srli	a4,a4,0x14
1f8022ac:	30800693          	li	a3,776
1f8022b0:	1ae6e463          	bltu	a3,a4,1f802458 <otp_per_chip_calib+0x20c>
1f8022b4:	20001737          	lui	a4,0x20001
1f8022b8:	468d                	li	a3,3
1f8022ba:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f8022be:	0ff00713          	li	a4,255
1f8022c2:	20e78c63          	beq	a5,a4,1f8024da <otp_per_chip_calib+0x28e>
1f8022c6:	42002637          	lui	a2,0x42002
1f8022ca:	4618                	lw	a4,8(a2)
1f8022cc:	880006b7          	lui	a3,0x88000
1f8022d0:	16fd                	addi	a3,a3,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f8022d2:	8f75                	and	a4,a4,a3
1f8022d4:	07ee                	slli	a5,a5,0x1b
1f8022d6:	8fd9                	or	a5,a5,a4
1f8022d8:	c61c                	sw	a5,8(a2)
1f8022da:	200017b7          	lui	a5,0x20001
1f8022de:	3c47d703          	lhu	a4,964(a5) # 200013c4 <rf_tgt_freq>
1f8022e2:	67c1                	lui	a5,0x10
1f8022e4:	17fd                	addi	a5,a5,-1 # ffff <__RAM_SIZE+0xbfff>
1f8022e6:	20f70b63          	beq	a4,a5,1f8024fc <otp_per_chip_calib+0x2b0>
1f8022ea:	42002437          	lui	s0,0x42002
1f8022ee:	4044                	lw	s1,4(s0)
1f8022f0:	445c                	lw	a5,12(s0)
1f8022f2:	1007e793          	ori	a5,a5,256
1f8022f6:	c45c                	sw	a5,12(s0)
1f8022f8:	405c                	lw	a5,4(s0)
1f8022fa:	01c7e793          	ori	a5,a5,28
1f8022fe:	c05c                	sw	a5,4(s0)
1f802300:	405c                	lw	a5,4(s0)
1f802302:	2007e793          	ori	a5,a5,512
1f802306:	c05c                	sw	a5,4(s0)
1f802308:	441c                	lw	a5,8(s0)
1f80230a:	87f7f793          	andi	a5,a5,-1921
1f80230e:	2807e793          	ori	a5,a5,640
1f802312:	c41c                	sw	a5,8(s0)
1f802314:	3541                	jal	1f802194 <omw_clkcal_poll_corner>
1f802316:	445c                	lw	a5,12(s0)
1f802318:	eff7f793          	andi	a5,a5,-257
1f80231c:	c45c                	sw	a5,12(s0)
1f80231e:	c044                	sw	s1,4(s0)
1f802320:	200017b7          	lui	a5,0x20001
1f802324:	3c47d783          	lhu	a5,964(a5) # 200013c4 <rf_tgt_freq>
1f802328:	0003b6b7          	lui	a3,0x3b
1f80232c:	98068693          	addi	a3,a3,-1664 # 3a980 <__RAM_SIZE+0x36980>
1f802330:	02a6e733          	rem	a4,a3,a0
1f802334:	01f55613          	srli	a2,a0,0x1f
1f802338:	962a                	add	a2,a2,a0
1f80233a:	8605                	srai	a2,a2,0x1
1f80233c:	00c72733          	slt	a4,a4,a2
1f802340:	00174713          	xori	a4,a4,1
1f802344:	02a6c6b3          	div	a3,a3,a0
1f802348:	9736                	add	a4,a4,a3
1f80234a:	40e78533          	sub	a0,a5,a4
1f80234e:	46e1                	li	a3,24
1f802350:	02d54633          	div	a2,a0,a3
1f802354:	41f55593          	srai	a1,a0,0x1f
1f802358:	00a5c733          	xor	a4,a1,a0
1f80235c:	8f0d                	sub	a4,a4,a1
1f80235e:	02d76733          	rem	a4,a4,a3
1f802362:	46ad                	li	a3,11
1f802364:	4781                	li	a5,0
1f802366:	00e6d463          	bge	a3,a4,1f80236e <otp_per_chip_calib+0x122>
1f80236a:	0015e793          	ori	a5,a1,1
1f80236e:	963e                	add	a2,a2,a5
1f802370:	0ff67793          	zext.b	a5,a2
1f802374:	00578713          	addi	a4,a5,5
1f802378:	0ff77713          	zext.b	a4,a4
1f80237c:	0f000593          	li	a1,240
1f802380:	4681                	li	a3,0
1f802382:	00e5e963          	bltu	a1,a4,1f802394 <otp_per_chip_calib+0x148>
1f802386:	86ba                	mv	a3,a4
1f802388:	45bd                	li	a1,15
1f80238a:	00e5f363          	bgeu	a1,a4,1f802390 <otp_per_chip_calib+0x144>
1f80238e:	46bd                	li	a3,15
1f802390:	0ff6f693          	zext.b	a3,a3
1f802394:	20001737          	lui	a4,0x20001
1f802398:	3cd701a3          	sb	a3,963(a4) # 200013c3 <rf_rg_ldo_sx_vc>
1f80239c:	00260713          	addi	a4,a2,2 # 42002002 <__StackTop+0x21ffe002>
1f8023a0:	0706                	slli	a4,a4,0x1
1f8023a2:	0ff77713          	zext.b	a4,a4
1f8023a6:	0f000593          	li	a1,240
1f8023aa:	4681                	li	a3,0
1f8023ac:	00e5e963          	bltu	a1,a4,1f8023be <otp_per_chip_calib+0x172>
1f8023b0:	86ba                	mv	a3,a4
1f8023b2:	45fd                	li	a1,31
1f8023b4:	00e5f363          	bgeu	a1,a4,1f8023ba <otp_per_chip_calib+0x16e>
1f8023b8:	46fd                	li	a3,31
1f8023ba:	0ff6f693          	zext.b	a3,a3
1f8023be:	20001737          	lui	a4,0x20001
1f8023c2:	3cd700a3          	sb	a3,961(a4) # 200013c1 <rf_aon_dig_core_vc>
1f8023c6:	0786                	slli	a5,a5,0x1
1f8023c8:	0795                	addi	a5,a5,5
1f8023ca:	20001737          	lui	a4,0x20001
1f8023ce:	3af70fa3          	sb	a5,959(a4) # 200013bf <rf_aon_adda_vc>
1f8023d2:	00860793          	addi	a5,a2,8
1f8023d6:	0786                	slli	a5,a5,0x1
1f8023d8:	20001737          	lui	a4,0x20001
1f8023dc:	3cf70023          	sb	a5,960(a4) # 200013c0 <rf_aon_adda_vc_tx>
1f8023e0:	200017b7          	lui	a5,0x20001
1f8023e4:	3c27c703          	lbu	a4,962(a5) # 200013c2 <rf_bg_vtrim>
1f8023e8:	8b3d                	andi	a4,a4,15
1f8023ea:	00261793          	slli	a5,a2,0x2
1f8023ee:	40f607b3          	sub	a5,a2,a5
1f8023f2:	078e                	slli	a5,a5,0x3
1f8023f4:	97aa                	add	a5,a5,a0
1f8023f6:	4699                	li	a3,6
1f8023f8:	02d7c6b3          	div	a3,a5,a3
1f8023fc:	1007c763          	bltz	a5,1f80250a <otp_per_chip_calib+0x2be>
1f802400:	4619                	li	a2,6
1f802402:	02c7e7b3          	rem	a5,a5,a2
1f802406:	0037a793          	slti	a5,a5,3
1f80240a:	0017c793          	xori	a5,a5,1
1f80240e:	97b6                	add	a5,a5,a3
1f802410:	973e                	add	a4,a4,a5
1f802412:	46bd                	li	a3,15
1f802414:	00e6d363          	bge	a3,a4,1f80241a <otp_per_chip_calib+0x1ce>
1f802418:	473d                	li	a4,15
1f80241a:	fff74693          	not	a3,a4
1f80241e:	86fd                	srai	a3,a3,0x1f
1f802420:	8f75                	and	a4,a4,a3
1f802422:	200016b7          	lui	a3,0x20001
1f802426:	3ce68123          	sb	a4,962(a3) # 200013c2 <rf_bg_vtrim>
1f80242a:	20001737          	lui	a4,0x20001
1f80242e:	3be74703          	lbu	a4,958(a4) # 200013be <aon_rg_bg_vref_trim>
1f802432:	0ff00693          	li	a3,255
1f802436:	10d70363          	beq	a4,a3,1f80253c <otp_per_chip_calib+0x2f0>
1f80243a:	8b3d                	andi	a4,a4,15
1f80243c:	469d                	li	a3,7
1f80243e:	00e6d363          	bge	a3,a4,1f802444 <otp_per_chip_calib+0x1f8>
1f802442:	1741                	addi	a4,a4,-16
1f802444:	97ba                	add	a5,a5,a4
1f802446:	5761                	li	a4,-8
1f802448:	0ce7cd63          	blt	a5,a4,1f802522 <otp_per_chip_calib+0x2d6>
1f80244c:	471d                	li	a4,7
1f80244e:	0ef74563          	blt	a4,a5,1f802538 <otp_per_chip_calib+0x2ec>
1f802452:	0c07da63          	bgez	a5,1f802526 <otp_per_chip_calib+0x2da>
1f802456:	a0f9                	j	1f802524 <otp_per_chip_calib+0x2d8>
1f802458:	36700693          	li	a3,871
1f80245c:	00e6e863          	bltu	a3,a4,1f80246c <otp_per_chip_calib+0x220>
1f802460:	20001737          	lui	a4,0x20001
1f802464:	4689                	li	a3,2
1f802466:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f80246a:	bd91                	j	1f8022be <otp_per_chip_calib+0x72>
1f80246c:	3d100693          	li	a3,977
1f802470:	00e6e863          	bltu	a3,a4,1f802480 <otp_per_chip_calib+0x234>
1f802474:	20001737          	lui	a4,0x20001
1f802478:	4685                	li	a3,1
1f80247a:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f80247e:	b581                	j	1f8022be <otp_per_chip_calib+0x72>
1f802480:	44800693          	li	a3,1096
1f802484:	00e6e763          	bltu	a3,a4,1f802492 <otp_per_chip_calib+0x246>
1f802488:	20001737          	lui	a4,0x20001
1f80248c:	3c070323          	sb	zero,966(a4) # 200013c6 <rf_tx_power_offset>
1f802490:	b53d                	j	1f8022be <otp_per_chip_calib+0x72>
1f802492:	4ce00693          	li	a3,1230
1f802496:	00e6e863          	bltu	a3,a4,1f8024a6 <otp_per_chip_calib+0x25a>
1f80249a:	20001737          	lui	a4,0x20001
1f80249e:	56fd                	li	a3,-1
1f8024a0:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f8024a4:	bd29                	j	1f8022be <otp_per_chip_calib+0x72>
1f8024a6:	56500693          	li	a3,1381
1f8024aa:	00e6e863          	bltu	a3,a4,1f8024ba <otp_per_chip_calib+0x26e>
1f8024ae:	20001737          	lui	a4,0x20001
1f8024b2:	56f9                	li	a3,-2
1f8024b4:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f8024b8:	b519                	j	1f8022be <otp_per_chip_calib+0x72>
1f8024ba:	60d00693          	li	a3,1549
1f8024be:	00e6e863          	bltu	a3,a4,1f8024ce <otp_per_chip_calib+0x282>
1f8024c2:	20001737          	lui	a4,0x20001
1f8024c6:	56f5                	li	a3,-3
1f8024c8:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f8024cc:	bbcd                	j	1f8022be <otp_per_chip_calib+0x72>
1f8024ce:	20001737          	lui	a4,0x20001
1f8024d2:	56f5                	li	a3,-3
1f8024d4:	3cd70323          	sb	a3,966(a4) # 200013c6 <rf_tx_power_offset>
1f8024d8:	b3dd                	j	1f8022be <otp_per_chip_calib+0x72>
1f8024da:	200017b7          	lui	a5,0x20001
1f8024de:	4731                	li	a4,12
1f8024e0:	3ce78123          	sb	a4,962(a5) # 200013c2 <rf_bg_vtrim>
1f8024e4:	420026b7          	lui	a3,0x42002
1f8024e8:	469c                	lw	a5,8(a3)
1f8024ea:	88000737          	lui	a4,0x88000
1f8024ee:	177d                	addi	a4,a4,-1 # 87ffffff <__StackTop+0x67ffbfff>
1f8024f0:	8ff9                	and	a5,a5,a4
1f8024f2:	60000737          	lui	a4,0x60000
1f8024f6:	8fd9                	or	a5,a5,a4
1f8024f8:	c69c                	sw	a5,8(a3)
1f8024fa:	b3c5                	j	1f8022da <otp_per_chip_calib+0x8e>
1f8024fc:	200017b7          	lui	a5,0x20001
1f802500:	12c00713          	li	a4,300
1f802504:	3ce79223          	sh	a4,964(a5) # 200013c4 <rf_tgt_freq>
1f802508:	b3cd                	j	1f8022ea <otp_per_chip_calib+0x9e>
1f80250a:	00161793          	slli	a5,a2,0x1
1f80250e:	97b2                	add	a5,a5,a2
1f802510:	078e                	slli	a5,a5,0x3
1f802512:	8f89                	sub	a5,a5,a0
1f802514:	4619                	li	a2,6
1f802516:	02c7e7b3          	rem	a5,a5,a2
1f80251a:	0037a793          	slti	a5,a5,3
1f80251e:	17fd                	addi	a5,a5,-1
1f802520:	b5fd                	j	1f80240e <otp_per_chip_calib+0x1c2>
1f802522:	57e1                	li	a5,-8
1f802524:	07c1                	addi	a5,a5,16
1f802526:	20001737          	lui	a4,0x20001
1f80252a:	3af70f23          	sb	a5,958(a4) # 200013be <aon_rg_bg_vref_trim>
1f80252e:	40a2                	lw	ra,8(sp)
1f802530:	4412                	lw	s0,4(sp)
1f802532:	4482                	lw	s1,0(sp)
1f802534:	0131                	addi	sp,sp,12
1f802536:	8082                	ret
1f802538:	479d                	li	a5,7
1f80253a:	b7f5                	j	1f802526 <otp_per_chip_calib+0x2da>
1f80253c:	200017b7          	lui	a5,0x20001
1f802540:	3a078f23          	sb	zero,958(a5) # 200013be <aon_rg_bg_vref_trim>
1f802544:	b7ed                	j	1f80252e <otp_per_chip_calib+0x2e2>
	...

1f802548 <memcpy>:
1f802548:	832a                	mv	t1,a0
1f80254a:	ca09                	beqz	a2,1f80255c <memcpy+0x14>
1f80254c:	00058383          	lb	t2,0(a1)
1f802550:	00730023          	sb	t2,0(t1) # ff0000 <__ROM_SIZE+0xfb0000>
1f802554:	167d                	addi	a2,a2,-1
1f802556:	0305                	addi	t1,t1,1
1f802558:	0585                	addi	a1,a1,1
1f80255a:	fa6d                	bnez	a2,1f80254c <memcpy+0x4>
1f80255c:	8082                	ret
	...

1f802560 <memset>:
1f802560:	832a                	mv	t1,a0
1f802562:	c611                	beqz	a2,1f80256e <memset+0xe>
1f802564:	00b30023          	sb	a1,0(t1)
1f802568:	167d                	addi	a2,a2,-1
1f80256a:	0305                	addi	t1,t1,1
1f80256c:	fe65                	bnez	a2,1f802564 <memset+0x4>
1f80256e:	8082                	ret
1f802570:	0000                	unimp
1f802572:	0000                	unimp
1f802574:	0290                	addi	a2,sp,320
1f802576:	1f80                	addi	s0,sp,1008
1f802578:	0256                	slli	tp,tp,0x15
1f80257a:	1f80                	addi	s0,sp,1008
1f80257c:	02e0                	addi	s0,sp,332
1f80257e:	1f80                	addi	s0,sp,1008
1f802580:	0290                	addi	a2,sp,320
1f802582:	1f80                	addi	s0,sp,1008
1f802584:	033c                	addi	a5,sp,392
1f802586:	1f80                	addi	s0,sp,1008
1f802588:	0290                	addi	a2,sp,320
1f80258a:	1f80                	addi	s0,sp,1008
1f80258c:	0290                	addi	a2,sp,320
1f80258e:	1f80                	addi	s0,sp,1008
1f802590:	0290                	addi	a2,sp,320
1f802592:	1f80                	addi	s0,sp,1008
1f802594:	0396                	slli	t2,t2,0x5
1f802596:	1f80                	addi	s0,sp,1008
1f802598:	0290                	addi	a2,sp,320
1f80259a:	1f80                	addi	s0,sp,1008
1f80259c:	0290                	addi	a2,sp,320
1f80259e:	1f80                	addi	s0,sp,1008
1f8025a0:	0290                	addi	a2,sp,320
1f8025a2:	1f80                	addi	s0,sp,1008
1f8025a4:	0290                	addi	a2,sp,320
1f8025a6:	1f80                	addi	s0,sp,1008
1f8025a8:	0290                	addi	a2,sp,320
1f8025aa:	1f80                	addi	s0,sp,1008
1f8025ac:	0290                	addi	a2,sp,320
1f8025ae:	1f80                	addi	s0,sp,1008
1f8025b0:	0290                	addi	a2,sp,320
1f8025b2:	1f80                	addi	s0,sp,1008
1f8025b4:	03f2                	slli	t2,t2,0x1c
1f8025b6:	1f80                	addi	s0,sp,1008
1f8025b8:	0290                	addi	a2,sp,320
1f8025ba:	1f80                	addi	s0,sp,1008
1f8025bc:	0290                	addi	a2,sp,320
1f8025be:	1f80                	addi	s0,sp,1008
1f8025c0:	0290                	addi	a2,sp,320
1f8025c2:	1f80                	addi	s0,sp,1008
1f8025c4:	0290                	addi	a2,sp,320
1f8025c6:	1f80                	addi	s0,sp,1008
1f8025c8:	0290                	addi	a2,sp,320
1f8025ca:	1f80                	addi	s0,sp,1008
1f8025cc:	0290                	addi	a2,sp,320
1f8025ce:	1f80                	addi	s0,sp,1008
1f8025d0:	0290                	addi	a2,sp,320
1f8025d2:	1f80                	addi	s0,sp,1008
1f8025d4:	0290                	addi	a2,sp,320
1f8025d6:	1f80                	addi	s0,sp,1008
1f8025d8:	0290                	addi	a2,sp,320
1f8025da:	1f80                	addi	s0,sp,1008
1f8025dc:	0290                	addi	a2,sp,320
1f8025de:	1f80                	addi	s0,sp,1008
1f8025e0:	0290                	addi	a2,sp,320
1f8025e2:	1f80                	addi	s0,sp,1008
1f8025e4:	0290                	addi	a2,sp,320
1f8025e6:	1f80                	addi	s0,sp,1008
1f8025e8:	0290                	addi	a2,sp,320
1f8025ea:	1f80                	addi	s0,sp,1008
1f8025ec:	0290                	addi	a2,sp,320
1f8025ee:	1f80                	addi	s0,sp,1008
1f8025f0:	0290                	addi	a2,sp,320
1f8025f2:	1f80                	addi	s0,sp,1008
1f8025f4:	044e                	slli	s0,s0,0x13
1f8025f6:	1f80                	addi	s0,sp,1008

1f8025f8 <addr_list>:
1f8025f8:	1060 e080 10a0 e080 0200 4001 0204 4001     `..........@...@
1f802608:	0208 4001 020c 4001 0210 4001 0214 4001     ...@...@...@...@
1f802618:	0300 4001 0304 4001 0010 4001 0030 4001     ...@...@...@0..@
1f802628:	0040 4001 0170 4001 0180 4001 0190 4001     @..@p..@...@...@
1f802638:	01a0 4001 0140 4001 8008 4100 80b0 4100     ...@@..@...A...A
1f802648:	0024 4000 0030 4000 0034 4000 2000 4200     $..@0..@4..@. .B

1f802658 <freq_ratios>:
1f802658:	0101 0101 0201 0a04 3214 00fa               .........2..

1f802664 <rf_pwr_lvl_map_0>:
1f802664:	100e 101a 101d 1029 102b 102d 1039 103a     ......).+.-.9.:.
1f802674:	103b 103d 184d 1888 1889 188a 188b 188c     ;.=.M...........
1f802684:	188d 18ca 18cb 18cc 18ce 190c 190d 194c     ..............L.
1f802694:	194d 198d 19cd 1a0d 1a4d 1a8d 1acd 1b4d     M.......M.....M.
1f8026a4:	1bcd 1c4d 1d4d 1e8e 1fce 1fce               ..M.M.......

1f8026b0 <rf_pwr_lvl_map_1>:
1f8026b0:	0c40 0c40 0c40 0c43 0c4a                    @.@.@.C.J.

Disassembly of section .data:

20000000 <__VECTOR_TABLE>:
	...
2000000c:	136a 1f80 0000 0000 0000 0000 0000 0000     j...............
2000001c:	136a 1f80 0000 0000 0000 0000 0000 0000     j...............
2000002c:	136a 1f80 0000 0000 0000 0000 0000 0000     j...............
2000003c:	0000 0000 136a 1f80 136a 1f80 0606 2000     ....j...j...... 
2000004c:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
2000005c:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
2000006c:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
2000007c:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
2000008c:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
2000009c:	136a 1f80 103e 1f80 136a 1f80 136a 1f80     j...>...j...j...
200000ac:	136a 1f80 136a 1f80 136a 1f80 136a 1f80     j...j...j...j...
200000bc:	136a 1f80                                   j...

200000c0 <g_app_rf_pkt_buf>:
200000c0:	1642 5566 3344 1122 0102 0c06 78aa 049f     B.fUD3"......x..
200000d0:	0843 aa99 ccbb eedd                         C.......

200000d8 <otp_init>:
200000d8:	0102 0000                                   ....

200000dc <uart_addr_idx_list>:
200000dc:	3303 0402 0001 3001                         .3.....0

200000e4 <is_rx>:
200000e4:	0001 0000                                   ....

200000e8 <rf_2g4_call_desc_list_rx>:
200000e8:	0000 0000 6000 0000 0118 2000 6000 0000     .....`..... .`..
200000f8:	0120 2000 6008 0000                          .. .`..

20000100 <rf_2g4_call_desc_list_tx>:
20000100:	0000 0000 6000 0000 0118 2000 6000 0000     .....`..... .`..
20000110:	0170 2000 6008 0000                         p.. .`..

20000118 <rf_2g4_common_desc_pll_delay>:
20000118:	0000 0000 5008 001e                         .....P..

20000120 <rf_call_desc_list_rx_process>:
20000120:	0208 2000 6000 0000 01e0 2000 6000 0000     ... .`..... .`..
20000130:	1348 2000 6000 0000 1358 2000 6000 0000     H.. .`..X.. .`..
20000140:	0218 2000 6000 0000 01f0 2000 6000 0000     ... .`..... .`..
20000150:	0000 0000 6000 0000 01e8 2000 6000 0000     .....`..... .`..
20000160:	0210 2000 6000 0000 01e0 2000 6008 0000     ... .`..... .`..

20000170 <rf_call_desc_list_tx_process>:
20000170:	0208 2000 6000 0000 01e0 2000 6000 0000     ... .`..... .`..
20000180:	1370 2000 6000 0000 0228 2000 6000 0000     p.. .`..(.. .`..
20000190:	0238 2000 6000 0000 0258 2000 6000 0000     8.. .`..X.. .`..
200001a0:	0200 2000 6000 0000 0000 0000 6000 0000     ... .`.......`..
200001b0:	0260 2000 6000 0000 0230 2000 6000 0000     `.. .`..0.. .`..
200001c0:	01f8 2000 6000 0000 0220 2000 6000 0000     ... .`.. .. .`..
200001d0:	01e8 2000 6000 0000 01e0 2000 6008 0000     ... .`..... .`..

200001e0 <rf_common_desc_empty>:
200001e0:	0000 0000 5008 0001                         .....P..

200001e8 <rf_common_desc_mdm_off>:
200001e8:	1000 4200 2008 0000                         ...B. ..

200001f0 <rf_common_desc_mdm_rxon>:
200001f0:	1000 4200 2008 000c                         ...B. ..

200001f8 <rf_common_desc_mdm_txoff>:
200001f8:	1000 4200 2008 0001                         ...B. ..

20000200 <rf_common_desc_mdm_txon>:
20000200:	1000 4200 2008 0003                         ...B. ..

20000208 <rf_common_desc_resetmdm>:
20000208:	0000 4200 2008 0006                         ...B. ..

20000210 <rf_common_desc_rf_off>:
20000210:	0084 4200 2008 0000                         ...B. ..

20000218 <rf_common_desc_rf_rxon>:
20000218:	0084 4200 2008 0001                         ...B. ..

20000220 <rf_common_desc_rf_tx_dac_off>:
20000220:	0084 4200 3048 0200                         ...BH0..

20000228 <rf_common_desc_rf_tx_dac_on>:
20000228:	0084 4200 3048 0202                         ...BH0..

20000230 <rf_common_desc_rf_tx_pa_off>:
20000230:	0084 4200 3048 0400                         ...BH0..

20000238 <rf_common_desc_rf_tx_pa_on>:
20000238:	0084 4200 3048 0404                         ...BH0..

20000240 <rf_common_desc_setfreq>:
20000240:	1000 4200 2000 0000 0000 4200 2000 0006     ...B. .....B. ..
20000250:	0000 0000 5008 0001                         .....P..

20000258 <rf_common_desc_tx_carrier>:
20000258:	1388 2000 1008 000f                         ... ....

20000260 <rf_common_desc_tx_end_delay>:
20000260:	0000 0000 5008 0005                         .....P..

20000268 <g_lp>:
20000268:	562b 0016                                   +V..

2000026c <rf_common_desc_mdm_txon_ext>:
2000026c:	1000 4200 2000 0003 0000 0000 5080 0002     ...B. .......P..
2000027c:	1027 4200 3048 8000                         '..BH0..

20000284 <rf_common_desc_pll_on_3>:
20000284:	200c 4200 2080 00ff 0000 0000 5000 000a     . .B. .......P..
20000294:	2004 4200 3040 0400 200c 4200 3040 0100     . .B@0... .B@0..
200002a4:	2018 4200 3040 0100 2018 4200 3040 0101     . .B@0... .B@0..
200002b4:	2018 4200 3040 0200 2018 4200 3040 0202     . .B@0... .B@0..
200002c4:	2018 4200 3040 0200 0240 2000 6008 0000     . .B@0..@.. .`..

200002d4 <rf_common_desc_rfpll_off>:
200002d4:	2018 4200 3040 0100 2000 4200 3040 0100     . .B@0... .B@0..
200002e4:	200c 4200 2080 0000 2004 4200 3040 0100     . .B. ... .B@0..
200002f4:	2004 4200 3040 0200 2004 4200 3040 fc80     . .B@0... .B@0..
20000304:	2005 4200 3048 0100                         . .BH0..

2000030c <rf_common_desc_rfrx_off>:
2000030c:	2008 4200 3040 8080 2009 4200 3040 0702     . .B@0... .B@0..
2000031c:	0300 4000 2000 0002 2010 4200 2080 0000     ...@. ... .B. ..
2000032c:	02d4 2000 6008 0000                         ... .`..

20000334 <rf_common_desc_rfrx_on>:
20000334:	20d2 4200 3040 0f0f 2008 4200 3040 8080     . .B@0... .B@0..
20000344:	2009 4200 3040 0701 0300 4000 2000 0001     . .B@0.....@. ..
20000354:	2010 4200 2088 01ff                         . .B. ..

2000035c <rf_common_desc_rftx_off>:
2000035c:	0105 4008 3040 1f05 0300 4000 2000 0002     ...@@0.....@. ..
2000036c:	02d4 2000 6008 0000                         ... .`..

20000374 <rf_common_desc_rftx_on>:
20000374:	2008 4200 3040 3f1e 0300 4000 2000 0003     . .B@0.?...@. ..
20000384:	20d2 4200 3048 0f03                         . .BH0..

2000038c <rf_common_desc_rx_setfreq>:
2000038c:	0000 0000 2020 1024 20dc 4200 3040 c080     ....  $.. .B@0..
2000039c:	20dd 4200 3040 0701 20dc 4200 3040 3c3c     . .B@0... .B@0<<
200003ac:	20e4 4200 3040 1c0c 20de 4200 3040 0404     . .B@0... .B@0..
200003bc:	2009 4200 3040 7820 2009 4200 3040 8000     . .B@0 x. .B@0..
200003cc:	200a 4200 3040 0702 20dd 4200 3040 0800     . .B@0... .B@0..
200003dc:	20e2 4200 3040 8000 20e3 4200 3040 0300     . .B@0... .B@0..
200003ec:	2000 4200 3040 0101 2004 4200 3040 0101     . .B@0... .B@0..
200003fc:	2004 4200 3040 fcfc 2005 4200 3040 0101     . .B@0... .B@0..
2000040c:	201c 4200 3040 1000 0284 2000 6008 0000     . .B@0..... .`..

2000041c <rf_common_desc_tx_setfreq>:
2000041c:	0000 0000 2020 1024 20dc 4200 3040 c0c0     ....  $.. .B@0..
2000042c:	20dd 4200 3040 0702 20dc 4200 3040 3c20     . .B@0... .B@0 <
2000043c:	20e4 4200 3040 1c14 20de 4200 3040 0400     . .B@0... .B@0..
2000044c:	2009 4200 3040 7830 2009 4200 3040 8080     . .B@00x. .B@0..
2000045c:	200a 4200 3040 0702 0105 4008 3040 1f10     . .B@0.....@@0..
2000046c:	20dd 4200 3040 0808 20e2 4200 3040 8080     . .B@0... .B@0..
2000047c:	20e3 4200 3040 0303 2000 4200 3040 0101     . .B@0... .B@0..
2000048c:	2004 4200 2080 03ff 201c 4200 3040 1010     . .B. ... .B@0..
2000049c:	1027 4200 3040 8080 0284 2000 6008 0000     '..B@0..... .`..

200004ac <rf_desc_dcoc_calib_rx_off>:
200004ac:	01e8 2000 6000 0000 0210 2000 6000 0000     ... .`..... .`..
200004bc:	030c 2000 6008 0000                         ... .`..

200004c4 <rf_desc_dcoc_calib_rx_on>:
200004c4:	038c 2000 6000 0000 0000 0000 5000 0032     ... .`.......P2.
200004d4:	0208 2000 6000 0000 0334 2000 6000 0000     ... .`..4.. .`..
200004e4:	1004 4200 2000 0001 0218 2000 6000 0000     ...B. ..... .`..
200004f4:	01f0 2000 6008 0000                         ... .`..

200004fc <cr_regs_addr_list>:
200004fc:	0104 4000 0000 e080 1048 e080 0008 4200     ...@....H......B
2000050c:	001c 4200 0024 4200 0060 4200 0100 4200     ...B$..B`..B...B
2000051c:	0080 4200 0020 4200 0024 4200 000c 4200     ...B ..B$..B...B
2000052c:	1030 4200 1100 4200 114c 4200 2008 4200     0..B...BL..B. .B
2000053c:	20a8 4200 208c 4200 0020 4000 0024 4000     . .B. .B ..@$..@
2000054c:	0028 4000 002c 4000                         (..@,..@

20000554 <gpio_vdd_pin1>:
20000554:	                                             .

20000555 <gpio_vdd_pin2>:
20000555:	00ff                                         ...

20000558 <omw_svc_24g_sync_end>:
    sync_cnts++;
20000558:	20001737          	lui	a4,0x20001
2000055c:	22c72783          	lw	a5,556(a4) # 2000122c <sync_cnts>
20000560:	0785                	addi	a5,a5,1
20000562:	22f72623          	sw	a5,556(a4)
}
20000566:	8082                	ret

20000568 <omw_svc_24g_rx_end>:
    if (!is_crc_err)
20000568:	e901                	bnez	a0,20000578 <omw_svc_24g_rx_end+0x10>
        crc_ok_cnts++;
2000056a:	20001737          	lui	a4,0x20001
2000056e:	22872783          	lw	a5,552(a4) # 20001228 <__data_end__>
20000572:	0785                	addi	a5,a5,1
20000574:	22f72423          	sw	a5,552(a4)
}
20000578:	8082                	ret

2000057a <omw_svc_24g_tx_end>:
}
2000057a:	8082                	ret

2000057c <omw_sleep_wkup_worker>:
}
2000057c:	00a03533          	snez	a0,a0
20000580:	8082                	ret

20000582 <unused_gpio_mask_parse_and_set>:
void unused_gpio_mask_parse_and_set(unsigned int m){
20000582:	1171                	addi	sp,sp,-4
20000584:	c022                	sw	s0,0(sp)
    t = GPIO_INOUT->GPIO_OE;
20000586:	40010337          	lui	t1,0x40010
2000058a:	03032703          	lw	a4,48(t1) # 40010030 <__StackTop+0x2000c030>
    t = t & (~m);
2000058e:	fff54793          	not	a5,a0
20000592:	8ff9                	and	a5,a5,a4
    GPIO_INOUT->GPIO_OE = t;
20000594:	02f32823          	sw	a5,48(t1)
20000598:	20030313          	addi	t1,t1,512
        for(j=0; j<4; j++){
2000059c:	4291                	li	t0,4
    for(i=0; i<6; i++){
2000059e:	40010437          	lui	s0,0x40010
200005a2:	21840413          	addi	s0,s0,536 # 40010218 <__StackTop+0x2000c218>
200005a6:	a025                	j	200005ce <unused_gpio_mask_parse_and_set+0x4c>
            m = m>>1;
200005a8:	8105                	srli	a0,a0,0x1
            fclr = fclr<<8;
200005aa:	0722                	slli	a4,a4,0x8
            fset = fset<<8;
200005ac:	06a2                	slli	a3,a3,0x8
        for(j=0; j<4; j++){
200005ae:	0785                	addi	a5,a5,1
200005b0:	00578a63          	beq	a5,t0,200005c4 <unused_gpio_mask_parse_and_set+0x42>
            if(m&1){
200005b4:	00157593          	andi	a1,a0,1
200005b8:	d9e5                	beqz	a1,200005a8 <unused_gpio_mask_parse_and_set+0x26>
                t = t & (~fclr);
200005ba:	fff74593          	not	a1,a4
200005be:	8e6d                	and	a2,a2,a1
                t = t | ( fset);
200005c0:	8e55                	or	a2,a2,a3
200005c2:	b7dd                	j	200005a8 <unused_gpio_mask_parse_and_set+0x26>
        *(p+i) = t;
200005c4:	00c3a023          	sw	a2,0(t2)
    for(i=0; i<6; i++){
200005c8:	0311                	addi	t1,t1,4
200005ca:	00830b63          	beq	t1,s0,200005e0 <unused_gpio_mask_parse_and_set+0x5e>
        t = *(p+i);
200005ce:	839a                	mv	t2,t1
200005d0:	00032603          	lw	a2,0(t1)
        fset = UNUSED_GPIO_FUNC;
200005d4:	0a000693          	li	a3,160
        fclr = 0xff;
200005d8:	0ff00713          	li	a4,255
        for(j=0; j<4; j++){
200005dc:	4781                	li	a5,0
200005de:	bfd9                	j	200005b4 <unused_gpio_mask_parse_and_set+0x32>
}
200005e0:	4402                	lw	s0,0(sp)
200005e2:	0111                	addi	sp,sp,4
200005e4:	8082                	ret

200005e6 <delay_us>:

#ifdef OMW_EN_DEEP_SLEEP
__RAM_CODE_SECTION
#endif
void delay_us(uint32_t us)
{
200005e6:	1171                	addi	sp,sp,-4
    volatile uint32_t cur_us = REG_RD(0x42000104);
200005e8:	420007b7          	lui	a5,0x42000
200005ec:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
200005f0:	c03e                	sw	a5,0(sp)
    while(REG_RD(0x42000104) - cur_us < us);
200005f2:	420006b7          	lui	a3,0x42000
200005f6:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
200005fa:	4702                	lw	a4,0(sp)
200005fc:	8f99                	sub	a5,a5,a4
200005fe:	fea7ece3          	bltu	a5,a0,200005f6 <delay_us+0x10>
20000602:	0111                	addi	sp,sp,4
20000604:	8082                	ret

20000606 <RADIO_DMA_Handler>:
{
20000606:	fd810113          	addi	sp,sp,-40
2000060a:	d206                	sw	ra,36(sp)
2000060c:	d016                	sw	t0,32(sp)
2000060e:	ce1a                	sw	t1,28(sp)
20000610:	cc1e                	sw	t2,24(sp)
20000612:	ca2a                	sw	a0,20(sp)
20000614:	c82e                	sw	a1,16(sp)
20000616:	c632                	sw	a2,12(sp)
20000618:	c436                	sw	a3,8(sp)
2000061a:	c23a                	sw	a4,4(sp)
2000061c:	c03e                	sw	a5,0(sp)
    RF_2G4_RADIO_Handler();
2000061e:	28c5                	jal	2000070e <RF_2G4_RADIO_Handler>
}
20000620:	5092                	lw	ra,36(sp)
20000622:	5282                	lw	t0,32(sp)
20000624:	4372                	lw	t1,28(sp)
20000626:	43e2                	lw	t2,24(sp)
20000628:	4552                	lw	a0,20(sp)
2000062a:	45c2                	lw	a1,16(sp)
2000062c:	4632                	lw	a2,12(sp)
2000062e:	46a2                	lw	a3,8(sp)
20000630:	4712                	lw	a4,4(sp)
20000632:	4782                	lw	a5,0(sp)
20000634:	02810113          	addi	sp,sp,40
20000638:	30200073          	mret

2000063c <flash_power_off>:
    t = GPIO_INOUT->GPIO_O;
2000063c:	40010737          	lui	a4,0x40010
20000640:	4334                	lw	a3,64(a4)
    t = t & (~(1<<p));
20000642:	4785                	li	a5,1
20000644:	00a797b3          	sll	a5,a5,a0
20000648:	fff7c793          	not	a5,a5
    GPIO_INOUT->GPIO_O = t;
2000064c:	8ff5                	and	a5,a5,a3
2000064e:	c33c                	sw	a5,64(a4)
}
20000650:	8082                	ret

20000652 <qspi_regs_restore>:
	REG_WRT(0x40010208, QSPI_FLASH_FUNC_REG1_VAL);
20000652:	40010737          	lui	a4,0x40010
20000656:	001907b7          	lui	a5,0x190
2000065a:	20f72423          	sw	a5,520(a4) # 40010208 <__StackTop+0x2000c208>
    REG_WRT(0x4001020C, QSPI_FLASH_FUNC_REG2_VAL);
2000065e:	191907b7          	lui	a5,0x19190
20000662:	07e5                	addi	a5,a5,25 # 19190019 <__ROM_SIZE+0x19150019>
20000664:	20f72623          	sw	a5,524(a4)
}
20000668:	8082                	ret

2000066a <gpio_regs_restore_before_rel_gpio_hold>:
}
2000066a:	8082                	ret
	...

20000680 <trap_handler>:
20000680:	30047573          	csrrci	a0,mstatus,8

20000684 <__deadloop>:
20000684:	a001                	j	20000684 <__deadloop>
20000686:	30200073          	mret

2000068a <omw_svc_2g4_mdf_whiten_desc>:
2000068a:	00359793          	slli	a5,a1,0x3
2000068e:	953e                	add	a0,a0,a5
20000690:	00b67c63          	bgeu	a2,a1,200006a8 <omw_svc_2g4_mdf_whiten_desc+0x1e>
20000694:	8082                	ret
20000696:	0407e793          	ori	a5,a5,64
2000069a:	c15c                	sw	a5,4(a0)
2000069c:	0521                	addi	a0,a0,8
2000069e:	0585                	addi	a1,a1,1
200006a0:	0ff5f593          	zext.b	a1,a1
200006a4:	feb668e3          	bltu	a2,a1,20000694 <omw_svc_2g4_mdf_whiten_desc+0xa>
200006a8:	415c                	lw	a5,4(a0)
200006aa:	fbf7f793          	andi	a5,a5,-65
200006ae:	f6e5                	bnez	a3,20000696 <omw_svc_2g4_mdf_whiten_desc+0xc>
200006b0:	c15c                	sw	a5,4(a0)
200006b2:	b7ed                	j	2000069c <omw_svc_2g4_mdf_whiten_desc+0x12>

200006b4 <omw_svc_2g4_update_rx_to>:
200006b4:	200017b7          	lui	a5,0x20001
200006b8:	2b478793          	addi	a5,a5,692 # 200012b4 <rf_2g4_rx_pkt_desc>
200006bc:	0007a023          	sw	zero,0(a5)
200006c0:	0542                	slli	a0,a0,0x10
200006c2:	09056513          	ori	a0,a0,144
200006c6:	c3c8                	sw	a0,4(a5)
200006c8:	8082                	ret

200006ca <omw_svc_24g_is_txrx_idle>:
200006ca:	420007b7          	lui	a5,0x42000
200006ce:	43c8                	lw	a0,4(a5)
200006d0:	8909                	andi	a0,a0,2
200006d2:	8082                	ret

200006d4 <dynamic_agc_info_get>:
200006d4:	8921                	andi	a0,a0,8
200006d6:	c505                	beqz	a0,200006fe <dynamic_agc_info_get+0x2a>
200006d8:	420017b7          	lui	a5,0x42001
200006dc:	1007a783          	lw	a5,256(a5) # 42001100 <__StackTop+0x21ffd100>
200006e0:	8b85                	andi	a5,a5,1
200006e2:	e78d                	bnez	a5,2000070c <dynamic_agc_info_get+0x38>
200006e4:	420017b7          	lui	a5,0x42001
200006e8:	1ec7a683          	lw	a3,492(a5) # 420011ec <__StackTop+0x21ffd1ec>
200006ec:	1007a703          	lw	a4,256(a5)
200006f0:	00176713          	ori	a4,a4,1
200006f4:	10e7a023          	sw	a4,256(a5)
200006f8:	10d7a223          	sw	a3,260(a5)
200006fc:	8082                	ret
200006fe:	42001737          	lui	a4,0x42001
20000702:	10072783          	lw	a5,256(a4) # 42001100 <__StackTop+0x21ffd100>
20000706:	9bf9                	andi	a5,a5,-2
20000708:	10f72023          	sw	a5,256(a4)
2000070c:	8082                	ret

2000070e <RF_2G4_RADIO_Handler>:
2000070e:	1131                	addi	sp,sp,-20
20000710:	c806                	sw	ra,16(sp)
20000712:	c622                	sw	s0,12(sp)
20000714:	c426                	sw	s1,8(sp)
20000716:	420007b7          	lui	a5,0x42000
2000071a:	4705                	li	a4,1
2000071c:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000720:	20001737          	lui	a4,0x20001
20000724:	32072e23          	sw	zero,828(a4) # 2000133c <rf_stop_desc>
20000728:	43c0                	lw	s0,4(a5)
2000072a:	01041793          	slli	a5,s0,0x10
2000072e:	83c1                	srli	a5,a5,0x10
20000730:	c23e                	sw	a5,4(sp)
20000732:	00847493          	andi	s1,s0,8
20000736:	00447793          	andi	a5,s0,4
2000073a:	c03e                	sw	a5,0(sp)
2000073c:	200007b7          	lui	a5,0x20000
20000740:	0e47c783          	lbu	a5,228(a5) # 200000e4 <is_rx>
20000744:	0ff7f793          	zext.b	a5,a5
20000748:	c7dd                	beqz	a5,200007f6 <RF_2G4_RADIO_Handler+0xe8>
2000074a:	200017b7          	lui	a5,0x20001
2000074e:	2687c783          	lbu	a5,616(a5) # 20001268 <is_sync>
20000752:	0ff7f793          	zext.b	a5,a5
20000756:	e3c5                	bnez	a5,200007f6 <RF_2G4_RADIO_Handler+0xe8>
20000758:	04049663          	bnez	s1,200007a4 <RF_2G4_RADIO_Handler+0x96>
2000075c:	42001737          	lui	a4,0x42001
20000760:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
20000764:	0ff7f793          	zext.b	a5,a5
20000768:	20001637          	lui	a2,0x20001
2000076c:	34f62023          	sw	a5,832(a2) # 20001340 <rssi>
20000770:	1ec74783          	lbu	a5,492(a4)
20000774:	0ff7f793          	zext.b	a5,a5
20000778:	200016b7          	lui	a3,0x20001
2000077c:	34f6a223          	sw	a5,836(a3) # 20001344 <rx_gain>
20000780:	00070023          	sb	zero,0(a4)
20000784:	420007b7          	lui	a5,0x42000
20000788:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
2000078c:	200017b7          	lui	a5,0x20001
20000790:	3387c783          	lbu	a5,824(a5) # 20001338 <rf_2g4_wait_ack>
20000794:	4705                	li	a4,1
20000796:	08e79f63          	bne	a5,a4,20000834 <RF_2G4_RADIO_Handler+0x126>
2000079a:	200017b7          	lui	a5,0x20001
2000079e:	32078c23          	sb	zero,824(a5) # 20001338 <rf_2g4_wait_ack>
200007a2:	a0e9                	j	2000086c <RF_2G4_RADIO_Handler+0x15e>
200007a4:	3b55                	jal	20000558 <omw_svc_24g_sync_end>
200007a6:	200017b7          	lui	a5,0x20001
200007aa:	4705                	li	a4,1
200007ac:	26e78423          	sb	a4,616(a5) # 20001268 <is_sync>
200007b0:	4792                	lw	a5,4(sp)
200007b2:	8b89                	andi	a5,a5,2
200007b4:	c7fd                	beqz	a5,200008a2 <RF_2G4_RADIO_Handler+0x194>
200007b6:	42001737          	lui	a4,0x42001
200007ba:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200007be:	0ff7f793          	zext.b	a5,a5
200007c2:	20001637          	lui	a2,0x20001
200007c6:	34f62023          	sw	a5,832(a2) # 20001340 <rssi>
200007ca:	1ec74783          	lbu	a5,492(a4)
200007ce:	0ff7f793          	zext.b	a5,a5
200007d2:	200016b7          	lui	a3,0x20001
200007d6:	34f6a223          	sw	a5,836(a3) # 20001344 <rx_gain>
200007da:	00070023          	sb	zero,0(a4)
200007de:	420007b7          	lui	a5,0x42000
200007e2:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
200007e6:	200017b7          	lui	a5,0x20001
200007ea:	3387c783          	lbu	a5,824(a5) # 20001338 <rf_2g4_wait_ack>
200007ee:	4705                	li	a4,1
200007f0:	04e79263          	bne	a5,a4,20000834 <RF_2G4_RADIO_Handler+0x126>
200007f4:	a08d                	j	20000856 <RF_2G4_RADIO_Handler+0x148>
200007f6:	42001737          	lui	a4,0x42001
200007fa:	1e074783          	lbu	a5,480(a4) # 420011e0 <__StackTop+0x21ffd1e0>
200007fe:	0ff7f793          	zext.b	a5,a5
20000802:	20001637          	lui	a2,0x20001
20000806:	34f62023          	sw	a5,832(a2) # 20001340 <rssi>
2000080a:	1ec74783          	lbu	a5,492(a4)
2000080e:	0ff7f793          	zext.b	a5,a5
20000812:	200016b7          	lui	a3,0x20001
20000816:	34f6a223          	sw	a5,836(a3) # 20001344 <rx_gain>
2000081a:	00070023          	sb	zero,0(a4)
2000081e:	420007b7          	lui	a5,0x42000
20000822:	08078223          	sb	zero,132(a5) # 42000084 <__StackTop+0x21ffc084>
20000826:	200017b7          	lui	a5,0x20001
2000082a:	3387c783          	lbu	a5,824(a5) # 20001338 <rf_2g4_wait_ack>
2000082e:	4705                	li	a4,1
20000830:	02e78263          	beq	a5,a4,20000854 <RF_2G4_RADIO_Handler+0x146>
20000834:	4709                	li	a4,2
20000836:	06e78b63          	beq	a5,a4,200008ac <RF_2G4_RADIO_Handler+0x19e>
2000083a:	470d                	li	a4,3
2000083c:	08e78663          	beq	a5,a4,200008c8 <RF_2G4_RADIO_Handler+0x1ba>
20000840:	200017b7          	lui	a5,0x20001
20000844:	2827c783          	lbu	a5,642(a5) # 20001282 <rf_2g4_mgr+0x12>
20000848:	c7cd                	beqz	a5,200008f2 <RF_2G4_RADIO_Handler+0x1e4>
2000084a:	0a048c63          	beqz	s1,20000902 <RF_2G4_RADIO_Handler+0x1f4>
2000084e:	4782                	lw	a5,0(sp)
20000850:	ebcd                	bnez	a5,20000902 <RF_2G4_RADIO_Handler+0x1f4>
20000852:	a04d                	j	200008f4 <RF_2G4_RADIO_Handler+0x1e6>
20000854:	d0b9                	beqz	s1,2000079a <RF_2G4_RADIO_Handler+0x8c>
20000856:	200017b7          	lui	a5,0x20001
2000085a:	32078c23          	sb	zero,824(a5) # 20001338 <rf_2g4_wait_ack>
2000085e:	200017b7          	lui	a5,0x20001
20000862:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
20000866:	4705                	li	a4,1
20000868:	02e784a3          	sb	a4,41(a5)
2000086c:	200017b7          	lui	a5,0x20001
20000870:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
20000874:	02078423          	sb	zero,40(a5)
20000878:	200007b7          	lui	a5,0x20000
2000087c:	0e47c783          	lbu	a5,228(a5) # 200000e4 <is_rx>
20000880:	0ff7f793          	zext.b	a5,a5
20000884:	c7b9                	beqz	a5,200008d2 <RF_2G4_RADIO_Handler+0x1c4>
20000886:	200007b7          	lui	a5,0x20000
2000088a:	0e078223          	sb	zero,228(a5) # 200000e4 <is_rx>
2000088e:	01041513          	slli	a0,s0,0x10
20000892:	8141                	srli	a0,a0,0x10
20000894:	3581                	jal	200006d4 <dynamic_agc_info_get>
20000896:	4505                	li	a0,1
20000898:	c481                	beqz	s1,200008a0 <RF_2G4_RADIO_Handler+0x192>
2000089a:	4782                	lw	a5,0(sp)
2000089c:	00f03533          	snez	a0,a5
200008a0:	31e1                	jal	20000568 <omw_svc_24g_rx_end>
200008a2:	40c2                	lw	ra,16(sp)
200008a4:	4432                	lw	s0,12(sp)
200008a6:	44a2                	lw	s1,8(sp)
200008a8:	0151                	addi	sp,sp,20
200008aa:	8082                	ret
200008ac:	200017b7          	lui	a5,0x20001
200008b0:	2827c783          	lbu	a5,642(a5) # 20001282 <rf_2g4_mgr+0x12>
200008b4:	c38d                	beqz	a5,200008d6 <RF_2G4_RADIO_Handler+0x1c8>
200008b6:	00048463          	beqz	s1,200008be <RF_2G4_RADIO_Handler+0x1b0>
200008ba:	4782                	lw	a5,0(sp)
200008bc:	cf91                	beqz	a5,200008d8 <RF_2G4_RADIO_Handler+0x1ca>
200008be:	200017b7          	lui	a5,0x20001
200008c2:	32078c23          	sb	zero,824(a5) # 20001338 <rf_2g4_wait_ack>
200008c6:	b75d                	j	2000086c <RF_2G4_RADIO_Handler+0x15e>
200008c8:	200017b7          	lui	a5,0x20001
200008cc:	32078c23          	sb	zero,824(a5) # 20001338 <rf_2g4_wait_ack>
200008d0:	bf71                	j	2000086c <RF_2G4_RADIO_Handler+0x15e>
200008d2:	3165                	jal	2000057a <omw_svc_24g_tx_end>
200008d4:	b7f9                	j	200008a2 <RF_2G4_RADIO_Handler+0x194>
200008d6:	d4e5                	beqz	s1,200008be <RF_2G4_RADIO_Handler+0x1b0>
200008d8:	200017b7          	lui	a5,0x20001
200008dc:	470d                	li	a4,3
200008de:	32e78c23          	sb	a4,824(a5) # 20001338 <rf_2g4_wait_ack>
200008e2:	200017b7          	lui	a5,0x20001
200008e6:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
200008ea:	4705                	li	a4,1
200008ec:	02e784a3          	sb	a4,41(a5)
200008f0:	b761                	j	20000878 <RF_2G4_RADIO_Handler+0x16a>
200008f2:	c881                	beqz	s1,20000902 <RF_2G4_RADIO_Handler+0x1f4>
200008f4:	200017b7          	lui	a5,0x20001
200008f8:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
200008fc:	4705                	li	a4,1
200008fe:	02e784a3          	sb	a4,41(a5)
20000902:	200017b7          	lui	a5,0x20001
20000906:	3387c783          	lbu	a5,824(a5) # 20001338 <rf_2g4_wait_ack>
2000090a:	f7bd                	bnez	a5,20000878 <RF_2G4_RADIO_Handler+0x16a>
2000090c:	b785                	j	2000086c <RF_2G4_RADIO_Handler+0x15e>

2000090e <omw_svc_2g4_rx_data>:
2000090e:	1151                	addi	sp,sp,-12
20000910:	c406                	sw	ra,8(sp)
20000912:	c222                	sw	s0,4(sp)
20000914:	c026                	sw	s1,0(sp)
20000916:	4405                	li	s0,1
20000918:	20001737          	lui	a4,0x20001
2000091c:	27070713          	addi	a4,a4,624 # 20001270 <rf_2g4_mgr>
20000920:	02870423          	sb	s0,40(a4)
20000924:	20000737          	lui	a4,0x20000
20000928:	0e870223          	sb	s0,228(a4) # 200000e4 <is_rx>
2000092c:	20001737          	lui	a4,0x20001
20000930:	26070423          	sb	zero,616(a4) # 20001268 <is_sync>
20000934:	20001737          	lui	a4,0x20001
20000938:	2b470713          	addi	a4,a4,692 # 200012b4 <rf_2g4_rx_pkt_desc>
2000093c:	cb08                	sw	a0,16(a4)
2000093e:	00359793          	slli	a5,a1,0x3
20000942:	17fd                	addi	a5,a5,-1
20000944:	07c2                	slli	a5,a5,0x10
20000946:	01475583          	lhu	a1,20(a4)
2000094a:	8fcd                	or	a5,a5,a1
2000094c:	cb5c                	sw	a5,20(a4)
2000094e:	06c2                	slli	a3,a3,0x10
20000950:	82c1                	srli	a3,a3,0x10
20000952:	420004b7          	lui	s1,0x42000
20000956:	00d49a23          	sh	a3,20(s1) # 42000014 <__StackTop+0x21ffc014>
2000095a:	85b2                	mv	a1,a2
2000095c:	20000537          	lui	a0,0x20000
20000960:	38c50513          	addi	a0,a0,908 # 2000038c <rf_common_desc_rx_setfreq>
20000964:	2409                	jal	20000b66 <RADIO_CommonDescInit_SetFreq>
20000966:	20001737          	lui	a4,0x20001
2000096a:	200007b7          	lui	a5,0x20000
2000096e:	15878793          	addi	a5,a5,344 # 20000158 <rf_call_desc_list_rx_process+0x38>
20000972:	32f72e23          	sw	a5,828(a4) # 2000133c <rf_stop_desc>
20000976:	200007b7          	lui	a5,0x20000
2000097a:	0e878793          	addi	a5,a5,232 # 200000e8 <rf_2g4_call_desc_list_rx>
2000097e:	c4dc                	sw	a5,12(s1)
20000980:	c080                	sw	s0,0(s1)
20000982:	40a2                	lw	ra,8(sp)
20000984:	4412                	lw	s0,4(sp)
20000986:	4482                	lw	s1,0(sp)
20000988:	0131                	addi	sp,sp,12
2000098a:	8082                	ret

2000098c <omw_svc_2g4_tx_data>:
2000098c:	1151                	addi	sp,sp,-12
2000098e:	c406                	sw	ra,8(sp)
20000990:	c222                	sw	s0,4(sp)
20000992:	c026                	sw	s1,0(sp)
20000994:	8436                	mv	s0,a3
20000996:	4485                	li	s1,1
20000998:	20001737          	lui	a4,0x20001
2000099c:	27070713          	addi	a4,a4,624 # 20001270 <rf_2g4_mgr>
200009a0:	02970423          	sb	s1,40(a4)
200009a4:	20000737          	lui	a4,0x20000
200009a8:	0e070223          	sb	zero,228(a4) # 200000e4 <is_rx>
200009ac:	20001737          	lui	a4,0x20001
200009b0:	2f870713          	addi	a4,a4,760 # 200012f8 <rf_2g4_tx_pkt_desc>
200009b4:	cb08                	sw	a0,16(a4)
200009b6:	00359793          	slli	a5,a1,0x3
200009ba:	17fd                	addi	a5,a5,-1
200009bc:	07c2                	slli	a5,a5,0x10
200009be:	01475683          	lhu	a3,20(a4)
200009c2:	8fd5                	or	a5,a5,a3
200009c4:	cb5c                	sw	a5,20(a4)
200009c6:	85b2                	mv	a1,a2
200009c8:	20000537          	lui	a0,0x20000
200009cc:	41c50513          	addi	a0,a0,1052 # 2000041c <rf_common_desc_tx_setfreq>
200009d0:	2a59                	jal	20000b66 <RADIO_CommonDescInit_SetFreq>
200009d2:	20001737          	lui	a4,0x20001
200009d6:	200007b7          	lui	a5,0x20000
200009da:	1b878793          	addi	a5,a5,440 # 200001b8 <rf_call_desc_list_tx_process+0x48>
200009de:	32f72e23          	sw	a5,828(a4) # 2000133c <rf_stop_desc>
200009e2:	0442                	slli	s0,s0,0x10
200009e4:	8041                	srli	s0,s0,0x10
200009e6:	420007b7          	lui	a5,0x42000
200009ea:	00879a23          	sh	s0,20(a5) # 42000014 <__StackTop+0x21ffc014>
200009ee:	20000737          	lui	a4,0x20000
200009f2:	10070713          	addi	a4,a4,256 # 20000100 <rf_2g4_call_desc_list_tx>
200009f6:	c7d8                	sw	a4,12(a5)
200009f8:	c384                	sw	s1,0(a5)
200009fa:	2acd                	jal	20000bec <calc_hp_offset_at_curr_temp>
200009fc:	40a2                	lw	ra,8(sp)
200009fe:	4412                	lw	s0,4(sp)
20000a00:	4482                	lw	s1,0(sp)
20000a02:	0131                	addi	sp,sp,12
20000a04:	8082                	ret

20000a06 <omw_svc_2g4_en_whiten_tx>:
20000a06:	1151                	addi	sp,sp,-12
20000a08:	c406                	sw	ra,8(sp)
20000a0a:	86aa                	mv	a3,a0
20000a0c:	200017b7          	lui	a5,0x20001
20000a10:	2667c603          	lbu	a2,614(a5) # 20001266 <cur_whiten_desc_tx_ed>
20000a14:	200017b7          	lui	a5,0x20001
20000a18:	2677c583          	lbu	a1,615(a5) # 20001267 <cur_whiten_desc_tx_st>
20000a1c:	20001537          	lui	a0,0x20001
20000a20:	2f850513          	addi	a0,a0,760 # 200012f8 <rf_2g4_tx_pkt_desc>
20000a24:	319d                	jal	2000068a <omw_svc_2g4_mdf_whiten_desc>
20000a26:	40a2                	lw	ra,8(sp)
20000a28:	0131                	addi	sp,sp,12
20000a2a:	8082                	ret

20000a2c <omw_svc_2g4_en_whiten_rx>:
20000a2c:	1151                	addi	sp,sp,-12
20000a2e:	c406                	sw	ra,8(sp)
20000a30:	86aa                	mv	a3,a0
20000a32:	200017b7          	lui	a5,0x20001
20000a36:	2647c603          	lbu	a2,612(a5) # 20001264 <cur_whiten_desc_rx_ed>
20000a3a:	200017b7          	lui	a5,0x20001
20000a3e:	2657c583          	lbu	a1,613(a5) # 20001265 <cur_whiten_desc_rx_st>
20000a42:	20001537          	lui	a0,0x20001
20000a46:	2b450513          	addi	a0,a0,692 # 200012b4 <rf_2g4_rx_pkt_desc>
20000a4a:	3181                	jal	2000068a <omw_svc_2g4_mdf_whiten_desc>
20000a4c:	40a2                	lw	ra,8(sp)
20000a4e:	0131                	addi	sp,sp,12
20000a50:	8082                	ret

20000a52 <omw_svc_2g4_set_idle>:
20000a52:	420007b7          	lui	a5,0x42000
20000a56:	4709                	li	a4,2
20000a58:	c398                	sw	a4,0(a5)
20000a5a:	200017b7          	lui	a5,0x20001
20000a5e:	33c7a503          	lw	a0,828(a5) # 2000133c <rf_stop_desc>
20000a62:	cd19                	beqz	a0,20000a80 <omw_svc_2g4_set_idle+0x2e>
20000a64:	1151                	addi	sp,sp,-12
20000a66:	c406                	sw	ra,8(sp)
20000a68:	2aa1                	jal	20000bc0 <start_await_dma>
20000a6a:	200017b7          	lui	a5,0x20001
20000a6e:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
20000a72:	02078423          	sb	zero,40(a5)
20000a76:	020784a3          	sb	zero,41(a5)
20000a7a:	40a2                	lw	ra,8(sp)
20000a7c:	0131                	addi	sp,sp,12
20000a7e:	8082                	ret
20000a80:	200017b7          	lui	a5,0x20001
20000a84:	27078793          	addi	a5,a5,624 # 20001270 <rf_2g4_mgr>
20000a88:	02078423          	sb	zero,40(a5)
20000a8c:	020784a3          	sb	zero,41(a5)
20000a90:	8082                	ret

20000a92 <RADIO_DescInit_Freq>:
20000a92:	1141                	addi	sp,sp,-16
20000a94:	c606                	sw	ra,12(sp)
20000a96:	c422                	sw	s0,8(sp)
20000a98:	c226                	sw	s1,4(sp)
20000a9a:	84aa                	mv	s1,a0
20000a9c:	00b5d713          	srli	a4,a1,0xb
20000aa0:	06400793          	li	a5,100
20000aa4:	02f707b3          	mul	a5,a4,a5
20000aa8:	e399                	bnez	a5,20000aae <RADIO_DescInit_Freq+0x1c>
20000aaa:	3e800793          	li	a5,1000
20000aae:	7ff5f593          	andi	a1,a1,2047
20000ab2:	02f58533          	mul	a0,a1,a5
20000ab6:	670d                	lui	a4,0x3
20000ab8:	ee070713          	addi	a4,a4,-288 # 2ee0 <__STACK_SIZE+0x2be0>
20000abc:	02e54433          	div	s0,a0,a4
20000ac0:	0c540413          	addi	s0,s0,197
20000ac4:	0442                	slli	s0,s0,0x10
20000ac6:	8041                	srli	s0,s0,0x10
20000ac8:	02f74733          	div	a4,a4,a5
20000acc:	02e5e5b3          	rem	a1,a1,a4
20000ad0:	02f585b3          	mul	a1,a1,a5
20000ad4:	67d5                	lui	a5,0x15
20000ad6:	55578793          	addi	a5,a5,1365 # 15555 <__RAM_SIZE+0x11555>
20000ada:	02f585b3          	mul	a1,a1,a5
20000ade:	3e800793          	li	a5,1000
20000ae2:	02f5c7b3          	div	a5,a1,a5
20000ae6:	c03e                	sw	a5,0(sp)
20000ae8:	200007b7          	lui	a5,0x20000
20000aec:	38c78793          	addi	a5,a5,908 # 2000038c <rf_common_desc_rx_setfreq>
20000af0:	04f48663          	beq	s1,a5,20000b3c <RADIO_DescInit_Freq+0xaa>
20000af4:	200017b7          	lui	a5,0x20001
20000af8:	2727c783          	lbu	a5,626(a5) # 20001272 <rf_2g4_mgr+0x2>
20000afc:	85be                	mv	a1,a5
20000afe:	4709                	li	a4,2
20000b00:	00f77363          	bgeu	a4,a5,20000b06 <RADIO_DescInit_Freq+0x74>
20000b04:	4589                	li	a1,2
20000b06:	7d000793          	li	a5,2000
20000b0a:	02f54533          	div	a0,a0,a5
20000b0e:	0ff5f593          	zext.b	a1,a1
20000b12:	0ff57513          	zext.b	a0,a0
20000b16:	2a69                	jal	20000cb0 <RF_OnChip_Cfg_KVCO_Cal_val>
20000b18:	4681                	li	a3,0
20000b1a:	4601                	li	a2,0
20000b1c:	4701                	li	a4,0
20000b1e:	01441793          	slli	a5,s0,0x14
20000b22:	4582                	lw	a1,0(sp)
20000b24:	8fcd                	or	a5,a5,a1
20000b26:	8f99                	sub	a5,a5,a4
20000b28:	00d7d7b3          	srl	a5,a5,a3
20000b2c:	8fd1                	or	a5,a5,a2
20000b2e:	c09c                	sw	a5,0(s1)
20000b30:	8526                	mv	a0,s1
20000b32:	40b2                	lw	ra,12(sp)
20000b34:	4422                	lw	s0,8(sp)
20000b36:	4492                	lw	s1,4(sp)
20000b38:	0141                	addi	sp,sp,16
20000b3a:	8082                	ret
20000b3c:	200017b7          	lui	a5,0x20001
20000b40:	2727c683          	lbu	a3,626(a5) # 20001272 <rf_2g4_mgr+0x2>
20000b44:	4785                	li	a5,1
20000b46:	00f68963          	beq	a3,a5,20000b58 <RADIO_DescInit_Freq+0xc6>
20000b4a:	4685                	li	a3,1
20000b4c:	80000637          	lui	a2,0x80000
20000b50:	6755                	lui	a4,0x15
20000b52:	55570713          	addi	a4,a4,1365 # 15555 <__RAM_SIZE+0x11555>
20000b56:	b7e1                	j	20000b1e <RADIO_DescInit_Freq+0x8c>
20000b58:	80000637          	lui	a2,0x80000
20000b5c:	0002b737          	lui	a4,0x2b
20000b60:	aab70713          	addi	a4,a4,-1365 # 2aaab <__RAM_SIZE+0x26aab>
20000b64:	bf6d                	j	20000b1e <RADIO_DescInit_Freq+0x8c>

20000b66 <RADIO_CommonDescInit_SetFreq>:
20000b66:	1151                	addi	sp,sp,-12
20000b68:	c406                	sw	ra,8(sp)
20000b6a:	4601                	li	a2,0
20000b6c:	371d                	jal	20000a92 <RADIO_DescInit_Freq>
20000b6e:	40a2                	lw	ra,8(sp)
20000b70:	0131                	addi	sp,sp,12
20000b72:	8082                	ret

20000b74 <trigger_gpadc_temp_sampling>:
20000b74:	1151                	addi	sp,sp,-12
20000b76:	c406                	sw	ra,8(sp)
20000b78:	c222                	sw	s0,4(sp)
20000b7a:	420027b7          	lui	a5,0x42002
20000b7e:	43d8                	lw	a4,4(a5)
20000b80:	00176713          	ori	a4,a4,1
20000b84:	c3d8                	sw	a4,4(a5)
20000b86:	40040437          	lui	s0,0x40040
20000b8a:	4709                	li	a4,2
20000b8c:	c018                	sw	a4,0(s0)
20000b8e:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000b92:	00176713          	ori	a4,a4,1
20000b96:	0ee7a423          	sw	a4,232(a5)
20000b9a:	08800793          	li	a5,136
20000b9e:	c05c                	sw	a5,4(s0)
20000ba0:	6791                	lui	a5,0x4
20000ba2:	0789                	addi	a5,a5,2 # 4002 <__RAM_SIZE+0x2>
20000ba4:	d03c                	sw	a5,96(s0)
20000ba6:	50f00793          	li	a5,1295
20000baa:	d83c                	sw	a5,112(s0)
20000bac:	4511                	li	a0,4
20000bae:	3c25                	jal	200005e6 <delay_us>
20000bb0:	800047b7          	lui	a5,0x80004
20000bb4:	0789                	addi	a5,a5,2 # 80004002 <__StackTop+0x60000002>
20000bb6:	d03c                	sw	a5,96(s0)
20000bb8:	40a2                	lw	ra,8(sp)
20000bba:	4412                	lw	s0,4(sp)
20000bbc:	0131                	addi	sp,sp,12
20000bbe:	8082                	ret

20000bc0 <start_await_dma>:
20000bc0:	420007b7          	lui	a5,0x42000
20000bc4:	06078023          	sb	zero,96(a5) # 42000060 <__StackTop+0x21ffc060>
20000bc8:	c7c8                	sw	a0,12(a5)
20000bca:	4705                	li	a4,1
20000bcc:	c398                	sw	a4,0(a5)
20000bce:	42000737          	lui	a4,0x42000
20000bd2:	06474783          	lbu	a5,100(a4) # 42000064 <__StackTop+0x21ffc064>
20000bd6:	0ff7f793          	zext.b	a5,a5
20000bda:	dfe5                	beqz	a5,20000bd2 <start_await_dma+0x12>
20000bdc:	420007b7          	lui	a5,0x42000
20000be0:	4705                	li	a4,1
20000be2:	06e78223          	sb	a4,100(a5) # 42000064 <__StackTop+0x21ffc064>
20000be6:	06e78023          	sb	a4,96(a5)
20000bea:	8082                	ret

20000bec <calc_hp_offset_at_curr_temp>:
20000bec:	1151                	addi	sp,sp,-12
20000bee:	c406                	sw	ra,8(sp)
20000bf0:	200017b7          	lui	a5,0x20001
20000bf4:	38c7a783          	lw	a5,908(a5) # 2000138c <aon_tick.0>
20000bf8:	cb99                	beqz	a5,20000c0e <calc_hp_offset_at_curr_temp+0x22>
20000bfa:	40000737          	lui	a4,0x40000
20000bfe:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
20000c02:	8f1d                	sub	a4,a4,a5
20000c04:	000287b7          	lui	a5,0x28
20000c08:	17ed                	addi	a5,a5,-5 # 27ffb <__RAM_SIZE+0x23ffb>
20000c0a:	08e7f263          	bgeu	a5,a4,20000c8e <calc_hp_offset_at_curr_temp+0xa2>
20000c0e:	379d                	jal	20000b74 <trigger_gpadc_temp_sampling>
20000c10:	4529                	li	a0,10
20000c12:	3ad1                	jal	200005e6 <delay_us>
20000c14:	400407b7          	lui	a5,0x40040
20000c18:	57f4                	lw	a3,108(a5)
20000c1a:	200017b7          	lui	a5,0x20001
20000c1e:	3a47d783          	lhu	a5,932(a5) # 200013a4 <gpadc_temp_norm>
20000c22:	3ff7f793          	andi	a5,a5,1023
20000c26:	8e9d                	sub	a3,a3,a5
20000c28:	41f6d613          	srai	a2,a3,0x1f
20000c2c:	00767793          	andi	a5,a2,7
20000c30:	97b6                	add	a5,a5,a3
20000c32:	878d                	srai	a5,a5,0x3
20000c34:	00d64733          	xor	a4,a2,a3
20000c38:	8f11                	sub	a4,a4,a2
20000c3a:	8b11                	andi	a4,a4,4
20000c3c:	c319                	beqz	a4,20000c42 <calc_hp_offset_at_curr_temp+0x56>
20000c3e:	00166713          	ori	a4,a2,1
20000c42:	973e                	add	a4,a4,a5
20000c44:	00171793          	slli	a5,a4,0x1
20000c48:	97ba                	add	a5,a5,a4
20000c4a:	078e                	slli	a5,a5,0x3
20000c4c:	97ba                	add	a5,a5,a4
20000c4e:	4629                	li	a2,10
20000c50:	02c7c6b3          	div	a3,a5,a2
20000c54:	41f7d593          	srai	a1,a5,0x1f
20000c58:	00f5c733          	xor	a4,a1,a5
20000c5c:	8f0d                	sub	a4,a4,a1
20000c5e:	02c76733          	rem	a4,a4,a2
20000c62:	4591                	li	a1,4
20000c64:	4601                	li	a2,0
20000c66:	00e5d663          	bge	a1,a4,20000c72 <calc_hp_offset_at_curr_temp+0x86>
20000c6a:	41f7d613          	srai	a2,a5,0x1f
20000c6e:	00166613          	ori	a2,a2,1
20000c72:	00c687b3          	add	a5,a3,a2
20000c76:	20001737          	lui	a4,0x20001
20000c7a:	3af72023          	sw	a5,928(a4) # 200013a0 <g_hp_offset>
20000c7e:	400007b7          	lui	a5,0x40000
20000c82:	0b07a703          	lw	a4,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
20000c86:	200017b7          	lui	a5,0x20001
20000c8a:	38e7a623          	sw	a4,908(a5) # 2000138c <aon_tick.0>
20000c8e:	420027b7          	lui	a5,0x42002
20000c92:	0e87a703          	lw	a4,232(a5) # 420020e8 <__StackTop+0x21ffe0e8>
20000c96:	9b79                	andi	a4,a4,-2
20000c98:	0ee7a423          	sw	a4,232(a5)
20000c9c:	40040737          	lui	a4,0x40040
20000ca0:	00072023          	sw	zero,0(a4) # 40040000 <__StackTop+0x2003c000>
20000ca4:	43d8                	lw	a4,4(a5)
20000ca6:	9b79                	andi	a4,a4,-2
20000ca8:	c3d8                	sw	a4,4(a5)
20000caa:	40a2                	lw	ra,8(sp)
20000cac:	0131                	addi	sp,sp,12
20000cae:	8082                	ret

20000cb0 <RF_OnChip_Cfg_KVCO_Cal_val>:
20000cb0:	1171                	addi	sp,sp,-4
20000cb2:	6785                	lui	a5,0x1
20000cb4:	80478793          	addi	a5,a5,-2044 # 804 <__STACK_SIZE+0x504>
20000cb8:	00f11023          	sh	a5,0(sp)
20000cbc:	4789                	li	a5,2
20000cbe:	00f10123          	sb	a5,2(sp)
20000cc2:	005c                	addi	a5,sp,4
20000cc4:	97ae                	add	a5,a5,a1
20000cc6:	ffc78303          	lb	t1,-4(a5)
20000cca:	47c9                	li	a5,18
20000ccc:	06a7e063          	bltu	a5,a0,20000d2c <RF_OnChip_Cfg_KVCO_Cal_val+0x7c>
20000cd0:	47a1                	li	a5,8
20000cd2:	4281                	li	t0,0
20000cd4:	00a7e863          	bltu	a5,a0,20000ce4 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000cd8:	00131793          	slli	a5,t1,0x1
20000cdc:	01879313          	slli	t1,a5,0x18
20000ce0:	41835313          	srai	t1,t1,0x18
20000ce4:	420016b7          	lui	a3,0x42001
20000ce8:	5290                	lw	a2,32(a3)
20000cea:	77c1                	lui	a5,0xffff0
20000cec:	8e7d                	and	a2,a2,a5
20000cee:	00129713          	slli	a4,t0,0x1
20000cf2:	005707b3          	add	a5,a4,t0
20000cf6:	20001737          	lui	a4,0x20001
20000cfa:	39470713          	addi	a4,a4,916 # 20001394 <g_hp>
20000cfe:	973e                	add	a4,a4,a5
20000d00:	972e                	add	a4,a4,a1
20000d02:	00074783          	lbu	a5,0(a4)
20000d06:	20001737          	lui	a4,0x20001
20000d0a:	3a072703          	lw	a4,928(a4) # 200013a0 <g_hp_offset>
20000d0e:	97ba                	add	a5,a5,a4
20000d10:	979a                	add	a5,a5,t1
20000d12:	20000737          	lui	a4,0x20000
20000d16:	26870713          	addi	a4,a4,616 # 20000268 <g_lp>
20000d1a:	95ba                	add	a1,a1,a4
20000d1c:	0005c703          	lbu	a4,0(a1)
20000d20:	0722                	slli	a4,a4,0x8
20000d22:	8fd9                	or	a5,a5,a4
20000d24:	8fd1                	or	a5,a5,a2
20000d26:	d29c                	sw	a5,32(a3)
20000d28:	0111                	addi	sp,sp,4
20000d2a:	8082                	ret
20000d2c:	03900793          	li	a5,57
20000d30:	02a7f463          	bgeu	a5,a0,20000d58 <RF_OnChip_Cfg_KVCO_Cal_val+0xa8>
20000d34:	04400793          	li	a5,68
20000d38:	00a7f863          	bgeu	a5,a0,20000d48 <RF_OnChip_Cfg_KVCO_Cal_val+0x98>
20000d3c:	00131793          	slli	a5,t1,0x1
20000d40:	01879313          	slli	t1,a5,0x18
20000d44:	41835313          	srai	t1,t1,0x18
20000d48:	406007b3          	neg	a5,t1
20000d4c:	01879313          	slli	t1,a5,0x18
20000d50:	41835313          	srai	t1,t1,0x18
20000d54:	4289                	li	t0,2
20000d56:	b779                	j	20000ce4 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000d58:	1539                	addi	a0,a0,-18
20000d5a:	0ff57513          	zext.b	a0,a0
20000d5e:	47b9                	li	a5,14
20000d60:	00a7f963          	bgeu	a5,a0,20000d72 <RF_OnChip_Cfg_KVCO_Cal_val+0xc2>
20000d64:	47ed                	li	a5,27
20000d66:	4301                	li	t1,0
20000d68:	4285                	li	t0,1
20000d6a:	f6a7fde3          	bgeu	a5,a0,20000ce4 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000d6e:	4289                	li	t0,2
20000d70:	bf95                	j	20000ce4 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>
20000d72:	4301                	li	t1,0
20000d74:	4281                	li	t0,0
20000d76:	b7bd                	j	20000ce4 <RF_OnChip_Cfg_KVCO_Cal_val+0x34>

20000d78 <RF_OnChip_Corner_Cal_Cfg>:
20000d78:	1151                	addi	sp,sp,-12
20000d7a:	c406                	sw	ra,8(sp)
20000d7c:	2aa5                	jal	20000ef4 <otp_per_chip_apply>
20000d7e:	40a2                	lw	ra,8(sp)
20000d80:	0131                	addi	sp,sp,12
20000d82:	8082                	ret

20000d84 <RF_OnChip_DCOC_Cal_Bw_Cfg>:
20000d84:	200017b7          	lui	a5,0x20001
20000d88:	3907c783          	lbu	a5,912(a5) # 20001390 <cur_bw>
20000d8c:	00a78663          	beq	a5,a0,20000d98 <RF_OnChip_DCOC_Cal_Bw_Cfg+0x14>
20000d90:	200017b7          	lui	a5,0x20001
20000d94:	38a78823          	sb	a0,912(a5) # 20001390 <cur_bw>
20000d98:	8082                	ret

20000d9a <RF_OnChip_DCOC_Cal_Cfg>:
20000d9a:	200017b7          	lui	a5,0x20001
20000d9e:	577d                	li	a4,-1
20000da0:	38e78823          	sb	a4,912(a5) # 20001390 <cur_bw>
20000da4:	20001637          	lui	a2,0x20001
20000da8:	3a860613          	addi	a2,a2,936 # 200013a8 <rf_rx_abb_bq_dcoc>
20000dac:	420026b7          	lui	a3,0x42002
20000db0:	02068693          	addi	a3,a3,32 # 42002020 <__StackTop+0x21ffe020>
20000db4:	4701                	li	a4,0
20000db6:	45a5                	li	a1,9
20000db8:	00065783          	lhu	a5,0(a2)
20000dbc:	0792                	slli	a5,a5,0x4
20000dbe:	97ba                	add	a5,a5,a4
20000dc0:	c29c                	sw	a5,0(a3)
20000dc2:	0705                	addi	a4,a4,1
20000dc4:	0609                	addi	a2,a2,2
20000dc6:	0691                	addi	a3,a3,4
20000dc8:	feb718e3          	bne	a4,a1,20000db8 <RF_OnChip_DCOC_Cal_Cfg+0x1e>
20000dcc:	8082                	ret

20000dce <RF_OnChip_RC_Cal_Cfg>:
20000dce:	8082                	ret

20000dd0 <RF_OnChip_KVCO_Cal_Cfg>:
20000dd0:	8082                	ret

20000dd2 <RF_OnChip_Base_Init>:
20000dd2:	420027b7          	lui	a5,0x42002
20000dd6:	4798                	lw	a4,8(a5)
20000dd8:	fc077713          	andi	a4,a4,-64
20000ddc:	01e76713          	ori	a4,a4,30
20000de0:	c798                	sw	a4,8(a5)
20000de2:	4fd8                	lw	a4,28(a5)
20000de4:	81f77713          	andi	a4,a4,-2017
20000de8:	78076713          	ori	a4,a4,1920
20000dec:	cfd8                	sw	a4,28(a5)
20000dee:	420016b7          	lui	a3,0x42001
20000df2:	5298                	lw	a4,32(a3)
20000df4:	ff010637          	lui	a2,0xff010
20000df8:	167d                	addi	a2,a2,-1 # ff00ffff <__StackTop+0xdf00bfff>
20000dfa:	8f71                	and	a4,a4,a2
20000dfc:	00160637          	lui	a2,0x160
20000e00:	8f51                	or	a4,a4,a2
20000e02:	d298                	sw	a4,32(a3)
20000e04:	43d8                	lw	a4,4(a5)
20000e06:	20076713          	ori	a4,a4,512
20000e0a:	c3d8                	sw	a4,4(a5)
20000e0c:	40000737          	lui	a4,0x40000
20000e10:	4605                	li	a2,1
20000e12:	30c72023          	sw	a2,768(a4) # 40000300 <__StackTop+0x1fffc300>
20000e16:	43d8                	lw	a4,4(a5)
20000e18:	08076713          	ori	a4,a4,128
20000e1c:	c3d8                	sw	a4,4(a5)
20000e1e:	400805b7          	lui	a1,0x40080
20000e22:	1105a703          	lw	a4,272(a1) # 40080110 <__StackTop+0x2007c110>
20000e26:	ff040637          	lui	a2,0xff040
20000e2a:	161d                	addi	a2,a2,-25 # ff03ffe7 <__StackTop+0xdf03bfe7>
20000e2c:	8f71                	and	a4,a4,a2
20000e2e:	00d00637          	lui	a2,0xd00
20000e32:	8f51                	or	a4,a4,a2
20000e34:	10e5a823          	sw	a4,272(a1)
20000e38:	0e07a703          	lw	a4,224(a5) # 420020e0 <__StackTop+0x21ffe0e0>
20000e3c:	1c076713          	ori	a4,a4,448
20000e40:	0ee7a023          	sw	a4,224(a5)
20000e44:	0d47a703          	lw	a4,212(a5)
20000e48:	6605                	lui	a2,0x1
20000e4a:	80060613          	addi	a2,a2,-2048 # 800 <__STACK_SIZE+0x500>
20000e4e:	8f51                	or	a4,a4,a2
20000e50:	0ce7aa23          	sw	a4,212(a5)
20000e54:	07500713          	li	a4,117
20000e58:	10e6ac23          	sw	a4,280(a3) # 42001118 <__StackTop+0x21ffd118>
20000e5c:	57b8                	lw	a4,104(a5)
20000e5e:	9b41                	andi	a4,a4,-16
20000e60:	00476713          	ori	a4,a4,4
20000e64:	d7b8                	sw	a4,104(a5)
20000e66:	57f8                	lw	a4,108(a5)
20000e68:	9b41                	andi	a4,a4,-16
20000e6a:	00776713          	ori	a4,a4,7
20000e6e:	d7f8                	sw	a4,108(a5)
20000e70:	5bb8                	lw	a4,112(a5)
20000e72:	9b41                	andi	a4,a4,-16
20000e74:	00776713          	ori	a4,a4,7
20000e78:	dbb8                	sw	a4,112(a5)
20000e7a:	5bf8                	lw	a4,116(a5)
20000e7c:	9b41                	andi	a4,a4,-16
20000e7e:	00776713          	ori	a4,a4,7
20000e82:	dbf8                	sw	a4,116(a5)
20000e84:	5fb8                	lw	a4,120(a5)
20000e86:	9b41                	andi	a4,a4,-16
20000e88:	00776713          	ori	a4,a4,7
20000e8c:	dfb8                	sw	a4,120(a5)
20000e8e:	5ff4                	lw	a3,124(a5)
20000e90:	777d                	lui	a4,0xfffff
20000e92:	0ff70713          	addi	a4,a4,255 # fffff0ff <__StackTop+0xdfffb0ff>
20000e96:	8ef9                	and	a3,a3,a4
20000e98:	2006e693          	ori	a3,a3,512
20000e9c:	dff4                	sw	a3,124(a5)
20000e9e:	0807a683          	lw	a3,128(a5)
20000ea2:	8ef9                	and	a3,a3,a4
20000ea4:	2006e693          	ori	a3,a3,512
20000ea8:	08d7a023          	sw	a3,128(a5)
20000eac:	0847a683          	lw	a3,132(a5)
20000eb0:	8ef9                	and	a3,a3,a4
20000eb2:	2006e693          	ori	a3,a3,512
20000eb6:	08d7a223          	sw	a3,132(a5)
20000eba:	0887a683          	lw	a3,136(a5)
20000ebe:	8f75                	and	a4,a4,a3
20000ec0:	20076713          	ori	a4,a4,512
20000ec4:	08e7a423          	sw	a4,136(a5)
20000ec8:	0c87a703          	lw	a4,200(a5)
20000ecc:	8ff77713          	andi	a4,a4,-1793
20000ed0:	20076713          	ori	a4,a4,512
20000ed4:	0ce7a423          	sw	a4,200(a5)
20000ed8:	0ac7a703          	lw	a4,172(a5)
20000edc:	eff77713          	andi	a4,a4,-257
20000ee0:	0ae7a623          	sw	a4,172(a5)
20000ee4:	8082                	ret

20000ee6 <RF_OnChip_Cali_Cfg>:
20000ee6:	1151                	addi	sp,sp,-12
20000ee8:	c406                	sw	ra,8(sp)
20000eea:	3579                	jal	20000d78 <RF_OnChip_Corner_Cal_Cfg>
20000eec:	357d                	jal	20000d9a <RF_OnChip_DCOC_Cal_Cfg>
20000eee:	40a2                	lw	ra,8(sp)
20000ef0:	0131                	addi	sp,sp,12
20000ef2:	8082                	ret

20000ef4 <otp_per_chip_apply>:
20000ef4:	40080637          	lui	a2,0x40080
20000ef8:	10462703          	lw	a4,260(a2) # 40080104 <__StackTop+0x2007c104>
20000efc:	fffc27b7          	lui	a5,0xfffc2
20000f00:	079d                	addi	a5,a5,7 # fffc2007 <__StackTop+0xdffbe007>
20000f02:	8f7d                	and	a4,a4,a5
20000f04:	200017b7          	lui	a5,0x20001
20000f08:	3c17c783          	lbu	a5,961(a5) # 200013c1 <rf_aon_dig_core_vc>
20000f0c:	078e                	slli	a5,a5,0x3
20000f0e:	200016b7          	lui	a3,0x20001
20000f12:	3bf6c683          	lbu	a3,959(a3) # 200013bf <rf_aon_adda_vc>
20000f16:	06a2                	slli	a3,a3,0x8
20000f18:	8fd5                	or	a5,a5,a3
20000f1a:	200016b7          	lui	a3,0x20001
20000f1e:	3be6c683          	lbu	a3,958(a3) # 200013be <aon_rg_bg_vref_trim>
20000f22:	06ba                	slli	a3,a3,0xe
20000f24:	8fd5                	or	a5,a5,a3
20000f26:	8fd9                	or	a5,a5,a4
20000f28:	10f62223          	sw	a5,260(a2)
20000f2c:	42002637          	lui	a2,0x42002
20000f30:	460c                	lw	a1,8(a2)
20000f32:	800807b7          	lui	a5,0x80080
20000f36:	87f78793          	addi	a5,a5,-1921 # 8007f87f <__StackTop+0x6007b87f>
20000f3a:	8dfd                	and	a1,a1,a5
20000f3c:	200017b7          	lui	a5,0x20001
20000f40:	3c37c683          	lbu	a3,963(a5) # 200013c3 <rf_rg_ldo_sx_vc>
20000f44:	00168713          	addi	a4,a3,1
20000f48:	200017b7          	lui	a5,0x20001
20000f4c:	3c27c783          	lbu	a5,962(a5) # 200013c2 <rf_bg_vtrim>
20000f50:	07ee                	slli	a5,a5,0x1b
20000f52:	069e                	slli	a3,a3,0x7
20000f54:	8fd5                	or	a5,a5,a3
20000f56:	01371693          	slli	a3,a4,0x13
20000f5a:	8fd5                	or	a5,a5,a3
20000f5c:	075e                	slli	a4,a4,0x17
20000f5e:	8fd9                	or	a5,a5,a4
20000f60:	8fcd                	or	a5,a5,a1
20000f62:	c61c                	sw	a5,8(a2)
20000f64:	8082                	ret

20000f66 <System_Pwr_Cfg>:
20000f66:	400007b7          	lui	a5,0x40000
20000f6a:	4725                	li	a4,9
20000f6c:	c3d8                	sw	a4,4(a5)
20000f6e:	4775                	li	a4,29
20000f70:	d398                	sw	a4,32(a5)
20000f72:	471d                	li	a4,7
20000f74:	d798                	sw	a4,40(a5)
20000f76:	6705                	lui	a4,0x1
20000f78:	30270713          	addi	a4,a4,770 # 1302 <__STACK_SIZE+0x1002>
20000f7c:	d7d8                	sw	a4,44(a5)
20000f7e:	22000713          	li	a4,544
20000f82:	d3d8                	sw	a4,36(a5)
20000f84:	40080737          	lui	a4,0x40080
20000f88:	475c                	lw	a5,12(a4)
20000f8a:	9bdd                	andi	a5,a5,-9
20000f8c:	c75c                	sw	a5,12(a4)
20000f8e:	8082                	ret

20000f90 <t1001_sleep_restore_reg_info>:
20000f90:	0ff57793          	zext.b	a5,a0
20000f94:	0ff57513          	zext.b	a0,a0
20000f98:	02b57863          	bgeu	a0,a1,20000fc8 <t1001_sleep_restore_reg_info+0x38>
20000f9c:	20001737          	lui	a4,0x20001
20000fa0:	3c872603          	lw	a2,968(a4) # 200013c8 <g_save_buf>
20000fa4:	200006b7          	lui	a3,0x20000
20000fa8:	4fc68693          	addi	a3,a3,1276 # 200004fc <cr_regs_addr_list>
20000fac:	050a                	slli	a0,a0,0x2
20000fae:	9532                	add	a0,a0,a2
20000fb0:	4108                	lw	a0,0(a0)
20000fb2:	00279713          	slli	a4,a5,0x2
20000fb6:	9736                	add	a4,a4,a3
20000fb8:	4318                	lw	a4,0(a4)
20000fba:	c308                	sw	a0,0(a4)
20000fbc:	0785                	addi	a5,a5,1 # 40000001 <__StackTop+0x1fffc001>
20000fbe:	0ff7f793          	zext.b	a5,a5
20000fc2:	853e                	mv	a0,a5
20000fc4:	feb7e4e3          	bltu	a5,a1,20000fac <t1001_sleep_restore_reg_info+0x1c>
20000fc8:	8082                	ret

20000fca <omw_sleep_set_sleep_len>:
20000fca:	3e800793          	li	a5,1000
20000fce:	02f50533          	mul	a0,a0,a5
20000fd2:	8115                	srli	a0,a0,0x5
20000fd4:	200017b7          	lui	a5,0x20001
20000fd8:	3ca7a823          	sw	a0,976(a5) # 200013d0 <slp_tm_rtc_cyls>
20000fdc:	8082                	ret
20000fde:	4501                	li	a0,0
20000fe0:	8082                	ret

20000fe2 <T1001_ChipSleepCriticalWork>:
20000fe2:	f9410113          	addi	sp,sp,-108
20000fe6:	d486                	sw	ra,104(sp)
20000fe8:	d2a2                	sw	s0,100(sp)
20000fea:	d0a6                	sw	s1,96(sp)
20000fec:	0038                	addi	a4,sp,8
20000fee:	200017b7          	lui	a5,0x20001
20000ff2:	3ce7a423          	sw	a4,968(a5) # 200013c8 <g_save_buf>
20000ff6:	200007b7          	lui	a5,0x20000
20000ffa:	4fc78793          	addi	a5,a5,1276 # 200004fc <cr_regs_addr_list>
20000ffe:	05878613          	addi	a2,a5,88
20001002:	4394                	lw	a3,0(a5)
20001004:	4294                	lw	a3,0(a3)
20001006:	c314                	sw	a3,0(a4)
20001008:	0791                	addi	a5,a5,4
2000100a:	0711                	addi	a4,a4,4
2000100c:	fec79be3          	bne	a5,a2,20001002 <T1001_ChipSleepCriticalWork+0x20>
20001010:	400807b7          	lui	a5,0x40080
20001014:	00c7d703          	lhu	a4,12(a5) # 4008000c <__StackTop+0x2007c00c>
20001018:	40076713          	ori	a4,a4,1024
2000101c:	00e79623          	sh	a4,12(a5)
20001020:	20001737          	lui	a4,0x20001
20001024:	1ee70713          	addi	a4,a4,494 # 200011ee <CS_contextRestore>
20001028:	d398                	sw	a4,32(a5)
2000102a:	200017b7          	lui	a5,0x20001
2000102e:	2507a503          	lw	a0,592(a5) # 20001250 <unused_gpio_mask_when_sleep>
20001032:	d50ff0ef          	jal	20000582 <unused_gpio_mask_parse_and_set>
20001036:	200017b7          	lui	a5,0x20001
2000103a:	3cc7c783          	lbu	a5,972(a5) # 200013cc <has_flash>
2000103e:	c38d                	beqz	a5,20001060 <T1001_ChipSleepCriticalWork+0x7e>
20001040:	200007b7          	lui	a5,0x20000
20001044:	5547c503          	lbu	a0,1364(a5) # 20000554 <gpio_vdd_pin1>
20001048:	0ff00793          	li	a5,255
2000104c:	02f51263          	bne	a0,a5,20001070 <T1001_ChipSleepCriticalWork+0x8e>
20001050:	200007b7          	lui	a5,0x20000
20001054:	5557c503          	lbu	a0,1365(a5) # 20000555 <gpio_vdd_pin2>
20001058:	0ff00793          	li	a5,255
2000105c:	00f51d63          	bne	a0,a5,20001076 <T1001_ChipSleepCriticalWork+0x94>
20001060:	400807b7          	lui	a5,0x40080
20001064:	4705                	li	a4,1
20001066:	04e78623          	sb	a4,76(a5) # 4008004c <__StackTop+0x2007c04c>
2000106a:	200014b7          	lui	s1,0x20001
2000106e:	a835                	j	200010aa <T1001_ChipSleepCriticalWork+0xc8>
20001070:	dccff0ef          	jal	2000063c <flash_power_off>
20001074:	bff1                	j	20001050 <T1001_ChipSleepCriticalWork+0x6e>
20001076:	dc6ff0ef          	jal	2000063c <flash_power_off>
2000107a:	b7dd                	j	20001060 <T1001_ChipSleepCriticalWork+0x7e>
2000107c:	40080437          	lui	s0,0x40080
20001080:	10442783          	lw	a5,260(s0) # 40080104 <__StackTop+0x2007c104>
20001084:	7779                	lui	a4,0xffffe
20001086:	0ff70713          	addi	a4,a4,255 # ffffe0ff <__StackTop+0xdfffa0ff>
2000108a:	8ff9                	and	a5,a5,a4
2000108c:	6007e793          	ori	a5,a5,1536
20001090:	10f42223          	sw	a5,260(s0)
20001094:	04040423          	sb	zero,72(s0)
20001098:	45c9                	li	a1,18
2000109a:	4501                	li	a0,0
2000109c:	3dd5                	jal	20000f90 <t1001_sleep_restore_reg_info>
2000109e:	3b15                	jal	20000dd2 <RF_OnChip_Base_Init>
200010a0:	3599                	jal	20000ee6 <RF_OnChip_Cali_Cfg>
200010a2:	4c48                	lw	a0,28(s0)
200010a4:	cd8ff0ef          	jal	2000057c <omw_sleep_wkup_worker>
200010a8:	ed31                	bnez	a0,20001104 <T1001_ChipSleepCriticalWork+0x122>
200010aa:	400007b7          	lui	a5,0x40000
200010ae:	0b07a783          	lw	a5,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
200010b2:	3d048413          	addi	s0,s1,976 # 200013d0 <slp_tm_rtc_cyls>
200010b6:	4018                	lw	a4,0(s0)
200010b8:	97ba                	add	a5,a5,a4
200010ba:	40080737          	lui	a4,0x40080
200010be:	c35c                	sw	a5,4(a4)
200010c0:	10472783          	lw	a5,260(a4) # 40080104 <__StackTop+0x2007c104>
200010c4:	76f9                	lui	a3,0xffffe
200010c6:	0ff68693          	addi	a3,a3,255 # ffffe0ff <__StackTop+0xdfffa0ff>
200010ca:	8ff5                	and	a5,a5,a3
200010cc:	6685                	lui	a3,0x1
200010ce:	8fd5                	or	a5,a5,a3
200010d0:	10f72223          	sw	a5,260(a4)
200010d4:	28c9                	jal	200011a6 <CS_contextSave>
200010d6:	4018                	lw	a4,0(s0)
200010d8:	57fd                	li	a5,-1
200010da:	faf711e3          	bne	a4,a5,2000107c <T1001_ChipSleepCriticalWork+0x9a>
200010de:	400807b7          	lui	a5,0x40080
200010e2:	4fdc                	lw	a5,28(a5)
200010e4:	ffc1                	bnez	a5,2000107c <T1001_ChipSleepCriticalWork+0x9a>
200010e6:	c002                	sw	zero,0(sp)
200010e8:	4702                	lw	a4,0(sp)
200010ea:	6785                	lui	a5,0x1
200010ec:	bb778793          	addi	a5,a5,-1097 # bb7 <__STACK_SIZE+0x8b7>
200010f0:	fae7cde3          	blt	a5,a4,200010aa <T1001_ChipSleepCriticalWork+0xc8>
200010f4:	873e                	mv	a4,a5
200010f6:	4782                	lw	a5,0(sp)
200010f8:	0785                	addi	a5,a5,1
200010fa:	c03e                	sw	a5,0(sp)
200010fc:	4782                	lw	a5,0(sp)
200010fe:	fef75ce3          	bge	a4,a5,200010f6 <T1001_ChipSleepCriticalWork+0x114>
20001102:	b765                	j	200010aa <T1001_ChipSleepCriticalWork+0xc8>
20001104:	45d9                	li	a1,22
20001106:	4549                	li	a0,18
20001108:	3561                	jal	20000f90 <t1001_sleep_restore_reg_info>
2000110a:	200017b7          	lui	a5,0x20001
2000110e:	3cc7c783          	lbu	a5,972(a5) # 200013cc <has_flash>
20001112:	e3bd                	bnez	a5,20001178 <T1001_ChipSleepCriticalWork+0x196>
20001114:	d56ff0ef          	jal	2000066a <gpio_regs_restore_before_rel_gpio_hold>
20001118:	400807b7          	lui	a5,0x40080
2000111c:	04078623          	sb	zero,76(a5) # 4008004c <__StackTop+0x2007c04c>
20001120:	200017b7          	lui	a5,0x20001
20001124:	3cd7c783          	lbu	a5,973(a5) # 200013cd <has_otp>
20001128:	cbb9                	beqz	a5,2000117e <T1001_ChipSleepCriticalWork+0x19c>
2000112a:	200007b7          	lui	a5,0x20000
2000112e:	0d87a783          	lw	a5,216(a5) # 200000d8 <otp_init>
20001132:	9782                	jalr	a5
20001134:	200017b7          	lui	a5,0x20001
20001138:	3cd7c783          	lbu	a5,973(a5) # 200013cd <has_otp>
2000113c:	c3a9                	beqz	a5,2000117e <T1001_ChipSleepCriticalWork+0x19c>
2000113e:	200017b7          	lui	a5,0x20001
20001142:	3c87a783          	lw	a5,968(a5) # 200013c8 <g_save_buf>
20001146:	47f8                	lw	a4,76(a5)
20001148:	200007b7          	lui	a5,0x20000
2000114c:	5487a783          	lw	a5,1352(a5) # 20000548 <cr_regs_addr_list+0x4c>
20001150:	c398                	sw	a4,0(a5)
20001152:	200017b7          	lui	a5,0x20001
20001156:	3cc7c783          	lbu	a5,972(a5) # 200013cc <has_flash>
2000115a:	c789                	beqz	a5,20001164 <T1001_ChipSleepCriticalWork+0x182>
2000115c:	400007b7          	lui	a5,0x40000
20001160:	4721                	li	a4,8
20001162:	c3d8                	sw	a4,4(a5)
20001164:	400807b7          	lui	a5,0x40080
20001168:	0207a023          	sw	zero,32(a5) # 40080020 <__StackTop+0x2007c020>
2000116c:	50a6                	lw	ra,104(sp)
2000116e:	5416                	lw	s0,100(sp)
20001170:	5486                	lw	s1,96(sp)
20001172:	06c10113          	addi	sp,sp,108
20001176:	8082                	ret
20001178:	cdaff0ef          	jal	20000652 <qspi_regs_restore>
2000117c:	bf61                	j	20001114 <T1001_ChipSleepCriticalWork+0x132>
2000117e:	200017b7          	lui	a5,0x20001
20001182:	3cc7c783          	lbu	a5,972(a5) # 200013cc <has_flash>
20001186:	dfc5                	beqz	a5,2000113e <T1001_ChipSleepCriticalWork+0x15c>
20001188:	c202                	sw	zero,4(sp)
2000118a:	4712                	lw	a4,4(sp)
2000118c:	25700793          	li	a5,599
20001190:	fae7c7e3          	blt	a5,a4,2000113e <T1001_ChipSleepCriticalWork+0x15c>
20001194:	25700713          	li	a4,599
20001198:	4792                	lw	a5,4(sp)
2000119a:	0785                	addi	a5,a5,1
2000119c:	c23e                	sw	a5,4(sp)
2000119e:	4792                	lw	a5,4(sp)
200011a0:	fef75ce3          	bge	a4,a5,20001198 <T1001_ChipSleepCriticalWork+0x1b6>
200011a4:	bf69                	j	2000113e <T1001_ChipSleepCriticalWork+0x15c>

200011a6 <CS_contextSave>:
200011a6:	715d                	addi	sp,sp,-80
200011a8:	c006                	sw	ra,0(sp)
200011aa:	c20a                	sw	sp,4(sp)
200011ac:	c40e                	sw	gp,8(sp)
200011ae:	c612                	sw	tp,12(sp)
200011b0:	c816                	sw	t0,16(sp)
200011b2:	ca1a                	sw	t1,20(sp)
200011b4:	cc1e                	sw	t2,24(sp)
200011b6:	ce22                	sw	s0,28(sp)
200011b8:	d026                	sw	s1,32(sp)
200011ba:	d22a                	sw	a0,36(sp)
200011bc:	d42e                	sw	a1,40(sp)
200011be:	d632                	sw	a2,44(sp)
200011c0:	d836                	sw	a3,48(sp)
200011c2:	da3a                	sw	a4,52(sp)
200011c4:	dc3e                	sw	a5,56(sp)
200011c6:	307024f3          	csrr	s1,mtvt
200011ca:	30502573          	csrr	a0,mtvec
200011ce:	c0a6                	sw	s1,64(sp)
200011d0:	c2aa                	sw	a0,68(sp)
200011d2:	40080537          	lui	a0,0x40080
200011d6:	02450513          	addi	a0,a0,36 # 40080024 <__StackTop+0x2007c024>
200011da:	00252023          	sw	sp,0(a0)
200011de:	40080537          	lui	a0,0x40080
200011e2:	04850513          	addi	a0,a0,72 # 40080048 <__StackTop+0x2007c048>
200011e6:	4585                	li	a1,1
200011e8:	c10c                	sw	a1,0(a0)
200011ea:	10500073          	wfi

200011ee <CS_contextRestore>:
200011ee:	40080537          	lui	a0,0x40080
200011f2:	02450513          	addi	a0,a0,36 # 40080024 <__StackTop+0x2007c024>
200011f6:	410c                	lw	a1,0(a0)
200011f8:	812e                	mv	sp,a1
200011fa:	4486                	lw	s1,64(sp)
200011fc:	4516                	lw	a0,68(sp)
200011fe:	30749073          	csrw	mtvt,s1
20001202:	30551073          	csrw	mtvec,a0
20001206:	4082                	lw	ra,0(sp)
20001208:	4112                	lw	sp,4(sp)
2000120a:	41a2                	lw	gp,8(sp)
2000120c:	4232                	lw	tp,12(sp)
2000120e:	42c2                	lw	t0,16(sp)
20001210:	4352                	lw	t1,20(sp)
20001212:	43e2                	lw	t2,24(sp)
20001214:	4472                	lw	s0,28(sp)
20001216:	5482                	lw	s1,32(sp)
20001218:	5512                	lw	a0,36(sp)
2000121a:	55a2                	lw	a1,40(sp)
2000121c:	5632                	lw	a2,44(sp)
2000121e:	56c2                	lw	a3,48(sp)
20001220:	5752                	lw	a4,52(sp)
20001222:	57e2                	lw	a5,56(sp)
20001224:	6161                	addi	sp,sp,80
20001226:	8082                	ret
