
.//Obj/mcu_only.elf:     file format elf32-littleriscv


Disassembly of section .text:

10000000 <reset_handler>:

.section ".text.init"
.global reset_handler
.type reset_handler, %function
reset_handler:
    mv  x1, x0
10000000:	00000093          	li	ra,0
    mv  x2, x1
10000004:	8106                	mv	sp,ra
    mv  x3, x1
10000006:	8186                	mv	gp,ra
    mv  x4, x1
10000008:	8206                	mv	tp,ra
    mv  x5, x1
1000000a:	8286                	mv	t0,ra
    mv  x6, x1
1000000c:	8306                	mv	t1,ra
    mv  x7, x1
1000000e:	8386                	mv	t2,ra
    mv  x8, x1
10000010:	8406                	mv	s0,ra
    mv  x9, x1
10000012:	8486                	mv	s1,ra
    mv x10, x1
10000014:	8506                	mv	a0,ra
    mv x11, x1
10000016:	8586                	mv	a1,ra
    mv x12, x1
10000018:	8606                	mv	a2,ra
    mv x13, x1
1000001a:	8686                	mv	a3,ra
    mv x14, x1
1000001c:	8706                	mv	a4,ra
    mv x15, x1
1000001e:	8786                	mv	a5,ra

    la      a0, trap_handler
10000020:	10001517          	auipc	a0,0x10001
10000024:	be050513          	addi	a0,a0,-1056 # 20000c00 <trap_handler>
    ori     a0, a0, 3
10000028:	00356513          	ori	a0,a0,3
    csrw    mtvec, a0
1000002c:	30551073          	csrw	mtvec,a0

    la      a0, __VECTOR_TABLE
10000030:	10001517          	auipc	a0,0x10001
10000034:	ad050513          	addi	a0,a0,-1328 # 20000b00 <__VECTOR_TABLE>
    csrw    mtvt, a0
10000038:	30751073          	csrw	mtvt,a0

    la      sp, __StackTop
1000003c:	10004117          	auipc	sp,0x10004
10000040:	fc410113          	addi	sp,sp,-60 # 20004000 <__StackTop>
    csrw    mscratch, sp
10000044:	34011073          	csrw	mscratch,sp

    jal     sys_entry
10000048:	3a1000ef          	jal	ra,10000be8 <sys_entry>

1000004c <__exit>:

    .size   reset_handler, . - reset_handler

__exit:
    j      __exit
1000004c:	a001                	j	1000004c <__exit>

1000004e <app_timeout_cb>:

VTIMER_HandleType  app_timer;
int app_counts;

void app_timeout_cb(void* param)
{
1000004e:	1151                	addi	sp,sp,-12
10000050:	c406                	sw	ra,8(sp)
10000052:	c222                	sw	s0,4(sp)
    printf("print in timer out callback: %d\n", app_counts);
10000054:	20001437          	lui	s0,0x20001
10000058:	c0c40413          	addi	s0,s0,-1012 # 20000c0c <app_counts>
1000005c:	400c                	lw	a1,0(s0)
1000005e:	10001537          	lui	a0,0x10001
10000062:	c0050513          	addi	a0,a0,-1024 # 10000c00 <sys_entry+0x18>
10000066:	2585                	jal	100006c6 <printf>

    VTIMER_StartTimerMs(&app_timer, 10*1000);
10000068:	6589                	lui	a1,0x2
1000006a:	71058593          	addi	a1,a1,1808 # 2710 <hci_evt_encode+0x26>
1000006e:	20001537          	lui	a0,0x20001
10000072:	c1050513          	addi	a0,a0,-1008 # 20000c10 <app_timer>
10000076:	157000ef          	jal	ra,100009cc <VTIMER_StartTimerMs>
    app_counts++;
1000007a:	401c                	lw	a5,0(s0)
1000007c:	0785                	addi	a5,a5,1
1000007e:	c01c                	sw	a5,0(s0)
}
10000080:	40a2                	lw	ra,8(sp)
10000082:	4412                	lw	s0,4(sp)
10000084:	0131                	addi	sp,sp,12
10000086:	8082                	ret

10000088 <main>:
    NVIC_EnableIRQ(UART1_IRQn);
}
#endif

int main(void)
{
10000088:	1151                	addi	sp,sp,-12
1000008a:	c406                	sw	ra,8(sp)
    #ifdef OMW_HAS_LOG_UART
    omw_dbg_init();
1000008c:	23e1                	jal	10000654 <omw_dbg_init>
    #endif
    printf("Enter main!\n");
1000008e:	10001537          	lui	a0,0x10001
10000092:	c2450513          	addi	a0,a0,-988 # 10000c24 <sys_entry+0x3c>
10000096:	2509                	jal	10000698 <puts>

    VTIMER_Init();
10000098:	219000ef          	jal	ra,10000ab0 <VTIMER_Init>
    app_timer.callback = app_timeout_cb;
1000009c:	20001537          	lui	a0,0x20001
100000a0:	c1050713          	addi	a4,a0,-1008 # 20000c10 <app_timer>
100000a4:	100007b7          	lui	a5,0x10000
100000a8:	04e78793          	addi	a5,a5,78 # 1000004e <app_timeout_cb>
100000ac:	c71c                	sw	a5,8(a4)
  \param [in]      IRQn  Interrupt number.
  \param [in]  priority  Priority to set.
 */
__STATIC_INLINE void csi_vic_set_prio(int32_t IRQn, uint32_t priority)
{
    uint8_t nlbits = (CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos;
100000ae:	e08007b7          	lui	a5,0xe0800
100000b2:	43dc                	lw	a5,4(a5)
100000b4:	83d5                	srli	a5,a5,0x15
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100000b6:	8bbd                	andi	a5,a5,15
100000b8:	46a1                	li	a3,8
100000ba:	8e9d                	sub	a3,a3,a5

    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100000bc:	e0801737          	lui	a4,0xe0801
100000c0:	09774783          	lbu	a5,151(a4) # e0801097 <__StackTop+0xc07fd097>
100000c4:	0ff7f613          	andi	a2,a5,255
    uint8_t clic_intcfg_prio_mask = (uint8_t)(0xff << (8 - nlbits));
100000c8:	0ff00793          	li	a5,255
100000cc:	00d797b3          	sll	a5,a5,a3
    CLIC->CLICINT[IRQn].CTL = (CLIC->CLICINT[IRQn].CTL & (~clic_intcfg_prio_mask)) | (priority << (8 - nlbits));
100000d0:	fff7c793          	not	a5,a5
100000d4:	8ff1                	and	a5,a5,a2
100000d6:	460d                	li	a2,3
100000d8:	00d616b3          	sll	a3,a2,a3
100000dc:	8fd5                	or	a5,a5,a3
100000de:	0ff7f793          	andi	a5,a5,255
100000e2:	08f70ba3          	sb	a5,151(a4)
    CLIC->CLICINT[IRQn].IE |= CLIC_INTIE_IE_Msk;
100000e6:	09574783          	lbu	a5,149(a4)
100000ea:	0ff7f793          	andi	a5,a5,255
100000ee:	0017e793          	ori	a5,a5,1
100000f2:	08f70aa3          	sb	a5,149(a4)
	
    omw_set_irq_prio(RTC_IRQn, IRQ_HIGH_PRIORITY);
    omw_enable_irq(RTC_IRQn);
	
    VTIMER_StartTimerMs(&app_timer, 10*1000); //start a Timer, 10 seconds
100000f6:	6589                	lui	a1,0x2
100000f8:	71058593          	addi	a1,a1,1808 # 2710 <hci_evt_encode+0x26>
100000fc:	c1050513          	addi	a0,a0,-1008
10000100:	0cd000ef          	jal	ra,100009cc <VTIMER_StartTimerMs>
    printf("RC 32K: calibration finish\n");
    omw_clkcal_rc24m_calibration();
    printf("RC 24M: calibration finish\n");
#endif

	while(1);
10000104:	a001                	j	10000104 <main+0x7c>

10000106 <omw_gpio_set_func>:
void omw_gpio_set_func(OMW_ENUM_GPIO_PIN pin, uint32_t cfg_val)
{
    volatile uint32_t * pcfg = (volatile uint32_t *)OMW_GPIO_CFG_BASE_ADDR;

    uint32_t wof = (pin >> 2);
    uint32_t bof = (pin & 3);
10000106:	00357713          	andi	a4,a0,3
    uint32_t msk = (0xFF << (8 * bof));
1000010a:	070e                	slli	a4,a4,0x3
    uint32_t rv  = *(pcfg + wof);
1000010c:	9971                	andi	a0,a0,-4
1000010e:	400107b7          	lui	a5,0x40010
10000112:	20078793          	addi	a5,a5,512 # 40010200 <__StackTop+0x2000c200>
10000116:	953e                	add	a0,a0,a5
10000118:	4114                	lw	a3,0(a0)
    uint32_t msk = (0xFF << (8 * bof));
1000011a:	0ff00793          	li	a5,255
1000011e:	00e797b3          	sll	a5,a5,a4

    rv &= (~msk);
10000122:	fff7c793          	not	a5,a5
10000126:	8ff5                	and	a5,a5,a3
    rv |= (cfg_val << (8 * bof));
10000128:	00e595b3          	sll	a1,a1,a4
1000012c:	8fcd                	or	a5,a5,a1

    *(pcfg + wof) = rv;
1000012e:	c11c                	sw	a5,0(a0)

}
10000130:	8082                	ret

10000132 <switch_uart_clk_src>:

omw_uart_it_rx_info  uart_it_rx_info[OMW_MAX_UART_NUM] = {{0}};

void switch_uart_clk_src(uint32_t new_clk_val)
{
    uint32_t  clk_val = *(volatile uint32_t *)CLK_SWITCH_ADDR;
10000132:	400006b7          	lui	a3,0x40000
10000136:	52dc                	lw	a5,36(a3)

    clk_val &= (~UART_CLK_SEL_MSK);
10000138:	777d                	lui	a4,0xfffff
1000013a:	3ff70713          	addi	a4,a4,1023 # fffff3ff <__StackTop+0xdfffb3ff>
1000013e:	8ff9                	and	a5,a5,a4
    clk_val |= (new_clk_val << UART_CLK_SEL_BIT_POS);
10000140:	052a                	slli	a0,a0,0xa
10000142:	8d5d                	or	a0,a0,a5

    *(volatile uint32_t *)CLK_SWITCH_ADDR = clk_val;
10000144:	d2c8                	sw	a0,36(a3)
}
10000146:	8082                	ret

10000148 <wait_uart_not_busy>:

void wait_uart_not_busy(uint32_t * uart_base_addr)
{
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    while(uart_cfg_addr[OMW_UART_USR] & 0x1)
10000148:	5d7c                	lw	a5,124(a0)
1000014a:	8b85                	andi	a5,a5,1
1000014c:	c791                	beqz	a5,10000158 <wait_uart_not_busy+0x10>
    {
        if (uart_cfg_addr[OMW_UART_LSR] & 0x1)
1000014e:	495c                	lw	a5,20(a0)
10000150:	8b85                	andi	a5,a5,1
10000152:	dbfd                	beqz	a5,10000148 <wait_uart_not_busy>
        {
            uart_cfg_addr[OMW_UART_RBR];
10000154:	411c                	lw	a5,0(a0)
10000156:	bfcd                	j	10000148 <wait_uart_not_busy>
        }
    }
}
10000158:	8082                	ret

1000015a <omw_uart_set_baudrate>:
{
	SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = uart_clk;
}

void omw_uart_set_baudrate(uint32_t * uart_base_addr, uint32_t cfg_val)
{
1000015a:	1151                	addi	sp,sp,-12
1000015c:	c406                	sw	ra,8(sp)
1000015e:	c222                	sw	s0,4(sp)
10000160:	c026                	sw	s1,0(sp)
10000162:	842a                	mv	s0,a0
10000164:	84ae                	mv	s1,a1
    volatile uint32_t * uart_cfg_addr = uart_base_addr;

    wait_uart_not_busy(uart_base_addr);
10000166:	37cd                	jal	10000148 <wait_uart_not_busy>

    //not busy
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_SET_DLAB;
10000168:	445c                	lw	a5,12(s0)
1000016a:	0807e793          	ori	a5,a5,128
1000016e:	c45c                	sw	a5,12(s0)

    /* DLL and DLH is lower 8-bits and higher 8-bits of cfg_val.*/
    uart_cfg_addr[OMW_UART_DLL] = cfg_val & 0xff;
10000170:	0ff4f793          	andi	a5,s1,255
10000174:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = (cfg_val >> 8) & 0xff;
10000176:	0084d793          	srli	a5,s1,0x8
1000017a:	0ff7f793          	andi	a5,a5,255
1000017e:	c05c                	sw	a5,4(s0)

    uart_cfg_addr[OMW_UART_DLF] = ((cfg_val >> 16) & 0xF);
10000180:	0104d793          	srli	a5,s1,0x10
10000184:	8bbd                	andi	a5,a5,15
10000186:	0cf42023          	sw	a5,192(s0)

    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_SET_DLAB);
1000018a:	445c                	lw	a5,12(s0)
1000018c:	f7f7f793          	andi	a5,a5,-129
10000190:	c45c                	sw	a5,12(s0)

    if ((cfg_val >> 24) != 0xFF)
10000192:	0184d513          	srli	a0,s1,0x18
10000196:	0ff00793          	li	a5,255
1000019a:	00f51763          	bne	a0,a5,100001a8 <omw_uart_set_baudrate+0x4e>
    {
        switch_uart_clk_src(cfg_val >> 24);
    }
}
1000019e:	40a2                	lw	ra,8(sp)
100001a0:	4412                	lw	s0,4(sp)
100001a2:	4482                	lw	s1,0(sp)
100001a4:	0131                	addi	sp,sp,12
100001a6:	8082                	ret
        switch_uart_clk_src(cfg_val >> 24);
100001a8:	3769                	jal	10000132 <switch_uart_clk_src>
}
100001aa:	bfd5                	j	1000019e <omw_uart_set_baudrate+0x44>

100001ac <omw_uart_init>:

void omw_uart_init(uint32_t * uart_base_addr, uint32_t baudrate, uint32_t rx_it_mode)
{
100001ac:	1121                	addi	sp,sp,-24
100001ae:	ca06                	sw	ra,20(sp)
100001b0:	c822                	sw	s0,16(sp)
100001b2:	c626                	sw	s1,12(sp)
100001b4:	842a                	mv	s0,a0
100001b6:	84ae                	mv	s1,a1
100001b8:	c232                	sw	a2,4(sp)
    volatile uint32_t * uart_cfg_addr = uart_base_addr;
    int divisor = ((omw_get_uart_clk() / baudrate) >> 4) | (0xFF << 24);
100001ba:	1cd000ef          	jal	ra,10000b86 <omw_get_uart_clk>
100001be:	029555b3          	divu	a1,a0,s1
100001c2:	8191                	srli	a1,a1,0x4
100001c4:	ff0007b7          	lui	a5,0xff000
100001c8:	8fcd                	or	a5,a5,a1
100001ca:	c03e                	sw	a5,0(sp)
	int divf = ((((omw_get_uart_clk()<<4) / baudrate)+ 0xF)>>4)&0xF;
100001cc:	1bb000ef          	jal	ra,10000b86 <omw_get_uart_clk>
100001d0:	00451593          	slli	a1,a0,0x4
100001d4:	0295d5b3          	divu	a1,a1,s1
100001d8:	05bd                	addi	a1,a1,15
    divisor |= divf<<16;
100001da:	05b2                	slli	a1,a1,0xc
100001dc:	000f07b7          	lui	a5,0xf0
100001e0:	8dfd                	and	a1,a1,a5
100001e2:	4782                	lw	a5,0(sp)
100001e4:	8ddd                	or	a1,a1,a5
    uint8_t uart_idx = (OMW_UART1 == uart_base_addr);
100001e6:	beffe7b7          	lui	a5,0xbeffe
100001ea:	97a2                	add	a5,a5,s0
100001ec:	0017b793          	seqz	a5,a5

    RESET_UART(uart_idx);
100001f0:	07a9                	addi	a5,a5,10
100001f2:	4705                	li	a4,1
100001f4:	00f717b3          	sll	a5,a4,a5
100001f8:	40000737          	lui	a4,0x40000
100001fc:	c71c                	sw	a5,8(a4)
100001fe:	c402                	sw	zero,8(sp)
10000200:	4722                	lw	a4,8(sp)
10000202:	47a5                	li	a5,9
10000204:	00e7c963          	blt	a5,a4,10000216 <omw_uart_init+0x6a>
10000208:	4725                	li	a4,9
1000020a:	47a2                	lw	a5,8(sp)
1000020c:	0785                	addi	a5,a5,1
1000020e:	c43e                	sw	a5,8(sp)
10000210:	47a2                	lw	a5,8(sp)
10000212:	fef75ce3          	bge	a4,a5,1000020a <omw_uart_init+0x5e>
10000216:	400007b7          	lui	a5,0x40000
1000021a:	0007a423          	sw	zero,8(a5) # 40000008 <__StackTop+0x1fffc008>

    //make uart device in idle state before starting to config
    uart_cfg_addr[OMW_UART_LCR] = 0x83;
1000021e:	08300793          	li	a5,131
10000222:	c45c                	sw	a5,12(s0)
    uart_cfg_addr[OMW_UART_DLL] = 0x1;
10000224:	4785                	li	a5,1
10000226:	c01c                	sw	a5,0(s0)
    uart_cfg_addr[OMW_UART_DLH] = 0x0;
10000228:	00042223          	sw	zero,4(s0)
    uart_cfg_addr[OMW_UART_FCR] = 0x1;
1000022c:	c41c                	sw	a5,8(s0)

    /////////////////start config//////////////////
    omw_uart_set_baudrate(uart_base_addr, divisor);
1000022e:	8522                	mv	a0,s0
10000230:	372d                	jal	1000015a <omw_uart_set_baudrate>

    //SetParity: NONE
    uart_cfg_addr[OMW_UART_LCR] &= (~OMW_LCR_PARITY_ENABLE);
10000232:	445c                	lw	a5,12(s0)
10000234:	9bdd                	andi	a5,a5,-9
10000236:	c45c                	sw	a5,12(s0)

    //SetWordSize: LCR_WORD_SIZE_8
    uart_cfg_addr[OMW_UART_LCR] |= OMW_LCR_WORD_SIZE_8;
10000238:	445c                	lw	a5,12(s0)
1000023a:	0037e793          	ori	a5,a5,3
1000023e:	c45c                	sw	a5,12(s0)

    //SetStopBit: LCR_STOP_BIT_1
    uart_cfg_addr[OMW_UART_LCR] &= OMW_LCR_STOP_BIT1;
10000240:	445c                	lw	a5,12(s0)
10000242:	0fb7f793          	andi	a5,a5,251
10000246:	c45c                	sw	a5,12(s0)

    if (!rx_it_mode)
10000248:	4792                	lw	a5,4(sp)
1000024a:	ef99                	bnez	a5,10000268 <omw_uart_init+0xbc>
    {
        //SetRXMode: Query mode
        uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_RDA_INT_ENABLE);
1000024c:	405c                	lw	a5,4(s0)
1000024e:	9bf9                	andi	a5,a5,-2
10000250:	c05c                	sw	a5,4(s0)
        //SetRXMode: INT mode
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
    }

    //SetTXMode: Query mode
    uart_cfg_addr[OMW_UART_IER] &= (~OMW_IER_THRE_INT_ENABLE);
10000252:	405c                	lw	a5,4(s0)
10000254:	9bf5                	andi	a5,a5,-3
10000256:	c05c                	sw	a5,4(s0)

    //SetFIFOMode
    uart_cfg_addr[OMW_UART_FCR] =  ((UART_RCV_TRI<<6)  | 1);
10000258:	04100793          	li	a5,65
1000025c:	c41c                	sw	a5,8(s0)
}
1000025e:	40d2                	lw	ra,20(sp)
10000260:	4442                	lw	s0,16(sp)
10000262:	44b2                	lw	s1,12(sp)
10000264:	0161                	addi	sp,sp,24
10000266:	8082                	ret
        uart_cfg_addr[OMW_UART_IER] |= OMW_IER_RDA_INT_ENABLE;
10000268:	405c                	lw	a5,4(s0)
1000026a:	0017e793          	ori	a5,a5,1
1000026e:	c05c                	sw	a5,4(s0)
10000270:	b7cd                	j	10000252 <omw_uart_init+0xa6>

10000272 <omw_uart_send>:

    #ifdef OMW_HAS_SCH
    __disable_irq();
    #endif

    while (pos < len)
10000272:	ce11                	beqz	a2,1000028e <omw_uart_send+0x1c>
10000274:	872e                	mv	a4,a1
10000276:	00c586b3          	add	a3,a1,a2
    {
        while (!(uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_TRANS_EMPTY));
1000027a:	495c                	lw	a5,20(a0)
1000027c:	0207f793          	andi	a5,a5,32
10000280:	dfed                	beqz	a5,1000027a <omw_uart_send+0x8>

        uart_cfg_addr[OMW_UART_THR] = ptmp[pos++];
10000282:	00074783          	lbu	a5,0(a4) # 40000000 <__StackTop+0x1fffc000>
10000286:	c11c                	sw	a5,0(a0)
    while (pos < len)
10000288:	0705                	addi	a4,a4,1
1000028a:	fed718e3          	bne	a4,a3,1000027a <omw_uart_send+0x8>
    }

    #ifdef OMW_HAS_SCH
    __enable_irq();
    #endif
}
1000028e:	8082                	ret

10000290 <omw_uart_it_rx_by_base_addr>:
    }
}

void omw_uart_it_rx_by_base_addr(uint32_t * uart_base_addr)
{
    uint32_t f_idx = OMW_GET_UART_IDX(uart_base_addr);
10000290:	beffe7b7          	lui	a5,0xbeffe
10000294:	97aa                	add	a5,a5,a0
10000296:	0017b793          	seqz	a5,a5
    volatile uint32_t * uart_cfg_addr = rx_info->uart_base_addr;
1000029a:	00479693          	slli	a3,a5,0x4
1000029e:	20001737          	lui	a4,0x20001
100002a2:	c2070713          	addi	a4,a4,-992 # 20000c20 <uart_it_rx_info>
100002a6:	9736                	add	a4,a4,a3
100002a8:	4318                	lw	a4,0(a4)
        if (rx_info->fifo_buf != NULL && nxt_wt != rx_info->rd)
100002aa:	200016b7          	lui	a3,0x20001
100002ae:	c2068693          	addi	a3,a3,-992 # 20000c20 <uart_it_rx_info>
100002b2:	0792                	slli	a5,a5,0x4
100002b4:	96be                	add	a3,a3,a5
    while (uart_cfg_addr[OMW_UART_LSR] & OMW_LSR_DATA_READY)
100002b6:	4b5c                	lw	a5,20(a4)
100002b8:	8b85                	andi	a5,a5,1
100002ba:	cb8d                	beqz	a5,100002ec <omw_uart_it_rx_by_base_addr+0x5c>
        uint8_t data = uart_cfg_addr[OMW_UART_RBR];
100002bc:	4310                	lw	a2,0(a4)
        if (rx_info->fifo_buf != NULL && nxt_wt != rx_info->rd)
100002be:	42dc                	lw	a5,4(a3)
100002c0:	dbfd                	beqz	a5,100002b6 <omw_uart_it_rx_by_base_addr+0x26>
        uint16_t  nxt_wt = (rx_info->wt + 1) & (rx_info->fifo_sz - 1);
100002c2:	00c6d503          	lhu	a0,12(a3)
100002c6:	0086d583          	lhu	a1,8(a3)
100002ca:	15fd                	addi	a1,a1,-1
100002cc:	00150313          	addi	t1,a0,1
100002d0:	0065f5b3          	and	a1,a1,t1
100002d4:	05c2                	slli	a1,a1,0x10
100002d6:	81c1                	srli	a1,a1,0x10
        if (rx_info->fifo_buf != NULL && nxt_wt != rx_info->rd)
100002d8:	00a6d303          	lhu	t1,10(a3)
100002dc:	fcb30de3          	beq	t1,a1,100002b6 <omw_uart_it_rx_by_base_addr+0x26>
            rx_info->fifo_buf[rx_info->wt] = data;
100002e0:	97aa                	add	a5,a5,a0
        uint8_t data = uart_cfg_addr[OMW_UART_RBR];
100002e2:	00c78023          	sb	a2,0(a5) # beffe000 <__StackTop+0x9effa000>
            rx_info->wt = nxt_wt;
100002e6:	00b69623          	sh	a1,12(a3)
100002ea:	b7f1                	j	100002b6 <omw_uart_it_rx_by_base_addr+0x26>

    omw_uart_it_rx(&uart_it_rx_info[f_idx]);
}
100002ec:	8082                	ret

100002ee <omw_clkcal_delayus>:
#include "omw_clkcal.h"

// omw_clkcal_delayus
void omw_clkcal_delayus(int d){
    unsigned int ts, td, tl;
    tl = d/32; // 32us
100002ee:	41f55793          	srai	a5,a0,0x1f
100002f2:	8bfd                	andi	a5,a5,31
100002f4:	97aa                	add	a5,a5,a0
    if(tl < 2)
        tl = 2;
    // ts, td
    ts = SYS_CTRL->AON_RTC;
100002f6:	40000737          	lui	a4,0x40000
100002fa:	0b072703          	lw	a4,176(a4) # 400000b0 <__StackTop+0x1fffc0b0>
    td = ts + tl;
100002fe:	8795                	srai	a5,a5,0x5
10000300:	4689                	li	a3,2
10000302:	00d7f363          	bgeu	a5,a3,10000308 <omw_clkcal_delayus+0x1a>
10000306:	4789                	li	a5,2
10000308:	97ba                	add	a5,a5,a4
    // delay
    while(1) {
        tl = SYS_CTRL->AON_RTC;
1000030a:	400006b7          	lui	a3,0x40000
1000030e:	0b06a703          	lw	a4,176(a3) # 400000b0 <__StackTop+0x1fffc0b0>
        if(tl >= td)
10000312:	fef76ee3          	bltu	a4,a5,1000030e <omw_clkcal_delayus+0x20>
            break;
    }
}
10000316:	8082                	ret

10000318 <omw_clkcal_reset>:
            break;
    }
}

// omw_clkcal_reset
void omw_clkcal_reset(void){
10000318:	1151                	addi	sp,sp,-12
1000031a:	c406                	sw	ra,8(sp)
1000031c:	c222                	sw	s0,4(sp)
    int t;
    // reset = 1
    t = SYS_CTRL->CLKCAL_CTRL;
1000031e:	40000437          	lui	s0,0x40000
10000322:	07044783          	lbu	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
10000326:	0ff7f793          	andi	a5,a5,255
    t = t | (1<<1);
1000032a:	0027e793          	ori	a5,a5,2
    SYS_CTRL->CLKCAL_CTRL = t;
1000032e:	06f40823          	sb	a5,112(s0)
    // delay 100us
    omw_clkcal_delayus(100);
10000332:	06400513          	li	a0,100
10000336:	3f65                	jal	100002ee <omw_clkcal_delayus>
    // reset = 0
    t = SYS_CTRL->CLKCAL_CTRL;
10000338:	07044783          	lbu	a5,112(s0)
    t = t & (~(1<<1));
    SYS_CTRL->CLKCAL_CTRL = t;
1000033c:	0fd7f793          	andi	a5,a5,253
10000340:	06f40823          	sb	a5,112(s0)
    // delay 100us
    omw_clkcal_delayus(100);
10000344:	06400513          	li	a0,100
10000348:	375d                	jal	100002ee <omw_clkcal_delayus>
}
1000034a:	40a2                	lw	ra,8(sp)
1000034c:	4412                	lw	s0,4(sp)
1000034e:	0131                	addi	sp,sp,12
10000350:	8082                	ret

10000352 <print_string_to_buf>:

#endif

static void print_string_to_buf(uint8_t* uartSndBuf, uint8_t* uartSndBufUseLen, uint8_t* buf, int len)
{
	for(uint8_t i = 0; i < len; i ++)
10000352:	04d05063          	blez	a3,10000392 <print_string_to_buf+0x40>
	{
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000356:	0005c783          	lbu	a5,0(a1)
1000035a:	0c700713          	li	a4,199
1000035e:	02f76a63          	bltu	a4,a5,10000392 <print_string_to_buf+0x40>
	for(uint8_t i = 0; i < len; i ++)
10000362:	4701                	li	a4,0
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
10000364:	0c700313          	li	t1,199
		{
			return;
		}
		*(uartSndBuf + *uartSndBufUseLen) = buf[i];
10000368:	00e602b3          	add	t0,a2,a4
1000036c:	0002c283          	lbu	t0,0(t0)
10000370:	97aa                	add	a5,a5,a0
10000372:	00578023          	sb	t0,0(a5)

		*uartSndBufUseLen = *uartSndBufUseLen+1;
10000376:	0005c783          	lbu	a5,0(a1)
1000037a:	0785                	addi	a5,a5,1
1000037c:	0ff7f793          	andi	a5,a5,255
10000380:	00f58023          	sb	a5,0(a1)
	for(uint8_t i = 0; i < len; i ++)
10000384:	0705                	addi	a4,a4,1
10000386:	0ff77713          	andi	a4,a4,255
1000038a:	00d75463          	bge	a4,a3,10000392 <print_string_to_buf+0x40>
		if(*uartSndBufUseLen >= DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE)
1000038e:	fcf37de3          	bgeu	t1,a5,10000368 <print_string_to_buf+0x16>
	}
}
10000392:	8082                	ret

10000394 <omw_dbg_print_string_raw>:

void omw_dbg_print_string_raw(const char *format, va_list vaArgP)
{
10000394:	f0410113          	addi	sp,sp,-252
10000398:	dd86                	sw	ra,248(sp)
1000039a:	dba2                	sw	s0,244(sp)
1000039c:	d9a6                	sw	s1,240(sp)
1000039e:	84aa                	mv	s1,a0
100003a0:	c02e                	sw	a1,0(sp)
    char *pcStr, pcBuf[16], cFill;
    char HexFormat = 0;
    static const char* const g_pcHex1 = "0123456789abcdef";
    static const char* const g_pcHex2 = "0123456789ABCDEF";
    uint8_t uart_tx_buff[DEBUG_STRING_LOG_SINGLE_LINE_MAX_SIZE];
    uint8_t uart_tx_local_ptr = 0;
100003a2:	000109a3          	sb	zero,19(sp)
    char HexFormat = 0;
100003a6:	c202                	sw	zero,4(sp)
        {}

        // Write this portion of the string.
        if(ulIdx>0)
        {
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
100003a8:	8626                	mv	a2,s1
100003aa:	acb5                	j	10000626 <omw_dbg_print_string_raw+0x292>
100003ac:	84a2                	mv	s1,s0
100003ae:	a439                	j	100005bc <omw_dbg_print_string_raw+0x228>
                case '6':
                case '7':
                case '8':
                case '9':
                {
                    if((format[-1] == '0') && (ulCount == 0))
100003b0:	00a70b63          	beq	a4,a0,100003c6 <omw_dbg_print_string_raw+0x32>
                    {
                        cFill = '0';
                    }

                    ulCount *= 10;
100003b4:	00241793          	slli	a5,s0,0x2
100003b8:	943e                	add	s0,s0,a5
100003ba:	0406                	slli	s0,s0,0x1
100003bc:	fd040413          	addi	s0,s0,-48
                    ulCount += format[-1] - '0';
100003c0:	943a                	add	s0,s0,a4
           switch(*format++)
100003c2:	8626                	mv	a2,s1
100003c4:	ac11                	j	100005d8 <omw_dbg_print_string_raw+0x244>
                    if((format[-1] == '0') && (ulCount == 0))
100003c6:	f47d                	bnez	s0,100003b4 <omw_dbg_print_string_raw+0x20>
                        cFill = '0';
100003c8:	833a                	mv	t1,a4
100003ca:	b7ed                	j	100003b4 <omw_dbg_print_string_raw+0x20>
                    goto again;
                }

                case 'c':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
100003cc:	4782                	lw	a5,0(sp)
100003ce:	00478413          	addi	s0,a5,4
100003d2:	439c                	lw	a5,0(a5)
100003d4:	d7be                	sw	a5,236(sp)
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)&ulValue, 1);
100003d6:	4685                	li	a3,1
100003d8:	11f0                	addi	a2,sp,236
100003da:	01310593          	addi	a1,sp,19
100003de:	0848                	addi	a0,sp,20
100003e0:	3f8d                	jal	10000352 <print_string_to_buf>
                    ulValue = va_arg(vaArgP, unsigned long);
100003e2:	c022                	sw	s0,0(sp)
                    break;
100003e4:	b7d1                	j	100003a8 <omw_dbg_print_string_raw+0x14>
                }

                case 'd':
                case 'z':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
100003e6:	4782                	lw	a5,0(sp)
100003e8:	00478713          	addi	a4,a5,4
100003ec:	439c                	lw	a5,0(a5)
                    ulPos = 0;

                    if((long)ulValue < 0)
100003ee:	0007c763          	bltz	a5,100003fc <omw_dbg_print_string_raw+0x68>
                    ulValue = va_arg(vaArgP, unsigned long);
100003f2:	d7be                	sw	a5,236(sp)
100003f4:	c03a                	sw	a4,0(sp)
                        ulValue = -(long)ulValue;
                        ulNeg = 1;
                    }
                    else
                    {
                        ulNeg = 0;
100003f6:	4681                	li	a3,0
                    }

                    ulBase = 10;
100003f8:	4729                	li	a4,10
100003fa:	a049                	j	1000047c <omw_dbg_print_string_raw+0xe8>
                        ulValue = -(long)ulValue;
100003fc:	40f007b3          	neg	a5,a5
10000400:	d7be                	sw	a5,236(sp)
                    ulValue = va_arg(vaArgP, unsigned long);
10000402:	c03a                	sw	a4,0(sp)
                        ulNeg = 1;
10000404:	4685                	li	a3,1
                    ulBase = 10;
10000406:	4729                	li	a4,10
10000408:	a895                	j	1000047c <omw_dbg_print_string_raw+0xe8>
                    goto convert;
                }

                case 's':
                {
                    pcStr = va_arg(vaArgP, char *);
1000040a:	4782                	lw	a5,0(sp)
1000040c:	00478713          	addi	a4,a5,4
10000410:	c63a                	sw	a4,12(sp)
10000412:	4390                	lw	a2,0(a5)

                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000414:	00064783          	lbu	a5,0(a2)
10000418:	cba1                	beqz	a5,10000468 <omw_dbg_print_string_raw+0xd4>
1000041a:	4781                	li	a5,0
1000041c:	0785                	addi	a5,a5,1
1000041e:	00f60733          	add	a4,a2,a5
10000422:	00074703          	lbu	a4,0(a4)
10000426:	fb7d                	bnez	a4,1000041c <omw_dbg_print_string_raw+0x88>
10000428:	c43e                	sw	a5,8(sp)
                    {}

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcStr, ulIdx);
1000042a:	46a2                	lw	a3,8(sp)
1000042c:	01310593          	addi	a1,sp,19
10000430:	0848                	addi	a0,sp,20
10000432:	3705                	jal	10000352 <print_string_to_buf>
                    pcStr = va_arg(vaArgP, char *);
10000434:	4732                	lw	a4,12(sp)
10000436:	c03a                	sw	a4,0(sp)

                    if(ulCount > ulIdx)
10000438:	47a2                	lw	a5,8(sp)
1000043a:	f687f7e3          	bgeu	a5,s0,100003a8 <omw_dbg_print_string_raw+0x14>
                    {
                        ulCount -= ulIdx;
1000043e:	fff40793          	addi	a5,s0,-1
                        while(ulCount--)
10000442:	4722                	lw	a4,8(sp)
10000444:	40e78433          	sub	s0,a5,a4
                        {
                            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)" ", 1);
10000448:	4685                	li	a3,1
1000044a:	100017b7          	lui	a5,0x10001
1000044e:	c3078613          	addi	a2,a5,-976 # 10000c30 <sys_entry+0x48>
10000452:	01310593          	addi	a1,sp,19
10000456:	0848                	addi	a0,sp,20
10000458:	3ded                	jal	10000352 <print_string_to_buf>
                        while(ulCount--)
1000045a:	147d                	addi	s0,s0,-1
1000045c:	57fd                	li	a5,-1
1000045e:	fef415e3          	bne	s0,a5,10000448 <omw_dbg_print_string_raw+0xb4>
                    pcStr = va_arg(vaArgP, char *);
10000462:	47b2                	lw	a5,12(sp)
10000464:	c03e                	sw	a5,0(sp)
10000466:	b789                	j	100003a8 <omw_dbg_print_string_raw+0x14>
                    for(ulIdx = 0; pcStr[ulIdx] != '\0'; ulIdx++)
10000468:	c402                	sw	zero,8(sp)
1000046a:	b7c1                	j	1000042a <omw_dbg_print_string_raw+0x96>
                    break;
                }

                case 'u':
                {
                    ulValue = va_arg(vaArgP, unsigned long);
1000046c:	4702                	lw	a4,0(sp)
1000046e:	431c                	lw	a5,0(a4)
10000470:	d7be                	sw	a5,236(sp)
10000472:	00470793          	addi	a5,a4,4
10000476:	c03e                	sw	a5,0(sp)
                    ulPos = 0;
                    ulBase = 10;
                    ulNeg = 0;
10000478:	4681                	li	a3,0
                    ulBase = 10;
1000047a:	4729                	li	a4,10
                    ulNeg = 0;
                     HexFormat='x';

        convert:
                    for(ulIdx = 1;
                        (((ulIdx * ulBase) <= ulValue) &&
1000047c:	55be                	lw	a1,236(sp)
                    for(ulIdx = 1;
1000047e:	06e5e263          	bltu	a1,a4,100004e2 <omw_dbg_print_string_raw+0x14e>
                        (((ulIdx * ulBase) <= ulValue) &&
10000482:	863a                	mv	a2,a4
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
                        ulIdx *= ulBase, ulCount--)
10000484:	147d                	addi	s0,s0,-1
                        (((ulIdx * ulBase) <= ulValue) &&
10000486:	87b2                	mv	a5,a2
10000488:	02e60633          	mul	a2,a2,a4
                    for(ulIdx = 1;
1000048c:	00c5e663          	bltu	a1,a2,10000498 <omw_dbg_print_string_raw+0x104>
                         (((ulIdx * ulBase) / ulBase) == ulIdx));
10000490:	02e65533          	divu	a0,a2,a4
                        (((ulIdx * ulBase) <= ulValue) &&
10000494:	fef508e3          	beq	a0,a5,10000484 <omw_dbg_print_string_raw+0xf0>
                    {
                    }

                    if(ulNeg)
10000498:	04068c63          	beqz	a3,100004f0 <omw_dbg_print_string_raw+0x15c>
                    {
                        ulCount--;
1000049c:	fff40613          	addi	a2,s0,-1
                    }

                    if(ulNeg && (cFill == '0'))
100004a0:	03000513          	li	a0,48
100004a4:	04a30163          	beq	t1,a0,100004e6 <omw_dbg_print_string_raw+0x152>
                    {
                        pcBuf[ulPos++] = '-';
                        ulNeg = 0;
                    }

                    if((ulCount > 1) && (ulCount < 16))
100004a8:	ffd40293          	addi	t0,s0,-3
100004ac:	4535                	li	a0,13
100004ae:	08557d63          	bgeu	a0,t0,10000548 <omw_dbg_print_string_raw+0x1b4>
100004b2:	4601                	li	a2,0
100004b4:	a0a5                	j	1000051c <omw_dbg_print_string_raw+0x188>
                    ulValue = va_arg(vaArgP, unsigned long);
100004b6:	4682                	lw	a3,0(sp)
100004b8:	429c                	lw	a5,0(a3)
100004ba:	d7be                	sw	a5,236(sp)
100004bc:	00468793          	addi	a5,a3,4
100004c0:	c03e                	sw	a5,0(sp)
                    HexFormat='X';
100004c2:	c23a                	sw	a4,4(sp)
                    ulNeg = 0;
100004c4:	4681                	li	a3,0
                    ulBase = 16;
100004c6:	4741                	li	a4,16
                    goto convert;
100004c8:	bf55                	j	1000047c <omw_dbg_print_string_raw+0xe8>
                    ulValue = va_arg(vaArgP, unsigned long);
100004ca:	4702                	lw	a4,0(sp)
100004cc:	431c                	lw	a5,0(a4)
100004ce:	d7be                	sw	a5,236(sp)
100004d0:	00470793          	addi	a5,a4,4
100004d4:	c03e                	sw	a5,0(sp)
                     HexFormat='x';
100004d6:	07800793          	li	a5,120
100004da:	c23e                	sw	a5,4(sp)
                    ulNeg = 0;
100004dc:	4681                	li	a3,0
                    ulBase = 16;
100004de:	4741                	li	a4,16
100004e0:	bf71                	j	1000047c <omw_dbg_print_string_raw+0xe8>
                    for(ulIdx = 1;
100004e2:	4785                	li	a5,1
100004e4:	bf55                	j	10000498 <omw_dbg_print_string_raw+0x104>
                        pcBuf[ulPos++] = '-';
100004e6:	02d00513          	li	a0,45
100004ea:	0ca10e23          	sb	a0,220(sp)
                        ulCount--;
100004ee:	8432                	mv	s0,a2
                    if((ulCount > 1) && (ulCount < 16))
100004f0:	ffe40613          	addi	a2,s0,-2
100004f4:	4535                	li	a0,13
100004f6:	02c56b63          	bltu	a0,a2,1000052c <omw_dbg_print_string_raw+0x198>
100004fa:	4281                	li	t0,0
                    {
                        for(ulCount--; ulCount; ulCount--)
100004fc:	09f0                	addi	a2,sp,220
100004fe:	9636                	add	a2,a2,a3
10000500:	0db10513          	addi	a0,sp,219
10000504:	9536                	add	a0,a0,a3
10000506:	9522                	add	a0,a0,s0
                        {
                            pcBuf[ulPos++] = cFill;
10000508:	00660023          	sb	t1,0(a2)
                        for(ulCount--; ulCount; ulCount--)
1000050c:	0605                	addi	a2,a2,1
1000050e:	fec51de3          	bne	a0,a2,10000508 <omw_dbg_print_string_raw+0x174>
10000512:	96a2                	add	a3,a3,s0
                            pcBuf[ulPos++] = cFill;
10000514:	fff68613          	addi	a2,a3,-1
                        }
                    }

                    if(ulNeg)
10000518:	02028c63          	beqz	t0,10000550 <omw_dbg_print_string_raw+0x1bc>
                    {
                        pcBuf[ulPos++] = '-';
1000051c:	00160693          	addi	a3,a2,1
10000520:	1988                	addi	a0,sp,240
10000522:	962a                	add	a2,a2,a0
10000524:	02d00513          	li	a0,45
10000528:	fea60623          	sb	a0,-20(a2)
                    }

                    for(; ulIdx; ulIdx /= ulBase)
1000052c:	c3ad                	beqz	a5,1000058e <omw_dbg_print_string_raw+0x1fa>
1000052e:	0685                	addi	a3,a3,1
                    {
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000530:	07800513          	li	a0,120
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
10000534:	10001337          	lui	t1,0x10001
10000538:	c4830313          	addi	t1,t1,-952 # 10000c48 <sys_entry+0x60>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1000053c:	100012b7          	lui	t0,0x10001
10000540:	c3428293          	addi	t0,t0,-972 # 10000c34 <sys_entry+0x4c>
10000544:	4392                	lw	t2,4(sp)
10000546:	a815                	j	1000057a <omw_dbg_print_string_raw+0x1e6>
                    if((ulCount > 1) && (ulCount < 16))
10000548:	82b6                	mv	t0,a3
                        ulCount--;
1000054a:	8432                	mv	s0,a2
                    if((ulCount > 1) && (ulCount < 16))
1000054c:	4681                	li	a3,0
1000054e:	b77d                	j	100004fc <omw_dbg_print_string_raw+0x168>
                            pcBuf[ulPos++] = cFill;
10000550:	86b2                	mv	a3,a2
10000552:	bfe9                	j	1000052c <omw_dbg_print_string_raw+0x198>
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
10000554:	02f5d633          	divu	a2,a1,a5
10000558:	02e67633          	remu	a2,a2,a4
1000055c:	9616                	add	a2,a2,t0
1000055e:	00064403          	lbu	s0,0(a2)
10000562:	09f0                	addi	a2,sp,220
10000564:	9636                	add	a2,a2,a3
10000566:	fe860fa3          	sb	s0,-1(a2)
                    for(; ulIdx; ulIdx /= ulBase)
1000056a:	02e7d433          	divu	s0,a5,a4
1000056e:	00168613          	addi	a2,a3,1
10000572:	00e7ee63          	bltu	a5,a4,1000058e <omw_dbg_print_string_raw+0x1fa>
10000576:	86b2                	mv	a3,a2
10000578:	87a2                	mv	a5,s0
                        if(HexFormat=='x')  pcBuf[ulPos++] = g_pcHex1[(ulValue / ulIdx) % ulBase];//x
1000057a:	fca38de3          	beq	t2,a0,10000554 <omw_dbg_print_string_raw+0x1c0>
                        else    pcBuf[ulPos++] = g_pcHex2[(ulValue / ulIdx) % ulBase];//X
1000057e:	02f5d633          	divu	a2,a1,a5
10000582:	02e67633          	remu	a2,a2,a4
10000586:	961a                	add	a2,a2,t1
10000588:	00064403          	lbu	s0,0(a2)
1000058c:	bfd9                	j	10000562 <omw_dbg_print_string_raw+0x1ce>
                    }

                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)pcBuf, ulPos);
1000058e:	09f0                	addi	a2,sp,220
10000590:	01310593          	addi	a1,sp,19
10000594:	0848                	addi	a0,sp,20
10000596:	3b75                	jal	10000352 <print_string_to_buf>
                    break;
10000598:	bd01                	j	100003a8 <omw_dbg_print_string_raw+0x14>
                }

                case '%':
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format - 1, 1);
1000059a:	4685                	li	a3,1
1000059c:	01310593          	addi	a1,sp,19
100005a0:	0848                	addi	a0,sp,20
100005a2:	3b45                	jal	10000352 <print_string_to_buf>
                    break;
100005a4:	b511                	j	100003a8 <omw_dbg_print_string_raw+0x14>
                    goto again;
                }

                default:
                {
                    print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)"ERROR", 5);
100005a6:	4695                	li	a3,5
100005a8:	10001637          	lui	a2,0x10001
100005ac:	c5c60613          	addi	a2,a2,-932 # 10000c5c <sys_entry+0x74>
100005b0:	01310593          	addi	a1,sp,19
100005b4:	0848                	addi	a0,sp,20
100005b6:	3b71                	jal	10000352 <print_string_to_buf>
                    break;
100005b8:	bbc5                	j	100003a8 <omw_dbg_print_string_raw+0x14>
100005ba:	84b2                	mv	s1,a2
100005bc:	8426                	mv	s0,s1
            format++;
100005be:	00140613          	addi	a2,s0,1
            cFill = ' ';
100005c2:	02000313          	li	t1,32
            ulCount = 0;
100005c6:	4401                	li	s0,0
100005c8:	05500693          	li	a3,85
100005cc:	100017b7          	lui	a5,0x10001
100005d0:	c6478593          	addi	a1,a5,-924 # 10000c64 <sys_entry+0x7c>
                    if((format[-1] == '0') && (ulCount == 0))
100005d4:	03000513          	li	a0,48
           switch(*format++)
100005d8:	00160493          	addi	s1,a2,1
100005dc:	00064703          	lbu	a4,0(a2)
100005e0:	fdb70793          	addi	a5,a4,-37
100005e4:	0ff7f293          	andi	t0,a5,255
100005e8:	fa56efe3          	bltu	a3,t0,100005a6 <omw_dbg_print_string_raw+0x212>
100005ec:	00229793          	slli	a5,t0,0x2
100005f0:	97ae                	add	a5,a5,a1
100005f2:	439c                	lw	a5,0(a5)
100005f4:	8782                	jr	a5
        }//if
    }//while

    // Send packet
#if defined(DEBUG_STRING_NO_PROTOCOL) || defined(FUNCTION_CONTROL_DEBUG_PRINTF_ONLY_ENABLE)
    omw_uart_send(OMW_LOG_UART, uart_tx_buff, uart_tx_local_ptr);
100005f6:	01314603          	lbu	a2,19(sp)
100005fa:	084c                	addi	a1,sp,20
100005fc:	41001537          	lui	a0,0x41001
10000600:	398d                	jal	10000272 <omw_uart_send>
#else
    omw_dbg_uart_protocol(DEBUG_PROTOCL_TYPE_STRING, uart_tx_buff, uart_tx_local_ptr, NULL, 0);
#endif
}
10000602:	50ee                	lw	ra,248(sp)
10000604:	545e                	lw	s0,244(sp)
10000606:	54ce                	lw	s1,240(sp)
10000608:	0fc10113          	addi	sp,sp,252
1000060c:	8082                	ret
        if(ulIdx>0)
1000060e:	dac5                	beqz	a3,100005be <omw_dbg_print_string_raw+0x22a>
            print_string_to_buf(uart_tx_buff, &uart_tx_local_ptr, (uint8_t*)format, ulIdx);
10000610:	01310593          	addi	a1,sp,19
10000614:	0848                	addi	a0,sp,20
10000616:	3b35                	jal	10000352 <print_string_to_buf>
        if(*format == '%')
10000618:	00044703          	lbu	a4,0(s0)
1000061c:	02500793          	li	a5,37
10000620:	d8f706e3          	beq	a4,a5,100003ac <omw_dbg_print_string_raw+0x18>
    char HexFormat = 0;
10000624:	8622                	mv	a2,s0
    while(*format)
10000626:	00064783          	lbu	a5,0(a2)
1000062a:	d7f1                	beqz	a5,100005f6 <omw_dbg_print_string_raw+0x262>
        for(ulIdx = 0; (format[ulIdx] != '%') && (format[ulIdx] != '\0');ulIdx++)
1000062c:	02500713          	li	a4,37
10000630:	f8e785e3          	beq	a5,a4,100005ba <omw_dbg_print_string_raw+0x226>
10000634:	00160793          	addi	a5,a2,1
10000638:	4681                	li	a3,0
1000063a:	02500593          	li	a1,37
1000063e:	0685                	addi	a3,a3,1
10000640:	843e                	mv	s0,a5
10000642:	0007c703          	lbu	a4,0(a5)
10000646:	fcb704e3          	beq	a4,a1,1000060e <omw_dbg_print_string_raw+0x27a>
1000064a:	0785                	addi	a5,a5,1
1000064c:	fb6d                	bnez	a4,1000063e <omw_dbg_print_string_raw+0x2aa>
        if(ulIdx>0)
1000064e:	fc068be3          	beqz	a3,10000624 <omw_dbg_print_string_raw+0x290>
10000652:	bf7d                	j	10000610 <omw_dbg_print_string_raw+0x27c>

10000654 <omw_dbg_init>:

void omw_dbg_init(void)
{
10000654:	1151                	addi	sp,sp,-12
10000656:	c406                	sw	ra,8(sp)
    //de-init uart gpio
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, 0);
10000658:	4581                	li	a1,0
1000065a:	4551                	li	a0,20
1000065c:	346d                	jal	10000106 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, 0);
1000065e:	4581                	li	a1,0
10000660:	4555                	li	a0,21
10000662:	3455                	jal	10000106 <omw_gpio_set_func>

    omw_uart_init(OMW_LOG_UART, OMW_LOG_UART_BAUDRATE, 0);
10000664:	4601                	li	a2,0
10000666:	65f1                	lui	a1,0x1c
10000668:	20058593          	addi	a1,a1,512 # 1c200 <rom_func_end_check_val+0x1259c>
1000066c:	41001537          	lui	a0,0x41001
10000670:	3e35                	jal	100001ac <omw_uart_init>
    omw_gpio_set_func(OMW_LOG_UART_RX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_RX_FUNC));
10000672:	45e9                	li	a1,26
10000674:	4551                	li	a0,20
10000676:	3c41                	jal	10000106 <omw_gpio_set_func>
    omw_gpio_set_func(OMW_LOG_UART_TX_PIN, OMW_GPIO_CFG_VAL(OMW_GPIO_DRIVE_STRENTH3, OMW_LOG_UART_TX_FUNC));
10000678:	45e9                	li	a1,26
1000067a:	4555                	li	a0,21
1000067c:	3469                	jal	10000106 <omw_gpio_set_func>
}
1000067e:	40a2                	lw	ra,8(sp)
10000680:	0131                	addi	sp,sp,12
10000682:	8082                	ret

10000684 <strlen>:

size_t strlen(const char * str)
{
    int c = 0;

    while(str[c++] != '\0');
10000684:	4781                	li	a5,0
10000686:	86be                	mv	a3,a5
10000688:	0785                	addi	a5,a5,1
1000068a:	00f50733          	add	a4,a0,a5
1000068e:	fff74703          	lbu	a4,-1(a4)
10000692:	fb75                	bnez	a4,10000686 <strlen+0x2>

    return (c - 1);
}
10000694:	8536                	mv	a0,a3
10000696:	8082                	ret

10000698 <puts>:

    return 0;
}

int puts(const char * str)
{
10000698:	1151                	addi	sp,sp,-12
1000069a:	c406                	sw	ra,8(sp)
1000069c:	c222                	sw	s0,4(sp)
1000069e:	842a                	mv	s0,a0
	omw_uart_send(OMW_LOG_UART, (void *)str, strlen(str));
100006a0:	37d5                	jal	10000684 <strlen>
100006a2:	862a                	mv	a2,a0
100006a4:	85a2                	mv	a1,s0
100006a6:	41001537          	lui	a0,0x41001
100006aa:	36e1                	jal	10000272 <omw_uart_send>
    omw_uart_send(OMW_LOG_UART, "\n", 1);
100006ac:	4605                	li	a2,1
100006ae:	100015b7          	lui	a1,0x10001
100006b2:	dbc58593          	addi	a1,a1,-580 # 10000dbc <sys_entry+0x1d4>
100006b6:	41001537          	lui	a0,0x41001
100006ba:	3e65                	jal	10000272 <omw_uart_send>

    return 0;
}
100006bc:	4501                	li	a0,0
100006be:	40a2                	lw	ra,8(sp)
100006c0:	4412                	lw	s0,4(sp)
100006c2:	0131                	addi	sp,sp,12
100006c4:	8082                	ret

100006c6 <printf>:

int printf(const char *format, ...)
{
100006c6:	fdc10113          	addi	sp,sp,-36
100006ca:	c606                	sw	ra,12(sp)
100006cc:	c82e                	sw	a1,16(sp)
100006ce:	ca32                	sw	a2,20(sp)
100006d0:	cc36                	sw	a3,24(sp)
100006d2:	ce3a                	sw	a4,28(sp)
100006d4:	d03e                	sw	a5,32(sp)
	va_list ap;

	va_start(ap, format);
100006d6:	080c                	addi	a1,sp,16
100006d8:	c02e                	sw	a1,0(sp)

    omw_dbg_print_string_raw(format, ap);
100006da:	396d                	jal	10000394 <omw_dbg_print_string_raw>

    va_end(ap);

    return 0;
}
100006dc:	4501                	li	a0,0
100006de:	40b2                	lw	ra,12(sp)
100006e0:	02410113          	addi	sp,sp,36
100006e4:	8082                	ret

100006e6 <ram_init>:
//     SystemCoreClock = SYSTEM_CLOCK;
// }

void ram_init(void)
{
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
100006e6:	10001737          	lui	a4,0x10001
100006ea:	dc070713          	addi	a4,a4,-576 # 10000dc0 <__copy_table_start__>
100006ee:	100017b7          	lui	a5,0x10001
100006f2:	dcc78793          	addi	a5,a5,-564 # 10000dcc <__copy_table_end__>
100006f6:	10001637          	lui	a2,0x10001
100006fa:	dc060613          	addi	a2,a2,-576 # 10000dc0 <__copy_table_start__>
100006fe:	10001537          	lui	a0,0x10001
10000702:	dcc50513          	addi	a0,a0,-564 # 10000dcc <__copy_table_end__>
10000706:	04f76a63          	bltu	a4,a5,1000075a <ram_init+0x74>
        {
            pTable->dest[i] = pTable->src[i];
        }
    }

    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
1000070a:	10001737          	lui	a4,0x10001
1000070e:	dcc70713          	addi	a4,a4,-564 # 10000dcc <__copy_table_end__>
10000712:	100017b7          	lui	a5,0x10001
10000716:	dd478793          	addi	a5,a5,-556 # 10000dd4 <__etext>
1000071a:	06f77563          	bgeu	a4,a5,10000784 <ram_init+0x9e>
1000071e:	100016b7          	lui	a3,0x10001
10000722:	dcc68793          	addi	a5,a3,-564 # 10000dcc <__copy_table_end__>
10000726:	100015b7          	lui	a1,0x10001
1000072a:	dd358593          	addi	a1,a1,-557 # 10000dd3 <__copy_table_end__+0x7>
1000072e:	8d9d                	sub	a1,a1,a5
10000730:	99e1                	andi	a1,a1,-8
10000732:	05a1                	addi	a1,a1,8
10000734:	95be                	add	a1,a1,a5
10000736:	dcc68693          	addi	a3,a3,-564
1000073a:	a089                	j	1000077c <ram_init+0x96>
            pTable->dest[i] = pTable->src[i];
1000073c:	00279593          	slli	a1,a5,0x2
10000740:	4214                	lw	a3,0(a2)
10000742:	96ae                	add	a3,a3,a1
10000744:	4294                	lw	a3,0(a3)
10000746:	4258                	lw	a4,4(a2)
10000748:	972e                	add	a4,a4,a1
1000074a:	c314                	sw	a3,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1000074c:	0785                	addi	a5,a5,1
1000074e:	4618                	lw	a4,8(a2)
10000750:	fee7e6e3          	bltu	a5,a4,1000073c <ram_init+0x56>
    for (__copy_table_t const* pTable = &__copy_table_start__; pTable < &__copy_table_end__; ++pTable)
10000754:	0631                	addi	a2,a2,12
10000756:	faa67ae3          	bgeu	a2,a0,1000070a <ram_init+0x24>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1000075a:	4618                	lw	a4,8(a2)
1000075c:	4781                	li	a5,0
1000075e:	ff79                	bnez	a4,1000073c <ram_init+0x56>
10000760:	bfd5                	j	10000754 <ram_init+0x6e>
    {
        for(uint32_t i=0u; i<pTable->wlen; ++i)
        {
            pTable->dest[i] = 0u;
10000762:	4298                	lw	a4,0(a3)
10000764:	00279613          	slli	a2,a5,0x2
10000768:	9732                	add	a4,a4,a2
1000076a:	00072023          	sw	zero,0(a4)
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1000076e:	0785                	addi	a5,a5,1
10000770:	42d8                	lw	a4,4(a3)
10000772:	fee7e8e3          	bltu	a5,a4,10000762 <ram_init+0x7c>
    for (__zero_table_t const* pTable = &__zero_table_start__; pTable < &__zero_table_end__; ++pTable)
10000776:	06a1                	addi	a3,a3,8
10000778:	00d58663          	beq	a1,a3,10000784 <ram_init+0x9e>
        for(uint32_t i=0u; i<pTable->wlen; ++i)
1000077c:	42d8                	lw	a4,4(a3)
1000077e:	4781                	li	a5,0
10000780:	f36d                	bnez	a4,10000762 <ram_init+0x7c>
10000782:	bfd5                	j	10000776 <ram_init+0x90>
    #endif
    // for (uint32_t * ppp = __StackLimit; ppp < __StackTop; ppp++)
    // {
    //     ppp[0] = 0xF1E2D3C4;
    // }
}
10000784:	8082                	ret

10000786 <SystemInit>:
void force_sleep_wakeup_check();
#endif

void SystemInit (void)
{
    EN_RTC();
10000786:	400807b7          	lui	a5,0x40080
1000078a:	4705                	li	a4,1
1000078c:	cbb8                	sw	a4,80(a5)

    REG_WRT(0x42000100, 0x1701);  //enable BB us tick
1000078e:	42000737          	lui	a4,0x42000
10000792:	6785                	lui	a5,0x1
10000794:	70178793          	addi	a5,a5,1793 # 1701 <bt_buf_check_allow_sleep+0x23>
10000798:	10f72023          	sw	a5,256(a4) # 42000100 <__StackTop+0x21ffc100>
    #endif

    (void)omw_sleep_clr_wkup_rec();
	#endif

    *(volatile int *)(0x40000024) |= ((2 << 8) | (2 << 4));   //switch cpu clk to xtal@24M
1000079c:	400007b7          	lui	a5,0x40000
100007a0:	53d8                	lw	a4,36(a5)
100007a2:	22076713          	ori	a4,a4,544
100007a6:	d3d8                	sw	a4,36(a5)

    REG_WRT_BITS(0x40000024, 17, 16, 1);
100007a8:	53d8                	lw	a4,36(a5)
100007aa:	fffd06b7          	lui	a3,0xfffd0
100007ae:	16fd                	addi	a3,a3,-1
100007b0:	8f75                	and	a4,a4,a3
100007b2:	66c1                	lui	a3,0x10
100007b4:	8f55                	or	a4,a4,a3
100007b6:	d3d8                	sw	a4,36(a5)
    // SYS_CTRL->SYS_CLKSEL = 0x0a3b;
    // SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL = 2;

    #ifndef OMW_EN_WDG
    // wdt_en=0
    SYS_CTRL->WDT_CFG = 0x00;
100007b8:	10078223          	sb	zero,260(a5) # 40000104 <__StackTop+0x1fffc104>
    // *(volatile int *)(0x40000024) = t;

    #ifdef OMW_EN_DEEP_SLEEP
    unused_gpio_mask_parse_and_set(OMW_UNUSED_GPIO_MASK);
    #endif
}
100007bc:	8082                	ret

100007be <delay_us>:

#ifdef OMW_EN_DEEP_SLEEP
__RAM_CODE_SECTION
#endif
void delay_us(uint32_t us)
{
100007be:	1171                	addi	sp,sp,-4
    volatile uint32_t cur_us = REG_RD(0x42000104);
100007c0:	420007b7          	lui	a5,0x42000
100007c4:	1047a783          	lw	a5,260(a5) # 42000104 <__StackTop+0x21ffc104>
100007c8:	c03e                	sw	a5,0(sp)
    while(REG_RD(0x42000104) - cur_us < us);
100007ca:	420006b7          	lui	a3,0x42000
100007ce:	1046a783          	lw	a5,260(a3) # 42000104 <__StackTop+0x21ffc104>
100007d2:	4702                	lw	a4,0(sp)
100007d4:	8f99                	sub	a5,a5,a4
100007d6:	fea7ece3          	bltu	a5,a0,100007ce <delay_us+0x10>
100007da:	0111                	addi	sp,sp,4
100007dc:	8082                	ret

100007de <UART1_Handler>:
    #endif
}
#endif

ATTRIBUTE_ISR void UART1_Handler(void)
{
100007de:	fd810113          	addi	sp,sp,-40
100007e2:	d206                	sw	ra,36(sp)
100007e4:	d016                	sw	t0,32(sp)
100007e6:	ce1a                	sw	t1,28(sp)
100007e8:	cc1e                	sw	t2,24(sp)
100007ea:	ca2a                	sw	a0,20(sp)
100007ec:	c82e                	sw	a1,16(sp)
100007ee:	c632                	sw	a2,12(sp)
100007f0:	c436                	sw	a3,8(sp)
100007f2:	c23a                	sw	a4,4(sp)
100007f4:	c03e                	sw	a5,0(sp)
    omw_uart_it_rx_by_base_addr(OMW_UART1);
100007f6:	41002537          	lui	a0,0x41002
100007fa:	3c59                	jal	10000290 <omw_uart_it_rx_by_base_addr>
}
100007fc:	5092                	lw	ra,36(sp)
100007fe:	5282                	lw	t0,32(sp)
10000800:	4372                	lw	t1,28(sp)
10000802:	43e2                	lw	t2,24(sp)
10000804:	4552                	lw	a0,20(sp)
10000806:	45c2                	lw	a1,16(sp)
10000808:	4632                	lw	a2,12(sp)
1000080a:	46a2                	lw	a3,8(sp)
1000080c:	4712                	lw	a4,4(sp)
1000080e:	4782                	lw	a5,0(sp)
10000810:	02810113          	addi	sp,sp,40
10000814:	30200073          	mret

10000818 <RTC_Handler>:

#if defined(OMW_BLE_HOST_V0) || defined(OMW_BLE_HOST_V1) || defined(OMW_BLE_HOST_V2) || defined(OMW_BLE_HOST_OTHER) || defined(OMW_CLTR_SLEEP_TEST)
ATTRIBUTE_ISR void RTC_Handler(void)
{
10000818:	fd810113          	addi	sp,sp,-40
1000081c:	d206                	sw	ra,36(sp)
1000081e:	d016                	sw	t0,32(sp)
10000820:	ce1a                	sw	t1,28(sp)
10000822:	cc1e                	sw	t2,24(sp)
10000824:	ca2a                	sw	a0,20(sp)
10000826:	c82e                	sw	a1,16(sp)
10000828:	c632                	sw	a2,12(sp)
1000082a:	c436                	sw	a3,8(sp)
1000082c:	c23a                	sw	a4,4(sp)
1000082e:	c03e                	sw	a5,0(sp)
    omw_hw_set_in_irq_flag();

    VTIMER_IRQHandler();
10000830:	2ced                	jal	10000b2a <VTIMER_IRQHandler>

    omw_hw_clr_in_irq_flag();
}
10000832:	5092                	lw	ra,36(sp)
10000834:	5282                	lw	t0,32(sp)
10000836:	4372                	lw	t1,28(sp)
10000838:	43e2                	lw	t2,24(sp)
1000083a:	4552                	lw	a0,20(sp)
1000083c:	45c2                	lw	a1,16(sp)
1000083e:	4632                	lw	a2,12(sp)
10000840:	46a2                	lw	a3,8(sp)
10000842:	4712                	lw	a4,4(sp)
10000844:	4782                	lw	a5,0(sp)
10000846:	02810113          	addi	sp,sp,40
1000084a:	30200073          	mret

1000084e <RTC_GetCurrentSysTime>:
  *            This is a counter that grows since the power up of the system and it never wraps.
 * @return     Current system time.
 */
uint32_t RTC_GetCurrentSysTime(void)
{
    return SYS_CTRL->AON_RTC;
1000084e:	400007b7          	lui	a5,0x40000
10000852:	0b07a503          	lw	a0,176(a5) # 400000b0 <__StackTop+0x1fffc0b0>
}
10000856:	8082                	ret

10000858 <RTC_SetTimerTarget>:
 */
void RTC_SetTimerTarget(uint32_t timeout)
{
    /** Check parameters valid. */

    SYS_CTRL->AON_RTC_TO = timeout;
10000858:	400007b7          	lui	a5,0x40000
1000085c:	0aa7aa23          	sw	a0,180(a5) # 400000b4 <__StackTop+0x1fffc0b4>
}
10000860:	8082                	ret

10000862 <RTC_ITConfig>:
{
    /* Check the parameters */
    assert_param(IS_RTC_IT(RTC_IT));
    assert_param(IS_FUNCTIONAL_STATE(NewState));

    if (NewState != DISABLE)
10000862:	c999                	beqz	a1,10000878 <RTC_ITConfig+0x16>
    {
        /* Enable the selected RTC interrupt */
        SYS_CTRL->AON_RTC_IRQ |= RTC_IT;
10000864:	40000737          	lui	a4,0x40000
10000868:	0b875783          	lhu	a5,184(a4) # 400000b8 <__StackTop+0x1fffc0b8>
1000086c:	07c2                	slli	a5,a5,0x10
1000086e:	83c1                	srli	a5,a5,0x10
10000870:	8d5d                	or	a0,a0,a5
10000872:	0aa71c23          	sh	a0,184(a4)
10000876:	8082                	ret
    }
    else
    {
        /* Disable the selected RTC interrupt */
        SYS_CTRL->AON_RTC_IRQ &= ~RTC_IT;
10000878:	40000737          	lui	a4,0x40000
1000087c:	0b875783          	lhu	a5,184(a4) # 400000b8 <__StackTop+0x1fffc0b8>
10000880:	07c2                	slli	a5,a5,0x10
10000882:	83c1                	srli	a5,a5,0x10
10000884:	fff54513          	not	a0,a0
10000888:	8d7d                	and	a0,a0,a5
1000088a:	0aa71c23          	sh	a0,184(a4)
    }
}
1000088e:	8082                	ret

10000890 <RTC_GetITStatus>:
    /** Check parameter valid. */
    assert_param(IS_RTC_IT_STATUS(RTC_IT));

    ITStatus bitstatus = RESET;

    bitstatus = ((SYS_CTRL->AON_RTC_IRQ) & (RTC_IT == 0))? RESET: SET;
10000890:	400007b7          	lui	a5,0x40000
10000894:	0b87d783          	lhu	a5,184(a5) # 400000b8 <__StackTop+0x1fffc0b8>
10000898:	00153513          	seqz	a0,a0
1000089c:	8d7d                	and	a0,a0,a5
    return bitstatus;
}
1000089e:	00153513          	seqz	a0,a0
100008a2:	8082                	ret

100008a4 <RTC_ClearITPendingBit>:
void RTC_ClearITPendingBit(uint16_t RTC_IT)
{
    /** Check parameter valid. */
    assert_param(IS_RTC_IT_STATUS(RTC_IT));

    SYS_CTRL->AON_RTC_IRQ |= RTC_IT;
100008a4:	40000737          	lui	a4,0x40000
100008a8:	0b875783          	lhu	a5,184(a4) # 400000b8 <__StackTop+0x1fffc0b8>
100008ac:	07c2                	slli	a5,a5,0x10
100008ae:	83c1                	srli	a5,a5,0x10
100008b0:	8fc9                	or	a5,a5,a0
100008b2:	0af71c23          	sh	a5,184(a4)
}
100008b6:	8082                	ret

100008b8 <_timer_refresh_timeout>:
        RTC_SetTimerTarget(timeout);
    }
}

static void _timer_refresh_timeout(void)
{
100008b8:	1151                	addi	sp,sp,-12
100008ba:	c406                	sw	ra,8(sp)
100008bc:	c222                	sw	s0,4(sp)
    return VTIMER_Context.rootNode;
100008be:	200017b7          	lui	a5,0x20001
100008c2:	c407a783          	lw	a5,-960(a5) # 20000c40 <VTIMER_Context>
    VTIMER_HandleType *t = _timer_root();

    if(t)
100008c6:	cf95                	beqz	a5,10000902 <_timer_refresh_timeout+0x4a>
    {
        uint32_t timeout = t->expiryTime;
100008c8:	43c0                	lw	s0,4(a5)
 *         VTIMER* APIs
 * @return absolute current time expressed in system time units.
 */
uint32_t VTIMER_GetCurrentSysTime(void)
{
    return RTC_GetCurrentSysTime();
100008ca:	3751                	jal	1000084e <RTC_GetCurrentSysTime>
    return time0 + time1;
100008cc:	0529                	addi	a0,a0,10
    if(time0 <= time1)
100008ce:	02857063          	bgeu	a0,s0,100008ee <_timer_refresh_timeout+0x36>
    return (time0 - time1) > VTIMER_MAX_VALUE_OVERFLOW;
100008d2:	40a407b3          	sub	a5,s0,a0
        if(_timer_past(timeout, limit))
100008d6:	0007d363          	bgez	a5,100008dc <_timer_refresh_timeout+0x24>
            timeout = limit;
100008da:	842a                	mv	s0,a0
    RTC_ITConfig(RTC_IT_Timeout, isEnable);
100008dc:	4585                	li	a1,1
100008de:	4505                	li	a0,1
100008e0:	3749                	jal	10000862 <RTC_ITConfig>
        RTC_SetTimerTarget(timeout);
100008e2:	8522                	mv	a0,s0
100008e4:	3f95                	jal	10000858 <RTC_SetTimerTarget>
}
100008e6:	40a2                	lw	ra,8(sp)
100008e8:	4412                	lw	s0,4(sp)
100008ea:	0131                	addi	sp,sp,12
100008ec:	8082                	ret
        return (time1 - time0) < VTIMER_MAX_VALUE_OVERFLOW;
100008ee:	40850733          	sub	a4,a0,s0
        if(_timer_past(timeout, limit))
100008f2:	800007b7          	lui	a5,0x80000
100008f6:	ffe7c793          	xori	a5,a5,-2
100008fa:	fee7e1e3          	bltu	a5,a4,100008dc <_timer_refresh_timeout+0x24>
            timeout = limit;
100008fe:	842a                	mv	s0,a0
10000900:	bff1                	j	100008dc <_timer_refresh_timeout+0x24>
    RTC_ITConfig(RTC_IT_Timeout, isEnable);
10000902:	4581                	li	a1,0
10000904:	4505                	li	a0,1
10000906:	3fb1                	jal	10000862 <RTC_ITConfig>
}
10000908:	bff9                	j	100008e6 <_timer_refresh_timeout+0x2e>

1000090a <_timer_remove>:
{
1000090a:	1151                	addi	sp,sp,-12
1000090c:	c406                	sw	ra,8(sp)
1000090e:	c222                	sw	s0,4(sp)
    ATOMIC_SECTION_BEGIN();
10000910:	30047473          	csrrci	s0,mstatus,8
    return VTIMER_Context.rootNode;
10000914:	200017b7          	lui	a5,0x20001
10000918:	c407a783          	lw	a5,-960(a5) # 20000c40 <VTIMER_Context>
    while ((current != NULL) && (current != handle))
1000091c:	c395                	beqz	a5,10000940 <_timer_remove+0x36>
1000091e:	02f50363          	beq	a0,a5,10000944 <_timer_remove+0x3a>
        current = current->next;
10000922:	873e                	mv	a4,a5
10000924:	439c                	lw	a5,0(a5)
    while ((current != NULL) && (current != handle))
10000926:	c791                	beqz	a5,10000932 <_timer_remove+0x28>
10000928:	fef51de3          	bne	a0,a5,10000922 <_timer_remove+0x18>
            prev->next = handle->next;
1000092c:	411c                	lw	a5,0(a0)
1000092e:	c31c                	sw	a5,0(a4)
10000930:	a011                	j	10000934 <_timer_remove+0x2a>
    if(current == handle)
10000932:	dd6d                	beqz	a0,1000092c <_timer_remove+0x22>
    ATOMIC_SECTION_END();
10000934:	30041073          	csrw	mstatus,s0
}
10000938:	40a2                	lw	ra,8(sp)
1000093a:	4412                	lw	s0,4(sp)
1000093c:	0131                	addi	sp,sp,12
1000093e:	8082                	ret
    if(current == handle)
10000940:	f975                	bnez	a0,10000934 <_timer_remove+0x2a>
    VTIMER_HandleType *current = _timer_root();
10000942:	87aa                	mv	a5,a0
            VTIMER_Context.rootNode = current->next;
10000944:	4398                	lw	a4,0(a5)
10000946:	200017b7          	lui	a5,0x20001
1000094a:	c4e7a023          	sw	a4,-960(a5) # 20000c40 <VTIMER_Context>
            _timer_refresh_timeout();
1000094e:	37ad                	jal	100008b8 <_timer_refresh_timeout>
10000950:	b7d5                	j	10000934 <_timer_remove+0x2a>

10000952 <VTIMER_StartTimerSysTime>:
 * @param[in] time: Absolute time expressed in STU.
 * @return 0 if the timerHandle is valid. 1 if the timerHandle is not valid. It is already started.
*/
int VTIMER_StartTimerSysTime(VTIMER_HandleType *timerHandle, uint32_t time)
{
    if(timerHandle == NULL)
10000952:	cd39                	beqz	a0,100009b0 <VTIMER_StartTimerSysTime+0x5e>
{
10000954:	1141                	addi	sp,sp,-16
10000956:	c606                	sw	ra,12(sp)
10000958:	c422                	sw	s0,8(sp)
1000095a:	c226                	sw	s1,4(sp)
1000095c:	842e                	mv	s0,a1
1000095e:	84aa                	mv	s1,a0
    _timer_remove(timerHandle);
10000960:	376d                	jal	1000090a <_timer_remove>
    timerHandle->expiryTime = time;
10000962:	c0c0                	sw	s0,4(s1)
    ATOMIC_SECTION_BEGIN();
10000964:	300477f3          	csrrci	a5,mstatus,8
10000968:	c03e                	sw	a5,0(sp)
    return VTIMER_Context.rootNode;
1000096a:	200017b7          	lui	a5,0x20001
1000096e:	c407a703          	lw	a4,-960(a5) # 20000c40 <VTIMER_Context>
    VTIMER_HandleType *prev = NULL;
10000972:	4681                	li	a3,0
    while ((current!=NULL) && _timer_past(current->expiryTime, handle->expiryTime))
10000974:	80000637          	lui	a2,0x80000
10000978:	ffe64613          	xori	a2,a2,-2
1000097c:	ef01                	bnez	a4,10000994 <VTIMER_StartTimerSysTime+0x42>
    handle->next = current;
1000097e:	0004a023          	sw	zero,0(s1)
    if (prev == NULL)
10000982:	a00d                	j	100009a4 <VTIMER_StartTimerSysTime+0x52>
        return (time1 - time0) < VTIMER_MAX_VALUE_OVERFLOW;
10000984:	40f407b3          	sub	a5,s0,a5
    while ((current!=NULL) && _timer_past(current->expiryTime, handle->expiryTime))
10000988:	00f66c63          	bltu	a2,a5,100009a0 <VTIMER_StartTimerSysTime+0x4e>
        current = current->next;
1000098c:	431c                	lw	a5,0(a4)
    while ((current!=NULL) && _timer_past(current->expiryTime, handle->expiryTime))
1000098e:	86ba                	mv	a3,a4
10000990:	c395                	beqz	a5,100009b4 <VTIMER_StartTimerSysTime+0x62>
        current = current->next;
10000992:	873e                	mv	a4,a5
    while ((current!=NULL) && _timer_past(current->expiryTime, handle->expiryTime))
10000994:	435c                	lw	a5,4(a4)
    if(time0 <= time1)
10000996:	fef477e3          	bgeu	s0,a5,10000984 <VTIMER_StartTimerSysTime+0x32>
    return (time0 - time1) > VTIMER_MAX_VALUE_OVERFLOW;
1000099a:	8f81                	sub	a5,a5,s0
    while ((current!=NULL) && _timer_past(current->expiryTime, handle->expiryTime))
1000099c:	fe07c8e3          	bltz	a5,1000098c <VTIMER_StartTimerSysTime+0x3a>
    handle->next = current;
100009a0:	c098                	sw	a4,0(s1)
    if (prev == NULL)
100009a2:	ea99                	bnez	a3,100009b8 <VTIMER_StartTimerSysTime+0x66>
        VTIMER_Context.rootNode = handle;
100009a4:	200017b7          	lui	a5,0x20001
100009a8:	c497a023          	sw	s1,-960(a5) # 20000c40 <VTIMER_Context>
        _timer_refresh_timeout();
100009ac:	3731                	jal	100008b8 <_timer_refresh_timeout>
100009ae:	a031                	j	100009ba <VTIMER_StartTimerSysTime+0x68>
    {
        return 1;
100009b0:	4505                	li	a0,1
    }
    _start_timer(timerHandle, time);
    return 0;
}
100009b2:	8082                	ret
    handle->next = current;
100009b4:	0004a023          	sw	zero,0(s1)
        prev->next = handle;
100009b8:	c284                	sw	s1,0(a3)
    ATOMIC_SECTION_END();
100009ba:	4782                	lw	a5,0(sp)
100009bc:	30079073          	csrw	mstatus,a5
    return 0;
100009c0:	4501                	li	a0,0
}
100009c2:	40b2                	lw	ra,12(sp)
100009c4:	4422                	lw	s0,8(sp)
100009c6:	4492                	lw	s1,4(sp)
100009c8:	0141                	addi	sp,sp,16
100009ca:	8082                	ret

100009cc <VTIMER_StartTimerMs>:
{
100009cc:	1151                	addi	sp,sp,-12
100009ce:	c406                	sw	ra,8(sp)
100009d0:	c222                	sw	s0,4(sp)
100009d2:	c026                	sw	s1,0(sp)
100009d4:	842a                	mv	s0,a0
100009d6:	84ae                	mv	s1,a1
    return RTC_GetCurrentSysTime();
100009d8:	3d9d                	jal	1000084e <RTC_GetCurrentSysTime>
    return (ms * (1000 * CLKCAL_XT24M_FREQ / VTIMER_Context.clkSpeed));
100009da:	200017b7          	lui	a5,0x20001
100009de:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
100009e2:	0067d783          	lhu	a5,6(a5)
100009e6:	07c2                	slli	a5,a5,0x10
100009e8:	83c1                	srli	a5,a5,0x10
100009ea:	000bc5b7          	lui	a1,0xbc
100009ee:	80058593          	addi	a1,a1,-2048 # bb800 <__ROM_SIZE+0x9b800>
100009f2:	02f5d5b3          	divu	a1,a1,a5
100009f6:	029585b3          	mul	a1,a1,s1
    return VTIMER_StartTimerSysTime(timerHandle, _timer_add(VTIMER_GetCurrentSysTime(), _timer_ms2tick(msRelTimeout)));
100009fa:	95aa                	add	a1,a1,a0
100009fc:	8522                	mv	a0,s0
100009fe:	3f91                	jal	10000952 <VTIMER_StartTimerSysTime>
}
10000a00:	40a2                	lw	ra,8(sp)
10000a02:	4412                	lw	s0,4(sp)
10000a04:	4482                	lw	s1,0(sp)
10000a06:	0131                	addi	sp,sp,12
10000a08:	8082                	ret

10000a0a <VTIMER_ClkCali_Trigger>:
    int calclk = CLKCAL_CLK_RC32K;
    int cyc = (1 << cycles_sh);

    int t = ((1<<calclk) << 8) | (1<<refclk);

    SYS_CTRL->CLKCAL_CLKSEL = t;
10000a0a:	40000737          	lui	a4,0x40000
10000a0e:	10800793          	li	a5,264
10000a12:	06f71a23          	sh	a5,116(a4) # 40000074 <__StackTop+0x1fffc074>
    int cyc = (1 << cycles_sh);
10000a16:	4785                	li	a5,1
10000a18:	00a797b3          	sll	a5,a5,a0
    SYS_CTRL->CLKCAL_CNT0 = cyc;
10000a1c:	df3c                	sw	a5,120(a4)

    VTIMER_Context.cal_cycls_sh = (cycles_sh - CLKCAL_CLK_RC32K_FIX_SH);
10000a1e:	156d                	addi	a0,a0,-5
10000a20:	0ff57513          	andi	a0,a0,255
10000a24:	200017b7          	lui	a5,0x20001
10000a28:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
10000a2c:	00a782a3          	sb	a0,5(a5)
}
10000a30:	8082                	ret

10000a32 <VTIMER_ClkCali_Wait>:
void VTIMER_ClkCali_Wait()
{
    int t;
    // wait
    while(1){
        t = SYS_CTRL->CLKCAL_CTRL;
10000a32:	40000737          	lui	a4,0x40000
10000a36:	07074783          	lbu	a5,112(a4) # 40000070 <__StackTop+0x1fffc070>
        t = t & (1<<4);
        if(t) break;
10000a3a:	8bc1                	andi	a5,a5,16
10000a3c:	dfed                	beqz	a5,10000a36 <VTIMER_ClkCali_Wait+0x4>
    }

    uint8_t  cur_idx = VTIMER_Context.clk_cal_idx;
10000a3e:	200017b7          	lui	a5,0x20001
10000a42:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
10000a46:	00a7c703          	lbu	a4,10(a5)
10000a4a:	0ff77713          	andi	a4,a4,255
    VTIMER_Context.ttl_clk_cnts -= VTIMER_Context.clk_cal_win[cur_idx];
10000a4e:	00171693          	slli	a3,a4,0x1
10000a52:	96be                	add	a3,a3,a5
10000a54:	00c6d603          	lhu	a2,12(a3)
10000a58:	01061593          	slli	a1,a2,0x10
10000a5c:	81c1                	srli	a1,a1,0x10
10000a5e:	4fd0                	lw	a2,28(a5)
10000a60:	8e0d                	sub	a2,a2,a1
10000a62:	cfd0                	sw	a2,28(a5)
    VTIMER_Context.clk_cal_win[cur_idx] = (SYS_CTRL->CLKCAL_CNT1 >> VTIMER_Context.cal_cycls_sh);
10000a64:	40000637          	lui	a2,0x40000
10000a68:	5e70                	lw	a2,124(a2)
10000a6a:	0057c583          	lbu	a1,5(a5)
10000a6e:	00b65633          	srl	a2,a2,a1
10000a72:	0642                	slli	a2,a2,0x10
10000a74:	8241                	srli	a2,a2,0x10
10000a76:	00c69623          	sh	a2,12(a3)
    VTIMER_Context.ttl_clk_cnts += VTIMER_Context.clk_cal_win[cur_idx];
10000a7a:	00c6d683          	lhu	a3,12(a3)
10000a7e:	06c2                	slli	a3,a3,0x10
10000a80:	82c1                	srli	a3,a3,0x10
10000a82:	4fd0                	lw	a2,28(a5)
10000a84:	96b2                	add	a3,a3,a2
10000a86:	cfd4                	sw	a3,28(a5)
    VTIMER_Context.clk_cal_idx = (cur_idx + 1) & (CLK_CAL_WIN_SZ - 1);
10000a88:	0705                	addi	a4,a4,1
10000a8a:	8b1d                	andi	a4,a4,7
10000a8c:	00e78523          	sb	a4,10(a5)

    if (VTIMER_Context.clk_cal_win[CLK_CAL_WIN_SZ - 1] != 0)
10000a90:	01a7d783          	lhu	a5,26(a5)
10000a94:	07c2                	slli	a5,a5,0x10
10000a96:	83c1                	srli	a5,a5,0x10
10000a98:	cb99                	beqz	a5,10000aae <VTIMER_ClkCali_Wait+0x7c>
    {
        VTIMER_Context.nxt_clkSpeed = (VTIMER_Context.ttl_clk_cnts >> CLK_CAL_WIN_SZ_BITS);
10000a9a:	20001737          	lui	a4,0x20001
10000a9e:	c4070713          	addi	a4,a4,-960 # 20000c40 <VTIMER_Context>
10000aa2:	4f5c                	lw	a5,28(a4)
10000aa4:	838d                	srli	a5,a5,0x3
10000aa6:	07c2                	slli	a5,a5,0x10
10000aa8:	83c1                	srli	a5,a5,0x10
10000aaa:	00f71423          	sh	a5,8(a4)
    }
}
10000aae:	8082                	ret

10000ab0 <VTIMER_Init>:
{
10000ab0:	1151                	addi	sp,sp,-12
10000ab2:	c406                	sw	ra,8(sp)
10000ab4:	c222                	sw	s0,4(sp)
10000ab6:	c026                	sw	s1,0(sp)
    memset((void *)&VTIMER_Context, 0, sizeof(VTIMER_Context));
10000ab8:	200017b7          	lui	a5,0x20001
10000abc:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
10000ac0:	0007a023          	sw	zero,0(a5)
10000ac4:	0007a223          	sw	zero,4(a5)
10000ac8:	0007a423          	sw	zero,8(a5)
10000acc:	0007a623          	sw	zero,12(a5)
10000ad0:	0007a823          	sw	zero,16(a5)
10000ad4:	0007aa23          	sw	zero,20(a5)
10000ad8:	0007ac23          	sw	zero,24(a5)
10000adc:	0007ae23          	sw	zero,28(a5)
10000ae0:	44a1                	li	s1,8
        SYS_CTRL->CLKCAL_CTRL = (1<<0); // enable calibration
10000ae2:	40000437          	lui	s0,0x40000
        VTIMER_ClkCali_Trigger(CLKCAL_CLK_RC32K_CYCS_SH);
10000ae6:	4515                	li	a0,5
10000ae8:	370d                	jal	10000a0a <VTIMER_ClkCali_Trigger>
        delay_us(60);
10000aea:	03c00513          	li	a0,60
10000aee:	39c1                	jal	100007be <delay_us>
        SYS_CTRL->CLKCAL_CTRL = (1<<0); // enable calibration
10000af0:	4785                	li	a5,1
10000af2:	06f40823          	sb	a5,112(s0) # 40000070 <__StackTop+0x1fffc070>
        VTIMER_ClkCali_Wait();
10000af6:	3f35                	jal	10000a32 <VTIMER_ClkCali_Wait>
        REG_CLR_BIT(&SYS_CTRL->CLKCAL_CTRL, 0);
10000af8:	583c                	lw	a5,112(s0)
10000afa:	9bf9                	andi	a5,a5,-2
10000afc:	d83c                	sw	a5,112(s0)
        omw_clkcal_reset();
10000afe:	81bff0ef          	jal	ra,10000318 <omw_clkcal_reset>
        delay_us(1000);
10000b02:	3e800513          	li	a0,1000
10000b06:	3965                	jal	100007be <delay_us>
    for (int i = 0; i < CLK_CAL_WIN_SZ; i++)
10000b08:	14fd                	addi	s1,s1,-1
10000b0a:	fcf1                	bnez	s1,10000ae6 <VTIMER_Init+0x36>
    VTIMER_Context.clkSpeed = VTIMER_Context.nxt_clkSpeed;
10000b0c:	200017b7          	lui	a5,0x20001
10000b10:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
10000b14:	0087d703          	lhu	a4,8(a5)
10000b18:	0742                	slli	a4,a4,0x10
10000b1a:	8341                	srli	a4,a4,0x10
10000b1c:	00e79323          	sh	a4,6(a5)
}
10000b20:	40a2                	lw	ra,8(sp)
10000b22:	4412                	lw	s0,4(sp)
10000b24:	4482                	lw	s1,0(sp)
10000b26:	0131                	addi	sp,sp,12
10000b28:	8082                	ret

10000b2a <VTIMER_IRQHandler>:
/**
 * @brief  IRQ Handler work.
 * @retval None
 */
void VTIMER_IRQHandler(void)
{
10000b2a:	1151                	addi	sp,sp,-12
10000b2c:	c406                	sw	ra,8(sp)
10000b2e:	c222                	sw	s0,4(sp)
10000b30:	c026                	sw	s1,0(sp)
    if(RTC_GetITStatus(RTC1_IT_STATUS_Timeout))
10000b32:	10000513          	li	a0,256
10000b36:	3ba9                	jal	10000890 <RTC_GetITStatus>
10000b38:	e511                	bnez	a0,10000b44 <VTIMER_IRQHandler+0x1a>
    {
        RTC_ClearITPendingBit(RTC1_IT_STATUS_Timeout);
        _timer_expire();
    }
}
10000b3a:	40a2                	lw	ra,8(sp)
10000b3c:	4412                	lw	s0,4(sp)
10000b3e:	4482                	lw	s1,0(sp)
10000b40:	0131                	addi	sp,sp,12
10000b42:	8082                	ret
        RTC_ClearITPendingBit(RTC1_IT_STATUS_Timeout);
10000b44:	10000513          	li	a0,256
10000b48:	3bb1                	jal	100008a4 <RTC_ClearITPendingBit>
    while ((t = _timer_root()) != NULL && _timer_past(t->expiryTime, VTIMER_GetCurrentSysTime()))
10000b4a:	a005                	j	10000b6a <VTIMER_IRQHandler+0x40>
            t->callback(t->userData);
10000b4c:	4448                	lw	a0,12(s0)
10000b4e:	9782                	jalr	a5
10000b50:	a829                	j	10000b6a <VTIMER_IRQHandler+0x40>
        return (time1 - time0) < VTIMER_MAX_VALUE_OVERFLOW;
10000b52:	409504b3          	sub	s1,a0,s1
    while ((t = _timer_root()) != NULL && _timer_past(t->expiryTime, VTIMER_GetCurrentSysTime()))
10000b56:	800007b7          	lui	a5,0x80000
10000b5a:	ffe7c793          	xori	a5,a5,-2
10000b5e:	fc97eee3          	bltu	a5,s1,10000b3a <VTIMER_IRQHandler+0x10>
        _timer_remove(t);
10000b62:	8522                	mv	a0,s0
10000b64:	335d                	jal	1000090a <_timer_remove>
        if(t->callback)
10000b66:	441c                	lw	a5,8(s0)
10000b68:	f3f5                	bnez	a5,10000b4c <VTIMER_IRQHandler+0x22>
    return VTIMER_Context.rootNode;
10000b6a:	200017b7          	lui	a5,0x20001
10000b6e:	c4078793          	addi	a5,a5,-960 # 20000c40 <VTIMER_Context>
10000b72:	4380                	lw	s0,0(a5)
    while ((t = _timer_root()) != NULL && _timer_past(t->expiryTime, VTIMER_GetCurrentSysTime()))
10000b74:	d079                	beqz	s0,10000b3a <VTIMER_IRQHandler+0x10>
10000b76:	4044                	lw	s1,4(s0)
    return RTC_GetCurrentSysTime();
10000b78:	39d9                	jal	1000084e <RTC_GetCurrentSysTime>
    if(time0 <= time1)
10000b7a:	fc957ce3          	bgeu	a0,s1,10000b52 <VTIMER_IRQHandler+0x28>
    return (time0 - time1) > VTIMER_MAX_VALUE_OVERFLOW;
10000b7e:	8c89                	sub	s1,s1,a0
    while ((t = _timer_root()) != NULL && _timer_past(t->expiryTime, VTIMER_GetCurrentSysTime()))
10000b80:	fe04c1e3          	bltz	s1,10000b62 <VTIMER_IRQHandler+0x38>
10000b84:	bf5d                	j	10000b3a <VTIMER_IRQHandler+0x10>

10000b86 <omw_get_uart_clk>:

uint8_t  uart_irq_id[OMW_MAX_UART_NUM] = {UART0_IRQn, UART1_IRQn};

uint32_t omw_get_uart_clk()
{
    if( SYS_CTRL->SYS_CLKSEL_b.REG_UART_CLK_SEL == 2)
10000b86:	400007b7          	lui	a5,0x40000
10000b8a:	53dc                	lw	a5,36(a5)
10000b8c:	83a9                	srli	a5,a5,0xa
10000b8e:	8b8d                	andi	a5,a5,3
10000b90:	4709                	li	a4,2
10000b92:	00e78763          	beq	a5,a4,10000ba0 <omw_get_uart_clk+0x1a>
    {
        return 48000000;
    }
    else
    {
        return 24000000;
10000b96:	016e3537          	lui	a0,0x16e3
10000b9a:	60050513          	addi	a0,a0,1536 # 16e3600 <__ROM_SIZE+0x16c3600>
10000b9e:	8082                	ret
        return 48000000;
10000ba0:	02dc7537          	lui	a0,0x2dc7
10000ba4:	c0050513          	addi	a0,a0,-1024 # 2dc6c00 <__ROM_SIZE+0x2da6c00>
    }
}
10000ba8:	8082                	ret

10000baa <Default_Handler>:
    main();
}

void Default_Handler(void)
{
    GLOBAL_INT_STOP();
10000baa:	300477f3          	csrrci	a5,mstatus,8

    while(1);
10000bae:	a001                	j	10000bae <Default_Handler+0x4>

10000bb0 <clic_init>:
    CLIC->CLICCFG = (((CLIC->CLICINFO & CLIC_INFO_CLICINTCTLBITS_Msk) >> CLIC_INFO_CLICINTCTLBITS_Pos) << CLIC_CLICCFG_NLBIT_Pos);
10000bb0:	e0800737          	lui	a4,0xe0800
10000bb4:	435c                	lw	a5,4(a4)
10000bb6:	83d1                	srli	a5,a5,0x14
10000bb8:	8bf9                	andi	a5,a5,30
10000bba:	00f70023          	sb	a5,0(a4) # e0800000 <__StackTop+0xc07fc000>
    for (i = 0; i < 48; i++) {
10000bbe:	4701                	li	a4,0
10000bc0:	e0800537          	lui	a0,0xe0800
        CLIC->CLICINT[i].IP = 1;
10000bc4:	6585                	lui	a1,0x1
10000bc6:	4685                	li	a3,1
    for (i = 0; i < 48; i++) {
10000bc8:	03000613          	li	a2,48
        CLIC->CLICINT[i].IP = 1;
10000bcc:	00271793          	slli	a5,a4,0x2
10000bd0:	97aa                	add	a5,a5,a0
10000bd2:	97ae                	add	a5,a5,a1
10000bd4:	00d78023          	sb	a3,0(a5) # 40000000 <__StackTop+0x1fffc000>
        CLIC->CLICINT[i].IE = 0;
10000bd8:	000780a3          	sb	zero,1(a5)
        CLIC->CLICINT[i].ATTR = 1; /* use vector interrupt */
10000bdc:	00d78123          	sb	a3,2(a5)
    for (i = 0; i < 48; i++) {
10000be0:	0705                	addi	a4,a4,1
10000be2:	fec715e3          	bne	a4,a2,10000bcc <clic_init+0x1c>
}
10000be6:	8082                	ret

10000be8 <sys_entry>:
{
10000be8:	1151                	addi	sp,sp,-12
10000bea:	c406                	sw	ra,8(sp)
    ram_init();
10000bec:	3ced                	jal	100006e6 <ram_init>
    clic_init();
10000bee:	37c9                	jal	10000bb0 <clic_init>
    SystemInit();
10000bf0:	3e59                	jal	10000786 <SystemInit>
    GLOBAL_INT_START();
10000bf2:	300467f3          	csrrsi	a5,mstatus,8
    main();
10000bf6:	c92ff0ef          	jal	ra,10000088 <main>
}
10000bfa:	40a2                	lw	ra,8(sp)
10000bfc:	0131                	addi	sp,sp,12
10000bfe:	8082                	ret
10000c00:	7270                	flw	fa2,100(a2)
10000c02:	6e69                	lui	t3,0x1a
10000c04:	2074                	fld	fa3,192(s0)
10000c06:	6e69                	lui	t3,0x1a
10000c08:	7420                	flw	fs0,104(s0)
10000c0a:	6d69                	lui	s10,0x1a
10000c0c:	7265                	lui	tp,0xffff9
10000c0e:	6f20                	flw	fs0,88(a4)
10000c10:	7475                	lui	s0,0xffffd
10000c12:	6320                	flw	fs0,64(a4)
10000c14:	6c61                	lui	s8,0x18
10000c16:	626c                	flw	fa1,68(a2)
10000c18:	6361                	lui	t1,0x18
10000c1a:	25203a6b          	0x25203a6b
10000c1e:	0a64                	addi	s1,sp,284
10000c20:	0000                	unimp
10000c22:	0000                	unimp
10000c24:	6e45                	lui	t3,0x11
10000c26:	6574                	flw	fa3,76(a0)
10000c28:	2072                	fld	ft0,280(sp)
10000c2a:	616d                	addi	sp,sp,240
10000c2c:	6e69                	lui	t3,0x1a
10000c2e:	0021                	c.nop	8
10000c30:	0020                	addi	s0,sp,8
10000c32:	0000                	unimp
10000c34:	3130                	fld	fa2,96(a0)
10000c36:	3332                	fld	ft6,296(sp)
10000c38:	3534                	fld	fa3,104(a0)
10000c3a:	3736                	fld	fa4,360(sp)
10000c3c:	3938                	fld	fa4,112(a0)
10000c3e:	6261                	lui	tp,0x18
10000c40:	66656463          	bltu	a0,t1,100012a8 <__etext+0x4d4>
10000c44:	0000                	unimp
10000c46:	0000                	unimp
10000c48:	3130                	fld	fa2,96(a0)
10000c4a:	3332                	fld	ft6,296(sp)
10000c4c:	3534                	fld	fa3,104(a0)
10000c4e:	3736                	fld	fa4,360(sp)
10000c50:	3938                	fld	fa4,112(a0)
10000c52:	4241                	li	tp,16
10000c54:	46454443          	fmadd.q	fs0,fa0,ft4,fs0,rmm
10000c58:	0000                	unimp
10000c5a:	0000                	unimp
10000c5c:	5245                	li	tp,-15
10000c5e:	4f52                	lw	t5,20(sp)
10000c60:	0052                	c.slli	zero,0x14
10000c62:	0000                	unimp
10000c64:	059a                	slli	a1,a1,0x6
10000c66:	1000                	addi	s0,sp,32
10000c68:	05a6                	slli	a1,a1,0x9
10000c6a:	1000                	addi	s0,sp,32
10000c6c:	05a6                	slli	a1,a1,0x9
10000c6e:	1000                	addi	s0,sp,32
10000c70:	05a6                	slli	a1,a1,0x9
10000c72:	1000                	addi	s0,sp,32
10000c74:	05a6                	slli	a1,a1,0x9
10000c76:	1000                	addi	s0,sp,32
10000c78:	05a6                	slli	a1,a1,0x9
10000c7a:	1000                	addi	s0,sp,32
10000c7c:	05a6                	slli	a1,a1,0x9
10000c7e:	1000                	addi	s0,sp,32
10000c80:	05a6                	slli	a1,a1,0x9
10000c82:	1000                	addi	s0,sp,32
10000c84:	05a6                	slli	a1,a1,0x9
10000c86:	1000                	addi	s0,sp,32
10000c88:	05a6                	slli	a1,a1,0x9
10000c8a:	1000                	addi	s0,sp,32
10000c8c:	05a6                	slli	a1,a1,0x9
10000c8e:	1000                	addi	s0,sp,32
10000c90:	03b0                	addi	a2,sp,456
10000c92:	1000                	addi	s0,sp,32
10000c94:	03b0                	addi	a2,sp,456
10000c96:	1000                	addi	s0,sp,32
10000c98:	03b0                	addi	a2,sp,456
10000c9a:	1000                	addi	s0,sp,32
10000c9c:	03b0                	addi	a2,sp,456
10000c9e:	1000                	addi	s0,sp,32
10000ca0:	03b0                	addi	a2,sp,456
10000ca2:	1000                	addi	s0,sp,32
10000ca4:	03b0                	addi	a2,sp,456
10000ca6:	1000                	addi	s0,sp,32
10000ca8:	03b0                	addi	a2,sp,456
10000caa:	1000                	addi	s0,sp,32
10000cac:	03b0                	addi	a2,sp,456
10000cae:	1000                	addi	s0,sp,32
10000cb0:	03b0                	addi	a2,sp,456
10000cb2:	1000                	addi	s0,sp,32
10000cb4:	03b0                	addi	a2,sp,456
10000cb6:	1000                	addi	s0,sp,32
10000cb8:	05a6                	slli	a1,a1,0x9
10000cba:	1000                	addi	s0,sp,32
10000cbc:	05a6                	slli	a1,a1,0x9
10000cbe:	1000                	addi	s0,sp,32
10000cc0:	05a6                	slli	a1,a1,0x9
10000cc2:	1000                	addi	s0,sp,32
10000cc4:	05a6                	slli	a1,a1,0x9
10000cc6:	1000                	addi	s0,sp,32
10000cc8:	05a6                	slli	a1,a1,0x9
10000cca:	1000                	addi	s0,sp,32
10000ccc:	05a6                	slli	a1,a1,0x9
10000cce:	1000                	addi	s0,sp,32
10000cd0:	05a6                	slli	a1,a1,0x9
10000cd2:	1000                	addi	s0,sp,32
10000cd4:	05a6                	slli	a1,a1,0x9
10000cd6:	1000                	addi	s0,sp,32
10000cd8:	05a6                	slli	a1,a1,0x9
10000cda:	1000                	addi	s0,sp,32
10000cdc:	05a6                	slli	a1,a1,0x9
10000cde:	1000                	addi	s0,sp,32
10000ce0:	05a6                	slli	a1,a1,0x9
10000ce2:	1000                	addi	s0,sp,32
10000ce4:	05a6                	slli	a1,a1,0x9
10000ce6:	1000                	addi	s0,sp,32
10000ce8:	05a6                	slli	a1,a1,0x9
10000cea:	1000                	addi	s0,sp,32
10000cec:	05a6                	slli	a1,a1,0x9
10000cee:	1000                	addi	s0,sp,32
10000cf0:	05a6                	slli	a1,a1,0x9
10000cf2:	1000                	addi	s0,sp,32
10000cf4:	05a6                	slli	a1,a1,0x9
10000cf6:	1000                	addi	s0,sp,32
10000cf8:	05a6                	slli	a1,a1,0x9
10000cfa:	1000                	addi	s0,sp,32
10000cfc:	05a6                	slli	a1,a1,0x9
10000cfe:	1000                	addi	s0,sp,32
10000d00:	05a6                	slli	a1,a1,0x9
10000d02:	1000                	addi	s0,sp,32
10000d04:	05a6                	slli	a1,a1,0x9
10000d06:	1000                	addi	s0,sp,32
10000d08:	05a6                	slli	a1,a1,0x9
10000d0a:	1000                	addi	s0,sp,32
10000d0c:	05a6                	slli	a1,a1,0x9
10000d0e:	1000                	addi	s0,sp,32
10000d10:	05a6                	slli	a1,a1,0x9
10000d12:	1000                	addi	s0,sp,32
10000d14:	05a6                	slli	a1,a1,0x9
10000d16:	1000                	addi	s0,sp,32
10000d18:	05a6                	slli	a1,a1,0x9
10000d1a:	1000                	addi	s0,sp,32
10000d1c:	05a6                	slli	a1,a1,0x9
10000d1e:	1000                	addi	s0,sp,32
10000d20:	05a6                	slli	a1,a1,0x9
10000d22:	1000                	addi	s0,sp,32
10000d24:	05a6                	slli	a1,a1,0x9
10000d26:	1000                	addi	s0,sp,32
10000d28:	05a6                	slli	a1,a1,0x9
10000d2a:	1000                	addi	s0,sp,32
10000d2c:	05a6                	slli	a1,a1,0x9
10000d2e:	1000                	addi	s0,sp,32
10000d30:	04b6                	slli	s1,s1,0xd
10000d32:	1000                	addi	s0,sp,32
10000d34:	05a6                	slli	a1,a1,0x9
10000d36:	1000                	addi	s0,sp,32
10000d38:	05a6                	slli	a1,a1,0x9
10000d3a:	1000                	addi	s0,sp,32
10000d3c:	05a6                	slli	a1,a1,0x9
10000d3e:	1000                	addi	s0,sp,32
10000d40:	05a6                	slli	a1,a1,0x9
10000d42:	1000                	addi	s0,sp,32
10000d44:	05a6                	slli	a1,a1,0x9
10000d46:	1000                	addi	s0,sp,32
10000d48:	05a6                	slli	a1,a1,0x9
10000d4a:	1000                	addi	s0,sp,32
10000d4c:	05a6                	slli	a1,a1,0x9
10000d4e:	1000                	addi	s0,sp,32
10000d50:	05a6                	slli	a1,a1,0x9
10000d52:	1000                	addi	s0,sp,32
10000d54:	05a6                	slli	a1,a1,0x9
10000d56:	1000                	addi	s0,sp,32
10000d58:	05a6                	slli	a1,a1,0x9
10000d5a:	1000                	addi	s0,sp,32
10000d5c:	03cc                	addi	a1,sp,452
10000d5e:	1000                	addi	s0,sp,32
10000d60:	03e6                	slli	t2,t2,0x19
10000d62:	1000                	addi	s0,sp,32
10000d64:	05a6                	slli	a1,a1,0x9
10000d66:	1000                	addi	s0,sp,32
10000d68:	05a6                	slli	a1,a1,0x9
10000d6a:	1000                	addi	s0,sp,32
10000d6c:	05a6                	slli	a1,a1,0x9
10000d6e:	1000                	addi	s0,sp,32
10000d70:	05a6                	slli	a1,a1,0x9
10000d72:	1000                	addi	s0,sp,32
10000d74:	05a6                	slli	a1,a1,0x9
10000d76:	1000                	addi	s0,sp,32
10000d78:	05a6                	slli	a1,a1,0x9
10000d7a:	1000                	addi	s0,sp,32
10000d7c:	05a6                	slli	a1,a1,0x9
10000d7e:	1000                	addi	s0,sp,32
10000d80:	03c2                	slli	t2,t2,0x10
10000d82:	1000                	addi	s0,sp,32
10000d84:	05a6                	slli	a1,a1,0x9
10000d86:	1000                	addi	s0,sp,32
10000d88:	05a6                	slli	a1,a1,0x9
10000d8a:	1000                	addi	s0,sp,32
10000d8c:	05a6                	slli	a1,a1,0x9
10000d8e:	1000                	addi	s0,sp,32
10000d90:	04ca                	slli	s1,s1,0x12
10000d92:	1000                	addi	s0,sp,32
10000d94:	05a6                	slli	a1,a1,0x9
10000d96:	1000                	addi	s0,sp,32
10000d98:	05a6                	slli	a1,a1,0x9
10000d9a:	1000                	addi	s0,sp,32
10000d9c:	040a                	slli	s0,s0,0x2
10000d9e:	1000                	addi	s0,sp,32
10000da0:	05a6                	slli	a1,a1,0x9
10000da2:	1000                	addi	s0,sp,32
10000da4:	046c                	addi	a1,sp,524
10000da6:	1000                	addi	s0,sp,32
10000da8:	05a6                	slli	a1,a1,0x9
10000daa:	1000                	addi	s0,sp,32
10000dac:	05a6                	slli	a1,a1,0x9
10000dae:	1000                	addi	s0,sp,32
10000db0:	04ca                	slli	s1,s1,0x12
10000db2:	1000                	addi	s0,sp,32
10000db4:	05a6                	slli	a1,a1,0x9
10000db6:	1000                	addi	s0,sp,32
10000db8:	03e6                	slli	t2,t2,0x19
10000dba:	1000                	addi	s0,sp,32
10000dbc:	000a                	c.slli	zero,0x2

Disassembly of section .data:

20000b00 <__VECTOR_TABLE>:
	...
20000b0c:	0baa 1000 0000 0000 0000 0000 0000 0000     ................
20000b1c:	0baa 1000 0000 0000 0000 0000 0000 0000     ................
20000b2c:	0baa 1000 0000 0000 0000 0000 0000 0000     ................
20000b3c:	0000 0000 0baa 1000 0baa 1000 0bc0 2000     ............... 
20000b4c:	0baa 1000 0baa 1000 0baa 1000 0baa 1000     ................
20000b5c:	0baa 1000 0baa 1000 07de 1000 0baa 1000     ................
20000b6c:	0baa 1000 0baa 1000 0baa 1000 0baa 1000     ................
20000b7c:	0baa 1000 0baa 1000 0baa 1000 0baa 1000     ................
20000b8c:	0baa 1000 0baa 1000 0818 1000 0baa 1000     ................
20000b9c:	0baa 1000 0baa 1000 0baa 1000 0baa 1000     ................
20000bac:	0baa 1000 0baa 1000 0baa 1000 0baa 1000     ................
20000bbc:	0baa 1000                                   ....

20000bc0 <RADIO_DMA_Handler>:
{
20000bc0:	fd810113          	addi	sp,sp,-40
20000bc4:	d206                	sw	ra,36(sp)
20000bc6:	d016                	sw	t0,32(sp)
20000bc8:	ce1a                	sw	t1,28(sp)
20000bca:	cc1e                	sw	t2,24(sp)
20000bcc:	ca2a                	sw	a0,20(sp)
20000bce:	c82e                	sw	a1,16(sp)
20000bd0:	c632                	sw	a2,12(sp)
20000bd2:	c436                	sw	a3,8(sp)
20000bd4:	c23a                	sw	a4,4(sp)
20000bd6:	c03e                	sw	a5,0(sp)
    RF_BT_IRQHandler();  //v0/t1101: rom api, v0_2_0/v2: source code
20000bd8:	e0000097          	auipc	ra,0xe0000
20000bdc:	7ac080e7          	jalr	1964(ra) # 1384 <RF_BT_IRQHandler>
}
20000be0:	5092                	lw	ra,36(sp)
20000be2:	5282                	lw	t0,32(sp)
20000be4:	4372                	lw	t1,28(sp)
20000be6:	43e2                	lw	t2,24(sp)
20000be8:	4552                	lw	a0,20(sp)
20000bea:	45c2                	lw	a1,16(sp)
20000bec:	4632                	lw	a2,12(sp)
20000bee:	46a2                	lw	a3,8(sp)
20000bf0:	4712                	lw	a4,4(sp)
20000bf2:	4782                	lw	a5,0(sp)
20000bf4:	02810113          	addi	sp,sp,40
20000bf8:	30200073          	mret
20000bfc:	0000                	unimp
	...

20000c00 <trap_handler>:

.section ".ram_code_section"
.align 6
trap_handler:
    csrrci a0, mstatus, 8
20000c00:	30047573          	csrrci	a0,mstatus,8

20000c04 <__deadloop>:

__deadloop:
    j      __deadloop
20000c04:	a001                	j	20000c04 <__deadloop>

20000c06:	30200073          	mret
	...
