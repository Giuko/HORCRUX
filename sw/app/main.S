
main.elf:     file format elf32-littleriscv


Disassembly of section .vectors:

00000000 <__vector_start>:

.section .vectors, "ax"
.option norvc
vector_table:
	//  0 : exception Handler and user software interrupt
	j handler_exception
   0:	5390106f          	j	1d38 <handler_exception>
	//  1 : supervisor software interrupt
	j __no_irq_handler
   4:	44a0006f          	j	44e <__no_irq_handler>
	//  2 : unmapped
	j __no_irq_handler
   8:	4460006f          	j	44e <__no_irq_handler>
	//  3 : machine software interrupt handler
	j handler_irq_software
   c:	6090106f          	j	1e14 <handler_irq_software>
	//  4 : user timer interrupt
	j __no_irq_handler
  10:	43e0006f          	j	44e <__no_irq_handler>
	//  5 : supervisor timer interrupt
	j __no_irq_handler
  14:	43a0006f          	j	44e <__no_irq_handler>
	//  6 : unmapped
	j __no_irq_handler
  18:	4360006f          	j	44e <__no_irq_handler>
	//  7 : machine timer interrupt handler
	j handler_irq_timer
  1c:	6910106f          	j	1eac <handler_irq_timer>
	//  8 : user external interrupt
	j __no_irq_handler
  20:	42e0006f          	j	44e <__no_irq_handler>
	//  9 : supervisor external interrupt
	j __no_irq_handler
  24:	42a0006f          	j	44e <__no_irq_handler>
	// 10 : unmapped
	j __no_irq_handler
  28:	4260006f          	j	44e <__no_irq_handler>
	// 11 : machine external interrupt handler
	j handler_irq_external
  2c:	39d0006f          	j	bc8 <handler_irq_external>
	// 12 : unmapped
	j __no_irq_handler
  30:	41e0006f          	j	44e <__no_irq_handler>
	// 13 : unmapped
	j __no_irq_handler
  34:	41a0006f          	j	44e <__no_irq_handler>
	// 14 : unmapped
	j __no_irq_handler
  38:	4160006f          	j	44e <__no_irq_handler>
	// 15 : unmapped
	j __no_irq_handler
  3c:	4120006f          	j	44e <__no_irq_handler>
	// 16 : fast interrupt - timer_1
	j handler_irq_fast_timer_1
  40:	4c50006f          	j	d04 <handler_irq_fast_timer_1>
	// 17 : fast interrupt - timer_2
	j handler_irq_fast_timer_2
  44:	5e90006f          	j	e2c <handler_irq_fast_timer_2>
	// 18 : fast interrupt - timer_3
	j handler_irq_fast_timer_3
  48:	70d0006f          	j	f54 <handler_irq_fast_timer_3>
	// 19 : fast interrupt - dma_done
	j handler_irq_fast_dma_done
  4c:	29d0106f          	j	1ae8 <handler_irq_fast_dma_done>
	// 20 : fast interrupt - spi
	j handler_irq_fast_spi
  50:	0a50006f          	j	8f4 <handler_irq_fast_spi>
	// 21 : fast interrupt - spi_flash
	j handler_irq_fast_spi_flash
  54:	20d0006f          	j	a60 <handler_irq_fast_spi_flash>
	// 22 : fast interrupt - gpio_0
	j handler_irq_fast_gpio_0
  58:	14c0106f          	j	11a4 <handler_irq_fast_gpio_0>
	// 23 : fast interrupt - gpio_1
	j handler_irq_fast_gpio_1
  5c:	2700106f          	j	12cc <handler_irq_fast_gpio_1>
	// 24 : fast interrupt - gpio_2
	j handler_irq_fast_gpio_2
  60:	3940106f          	j	13f4 <handler_irq_fast_gpio_2>
	// 25 : fast interrupt - gpio_3
	j handler_irq_fast_gpio_3
  64:	4b80106f          	j	151c <handler_irq_fast_gpio_3>
	// 26 : fast interrupt - gpio_4
	j handler_irq_fast_gpio_4
  68:	5dc0106f          	j	1644 <handler_irq_fast_gpio_4>
	// 27 : fast interrupt - gpio_5
	j handler_irq_fast_gpio_5
  6c:	7000106f          	j	176c <handler_irq_fast_gpio_5>
	// 28 : fast interrupt - gpio_6
	j handler_irq_fast_gpio_6
  70:	0290106f          	j	1898 <handler_irq_fast_gpio_6>
	// 29 : fast interrupt - gpio_7
	j handler_irq_fast_gpio_7
  74:	14d0106f          	j	19c0 <handler_irq_fast_gpio_7>
	// 30 : fast interrupt - dma_window
	j handler_irq_fast_dma_window
  78:	3990106f          	j	1c10 <handler_irq_fast_dma_window>
	// 31 : fast interrupt - external peripheral
	j handler_irq_fast_external_peripheral
  7c:	0000106f          	j	107c <handler_irq_fast_external_peripheral>

Disassembly of section .init:

00000180 <_start>:

_start:
/* initialize global pointer */
.option push
.option norelax
1: auipc gp, %pcrel_hi(__global_pointer$)
 180:	0000f197          	auipc	gp,0xf
   addi  gp, gp, %pcrel_lo(1b)
 184:	e8018193          	addi	gp,gp,-384 # f000 <__global_pointer$>
.option pop

/* initialize stack pointer */
   la sp, _sp
 188:	0003f117          	auipc	sp,0x3f
 18c:	ab810113          	addi	sp,sp,-1352 # 3ec40 <_sp>

/* set the frequency */
   li a0, SOC_CTRL_START_ADDRESS
 190:	20000537          	lui	a0,0x20000
   li a2, REFERENCE_CLOCK_Hz
 194:	05f5e637          	lui	a2,0x5f5e
 198:	10060613          	addi	a2,a2,256 # 5f5e100 <_sp+0x5f1f4c0>
   sw a2, SOC_CTRL_SYSTEM_FREQUENCY_HZ_REG_OFFSET(a0)
 19c:	cd50                	sw	a2,28(a0)
   #include "external_crt0.S"
#endif

#ifdef FLASH_LOAD

    call w25q128jw_init_crt0
 19e:	2079                	jal	22c <w25q128jw_init_crt0>

    // This assumes ram base address is 0x00000000 and the section .text stars from ram0 (in the first RAMSIZE_COPIEDBY_BOOTROM Byte)
    li     s1, RAMSIZE_COPIEDBY_BOOTROM
 1a0:	6485                	lui	s1,0x1
 1a2:	80048493          	addi	s1,s1,-2048 # 800 <spi_error_handler.isra.0+0xb4>
    li     s2, FLASH_MEM_START_ADDRESS
 1a6:	40000937          	lui	s2,0x40000

    // copy the remaining (if any) text and data sections //
    // Setup the in/out pointers and copy size knowing 1KiB as already been copied
    mv     a0, s2 // src ptr (flash)
 1aa:	854a                	mv	a0,s2
    add   a0, a0, s1
 1ac:	9526                	add	a0,a0,s1

    la     a1, _etext
 1ae:	00003597          	auipc	a1,0x3
 1b2:	78a58593          	addi	a1,a1,1930 # 3938 <_etext>
    // Skip if everything has already been copied, and copy the data section
    blt    a1, s1, _load_data_section
 1b6:	0095c863          	blt	a1,s1,1c6 <_load_data_section>

    // copy size in bytes, i.e. _etext - RAMSIZE_COPIEDBY_BOOTROM
    sub   a2, a1, s1
 1ba:	40958633          	sub	a2,a1,s1

    // dst ptr (ram)
    mv     a1, s1
 1be:	85a6                	mv	a1,s1
    // copy the remaining data --> w25q128jw_read_standard(a0 is src addr, a1 is dest ptr data, a2 is length)

    // this sub is redundat as we could have simply set a0 to RAMSIZE_COPIEDBY_BOOTROM+0x0,
    // but like this is more readable as we set the FLASH address as memory mapped to FLASH_MEM_START_ADDRESS, and then remove the offset
    // as required bz the w25q128jw_read_standard function
    sub    a0,a0,s2
 1c0:	41250533          	sub	a0,a0,s2
    call w25q128jw_read_standard
 1c4:	288d                	jal	236 <w25q128jw_read_standard>

000001c6 <_load_data_section>:

_load_data_section:
    // src ptr
    la     a0, _lma_data_start
 1c6:	4000e517          	auipc	a0,0x4000e
 1ca:	63a50513          	addi	a0,a0,1594 # 4000e800 <_lma_data_start>
    // dst ptr
    la     a1, __data_start
 1ce:	0000e597          	auipc	a1,0xe
 1d2:	63258593          	addi	a1,a1,1586 # e800 <peripherals>
    // copy size in bytes
    la     a2, _lma_data_end
 1d6:	4000f617          	auipc	a2,0x4000f
 1da:	a6a60613          	addi	a2,a2,-1430 # 4000ec40 <_lma_data_end>
    sub    a2, a2, a0
 1de:	8e09                	sub	a2,a2,a0

    bltz   a2, _load_data_section_end // dont do anything if you do not have something in data
 1e0:	00064563          	bltz	a2,1ea <_init_bss>

    sub    a0,a0,s2
 1e4:	41250533          	sub	a0,a0,s2
    call w25q128jw_read_standard
 1e8:	20b9                	jal	236 <w25q128jw_read_standard>

000001ea <_init_bss>:

#endif

/* clear the bss segment */
_init_bss:
    la     a0, __bss_start
 1ea:	a3818513          	addi	a0,gp,-1480 # ea38 <dma_subsys_per>
    la     a2, __bss_end
 1ee:	c4018613          	addi	a2,gp,-960 # ec40 <__BSS_END__>
    sub    a2, a2, a0
 1f2:	8e09                	sub	a2,a2,a0
    li     a1, 0
 1f4:	4581                	li	a1,0
    call   memset
 1f6:	2c0d                	jal	428 <memset>
    blt a1, a2, loop_init_data
    end_init_data:
#endif

/* set vector table address and vectored mode */
    la a0, __vector_start
 1f8:	00000517          	auipc	a0,0x0
 1fc:	e0850513          	addi	a0,a0,-504 # 0 <__vector_start>
    ori a0, a0, 0x1
 200:	00156513          	ori	a0,a0,1
    csrw mtvec, a0
 204:	30551073          	csrw	mtvec,a0

/* new-style constructors and destructors */
    la a0, __libc_fini_array
 208:	00002517          	auipc	a0,0x2
 20c:	0ca50513          	addi	a0,a0,202 # 22d2 <__libc_fini_array>
    call atexit
 210:	59d010ef          	jal	1fac <atexit>
    call __libc_init_array
 214:	070020ef          	jal	2284 <__libc_init_array>

/* call main */
    lw a0, 0(sp)                    /* a0 = argc */
 218:	4502                	lw	a0,0(sp)
    addi a1, sp, __SIZEOF_POINTER__ /* a1 = argv */
 21a:	004c                	addi	a1,sp,4
    li a2, 0                        /* a2 = envp = NULL */
 21c:	4601                	li	a2,0
    call main
 21e:	77b020ef          	jal	3198 <main>
    tail exit
 222:	5950106f          	j	1fb6 <exit>

00000226 <_init>:
.global _init
.type   _init, @function
.global _fini
.type   _fini, @function
_init:
    call init
 226:	51f010ef          	jal	1f44 <init>

0000022a <_fini>:
_fini:
 /* These don't have to do anything since we use init_array/fini_array. Prevent
    missing symbol error */
    ret
 22a:	8082                	ret

0000022c <w25q128jw_init_crt0>:
 22c:	20020737          	lui	a4,0x20020
 230:	3ee02823          	sw	a4,1008(zero) # 3f0 <spi>
 234:	8082                	ret

00000236 <w25q128jw_read_standard>:
 236:	18058563          	beqz	a1,3c0 <w25q128jw_read_standard+0x18a>
 23a:	1101                	addi	sp,sp,-32
 23c:	ca4a                	sw	s2,20(sp)
 23e:	ce06                	sw	ra,28(sp)
 240:	8932                	mv	s2,a2
 242:	4705                	li	a4,1
 244:	c26d                	beqz	a2,326 <w25q128jw_read_standard+0xf0>
 246:	00c506b3          	add	a3,a0,a2
 24a:	00a6e7b3          	or	a5,a3,a0
 24e:	010006b7          	lui	a3,0x1000
 252:	0cd7fa63          	bgeu	a5,a3,326 <w25q128jw_read_standard+0xf0>
    if (w25q128jw_sanity_checks(addr, data, length) != FLASH_OK) return FLASH_ERROR;

    // Address + Read command
    uint32_t read_byte_cmd = ((REVERT_24b_ADDR(addr & 0x00ffffff) << 8) | FC_RD);
    // Load command to TX FIFO
    spi_write_word(spi, read_byte_cmd);
 256:	cc26                	sw	s1,24(sp)
 258:	3f002483          	lw	s1,1008(zero) # 3f0 <spi>
 25c:	c84e                	sw	s3,16(sp)
 25e:	89ae                	mv	s3,a1
    return SPI_FLAG_OK;
}

spi_return_flags_e spi_write_word(spi_host_t* spi, uint32_t wdata)
{
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 260:	c4b9                	beqz	s1,2ae <w25q128jw_read_standard+0x78>
 */
static inline __attribute__((always_inline)) 
const volatile spi_status_t spi_get_status(spi_host_t* spi)
{
    spi_status_t status;
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 262:	48dc                	lw	a5,20(s1)
    // Check we're not overflowing
    if (spi_get_tx_queue_depth(spi) >= SPI_HOST_PARAM_TX_DEPTH) 
 264:	04700713          	li	a4,71
 268:	0ff7f793          	zext.b	a5,a5
 26c:	00f76663          	bltu	a4,a5,278 <w25q128jw_read_standard+0x42>
 * @param bitfield Bitfield to reverse bytes of.
 * @return `bitfield` with the order of bytes reversed.
 */
BITFIELD_WARN_UNUSED_RESULT
static inline uint32_t bitfield_byteswap32(uint32_t bitfield) {
  return __builtin_bswap32(bitfield);
 270:	2251                	jal	3f4 <__bswapsi2>
    uint32_t read_byte_cmd = ((REVERT_24b_ADDR(addr & 0x00ffffff) << 8) | FC_RD);
 272:	00356793          	ori	a5,a0,3
        return SPI_FLAG_TX_QUEUE_FULL;
    SPI_HW(spi)->TXDATA = wdata;
 276:	d4dc                	sw	a5,44(s1)
 278:	48dc                	lw	a5,20(s1)
 */
static inline __attribute__((always_inline)) 
spi_tristate_e spi_get_ready(spi_host_t* spi)
{
    SPI_NULL_CHECK(spi, SPI_TRISTATE_ERROR)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
 27a:	fe07dfe3          	bgez	a5,278 <w25q128jw_read_standard+0x42>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 27e:	48dc                	lw	a5,20(s1)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
 280:	0007d663          	bgez	a5,28c <w25q128jw_read_standard+0x56>
    SPI_HW(spi)->COMMAND = cmd_reg;
 284:	110007b7          	lui	a5,0x11000
 288:	078d                	addi	a5,a5,3 # 11000003 <_sp+0x10fc13c3>
 28a:	d0dc                	sw	a5,36(s1)
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 28c:	48dc                	lw	a5,20(s1)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
 28e:	fe07dfe3          	bgez	a5,28c <w25q128jw_read_standard+0x56>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 292:	48dc                	lw	a5,20(s1)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
 294:	0007da63          	bgez	a5,2a8 <w25q128jw_read_standard+0x72>
    spi_set_command(spi, cmd_read_1);
    spi_wait_for_ready(spi);

    // Set up segment parameters -> read length bytes
    const uint32_t cmd_read_2 = spi_create_command((spi_command_t){
        .len        = length-1,          // len bytes
 298:	fff90793          	addi	a5,s2,-1 # 3fffffff <_sp+0x3ffc13bf>
  bitfield |= (value & mask) << index;
 29c:	07a2                	slli	a5,a5,0x8
 29e:	83a1                	srli	a5,a5,0x8
 2a0:	08000737          	lui	a4,0x8000
 2a4:	8fd9                	or	a5,a5,a4
 2a6:	d0dc                	sw	a5,36(s1)
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 2a8:	48dc                	lw	a5,20(s1)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
 2aa:	fe07dfe3          	bgez	a5,2a8 <w25q128jw_read_standard+0x72>
    int flag = 1;
    int to_read = 0;
    int i_start = 0;
    int length_original = length;
    uint32_t *data_32bit = (uint32_t *)data;
    while (flag) {
 2ae:	86ce                	mv	a3,s3
w25q_error_codes_t w25q128jw_read_standard(uint32_t addr, void* data, uint32_t length) {
 2b0:	884a                	mv	a6,s2
    int i_start = 0;
 2b2:	4701                	li	a4,0
    int to_read = 0;
 2b4:	4881                	li	a7,0
        if (length >= SPI_HOST_PARAM_RX_DEPTH) {
 2b6:	03f00e13          	li	t3,63
 2ba:	090e6563          	bltu	t3,a6,344 <w25q128jw_read_standard+0x10e>
            spi_set_rx_watermark(spi, SPI_HOST_PARAM_RX_DEPTH>>2);
            length -= SPI_HOST_PARAM_RX_DEPTH;
            to_read += SPI_HOST_PARAM_RX_DEPTH;
        }
        else {
            spi_set_rx_watermark(spi, (length%4==0 ? length>>2 : (length>>2)+1));
 2be:	00285793          	srli	a5,a6,0x2
 2c2:	00387613          	andi	a2,a6,3
 2c6:	0ff7f793          	zext.b	a5,a5
 2ca:	c601                	beqz	a2,2d2 <w25q128jw_read_standard+0x9c>
 2cc:	0785                	addi	a5,a5,1
 2ce:	0ff7f793          	zext.b	a5,a5
            to_read += length;
 2d2:	98c2                	add	a7,a7,a6
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 2d4:	c4d1                	beqz	s1,360 <w25q128jw_read_standard+0x12a>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, 
 2d6:	4890                	lw	a2,16(s1)
            flag = 0;
 2d8:	4581                	li	a1,0
  bitfield &= ~(mask << index);
 2da:	f0067613          	andi	a2,a2,-256
  bitfield |= (value & mask) << index;
 2de:	8fd1                	or	a5,a5,a2
 2e0:	c89c                	sw	a5,16(s1)
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 2e2:	48dc                	lw	a5,20(s1)
 */
static inline __attribute__((always_inline)) 
spi_return_flags_e spi_wait_for_rx_watermark(spi_host_t* spi)
{
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
    while (!spi_get_status(spi).rxwm);
 2e4:	00b79513          	slli	a0,a5,0xb
 2e8:	fe055de3          	bgez	a0,2e2 <w25q128jw_read_standard+0xac>
        }
        // Wait till SPI RX FIFO is full (or I read all the data)
        spi_wait_for_rx_watermark(spi);
        // Read data from SPI RX FIFO
        for (int i = i_start; i < to_read>>2; i++) {
 2ec:	4028d513          	srai	a0,a7,0x2
 2f0:	833a                	mv	t1,a4
 2f2:	8636                	mv	a2,a3
 2f4:	00a75e63          	bge	a4,a0,310 <w25q128jw_read_standard+0xda>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 2f8:	48dc                	lw	a5,20(s1)

spi_return_flags_e spi_read_word(spi_host_t* spi, uint32_t* dst)
{
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
    // Check we're not underflowing
    if (spi_get_rx_queue_depth(spi) == 0) return SPI_FLAG_RX_QUEUE_EMPTY;
 2fa:	83a1                	srli	a5,a5,0x8
 2fc:	0ff7f793          	zext.b	a5,a5
 300:	cb85                	beqz	a5,330 <w25q128jw_read_standard+0xfa>
    *dst = SPI_HW(spi)->RXDATA;
 302:	549c                	lw	a5,40(s1)
 304:	0705                	addi	a4,a4,1 # 8000001 <_sp+0x7fc13c1>
 306:	0691                	addi	a3,a3,4 # 1000004 <_sp+0xfc13c4>
 308:	fef6ae23          	sw	a5,-4(a3)
 30c:	fea746e3          	blt	a4,a0,2f8 <w25q128jw_read_standard+0xc2>
            spi_read_word(spi, &data_32bit[i]); // Writes a full word
        }
        // Update the starting index
        i_start += SPI_HOST_PARAM_RX_DEPTH>>2;
 310:	01030713          	addi	a4,t1,16
    while (flag) {
 314:	04060693          	addi	a3,a2,64
 318:	f1cd                	bnez	a1,2ba <w25q128jw_read_standard+0x84>
    }
    // Take into account the extra bytes (if any)
    if (length_original % 4 != 0) {
 31a:	00397793          	andi	a5,s2,3
 31e:	efb1                	bnez	a5,37a <w25q128jw_read_standard+0x144>
 320:	44e2                	lw	s1,24(sp)
 322:	49c2                	lw	s3,16(sp)
        for (int i = i_start; i < to_read>>2; i++) {
 324:	4701                	li	a4,0
        spi_read_word(spi, &last_word);
        memcpy(&data_32bit[length_original>>2], &last_word, length%4);
    }

    return FLASH_OK; // Success
}
 326:	40f2                	lw	ra,28(sp)
 328:	4952                	lw	s2,20(sp)
 32a:	853a                	mv	a0,a4
 32c:	6105                	addi	sp,sp,32
 32e:	8082                	ret
        for (int i = i_start; i < to_read>>2; i++) {
 330:	0705                	addi	a4,a4,1
 332:	0691                	addi	a3,a3,4
 334:	fca742e3          	blt	a4,a0,2f8 <w25q128jw_read_standard+0xc2>
        i_start += SPI_HOST_PARAM_RX_DEPTH>>2;
 338:	01030713          	addi	a4,t1,16
    while (flag) {
 33c:	04060693          	addi	a3,a2,64
 340:	fdad                	bnez	a1,2ba <w25q128jw_read_standard+0x84>
 342:	bfe1                	j	31a <w25q128jw_read_standard+0xe4>
            to_read += SPI_HOST_PARAM_RX_DEPTH;
 344:	04088893          	addi	a7,a7,64
            length -= SPI_HOST_PARAM_RX_DEPTH;
 348:	fc080813          	addi	a6,a6,-64
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 34c:	cca1                	beqz	s1,3a4 <w25q128jw_read_standard+0x16e>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, 
 34e:	489c                	lw	a5,16(s1)
 350:	4585                	li	a1,1
  bitfield &= ~(mask << index);
 352:	f007f793          	andi	a5,a5,-256
  bitfield |= (value & mask) << index;
 356:	0107e793          	ori	a5,a5,16
 35a:	c89c                	sw	a5,16(s1)
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 35c:	b759                	j	2e2 <w25q128jw_read_standard+0xac>
            to_read += length;
 35e:	98c2                	add	a7,a7,a6
        for (int i = i_start; i < to_read>>2; i++) {
 360:	4028d513          	srai	a0,a7,0x2
 364:	06a75163          	bge	a4,a0,3c6 <w25q128jw_read_standard+0x190>
 368:	833a                	mv	t1,a4
 36a:	8636                	mv	a2,a3
            flag = 0;
 36c:	4581                	li	a1,0
        i_start += SPI_HOST_PARAM_RX_DEPTH>>2;
 36e:	01030713          	addi	a4,t1,16
    while (flag) {
 372:	04060693          	addi	a3,a2,64
 376:	f1b1                	bnez	a1,2ba <w25q128jw_read_standard+0x84>
 378:	b74d                	j	31a <w25q128jw_read_standard+0xe4>
        uint32_t last_word = 0;
 37a:	c602                	sw	zero,12(sp)
        memcpy(&data_32bit[length_original>>2], &last_word, length%4);
 37c:	00387613          	andi	a2,a6,3
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 380:	c881                	beqz	s1,390 <w25q128jw_read_standard+0x15a>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
 382:	48dc                	lw	a5,20(s1)
    if (spi_get_rx_queue_depth(spi) == 0) return SPI_FLAG_RX_QUEUE_EMPTY;
 384:	83a1                	srli	a5,a5,0x8
 386:	0ff7f793          	zext.b	a5,a5
 38a:	c399                	beqz	a5,390 <w25q128jw_read_standard+0x15a>
    *dst = SPI_HW(spi)->RXDATA;
 38c:	549c                	lw	a5,40(s1)
 38e:	c63e                	sw	a5,12(sp)
 390:	ffc97513          	andi	a0,s2,-4
 394:	954e                	add	a0,a0,s3
 396:	006c                	addi	a1,sp,12
 398:	2045                	jal	438 <memcpy>
 39a:	b759                	j	320 <w25q128jw_read_standard+0xea>
            to_read += SPI_HOST_PARAM_RX_DEPTH;
 39c:	04088893          	addi	a7,a7,64
            length -= SPI_HOST_PARAM_RX_DEPTH;
 3a0:	fc080813          	addi	a6,a6,-64
        for (int i = i_start; i < to_read>>2; i++) {
 3a4:	4028d513          	srai	a0,a7,0x2
 3a8:	02a75463          	bge	a4,a0,3d0 <w25q128jw_read_standard+0x19a>
 3ac:	833a                	mv	t1,a4
 3ae:	8636                	mv	a2,a3
 3b0:	4585                	li	a1,1
        i_start += SPI_HOST_PARAM_RX_DEPTH>>2;
 3b2:	01030713          	addi	a4,t1,16
    while (flag) {
 3b6:	04060693          	addi	a3,a2,64
 3ba:	f00590e3          	bnez	a1,2ba <w25q128jw_read_standard+0x84>
 3be:	bfb1                	j	31a <w25q128jw_read_standard+0xe4>
    if (w25q128jw_sanity_checks(addr, data, length) != FLASH_OK) return FLASH_ERROR;
 3c0:	4705                	li	a4,1
}
 3c2:	853a                	mv	a0,a4
 3c4:	8082                	ret
    if (length_original % 4 != 0) {
 3c6:	00397793          	andi	a5,s2,3
 3ca:	dbb9                	beqz	a5,320 <w25q128jw_read_standard+0xea>
        uint32_t last_word = 0;
 3cc:	c602                	sw	zero,12(sp)
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
 3ce:	b7c9                	j	390 <w25q128jw_read_standard+0x15a>
        if (length >= SPI_HOST_PARAM_RX_DEPTH) {
 3d0:	03f00793          	li	a5,63
        i_start += SPI_HOST_PARAM_RX_DEPTH>>2;
 3d4:	0741                	addi	a4,a4,16
    while (flag) {
 3d6:	04068693          	addi	a3,a3,64
        if (length >= SPI_HOST_PARAM_RX_DEPTH) {
 3da:	fd07e1e3          	bltu	a5,a6,39c <w25q128jw_read_standard+0x166>
            spi_set_rx_watermark(spi, (length%4==0 ? length>>2 : (length>>2)+1));
 3de:	00387613          	andi	a2,a6,3
 3e2:	de35                	beqz	a2,35e <w25q128jw_read_standard+0x128>
 3e4:	00285793          	srli	a5,a6,0x2
 3e8:	0ff7f793          	zext.b	a5,a5
 3ec:	b5c5                	j	2cc <w25q128jw_read_standard+0x96>
	...

000003f0 <spi>:
 3f0:	0000 0000                                   ....

000003f4 <__bswapsi2>:
 3f4:	000106b7          	lui	a3,0x10
 3f8:	01851613          	slli	a2,a0,0x18
 3fc:	01855793          	srli	a5,a0,0x18
 400:	00855713          	srli	a4,a0,0x8
 404:	f0068693          	addi	a3,a3,-256 # ff00 <__global_pointer$+0xf00>
 408:	00d77733          	and	a4,a4,a3
 40c:	00c7e7b3          	or	a5,a5,a2
 410:	00ff06b7          	lui	a3,0xff0
 414:	00851513          	slli	a0,a0,0x8
 418:	00e7e7b3          	or	a5,a5,a4
 41c:	00d57533          	and	a0,a0,a3
 420:	00a7e533          	or	a0,a5,a0
 424:	00008067          	ret

Disassembly of section .text:

00000428 <memset>:
     428:	832a                	mv	t1,a0
     42a:	c611                	beqz	a2,436 <memset+0xe>
     42c:	00b30023          	sb	a1,0(t1)
     430:	167d                	addi	a2,a2,-1
     432:	0305                	addi	t1,t1,1
     434:	fe65                	bnez	a2,42c <memset+0x4>
     436:	8082                	ret

00000438 <memcpy>:
     438:	832a                	mv	t1,a0
     43a:	ca09                	beqz	a2,44c <memcpy+0x14>
     43c:	00058383          	lb	t2,0(a1)
     440:	00730023          	sb	t2,0(t1)
     444:	167d                	addi	a2,a2,-1
     446:	0305                	addi	t1,t1,1
     448:	0585                	addi	a1,a1,1
     44a:	fa6d                	bnez	a2,43c <memcpy+0x4>
     44c:	8082                	ret

0000044e <__no_irq_handler>:
	This will not print an error message in case of not finding
	the proper handler to manage an interrupt.
	la a0, no_exception_handler_msg
	jal ra, puts
	*/
	j __no_irq_handler
     44e:	0000006f          	j	44e <__no_irq_handler>

00000452 <fic_irq_dma_window>:
     452:	1101                	addi	sp,sp,-32
     454:	ce06                	sw	ra,28(sp)
     456:	cc22                	sw	s0,24(sp)
     458:	1000                	addi	s0,sp,32
     45a:	fe042623          	sw	zero,-20(s0)
     45e:	a815                	j	492 <fic_irq_dma_window+0x40>
     460:	a3818693          	addi	a3,gp,-1480 # ea38 <dma_subsys_per>
     464:	fec42703          	lw	a4,-20(s0)
     468:	87ba                	mv	a5,a4
     46a:	0786                	slli	a5,a5,0x1
     46c:	97ba                	add	a5,a5,a4
     46e:	078a                	slli	a5,a5,0x2
     470:	97b6                	add	a5,a5,a3
     472:	479c                	lw	a5,8(a5)
     474:	57b8                	lw	a4,104(a5)
     476:	4785                	li	a5,1
     478:	00f71863          	bne	a4,a5,488 <fic_irq_dma_window+0x36>
     47c:	fec42783          	lw	a5,-20(s0)
     480:	0ff7f793          	zext.b	a5,a5
     484:	853e                	mv	a0,a5
     486:	2071                	jal	512 <dma_intr_handler_trans_done>
     488:	fec42783          	lw	a5,-20(s0)
     48c:	0785                	addi	a5,a5,1
     48e:	fef42623          	sw	a5,-20(s0)
     492:	fec42703          	lw	a4,-20(s0)
     496:	478d                	li	a5,3
     498:	fce7d4e3          	bge	a5,a4,460 <fic_irq_dma_window+0xe>
     49c:	0001                	nop
     49e:	40f2                	lw	ra,28(sp)
     4a0:	4462                	lw	s0,24(sp)
     4a2:	6105                	addi	sp,sp,32
     4a4:	8082                	ret

000004a6 <fic_irq_dma_done>:
     4a6:	1101                	addi	sp,sp,-32
     4a8:	ce06                	sw	ra,28(sp)
     4aa:	cc22                	sw	s0,24(sp)
     4ac:	1000                	addi	s0,sp,32
     4ae:	fe042623          	sw	zero,-20(s0)
     4b2:	a0b1                	j	4fe <fic_irq_dma_done+0x58>
     4b4:	a3818693          	addi	a3,gp,-1480 # ea38 <dma_subsys_per>
     4b8:	fec42703          	lw	a4,-20(s0)
     4bc:	87ba                	mv	a5,a4
     4be:	0786                	slli	a5,a5,0x1
     4c0:	97ba                	add	a5,a5,a4
     4c2:	078a                	slli	a5,a5,0x2
     4c4:	97b6                	add	a5,a5,a3
     4c6:	479c                	lw	a5,8(a5)
     4c8:	53f8                	lw	a4,100(a5)
     4ca:	4785                	li	a5,1
     4cc:	02f71463          	bne	a4,a5,4f4 <fic_irq_dma_done+0x4e>
     4d0:	a3818693          	addi	a3,gp,-1480 # ea38 <dma_subsys_per>
     4d4:	fec42703          	lw	a4,-20(s0)
     4d8:	87ba                	mv	a5,a4
     4da:	0786                	slli	a5,a5,0x1
     4dc:	97ba                	add	a5,a5,a4
     4de:	078a                	slli	a5,a5,0x2
     4e0:	97b6                	add	a5,a5,a3
     4e2:	4705                	li	a4,1
     4e4:	00e78223          	sb	a4,4(a5)
     4e8:	fec42783          	lw	a5,-20(s0)
     4ec:	0ff7f793          	zext.b	a5,a5
     4f0:	853e                	mv	a0,a5
     4f2:	2005                	jal	512 <dma_intr_handler_trans_done>
     4f4:	fec42783          	lw	a5,-20(s0)
     4f8:	0785                	addi	a5,a5,1
     4fa:	fef42623          	sw	a5,-20(s0)
     4fe:	fec42703          	lw	a4,-20(s0)
     502:	478d                	li	a5,3
     504:	fae7d8e3          	bge	a5,a4,4b4 <fic_irq_dma_done+0xe>
     508:	0001                	nop
     50a:	40f2                	lw	ra,28(sp)
     50c:	4462                	lw	s0,24(sp)
     50e:	6105                	addi	sp,sp,32
     510:	8082                	ret

00000512 <dma_intr_handler_trans_done>:
     512:	1101                	addi	sp,sp,-32
     514:	ce06                	sw	ra,28(sp)
     516:	cc22                	sw	s0,24(sp)
     518:	1000                	addi	s0,sp,32
     51a:	87aa                	mv	a5,a0
     51c:	fef407a3          	sb	a5,-17(s0)
     520:	0001                	nop
     522:	40f2                	lw	ra,28(sp)
     524:	4462                	lw	s0,24(sp)
     526:	6105                	addi	sp,sp,32
     528:	8082                	ret

0000052a <fic_irq_timer_1>:
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    return kFastIntrCtrlOk_e;
}

__attribute__((weak, optimize("O0"))) void fic_irq_timer_1(void)
{
     52a:	1141                	addi	sp,sp,-16
     52c:	c606                	sw	ra,12(sp)
     52e:	c422                	sw	s0,8(sp)
     530:	0800                	addi	s0,sp,16
    /* Users should implement their non-weak version */
}
     532:	0001                	nop
     534:	40b2                	lw	ra,12(sp)
     536:	4422                	lw	s0,8(sp)
     538:	0141                	addi	sp,sp,16
     53a:	8082                	ret

0000053c <_write>:
    return -1;
}

int _write(int file, const void *ptr, int len)
{
    if (file != STDOUT_FILENO) {
     53c:	4785                	li	a5,1
     53e:	04f51c63          	bne	a0,a5,596 <_write+0x5a>
 * @param offset the offset to read at, in bytes.
 * @return the read value.
 */
MMIO_WARN_UNUSED_RESULT
static inline uint32_t mmio_region_read32(mmio_region_t base, ptrdiff_t offset) {
  return ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)];
     542:	200007b7          	lui	a5,0x20000
     546:	4fdc                	lw	a5,28(a5)
system_error_t uart_init(const uart_t *uart) {
  if (uart == NULL) {
    return kErrorUartInvalidArgument;
  }

  if (uart->baudrate == 0 || uart->clk_freq_hz == 0) {
     548:	c7b9                	beqz	a5,596 <_write+0x5a>
 * @param offset the offset to write at, in bytes.
 * @param value the value to write.
 */
static inline void mmio_region_write32(mmio_region_t base, ptrdiff_t offset,
                                uint32_t value) {
  ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)] = value;
     54a:	200a0737          	lui	a4,0x200a0
     54e:	00072623          	sw	zero,12(a4) # 200a000c <_sp+0x200613cc>
     552:	478d                	li	a5,3
     554:	cf5c                	sw	a5,28(a4)
     556:	02072223          	sw	zero,36(a4)
     55a:	02072623          	sw	zero,44(a4)
     55e:	00072223          	sw	zero,4(a4)
     562:	56fd                	li	a3,-1
     564:	0a7c07b7          	lui	a5,0xa7c0
     568:	c314                	sw	a3,0(a4)
     56a:	078d                	addi	a5,a5,3 # a7c0003 <_sp+0xa7813c3>
     56c:	c75c                	sw	a5,12(a4)
     56e:	00072223          	sw	zero,4(a4)
/**
 * Write `len` bytes to the UART TX FIFO.
 */
size_t uart_write(const uart_t *uart, const uint8_t *data, size_t len) {
  size_t total = len;
  while (len) {
     572:	c205                	beqz	a2,592 <_write+0x56>
     574:	00c58833          	add	a6,a1,a2
    uart_putchar(uart, *data);
     578:	0005c683          	lbu	a3,0(a1)
  return ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)];
     57c:	4b1c                	lw	a5,16(a4)
  while (uart_tx_full(uart)) {
     57e:	8b85                	andi	a5,a5,1
     580:	fff5                	bnez	a5,57c <_write+0x40>
  ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)] = value;
     582:	cf14                	sw	a3,24(a4)
  return ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)];
     584:	4b1c                	lw	a5,16(a4)
  return (bitfield >> field.index) & field.mask;
     586:	838d                	srli	a5,a5,0x3
  while (!uart_tx_idle(uart)) {
     588:	8b85                	andi	a5,a5,1
     58a:	dfed                	beqz	a5,584 <_write+0x48>
    data++;
     58c:	0585                	addi	a1,a1,1
  while (len) {
     58e:	feb815e3          	bne	a6,a1,578 <_write+0x3c>
    if (uart_init(&uart) != kErrorOk) {
        errno = ENOSYS;
        return -1;
    }
    return uart_write(&uart,(uint8_t *)ptr,len);
}
     592:	8532                	mv	a0,a2
     594:	8082                	ret
        errno = ENOSYS;
     596:	05800713          	li	a4,88
        return -1;
     59a:	567d                	li	a2,-1
        errno = ENOSYS;
     59c:	c2e1a823          	sw	a4,-976(gp) # ec30 <errno>
}
     5a0:	8532                	mv	a0,a2
     5a2:	8082                	ret

000005a4 <spi_empty_rx>:
}

bool spi_empty_rx(spi_peripheral_t* peri) 
{
    // If we have a RX buffer and didn't exceed the count then read from RX FIFO
    if (peri->txn.rxbuffer != NULL && peri->rxcnt < peri->txn.rxlen) {
     5a4:	514c                	lw	a1,36(a0)
{
     5a6:	872a                	mv	a4,a0
    if (peri->txn.rxbuffer != NULL && peri->rxcnt < peri->txn.rxlen) {
     5a8:	cd95                	beqz	a1,5e4 <spi_empty_rx+0x40>
     5aa:	5954                	lw	a3,52(a0)
     5ac:	551c                	lw	a5,40(a0)
            peri->rxcnt < peri->txn.rxlen 
            && !spi_read_word(peri->instance, &peri->txn.rxbuffer[peri->rxcnt])
        ) peri->rxcnt++; // Keep track of counter
        return true;
    }
    return false;
     5ae:	4501                	li	a0,0
    if (peri->txn.rxbuffer != NULL && peri->rxcnt < peri->txn.rxlen) {
     5b0:	00f6e363          	bltu	a3,a5,5b6 <spi_empty_rx+0x12>
}
     5b4:	8082                	ret
            && !spi_read_word(peri->instance, &peri->txn.rxbuffer[peri->rxcnt])
     5b6:	4310                	lw	a2,0(a4)
     5b8:	c605                	beqz	a2,5e0 <spi_empty_rx+0x3c>
     5ba:	068a                	slli	a3,a3,0x2
     5bc:	96ae                	add	a3,a3,a1
     5be:	a821                	j	5d6 <spi_empty_rx+0x32>
    *dst = SPI_HW(spi)->RXDATA;
     5c0:	561c                	lw	a5,40(a2)
     5c2:	c29c                	sw	a5,0(a3)
        ) peri->rxcnt++; // Keep track of counter
     5c4:	5b5c                	lw	a5,52(a4)
            && !spi_read_word(peri->instance, &peri->txn.rxbuffer[peri->rxcnt])
     5c6:	5708                	lw	a0,40(a4)
        ) peri->rxcnt++; // Keep track of counter
     5c8:	0785                	addi	a5,a5,1
     5ca:	db5c                	sw	a5,52(a4)
            && !spi_read_word(peri->instance, &peri->txn.rxbuffer[peri->rxcnt])
     5cc:	00279693          	slli	a3,a5,0x2
     5d0:	00a7f863          	bgeu	a5,a0,5e0 <spi_empty_rx+0x3c>
     5d4:	96ae                	add	a3,a3,a1
     5d6:	4a5c                	lw	a5,20(a2)
    if (spi_get_rx_queue_depth(spi) == 0) return SPI_FLAG_RX_QUEUE_EMPTY;
     5d8:	83a1                	srli	a5,a5,0x8
     5da:	0ff7f793          	zext.b	a5,a5
     5de:	f3ed                	bnez	a5,5c0 <spi_empty_rx+0x1c>
    return false;
     5e0:	4505                	li	a0,1
     5e2:	8082                	ret
     5e4:	4501                	li	a0,0
}
     5e6:	8082                	ret

000005e8 <spi_event_handler>:
    peri->txn       = (spi_transaction_t) {0};
    peri->callbacks = NULL_CALLBACKS;
}

void spi_event_handler(spi_peripheral_t* peri, spi_event_e events) 
{
     5e8:	1141                	addi	sp,sp,-16
     5ea:	c426                	sw	s1,8(sp)
     5ec:	c24a                	sw	s2,4(sp)
     5ee:	c606                	sw	ra,12(sp)
    // Ready means it is ready to accept new command segments. So we have two
    // possibilities if the device is ready:
    //  1) It is ready but not idle
    //  2) It is ready and idle
    if (events & SPI_EVENT_READY) 
     5f0:	0105f793          	andi	a5,a1,16
{
     5f4:	892e                	mv	s2,a1
     5f6:	84aa                	mv	s1,a0
    if (events & SPI_EVENT_READY) 
     5f8:	cb99                	beqz	a5,60e <spi_event_handler+0x26>
    {
        // If SPI is ready and there are still commands to execute, issue next command
        if (peri->txn.segments != NULL && peri->scnt < peri->txn.seglen) 
     5fa:	4958                	lw	a4,20(a0)
     5fc:	c711                	beqz	a4,608 <spi_event_handler+0x20>
     5fe:	5554                	lw	a3,44(a0)
     600:	01854783          	lbu	a5,24(a0)
     604:	0ef6e063          	bltu	a3,a5,6e4 <spi_event_handler+0xfc>
        {
            spi_issue_next_seg(peri);
        }
        // If no more commands and SPI is idle, it means the transaction is over
        else if (events & SPI_EVENT_IDLE) 
     608:	02097793          	andi	a5,s2,32
     60c:	efad                	bnez	a5,686 <spi_event_handler+0x9e>
            // Reset all transaction related variables
            spi_reset_transaction(peri);
            return;
        }
    }
    if (events & SPI_EVENT_TXWM)
     60e:	00897793          	andi	a5,s2,8
     612:	e79d                	bnez	a5,640 <spi_event_handler+0x58>
        {
            peri->callbacks.txwm_cb(peri->txn.txbuffer, peri->txcnt, 
                                    peri->txn.rxbuffer, peri->rxcnt);
        }
    }
    if (events & SPI_EVENT_RXWM)
     614:	00497593          	andi	a1,s2,4
     618:	e591                	bnez	a1,624 <spi_event_handler+0x3c>
        {
            peri->callbacks.rxwm_cb(peri->txn.txbuffer, peri->txcnt, 
                                    peri->txn.rxbuffer, peri->rxcnt);
        }
    }
}
     61a:	40b2                	lw	ra,12(sp)
     61c:	44a2                	lw	s1,8(sp)
     61e:	4912                	lw	s2,4(sp)
     620:	0141                	addi	sp,sp,16
     622:	8082                	ret
        if (spi_empty_rx(peri) && peri->callbacks.rxwm_cb != NULL)
     624:	8526                	mv	a0,s1
     626:	3fbd                	jal	5a4 <spi_empty_rx>
     628:	d96d                	beqz	a0,61a <spi_event_handler+0x32>
     62a:	40bc                	lw	a5,64(s1)
     62c:	d7fd                	beqz	a5,61a <spi_event_handler+0x32>
            peri->callbacks.rxwm_cb(peri->txn.txbuffer, peri->txcnt, 
     62e:	58d4                	lw	a3,52(s1)
     630:	50d0                	lw	a2,36(s1)
     632:	588c                	lw	a1,48(s1)
     634:	4cc8                	lw	a0,28(s1)
}
     636:	40b2                	lw	ra,12(sp)
     638:	44a2                	lw	s1,8(sp)
     63a:	4912                	lw	s2,4(sp)
     63c:	0141                	addi	sp,sp,16
            peri->callbacks.rxwm_cb(peri->txn.txbuffer, peri->txcnt, 
     63e:	8782                	jr	a5
    if (peri->txn.txbuffer != NULL && peri->txcnt < peri->txn.txlen) {
     640:	4cc8                	lw	a0,28(s1)
     642:	d969                	beqz	a0,614 <spi_event_handler+0x2c>
     644:	589c                	lw	a5,48(s1)
     646:	0204a803          	lw	a6,32(s1)
     64a:	fd07f5e3          	bgeu	a5,a6,614 <spi_event_handler+0x2c>
            && !spi_write_word(peri->instance, peri->txn.txbuffer[peri->txcnt])
     64e:	4090                	lw	a2,0(s1)
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
     650:	c605                	beqz	a2,678 <spi_event_handler+0x90>
     652:	00279693          	slli	a3,a5,0x2
     656:	96aa                	add	a3,a3,a0
     658:	428c                	lw	a1,0(a3)
    if (spi_get_tx_queue_depth(spi) >= SPI_HOST_PARAM_TX_DEPTH) 
     65a:	04700893          	li	a7,71
     65e:	a031                	j	66a <spi_event_handler+0x82>
    SPI_HW(spi)->TXDATA = wdata;
     660:	d64c                	sw	a1,44(a2)
        ) peri->txcnt++; // Keep track of counter
     662:	d89c                	sw	a5,48(s1)
            && !spi_write_word(peri->instance, peri->txn.txbuffer[peri->txcnt])
     664:	00f80a63          	beq	a6,a5,678 <spi_event_handler+0x90>
     668:	428c                	lw	a1,0(a3)
     66a:	4a58                	lw	a4,20(a2)
        ) peri->txcnt++; // Keep track of counter
     66c:	0785                	addi	a5,a5,1
            && !spi_write_word(peri->instance, peri->txn.txbuffer[peri->txcnt])
     66e:	0691                	addi	a3,a3,4 # ff0004 <_sp+0xfb13c4>
    if (spi_get_tx_queue_depth(spi) >= SPI_HOST_PARAM_TX_DEPTH) 
     670:	0ff77713          	zext.b	a4,a4
     674:	fee8f6e3          	bgeu	a7,a4,660 <spi_event_handler+0x78>
        if (spi_fill_tx(peri) && peri->callbacks.txwm_cb != NULL)
     678:	5cdc                	lw	a5,60(s1)
     67a:	dfc9                	beqz	a5,614 <spi_event_handler+0x2c>
            peri->callbacks.txwm_cb(peri->txn.txbuffer, peri->txcnt, 
     67c:	58d4                	lw	a3,52(s1)
     67e:	50d0                	lw	a2,36(s1)
     680:	588c                	lw	a1,48(s1)
     682:	9782                	jalr	a5
     684:	bf41                	j	614 <spi_event_handler+0x2c>
            spi_set_events_enabled(peri->instance, SPI_EVENT_ALL, false);
     686:	409c                	lw	a5,0(s1)
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
     688:	cb81                	beqz	a5,698 <spi_event_handler+0xb0>
    else        SPI_HW(spi)->EVENT_ENABLE &= ~events;
     68a:	5f98                	lw	a4,56(a5)
     68c:	fc077713          	andi	a4,a4,-64
     690:	df98                	sw	a4,56(a5)
}

spi_return_flags_e spi_enable_evt_intr(spi_host_t* spi, bool enable)
{
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
    SPI_HW(spi)->INTR_ENABLE = bitfield_write(SPI_HW(spi)->INTR_ENABLE, BIT_MASK_1, 
     692:	43d8                	lw	a4,4(a5)
  bitfield &= ~(mask << index);
     694:	9b75                	andi	a4,a4,-3
     696:	c3d8                	sw	a4,4(a5)
            spi_empty_rx(peri);
     698:	8526                	mv	a0,s1
     69a:	3729                	jal	5a4 <spi_empty_rx>
            if (peri->callbacks.done_cb != NULL) 
     69c:	5c9c                	lw	a5,56(s1)
            peri->state = SPI_STATE_DONE;
     69e:	4711                	li	a4,4
     6a0:	c898                	sw	a4,16(s1)
            if (peri->callbacks.done_cb != NULL) 
     6a2:	c791                	beqz	a5,6ae <spi_event_handler+0xc6>
                peri->callbacks.done_cb(peri->txn.txbuffer, peri->txcnt, 
     6a4:	58d4                	lw	a3,52(s1)
     6a6:	50d0                	lw	a2,36(s1)
     6a8:	588c                	lw	a1,48(s1)
     6aa:	4cc8                	lw	a0,28(s1)
     6ac:	9782                	jalr	a5
    peri->scnt      = 0;
     6ae:	0204a623          	sw	zero,44(s1)
    peri->txcnt     = 0;
     6b2:	0204a823          	sw	zero,48(s1)
    peri->rxcnt     = 0;
     6b6:	0204aa23          	sw	zero,52(s1)
    peri->txn       = (spi_transaction_t) {0};
     6ba:	0004aa23          	sw	zero,20(s1)
     6be:	0004ac23          	sw	zero,24(s1)
     6c2:	0004ae23          	sw	zero,28(s1)
     6c6:	0204a023          	sw	zero,32(s1)
     6ca:	0204a223          	sw	zero,36(s1)
     6ce:	0204a423          	sw	zero,40(s1)
    peri->callbacks = NULL_CALLBACKS;
     6d2:	0204ac23          	sw	zero,56(s1)
     6d6:	0204ae23          	sw	zero,60(s1)
     6da:	0404a023          	sw	zero,64(s1)
     6de:	0404a223          	sw	zero,68(s1)
            return;
     6e2:	bf25                	j	61a <spi_event_handler+0x32>
    const spi_segment_t seg = peri->txn.segments[peri->scnt];
     6e4:	00269613          	slli	a2,a3,0x2
     6e8:	9732                	add	a4,a4,a2
     6ea:	4310                	lw	a2,0(a4)
    peri->scnt++;
     6ec:	0685                	addi	a3,a3,1
    const spi_segment_t seg = peri->txn.segments[peri->scnt];
     6ee:	01000537          	lui	a0,0x1000
     6f2:	01865593          	srli	a1,a2,0x18
     6f6:	89bd                	andi	a1,a1,15
  return (bitfield >> index) & mask;
     6f8:	0025d713          	srli	a4,a1,0x2
     6fc:	157d                	addi	a0,a0,-1 # ffffff <_sp+0xfc13bf>
        .csaat     = peri->txn.seglen == peri->scnt ? false : true,
     6fe:	8f95                	sub	a5,a5,a3
                             SPI_HOST_COMMAND_LEN_OFFSET, command.len);
    cmd_reg = bitfield_write(cmd_reg, BIT_MASK_1, 
                             SPI_HOST_COMMAND_CSAAT_BIT, command.csaat);
    cmd_reg = bitfield_write(cmd_reg, SPI_HOST_COMMAND_SPEED_MASK, 
                             SPI_HOST_COMMAND_SPEED_OFFSET, command.speed);
    cmd_reg = bitfield_write(cmd_reg, SPI_HOST_COMMAND_DIRECTION_MASK, 
     700:	898d                	andi	a1,a1,3
     702:	00f037b3          	snez	a5,a5
  bitfield |= (value & mask) << index;
     706:	0766                	slli	a4,a4,0x19
     708:	05ee                	slli	a1,a1,0x1b
    const spi_segment_t seg = peri->txn.segments[peri->scnt];
     70a:	8e69                	and	a2,a2,a0
    spi_set_command(peri->instance, cmd_reg);
     70c:	0004a803          	lw	a6,0(s1)
     710:	07e2                	slli	a5,a5,0x18
     712:	8f4d                	or	a4,a4,a1
        .len       = seg.len - 1, // -1 because of SPI Host IP specifications
     714:	167d                	addi	a2,a2,-1
     716:	8fd9                	or	a5,a5,a4
    cmd_reg = bitfield_write(cmd_reg, SPI_HOST_COMMAND_LEN_MASK, 
     718:	8e69                	and	a2,a2,a0
    peri->scnt++;
     71a:	d4d4                	sw	a3,44(s1)
     71c:	8fd1                	or	a5,a5,a2
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
     71e:	ee0808e3          	beqz	a6,60e <spi_event_handler+0x26>
  return (bitfield >> index) & mask;
     722:	0197d713          	srli	a4,a5,0x19
     726:	8b0d                	andi	a4,a4,3
    if (speed > SPI_SPEED_QUAD || direction > SPI_DIR_BIDIR || 
     728:	468d                	li	a3,3
     72a:	00d70e63          	beq	a4,a3,746 <spi_event_handler+0x15e>
     72e:	01b7d613          	srli	a2,a5,0x1b
     732:	00d60963          	beq	a2,a3,744 <spi_event_handler+0x15c>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
     736:	01482703          	lw	a4,20(a6)
    return spi_get_status(spi).ready ? SPI_TRISTATE_TRUE : SPI_TRISTATE_FALSE;
     73a:	ec075ae3          	bgez	a4,60e <spi_event_handler+0x26>
    SPI_HW(spi)->COMMAND = cmd_reg;
     73e:	02f82223          	sw	a5,36(a6)
    return SPI_FLAG_OK;
     742:	b5f1                	j	60e <spi_event_handler+0x26>
       (direction == SPI_DIR_BIDIR && speed != SPI_SPEED_STANDARD))
     744:	db6d                	beqz	a4,736 <spi_event_handler+0x14e>
    status.value = SPI_HW(spi)->STATUS; // Assuming SPI_HW(spi)->STATUS returns a uint32_t value representing the status
     746:	01482783          	lw	a5,20(a6)
     74a:	b5d1                	j	60e <spi_event_handler+0x26>

0000074c <spi_error_handler.isra.0>:

void spi_error_handler(spi_peripheral_t* peri, spi_error_e error) 
{
    // Disable event interrupts
    spi_set_events_enabled(peri->instance, SPI_EVENT_ALL, false);
     74c:	4114                	lw	a3,0(a0)
void spi_error_handler(spi_peripheral_t* peri, spi_error_e error) 
     74e:	1101                	addi	sp,sp,-32
     750:	cc26                	sw	s1,24(sp)
     752:	ce06                	sw	ra,28(sp)
     754:	84aa                	mv	s1,a0
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
     756:	ca81                	beqz	a3,766 <spi_error_handler.isra.0+0x1a>
    else        SPI_HW(spi)->EVENT_ENABLE &= ~events;
     758:	5e9c                	lw	a5,56(a3)
     75a:	fc07f793          	andi	a5,a5,-64
     75e:	de9c                	sw	a5,56(a3)
    SPI_HW(spi)->INTR_ENABLE = bitfield_write(SPI_HW(spi)->INTR_ENABLE, BIT_MASK_1, 
     760:	42dc                	lw	a5,4(a3)
  bitfield &= ~(mask << index);
     762:	9bf5                	andi	a5,a5,-3
     764:	c2dc                	sw	a5,4(a3)
    spi_enable_evt_intr   (peri->instance, false);
    // If there is a callback defined invoke it
    if (peri->callbacks.error_cb != NULL) 
     766:	40fc                	lw	a5,68(s1)
     768:	c799                	beqz	a5,776 <spi_error_handler.isra.0+0x2a>
    {
        peri->callbacks.error_cb(peri->txn.txbuffer, peri->txcnt, 
     76a:	58d4                	lw	a3,52(s1)
     76c:	50d0                	lw	a2,36(s1)
     76e:	588c                	lw	a1,48(s1)
     770:	4cc8                	lw	a0,28(s1)
     772:	9782                	jalr	a5
    spi_sw_reset(peri->instance);
     774:	4094                	lw	a3,0(s1)
    peri->scnt      = 0;
     776:	0204a623          	sw	zero,44(s1)
    peri->txcnt     = 0;
     77a:	0204a823          	sw	zero,48(s1)
    peri->rxcnt     = 0;
     77e:	0204aa23          	sw	zero,52(s1)
    peri->txn       = (spi_transaction_t) {0};
     782:	0004aa23          	sw	zero,20(s1)
     786:	0004ac23          	sw	zero,24(s1)
     78a:	0004ae23          	sw	zero,28(s1)
     78e:	0204a023          	sw	zero,32(s1)
     792:	0204a223          	sw	zero,36(s1)
     796:	0204a423          	sw	zero,40(s1)
    peri->callbacks = NULL_CALLBACKS;
     79a:	0204ac23          	sw	zero,56(s1)
     79e:	0204ae23          	sw	zero,60(s1)
     7a2:	0404a023          	sw	zero,64(s1)
     7a6:	0404a223          	sw	zero,68(s1)
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
     7aa:	c6c1                	beqz	a3,832 <spi_error_handler.isra.0+0xe6>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, BIT_MASK_1, 
     7ac:	4a9c                	lw	a5,16(a3)
  bitfield |= (value & mask) << index;
     7ae:	40000737          	lui	a4,0x40000
     7b2:	8fd9                	or	a5,a5,a4
     7b4:	ca9c                	sw	a5,16(a3)
     7b6:	4adc                	lw	a5,20(a3)
     7b8:	c63e                	sw	a5,12(sp)
    while (status.active || status.txqd || status.rxqd);
     7ba:	47b2                	lw	a5,12(sp)
     7bc:	00179713          	slli	a4,a5,0x1
     7c0:	fe074de3          	bltz	a4,7ba <spi_error_handler.isra.0+0x6e>
     7c4:	00c14783          	lbu	a5,12(sp)
     7c8:	fbed                	bnez	a5,7ba <spi_error_handler.isra.0+0x6e>
     7ca:	00d14783          	lbu	a5,13(sp)
     7ce:	f7f5                	bnez	a5,7ba <spi_error_handler.isra.0+0x6e>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, BIT_MASK_1, 
     7d0:	4a9c                	lw	a5,16(a3)
  bitfield &= ~(mask << index);
     7d2:	c0000737          	lui	a4,0xc0000
     7d6:	177d                	addi	a4,a4,-1 # bfffffff <_lma_data_end+0x7fff13bf>
     7d8:	8ff9                	and	a5,a5,a4
     7da:	ca9c                	sw	a5,16(a3)
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, BIT_MASK_1, 
     7dc:	4a9c                	lw	a5,16(a3)
  bitfield |= (value & mask) << index;
     7de:	80000637          	lui	a2,0x80000
     7e2:	20000737          	lui	a4,0x20000
     7e6:	8fd1                	or	a5,a5,a2
     7e8:	ca9c                	sw	a5,16(a3)
}

spi_return_flags_e spi_output_enable(spi_host_t* spi, bool enable)
{
    SPI_NULL_CHECK(spi, SPI_FLAG_NULL_PTR)
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, BIT_MASK_1, 
     7ea:	4a9c                	lw	a5,16(a3)
    if (watermark > SPI_HOST_PARAM_TX_DEPTH) return SPI_FLAG_WATERMARK_EXCEEDS;
     7ec:	04800613          	li	a2,72
     7f0:	8fd9                	or	a5,a5,a4
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, BIT_MASK_1, 
     7f2:	ca9c                	sw	a5,16(a3)
    if (enable) SPI_HW(spi)->ERROR_ENABLE |= errors;
     7f4:	5a9c                	lw	a5,48(a3)
     7f6:	01f7e793          	ori	a5,a5,31
     7fa:	da9c                	sw	a5,48(a3)
    SPI_HW(spi)->INTR_ENABLE = bitfield_write(SPI_HW(spi)->INTR_ENABLE, BIT_MASK_1, 
     7fc:	42dc                	lw	a5,4(a3)
     7fe:	0017e793          	ori	a5,a5,1
     802:	c2dc                	sw	a5,4(a3)
    spi_set_tx_watermark(peri->instance, peri->txwm);
     804:	0044c783          	lbu	a5,4(s1)
    spi_set_rx_watermark(peri->instance, peri->rxwm);
     808:	0054c703          	lbu	a4,5(s1)
    if (watermark > SPI_HOST_PARAM_TX_DEPTH) return SPI_FLAG_WATERMARK_EXCEEDS;
     80c:	00f66a63          	bltu	a2,a5,820 <spi_error_handler.isra.0+0xd4>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, 
     810:	4a90                	lw	a2,16(a3)
  bitfield &= ~(mask << index);
     812:	75c1                	lui	a1,0xffff0
     814:	0ff58593          	addi	a1,a1,255 # ffff00ff <_lma_data_end+0xbffe14bf>
  bitfield |= (value & mask) << index;
     818:	07a2                	slli	a5,a5,0x8
  bitfield &= ~(mask << index);
     81a:	8e6d                	and	a2,a2,a1
  bitfield |= (value & mask) << index;
     81c:	8fd1                	or	a5,a5,a2
     81e:	ca9c                	sw	a5,16(a3)
    if (watermark > SPI_HOST_PARAM_RX_DEPTH) return SPI_FLAG_WATERMARK_EXCEEDS;
     820:	04000793          	li	a5,64
     824:	00e7e763          	bltu	a5,a4,832 <spi_error_handler.isra.0+0xe6>
    SPI_HW(spi)->CONTROL = bitfield_write(SPI_HW(spi)->CONTROL, 
     828:	4a9c                	lw	a5,16(a3)
  bitfield &= ~(mask << index);
     82a:	f007f793          	andi	a5,a5,-256
  bitfield |= (value & mask) << index;
     82e:	8f5d                	or	a4,a4,a5
     830:	ca98                	sw	a4,16(a3)
                                 peri->txn.rxbuffer, peri->rxcnt);
    }
    spi_reset_peri(peri);
    // Set the state to error
    peri->state = SPI_STATE_ERROR;
}
     832:	40f2                	lw	ra,28(sp)
    peri->state = SPI_STATE_ERROR;
     834:	47a1                	li	a5,8
    peri->last_id = 0;
     836:	0004a423          	sw	zero,8(s1)
    peri->state = SPI_STATE_ERROR;
     83a:	c89c                	sw	a5,16(s1)
}
     83c:	44e2                	lw	s1,24(sp)
     83e:	6105                	addi	sp,sp,32
     840:	8082                	ret

00000842 <spi_get_events.isra.0>:
     842:	495c                	lw	a5,20(a0)
/**                                                                        **/
/*                            LOCAL FUNCTIONS                               */
/**                                                                        **/
/****************************************************************************/

spi_return_flags_e spi_get_events(spi_host_t* spi, spi_event_e* events) {
     844:	1141                	addi	sp,sp,-16
  bitfield &= ~(mask << index);
     846:	0005a803          	lw	a6,0(a1)
     84a:	c63e                	sw	a5,12(sp)
    volatile spi_status_t status = spi_get_status(spi);
    // Also, we do not need any NULL check since this function is made to be called
    // __ONLY__ from `handler_irq_spi`, `fic_irq_spi`, `fic_irq_spi_flash`.
    // Therefore we know that spi argument will not be NULL.
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_RXFULL_BIT,  status.rxfull);
     84c:	47b2                	lw	a5,12(sp)
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_TXEMPTY_BIT, status.txempty);
     84e:	46b2                	lw	a3,12(sp)
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_RXWM_BIT,    status.rxwm);
     850:	4532                	lw	a0,12(sp)
                             SPI_HOST_EVENT_ENABLE_RXFULL_BIT,  status.rxfull);
     852:	83e5                	srli	a5,a5,0x19
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_TXWM_BIT,    status.txwm);
     854:	4732                	lw	a4,12(sp)
                             SPI_HOST_EVENT_ENABLE_RXFULL_BIT,  status.rxfull);
     856:	8b85                	andi	a5,a5,1
  bitfield |= (value & mask) << index;
     858:	ffc87813          	andi	a6,a6,-4
                             SPI_HOST_EVENT_ENABLE_TXEMPTY_BIT, status.txempty);
     85c:	82ed                	srli	a3,a3,0x1b
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_READY_BIT,   status.ready);
     85e:	4632                	lw	a2,12(sp)
  bitfield &= ~(mask << index);
     860:	00f86833          	or	a6,a6,a5
  bitfield |= (value & mask) << index;
     864:	8a89                	andi	a3,a3,2
    *events = bitfield_write(*events, BIT_MASK_1, 
                             SPI_HOST_EVENT_ENABLE_IDLE_BIT,   ~status.active);
     866:	47b2                	lw	a5,12(sp)
     868:	0106e6b3          	or	a3,a3,a6
                             SPI_HOST_EVENT_ENABLE_RXWM_BIT,    status.rxwm);
     86c:	8149                	srli	a0,a0,0x12
     86e:	9acd                	andi	a3,a3,-13
     870:	8911                	andi	a0,a0,4
                             SPI_HOST_EVENT_ENABLE_TXWM_BIT,    status.txwm);
     872:	835d                	srli	a4,a4,0x17
  bitfield &= ~(mask << index);
     874:	8ec9                	or	a3,a3,a0
  bitfield |= (value & mask) << index;
     876:	8b21                	andi	a4,a4,8
                             SPI_HOST_EVENT_ENABLE_IDLE_BIT,   ~status.active);
     878:	83f9                	srli	a5,a5,0x1e
     87a:	8f55                	or	a4,a4,a3
     87c:	8b85                	andi	a5,a5,1
                             SPI_HOST_EVENT_ENABLE_READY_BIT,   status.ready);
     87e:	01f65693          	srli	a3,a2,0x1f
     882:	fcf77713          	andi	a4,a4,-49
     886:	0692                	slli	a3,a3,0x4
     888:	0017c793          	xori	a5,a5,1
  bitfield &= ~(mask << index);
     88c:	8f55                	or	a4,a4,a3
  bitfield |= (value & mask) << index;
     88e:	0796                	slli	a5,a5,0x5
     890:	8fd9                	or	a5,a5,a4
    *events = bitfield_write(*events, BIT_MASK_1, 
     892:	c19c                	sw	a5,0(a1)
    return SPI_FLAG_OK;
}
     894:	0141                	addi	sp,sp,16
     896:	8082                	ret

00000898 <_writestr>:
{
    return _write(fd,buf,cnt);
}

void _writestr(const void *ptr)
{
     898:	1141                	addi	sp,sp,-16
     89a:	c426                	sw	s1,8(sp)
     89c:	c606                	sw	ra,12(sp)
     89e:	84aa                	mv	s1,a0
    _write(STDOUT_FILENO, ptr, strlen(ptr)+1);
     8a0:	15e020ef          	jal	29fe <strlen>
}
     8a4:	40b2                	lw	ra,12(sp)
    _write(STDOUT_FILENO, ptr, strlen(ptr)+1);
     8a6:	85a6                	mv	a1,s1
}
     8a8:	44a2                	lw	s1,8(sp)
    _write(STDOUT_FILENO, ptr, strlen(ptr)+1);
     8aa:	00150613          	addi	a2,a0,1
     8ae:	4505                	li	a0,1
}
     8b0:	0141                	addi	sp,sp,16
    _write(STDOUT_FILENO, ptr, strlen(ptr)+1);
     8b2:	b169                	j	53c <_write>

000008b4 <print_exc_msg>:
/**
 * Default Error Handling
 * @param msg error message supplied by caller
 * TODO - this will be soon by a real print formatting
 */
static void print_exc_msg(const char *msg) {
     8b4:	1101                	addi	sp,sp,-32
     8b6:	ce06                	sw	ra,28(sp)
     8b8:	cc26                	sw	s1,24(sp)
  _writestr(msg );
     8ba:	3ff9                	jal	898 <_writestr>
  uint32_t mtval; 
  CSR_READ(CSR_REG_MTVAL, &mtval);
     8bc:	343024f3          	csrr	s1,mtval
  _writestr("MTVAL value is ");
     8c0:	650d                	lui	a0,0x3
     8c2:	7b450513          	addi	a0,a0,1972 # 37b4 <data_inputs.0+0x290>
     8c6:	3fc9                	jal	898 <_writestr>
  const char p[6] = {(mtval >> 24) & 0xFF, (mtval >> 16) & 0xFF, (mtval >> 8) & 0xFF, mtval & 0xFF, '\n', 0};
     8c8:	01049793          	slli	a5,s1,0x10
     8cc:	83c1                	srli	a5,a5,0x10
     8ce:	00849713          	slli	a4,s1,0x8
     8d2:	83a1                	srli	a5,a5,0x8
     8d4:	0184d693          	srli	a3,s1,0x18
     8d8:	8fd9                	or	a5,a5,a4
     8da:	80c1                	srli	s1,s1,0x10
     8dc:	4729                	li	a4,10
  _writestr(p);
     8de:	0028                	addi	a0,sp,8
  const char p[6] = {(mtval >> 24) & 0xFF, (mtval >> 16) & 0xFF, (mtval >> 8) & 0xFF, mtval & 0xFF, '\n', 0};
     8e0:	00d10423          	sb	a3,8(sp)
     8e4:	009104a3          	sb	s1,9(sp)
     8e8:	00f11523          	sh	a5,10(sp)
     8ec:	00e11623          	sh	a4,12(sp)
  _writestr(p);
     8f0:	3765                	jal	898 <_writestr>
  while (1) {
     8f2:	a001                	j	8f2 <print_exc_msg+0x3e>

000008f4 <handler_irq_fast_spi>:
    // call the weak fic handler
    fic_irq_ext_peripheral();
}

void handler_irq_fast_spi(void)
{
     8f4:	710d                	addi	sp,sp,-352
     8f6:	14112e23          	sw	ra,348(sp)
     8fa:	14512c23          	sw	t0,344(sp)
     8fe:	003022f3          	frcsr	t0
     902:	14a12423          	sw	a0,328(sp)
     906:	12e12c23          	sw	a4,312(sp)
     90a:	12f12a23          	sw	a5,308(sp)
     90e:	14512a23          	sw	t0,340(sp)
     912:	14612823          	sw	t1,336(sp)
     916:	14712623          	sw	t2,332(sp)
     91a:	14b12223          	sw	a1,324(sp)
     91e:	14c12023          	sw	a2,320(sp)
     922:	12d12e23          	sw	a3,316(sp)
     926:	13012823          	sw	a6,304(sp)
     92a:	13112623          	sw	a7,300(sp)
     92e:	13c12423          	sw	t3,296(sp)
     932:	13d12223          	sw	t4,292(sp)
     936:	13e12023          	sw	t5,288(sp)
     93a:	11f12e23          	sw	t6,284(sp)
     93e:	a602                	fsd	ft0,264(sp)
     940:	a206                	fsd	ft1,256(sp)
     942:	bd8a                	fsd	ft2,248(sp)
     944:	b98e                	fsd	ft3,240(sp)
     946:	b592                	fsd	ft4,232(sp)
     948:	b196                	fsd	ft5,224(sp)
     94a:	ad9a                	fsd	ft6,216(sp)
     94c:	a99e                	fsd	ft7,208(sp)
     94e:	a5a2                	fsd	fs0,200(sp)
     950:	a1a6                	fsd	fs1,192(sp)
     952:	bd2a                	fsd	fa0,184(sp)
     954:	b92e                	fsd	fa1,176(sp)
     956:	b532                	fsd	fa2,168(sp)
     958:	b136                	fsd	fa3,160(sp)
     95a:	ad3a                	fsd	fa4,152(sp)
     95c:	a93e                	fsd	fa5,144(sp)
     95e:	a542                	fsd	fa6,136(sp)
     960:	a146                	fsd	fa7,128(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     962:	200607b7          	lui	a5,0x20060
{
     966:	bcca                	fsd	fs2,120(sp)
     968:	b8ce                	fsd	fs3,112(sp)
     96a:	b4d2                	fsd	fs4,104(sp)
     96c:	b0d6                	fsd	fs5,96(sp)
     96e:	acda                	fsd	fs6,88(sp)
     970:	a8de                	fsd	fs7,80(sp)
     972:	a4e2                	fsd	fs8,72(sp)
     974:	a0e6                	fsd	fs9,64(sp)
     976:	bc6a                	fsd	fs10,56(sp)
     978:	b86e                	fsd	fs11,48(sp)
     97a:	b472                	fsd	ft8,40(sp)
     97c:	b076                	fsd	ft9,32(sp)
     97e:	ac7a                	fsd	ft10,24(sp)
     980:	a87e                	fsd	ft11,16(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     982:	4741                	li	a4,16
     984:	c3d8                	sw	a4,4(a5)
    *errors = bitfield_read(SPI_HW(spi)->ERROR_STATUS, SPI_ERROR_ALL, SPI_ERRORS_INDEX);
     986:	30010537          	lui	a0,0x30010
     98a:	595c                	lw	a5,52(a0)
  return (bitfield >> index) & mask;
     98c:	03f7f793          	andi	a5,a5,63
    if (errors) {
     990:	cfd9                	beqz	a5,a2e <handler_irq_fast_spi+0x13a>
/**
 * @brief Implementation of the weak function of the HAL
 */
void spi_intr_handler_error_host(spi_error_e errors) 
{
    if (SPI_NOT_BUSY(peripherals[SPI_IDX_HOST])) return;
     992:	67bd                	lui	a5,0xf
     994:	80078793          	addi	a5,a5,-2048 # e800 <peripherals>
     998:	4fb8                	lw	a4,88(a5)
     99a:	4789                	li	a5,2
     99c:	0af70c63          	beq	a4,a5,a54 <handler_irq_fast_spi+0x160>
    // The interrupt is cleared.
    clear_fast_interrupt(kSpi_fic_e);
    // call the weak fic handler
    fic_irq_spi();
}
     9a0:	15c12083          	lw	ra,348(sp)
     9a4:	15412283          	lw	t0,340(sp)
     9a8:	00329073          	fscsr	t0
     9ac:	15812283          	lw	t0,344(sp)
     9b0:	15012303          	lw	t1,336(sp)
     9b4:	14c12383          	lw	t2,332(sp)
     9b8:	14812503          	lw	a0,328(sp)
     9bc:	14412583          	lw	a1,324(sp)
     9c0:	14012603          	lw	a2,320(sp)
     9c4:	13c12683          	lw	a3,316(sp)
     9c8:	13812703          	lw	a4,312(sp)
     9cc:	13412783          	lw	a5,308(sp)
     9d0:	13012803          	lw	a6,304(sp)
     9d4:	12c12883          	lw	a7,300(sp)
     9d8:	12812e03          	lw	t3,296(sp)
     9dc:	12412e83          	lw	t4,292(sp)
     9e0:	12012f03          	lw	t5,288(sp)
     9e4:	11c12f83          	lw	t6,284(sp)
     9e8:	2032                	fld	ft0,264(sp)
     9ea:	2092                	fld	ft1,256(sp)
     9ec:	316e                	fld	ft2,248(sp)
     9ee:	31ce                	fld	ft3,240(sp)
     9f0:	322e                	fld	ft4,232(sp)
     9f2:	328e                	fld	ft5,224(sp)
     9f4:	236e                	fld	ft6,216(sp)
     9f6:	23ce                	fld	ft7,208(sp)
     9f8:	242e                	fld	fs0,200(sp)
     9fa:	248e                	fld	fs1,192(sp)
     9fc:	356a                	fld	fa0,184(sp)
     9fe:	35ca                	fld	fa1,176(sp)
     a00:	362a                	fld	fa2,168(sp)
     a02:	368a                	fld	fa3,160(sp)
     a04:	276a                	fld	fa4,152(sp)
     a06:	27ca                	fld	fa5,144(sp)
     a08:	282a                	fld	fa6,136(sp)
     a0a:	288a                	fld	fa7,128(sp)
     a0c:	3966                	fld	fs2,120(sp)
     a0e:	39c6                	fld	fs3,112(sp)
     a10:	3a26                	fld	fs4,104(sp)
     a12:	3a86                	fld	fs5,96(sp)
     a14:	2b66                	fld	fs6,88(sp)
     a16:	2bc6                	fld	fs7,80(sp)
     a18:	2c26                	fld	fs8,72(sp)
     a1a:	2c86                	fld	fs9,64(sp)
     a1c:	3d62                	fld	fs10,56(sp)
     a1e:	3dc2                	fld	fs11,48(sp)
     a20:	3e22                	fld	ft8,40(sp)
     a22:	3e82                	fld	ft9,32(sp)
     a24:	2f62                	fld	ft10,24(sp)
     a26:	2fc2                	fld	ft11,16(sp)
     a28:	6135                	addi	sp,sp,352
     a2a:	30200073          	mret

spi_return_flags_e spi_acknowledge_event(spi_host_t* spi) {
    // We do not need any NULL check since this function is made to be called
    // __ONLY__ from `handler_irq_spi`, `fic_irq_spi`, `fic_irq_spi_flash`.
    // Therefore we know that spi argument will not be NULL.
    SPI_HW(spi)->INTR_STATE = bitfield_write(SPI_HW(spi)->INTR_STATE, BIT_MASK_1, 
     a2e:	411c                	lw	a5,0(a0)
        spi_get_events(spi_host1, &events);
     a30:	006c                	addi	a1,sp,12
  bitfield |= (value & mask) << index;
     a32:	0027e793          	ori	a5,a5,2
    SPI_HW(spi)->INTR_STATE = bitfield_write(SPI_HW(spi)->INTR_STATE, BIT_MASK_1, 
     a36:	c11c                	sw	a5,0(a0)
        spi_get_events(spi_host1, &events);
     a38:	3529                	jal	842 <spi_get_events.isra.0>
    if (SPI_NOT_BUSY(peripherals[SPI_IDX_HOST])) return;
     a3a:	67bd                	lui	a5,0xf
     a3c:	80078793          	addi	a5,a5,-2048 # e800 <peripherals>
     a40:	4fb8                	lw	a4,88(a5)
     a42:	4789                	li	a5,2
     a44:	f4f71ee3          	bne	a4,a5,9a0 <handler_irq_fast_spi+0xac>
    spi_event_handler(&peripherals[SPI_IDX_HOST], events);
     a48:	45b2                	lw	a1,12(sp)
     a4a:	653d                	lui	a0,0xf
     a4c:	84850513          	addi	a0,a0,-1976 # e848 <peripherals+0x48>
     a50:	3e61                	jal	5e8 <spi_event_handler>
     a52:	b7b9                	j	9a0 <handler_irq_fast_spi+0xac>
    spi_error_handler(&peripherals[SPI_IDX_HOST], errors);
     a54:	653d                	lui	a0,0xf
     a56:	84850513          	addi	a0,a0,-1976 # e848 <peripherals+0x48>
     a5a:	39cd                	jal	74c <spi_error_handler.isra.0>
     a5c:	b791                	j	9a0 <handler_irq_fast_spi+0xac>
	...

00000a60 <handler_irq_fast_spi_flash>:

void handler_irq_fast_spi_flash(void)
{
     a60:	710d                	addi	sp,sp,-352
     a62:	14112e23          	sw	ra,348(sp)
     a66:	14512c23          	sw	t0,344(sp)
     a6a:	003022f3          	frcsr	t0
     a6e:	14a12423          	sw	a0,328(sp)
     a72:	12e12c23          	sw	a4,312(sp)
     a76:	12f12a23          	sw	a5,308(sp)
     a7a:	14512a23          	sw	t0,340(sp)
     a7e:	14612823          	sw	t1,336(sp)
     a82:	14712623          	sw	t2,332(sp)
     a86:	14b12223          	sw	a1,324(sp)
     a8a:	14c12023          	sw	a2,320(sp)
     a8e:	12d12e23          	sw	a3,316(sp)
     a92:	13012823          	sw	a6,304(sp)
     a96:	13112623          	sw	a7,300(sp)
     a9a:	13c12423          	sw	t3,296(sp)
     a9e:	13d12223          	sw	t4,292(sp)
     aa2:	13e12023          	sw	t5,288(sp)
     aa6:	11f12e23          	sw	t6,284(sp)
     aaa:	a602                	fsd	ft0,264(sp)
     aac:	a206                	fsd	ft1,256(sp)
     aae:	bd8a                	fsd	ft2,248(sp)
     ab0:	b98e                	fsd	ft3,240(sp)
     ab2:	b592                	fsd	ft4,232(sp)
     ab4:	b196                	fsd	ft5,224(sp)
     ab6:	ad9a                	fsd	ft6,216(sp)
     ab8:	a99e                	fsd	ft7,208(sp)
     aba:	a5a2                	fsd	fs0,200(sp)
     abc:	a1a6                	fsd	fs1,192(sp)
     abe:	bd2a                	fsd	fa0,184(sp)
     ac0:	b92e                	fsd	fa1,176(sp)
     ac2:	b532                	fsd	fa2,168(sp)
     ac4:	b136                	fsd	fa3,160(sp)
     ac6:	ad3a                	fsd	fa4,152(sp)
     ac8:	a93e                	fsd	fa5,144(sp)
     aca:	a542                	fsd	fa6,136(sp)
     acc:	a146                	fsd	fa7,128(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     ace:	200607b7          	lui	a5,0x20060
{
     ad2:	bcca                	fsd	fs2,120(sp)
     ad4:	b8ce                	fsd	fs3,112(sp)
     ad6:	b4d2                	fsd	fs4,104(sp)
     ad8:	b0d6                	fsd	fs5,96(sp)
     ada:	acda                	fsd	fs6,88(sp)
     adc:	a8de                	fsd	fs7,80(sp)
     ade:	a4e2                	fsd	fs8,72(sp)
     ae0:	a0e6                	fsd	fs9,64(sp)
     ae2:	bc6a                	fsd	fs10,56(sp)
     ae4:	b86e                	fsd	fs11,48(sp)
     ae6:	b472                	fsd	ft8,40(sp)
     ae8:	b076                	fsd	ft9,32(sp)
     aea:	ac7a                	fsd	ft10,24(sp)
     aec:	a87e                	fsd	ft11,16(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     aee:	02000713          	li	a4,32
     af2:	c3d8                	sw	a4,4(a5)
    *errors = bitfield_read(SPI_HW(spi)->ERROR_STATUS, SPI_ERROR_ALL, SPI_ERRORS_INDEX);
     af4:	20020537          	lui	a0,0x20020
     af8:	595c                	lw	a5,52(a0)
  return (bitfield >> index) & mask;
     afa:	03f7f793          	andi	a5,a5,63
    if (errors) {
     afe:	cfd9                	beqz	a5,b9c <handler_irq_fast_spi_flash+0x13c>
    if (SPI_NOT_BUSY(peripherals[SPI_IDX_FLASH])) return;
     b00:	653d                	lui	a0,0xf
     b02:	80050793          	addi	a5,a0,-2048 # e800 <peripherals>
     b06:	4b98                	lw	a4,16(a5)
     b08:	4789                	li	a5,2
     b0a:	0af70b63          	beq	a4,a5,bc0 <handler_irq_fast_spi_flash+0x160>
    // The interrupt is cleared.
    clear_fast_interrupt(kSpiFlash_fic_e);
    // call the weak fic handler
    fic_irq_spi_flash();
}
     b0e:	15c12083          	lw	ra,348(sp)
     b12:	15412283          	lw	t0,340(sp)
     b16:	00329073          	fscsr	t0
     b1a:	15812283          	lw	t0,344(sp)
     b1e:	15012303          	lw	t1,336(sp)
     b22:	14c12383          	lw	t2,332(sp)
     b26:	14812503          	lw	a0,328(sp)
     b2a:	14412583          	lw	a1,324(sp)
     b2e:	14012603          	lw	a2,320(sp)
     b32:	13c12683          	lw	a3,316(sp)
     b36:	13812703          	lw	a4,312(sp)
     b3a:	13412783          	lw	a5,308(sp)
     b3e:	13012803          	lw	a6,304(sp)
     b42:	12c12883          	lw	a7,300(sp)
     b46:	12812e03          	lw	t3,296(sp)
     b4a:	12412e83          	lw	t4,292(sp)
     b4e:	12012f03          	lw	t5,288(sp)
     b52:	11c12f83          	lw	t6,284(sp)
     b56:	2032                	fld	ft0,264(sp)
     b58:	2092                	fld	ft1,256(sp)
     b5a:	316e                	fld	ft2,248(sp)
     b5c:	31ce                	fld	ft3,240(sp)
     b5e:	322e                	fld	ft4,232(sp)
     b60:	328e                	fld	ft5,224(sp)
     b62:	236e                	fld	ft6,216(sp)
     b64:	23ce                	fld	ft7,208(sp)
     b66:	242e                	fld	fs0,200(sp)
     b68:	248e                	fld	fs1,192(sp)
     b6a:	356a                	fld	fa0,184(sp)
     b6c:	35ca                	fld	fa1,176(sp)
     b6e:	362a                	fld	fa2,168(sp)
     b70:	368a                	fld	fa3,160(sp)
     b72:	276a                	fld	fa4,152(sp)
     b74:	27ca                	fld	fa5,144(sp)
     b76:	282a                	fld	fa6,136(sp)
     b78:	288a                	fld	fa7,128(sp)
     b7a:	3966                	fld	fs2,120(sp)
     b7c:	39c6                	fld	fs3,112(sp)
     b7e:	3a26                	fld	fs4,104(sp)
     b80:	3a86                	fld	fs5,96(sp)
     b82:	2b66                	fld	fs6,88(sp)
     b84:	2bc6                	fld	fs7,80(sp)
     b86:	2c26                	fld	fs8,72(sp)
     b88:	2c86                	fld	fs9,64(sp)
     b8a:	3d62                	fld	fs10,56(sp)
     b8c:	3dc2                	fld	fs11,48(sp)
     b8e:	3e22                	fld	ft8,40(sp)
     b90:	3e82                	fld	ft9,32(sp)
     b92:	2f62                	fld	ft10,24(sp)
     b94:	2fc2                	fld	ft11,16(sp)
     b96:	6135                	addi	sp,sp,352
     b98:	30200073          	mret
    SPI_HW(spi)->INTR_STATE = bitfield_write(SPI_HW(spi)->INTR_STATE, BIT_MASK_1, 
     b9c:	411c                	lw	a5,0(a0)
        spi_get_events(spi_flash, &events);
     b9e:	006c                	addi	a1,sp,12
  bitfield |= (value & mask) << index;
     ba0:	0027e793          	ori	a5,a5,2
    SPI_HW(spi)->INTR_STATE = bitfield_write(SPI_HW(spi)->INTR_STATE, BIT_MASK_1, 
     ba4:	c11c                	sw	a5,0(a0)
        spi_get_events(spi_flash, &events);
     ba6:	3971                	jal	842 <spi_get_events.isra.0>
    if (SPI_NOT_BUSY(peripherals[SPI_IDX_FLASH])) return;
     ba8:	653d                	lui	a0,0xf
     baa:	80050793          	addi	a5,a0,-2048 # e800 <peripherals>
     bae:	4b98                	lw	a4,16(a5)
     bb0:	4789                	li	a5,2
     bb2:	f4f71ee3          	bne	a4,a5,b0e <handler_irq_fast_spi_flash+0xae>
    spi_event_handler(&peripherals[SPI_IDX_FLASH], events);
     bb6:	45b2                	lw	a1,12(sp)
     bb8:	80050513          	addi	a0,a0,-2048
     bbc:	3435                	jal	5e8 <spi_event_handler>
     bbe:	bf81                	j	b0e <handler_irq_fast_spi_flash+0xae>
    spi_error_handler(&peripherals[SPI_IDX_FLASH], errors);
     bc0:	80050513          	addi	a0,a0,-2048
     bc4:	3661                	jal	74c <spi_error_handler.isra.0>
     bc6:	b7a1                	j	b0e <handler_irq_fast_spi_flash+0xae>

00000bc8 <handler_irq_external>:
/*                           EXPORTED FUNCTIONS                             */
/**                                                                        **/
/****************************************************************************/

void handler_irq_external(void)
{
     bc8:	710d                	addi	sp,sp,-352
     bca:	14112e23          	sw	ra,348(sp)
     bce:	14512c23          	sw	t0,344(sp)
     bd2:	003022f3          	frcsr	t0
     bd6:	14512a23          	sw	t0,340(sp)
     bda:	14612823          	sw	t1,336(sp)
     bde:	14712623          	sw	t2,332(sp)
     be2:	14912423          	sw	s1,328(sp)
     be6:	14a12223          	sw	a0,324(sp)
     bea:	14b12023          	sw	a1,320(sp)
     bee:	12c12e23          	sw	a2,316(sp)
     bf2:	12d12c23          	sw	a3,312(sp)
     bf6:	12e12a23          	sw	a4,308(sp)
     bfa:	12f12823          	sw	a5,304(sp)
     bfe:	13012623          	sw	a6,300(sp)
     c02:	13112423          	sw	a7,296(sp)
     c06:	13212223          	sw	s2,292(sp)
     c0a:	13c12023          	sw	t3,288(sp)
     c0e:	11d12e23          	sw	t4,284(sp)
     c12:	11e12c23          	sw	t5,280(sp)
     c16:	11f12a23          	sw	t6,276(sp)
     c1a:	bd82                	fsd	ft0,248(sp)
     c1c:	b986                	fsd	ft1,240(sp)
     c1e:	b58a                	fsd	ft2,232(sp)
     c20:	b18e                	fsd	ft3,224(sp)
     c22:	ad92                	fsd	ft4,216(sp)
     c24:	a996                	fsd	ft5,208(sp)
     c26:	a59a                	fsd	ft6,200(sp)
     c28:	a19e                	fsd	ft7,192(sp)
     c2a:	bd22                	fsd	fs0,184(sp)
     c2c:	b926                	fsd	fs1,176(sp)
     c2e:	b52a                	fsd	fa0,168(sp)
     c30:	b12e                	fsd	fa1,160(sp)
     c32:	ad32                	fsd	fa2,152(sp)
     c34:	a936                	fsd	fa3,144(sp)
     c36:	a53a                	fsd	fa4,136(sp)
  if (claim_data == NULL)
  {
    return kPlicBadArg;
  }

  *claim_data = rv_plic_peri->CC0;
     c38:	300004b7          	lui	s1,0x30000
{
     c3c:	a13e                	fsd	fa5,128(sp)
  *claim_data = rv_plic_peri->CC0;
     c3e:	20c4a903          	lw	s2,524(s1) # 3000020c <_sp+0x2ffc15cc>
{
     c42:	bcc2                	fsd	fa6,120(sp)
     c44:	b8c6                	fsd	fa7,112(sp)
     c46:	b4ca                	fsd	fs2,104(sp)
     c48:	b0ce                	fsd	fs3,96(sp)
     c4a:	acd2                	fsd	fs4,88(sp)
     c4c:	a8d6                	fsd	fs5,80(sp)
     c4e:	a4da                	fsd	fs6,72(sp)
     c50:	a0de                	fsd	fs7,64(sp)
     c52:	bc62                	fsd	fs8,56(sp)
     c54:	b866                	fsd	fs9,48(sp)
     c56:	b46a                	fsd	fs10,40(sp)
     c58:	b06e                	fsd	fs11,32(sp)
     c5a:	ac72                	fsd	ft8,24(sp)
     c5c:	a876                	fsd	ft9,16(sp)
     c5e:	a47a                	fsd	ft10,8(sp)
     c60:	a07e                	fsd	ft11,0(sp)
    handlers[int_id](int_id);
     c62:	4781                	li	a5,0
     c64:	854a                	mv	a0,s2
     c66:	9782                	jalr	a5
}
     c68:	15c12083          	lw	ra,348(sp)
     c6c:	15412283          	lw	t0,340(sp)
    return kPlicBadArg;
  }

  // Write back the claimed IRQ ID to the target specific CC register,
  // to notify the PLIC of the IRQ completion.
  rv_plic_peri->CC0 = *complete_data;
     c70:	2124a623          	sw	s2,524(s1)
}
     c74:	00329073          	fscsr	t0
     c78:	15812283          	lw	t0,344(sp)
     c7c:	15012303          	lw	t1,336(sp)
     c80:	14c12383          	lw	t2,332(sp)
     c84:	14812483          	lw	s1,328(sp)
     c88:	14412503          	lw	a0,324(sp)
     c8c:	14012583          	lw	a1,320(sp)
     c90:	13c12603          	lw	a2,316(sp)
     c94:	13812683          	lw	a3,312(sp)
     c98:	13412703          	lw	a4,308(sp)
     c9c:	13012783          	lw	a5,304(sp)
     ca0:	12c12803          	lw	a6,300(sp)
     ca4:	12812883          	lw	a7,296(sp)
     ca8:	12412903          	lw	s2,292(sp)
     cac:	12012e03          	lw	t3,288(sp)
     cb0:	11c12e83          	lw	t4,284(sp)
     cb4:	11812f03          	lw	t5,280(sp)
     cb8:	11412f83          	lw	t6,276(sp)
     cbc:	306e                	fld	ft0,248(sp)
     cbe:	30ce                	fld	ft1,240(sp)
     cc0:	312e                	fld	ft2,232(sp)
     cc2:	318e                	fld	ft3,224(sp)
     cc4:	226e                	fld	ft4,216(sp)
     cc6:	22ce                	fld	ft5,208(sp)
     cc8:	232e                	fld	ft6,200(sp)
     cca:	238e                	fld	ft7,192(sp)
     ccc:	346a                	fld	fs0,184(sp)
     cce:	34ca                	fld	fs1,176(sp)
     cd0:	352a                	fld	fa0,168(sp)
     cd2:	358a                	fld	fa1,160(sp)
     cd4:	266a                	fld	fa2,152(sp)
     cd6:	26ca                	fld	fa3,144(sp)
     cd8:	272a                	fld	fa4,136(sp)
     cda:	278a                	fld	fa5,128(sp)
     cdc:	3866                	fld	fa6,120(sp)
     cde:	38c6                	fld	fa7,112(sp)
     ce0:	3926                	fld	fs2,104(sp)
     ce2:	3986                	fld	fs3,96(sp)
     ce4:	2a66                	fld	fs4,88(sp)
     ce6:	2ac6                	fld	fs5,80(sp)
     ce8:	2b26                	fld	fs6,72(sp)
     cea:	2b86                	fld	fs7,64(sp)
     cec:	3c62                	fld	fs8,56(sp)
     cee:	3cc2                	fld	fs9,48(sp)
     cf0:	3d22                	fld	fs10,40(sp)
     cf2:	3d82                	fld	fs11,32(sp)
     cf4:	2e62                	fld	ft8,24(sp)
     cf6:	2ec2                	fld	ft9,16(sp)
     cf8:	2f22                	fld	ft10,8(sp)
     cfa:	2f82                	fld	ft11,0(sp)
     cfc:	6135                	addi	sp,sp,352
     cfe:	30200073          	mret
	...

00000d04 <handler_irq_fast_timer_1>:
{
     d04:	714d                	addi	sp,sp,-336
     d06:	14112623          	sw	ra,332(sp)
     d0a:	14512423          	sw	t0,328(sp)
     d0e:	003022f3          	frcsr	t0
     d12:	14512223          	sw	t0,324(sp)
     d16:	14612023          	sw	t1,320(sp)
     d1a:	12712e23          	sw	t2,316(sp)
     d1e:	12a12c23          	sw	a0,312(sp)
     d22:	12b12a23          	sw	a1,308(sp)
     d26:	12c12823          	sw	a2,304(sp)
     d2a:	12d12623          	sw	a3,300(sp)
     d2e:	12e12423          	sw	a4,296(sp)
     d32:	12f12223          	sw	a5,292(sp)
     d36:	13012023          	sw	a6,288(sp)
     d3a:	11112e23          	sw	a7,284(sp)
     d3e:	11c12c23          	sw	t3,280(sp)
     d42:	11d12a23          	sw	t4,276(sp)
     d46:	11e12823          	sw	t5,272(sp)
     d4a:	11f12623          	sw	t6,268(sp)
     d4e:	bd82                	fsd	ft0,248(sp)
     d50:	b986                	fsd	ft1,240(sp)
     d52:	b58a                	fsd	ft2,232(sp)
     d54:	b18e                	fsd	ft3,224(sp)
     d56:	ad92                	fsd	ft4,216(sp)
     d58:	a996                	fsd	ft5,208(sp)
     d5a:	a59a                	fsd	ft6,200(sp)
     d5c:	a19e                	fsd	ft7,192(sp)
     d5e:	bd22                	fsd	fs0,184(sp)
     d60:	b926                	fsd	fs1,176(sp)
     d62:	b52a                	fsd	fa0,168(sp)
     d64:	b12e                	fsd	fa1,160(sp)
     d66:	ad32                	fsd	fa2,152(sp)
     d68:	a936                	fsd	fa3,144(sp)
     d6a:	a53a                	fsd	fa4,136(sp)
     d6c:	a13e                	fsd	fa5,128(sp)
     d6e:	bcc2                	fsd	fa6,120(sp)
     d70:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     d72:	200607b7          	lui	a5,0x20060
{
     d76:	b4ca                	fsd	fs2,104(sp)
     d78:	b0ce                	fsd	fs3,96(sp)
     d7a:	acd2                	fsd	fs4,88(sp)
     d7c:	a8d6                	fsd	fs5,80(sp)
     d7e:	a4da                	fsd	fs6,72(sp)
     d80:	a0de                	fsd	fs7,64(sp)
     d82:	bc62                	fsd	fs8,56(sp)
     d84:	b866                	fsd	fs9,48(sp)
     d86:	b46a                	fsd	fs10,40(sp)
     d88:	b06e                	fsd	fs11,32(sp)
     d8a:	ac72                	fsd	ft8,24(sp)
     d8c:	a876                	fsd	ft9,16(sp)
     d8e:	a47a                	fsd	ft10,8(sp)
     d90:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     d92:	4705                	li	a4,1
     d94:	c3d8                	sw	a4,4(a5)
    fic_irq_timer_1();
     d96:	f94ff0ef          	jal	52a <fic_irq_timer_1>
}
     d9a:	14c12083          	lw	ra,332(sp)
     d9e:	14412283          	lw	t0,324(sp)
     da2:	00329073          	fscsr	t0
     da6:	14812283          	lw	t0,328(sp)
     daa:	14012303          	lw	t1,320(sp)
     dae:	13c12383          	lw	t2,316(sp)
     db2:	13812503          	lw	a0,312(sp)
     db6:	13412583          	lw	a1,308(sp)
     dba:	13012603          	lw	a2,304(sp)
     dbe:	12c12683          	lw	a3,300(sp)
     dc2:	12812703          	lw	a4,296(sp)
     dc6:	12412783          	lw	a5,292(sp)
     dca:	12012803          	lw	a6,288(sp)
     dce:	11c12883          	lw	a7,284(sp)
     dd2:	11812e03          	lw	t3,280(sp)
     dd6:	11412e83          	lw	t4,276(sp)
     dda:	11012f03          	lw	t5,272(sp)
     dde:	10c12f83          	lw	t6,268(sp)
     de2:	306e                	fld	ft0,248(sp)
     de4:	30ce                	fld	ft1,240(sp)
     de6:	312e                	fld	ft2,232(sp)
     de8:	318e                	fld	ft3,224(sp)
     dea:	226e                	fld	ft4,216(sp)
     dec:	22ce                	fld	ft5,208(sp)
     dee:	232e                	fld	ft6,200(sp)
     df0:	238e                	fld	ft7,192(sp)
     df2:	346a                	fld	fs0,184(sp)
     df4:	34ca                	fld	fs1,176(sp)
     df6:	352a                	fld	fa0,168(sp)
     df8:	358a                	fld	fa1,160(sp)
     dfa:	266a                	fld	fa2,152(sp)
     dfc:	26ca                	fld	fa3,144(sp)
     dfe:	272a                	fld	fa4,136(sp)
     e00:	278a                	fld	fa5,128(sp)
     e02:	3866                	fld	fa6,120(sp)
     e04:	38c6                	fld	fa7,112(sp)
     e06:	3926                	fld	fs2,104(sp)
     e08:	3986                	fld	fs3,96(sp)
     e0a:	2a66                	fld	fs4,88(sp)
     e0c:	2ac6                	fld	fs5,80(sp)
     e0e:	2b26                	fld	fs6,72(sp)
     e10:	2b86                	fld	fs7,64(sp)
     e12:	3c62                	fld	fs8,56(sp)
     e14:	3cc2                	fld	fs9,48(sp)
     e16:	3d22                	fld	fs10,40(sp)
     e18:	3d82                	fld	fs11,32(sp)
     e1a:	2e62                	fld	ft8,24(sp)
     e1c:	2ec2                	fld	ft9,16(sp)
     e1e:	2f22                	fld	ft10,8(sp)
     e20:	2f82                	fld	ft11,0(sp)
     e22:	6171                	addi	sp,sp,336
     e24:	30200073          	mret
     e28:	0000                	unimp
	...

00000e2c <handler_irq_fast_timer_2>:
{
     e2c:	714d                	addi	sp,sp,-336
     e2e:	14112623          	sw	ra,332(sp)
     e32:	14512423          	sw	t0,328(sp)
     e36:	003022f3          	frcsr	t0
     e3a:	14512223          	sw	t0,324(sp)
     e3e:	14612023          	sw	t1,320(sp)
     e42:	12712e23          	sw	t2,316(sp)
     e46:	12a12c23          	sw	a0,312(sp)
     e4a:	12b12a23          	sw	a1,308(sp)
     e4e:	12c12823          	sw	a2,304(sp)
     e52:	12d12623          	sw	a3,300(sp)
     e56:	12e12423          	sw	a4,296(sp)
     e5a:	12f12223          	sw	a5,292(sp)
     e5e:	13012023          	sw	a6,288(sp)
     e62:	11112e23          	sw	a7,284(sp)
     e66:	11c12c23          	sw	t3,280(sp)
     e6a:	11d12a23          	sw	t4,276(sp)
     e6e:	11e12823          	sw	t5,272(sp)
     e72:	11f12623          	sw	t6,268(sp)
     e76:	bd82                	fsd	ft0,248(sp)
     e78:	b986                	fsd	ft1,240(sp)
     e7a:	b58a                	fsd	ft2,232(sp)
     e7c:	b18e                	fsd	ft3,224(sp)
     e7e:	ad92                	fsd	ft4,216(sp)
     e80:	a996                	fsd	ft5,208(sp)
     e82:	a59a                	fsd	ft6,200(sp)
     e84:	a19e                	fsd	ft7,192(sp)
     e86:	bd22                	fsd	fs0,184(sp)
     e88:	b926                	fsd	fs1,176(sp)
     e8a:	b52a                	fsd	fa0,168(sp)
     e8c:	b12e                	fsd	fa1,160(sp)
     e8e:	ad32                	fsd	fa2,152(sp)
     e90:	a936                	fsd	fa3,144(sp)
     e92:	a53a                	fsd	fa4,136(sp)
     e94:	a13e                	fsd	fa5,128(sp)
     e96:	bcc2                	fsd	fa6,120(sp)
     e98:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     e9a:	200607b7          	lui	a5,0x20060
{
     e9e:	b4ca                	fsd	fs2,104(sp)
     ea0:	b0ce                	fsd	fs3,96(sp)
     ea2:	acd2                	fsd	fs4,88(sp)
     ea4:	a8d6                	fsd	fs5,80(sp)
     ea6:	a4da                	fsd	fs6,72(sp)
     ea8:	a0de                	fsd	fs7,64(sp)
     eaa:	bc62                	fsd	fs8,56(sp)
     eac:	b866                	fsd	fs9,48(sp)
     eae:	b46a                	fsd	fs10,40(sp)
     eb0:	b06e                	fsd	fs11,32(sp)
     eb2:	ac72                	fsd	ft8,24(sp)
     eb4:	a876                	fsd	ft9,16(sp)
     eb6:	a47a                	fsd	ft10,8(sp)
     eb8:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     eba:	4709                	li	a4,2
     ebc:	c3d8                	sw	a4,4(a5)
    fic_irq_timer_2();
     ebe:	e6cff0ef          	jal	52a <fic_irq_timer_1>
}
     ec2:	14c12083          	lw	ra,332(sp)
     ec6:	14412283          	lw	t0,324(sp)
     eca:	00329073          	fscsr	t0
     ece:	14812283          	lw	t0,328(sp)
     ed2:	14012303          	lw	t1,320(sp)
     ed6:	13c12383          	lw	t2,316(sp)
     eda:	13812503          	lw	a0,312(sp)
     ede:	13412583          	lw	a1,308(sp)
     ee2:	13012603          	lw	a2,304(sp)
     ee6:	12c12683          	lw	a3,300(sp)
     eea:	12812703          	lw	a4,296(sp)
     eee:	12412783          	lw	a5,292(sp)
     ef2:	12012803          	lw	a6,288(sp)
     ef6:	11c12883          	lw	a7,284(sp)
     efa:	11812e03          	lw	t3,280(sp)
     efe:	11412e83          	lw	t4,276(sp)
     f02:	11012f03          	lw	t5,272(sp)
     f06:	10c12f83          	lw	t6,268(sp)
     f0a:	306e                	fld	ft0,248(sp)
     f0c:	30ce                	fld	ft1,240(sp)
     f0e:	312e                	fld	ft2,232(sp)
     f10:	318e                	fld	ft3,224(sp)
     f12:	226e                	fld	ft4,216(sp)
     f14:	22ce                	fld	ft5,208(sp)
     f16:	232e                	fld	ft6,200(sp)
     f18:	238e                	fld	ft7,192(sp)
     f1a:	346a                	fld	fs0,184(sp)
     f1c:	34ca                	fld	fs1,176(sp)
     f1e:	352a                	fld	fa0,168(sp)
     f20:	358a                	fld	fa1,160(sp)
     f22:	266a                	fld	fa2,152(sp)
     f24:	26ca                	fld	fa3,144(sp)
     f26:	272a                	fld	fa4,136(sp)
     f28:	278a                	fld	fa5,128(sp)
     f2a:	3866                	fld	fa6,120(sp)
     f2c:	38c6                	fld	fa7,112(sp)
     f2e:	3926                	fld	fs2,104(sp)
     f30:	3986                	fld	fs3,96(sp)
     f32:	2a66                	fld	fs4,88(sp)
     f34:	2ac6                	fld	fs5,80(sp)
     f36:	2b26                	fld	fs6,72(sp)
     f38:	2b86                	fld	fs7,64(sp)
     f3a:	3c62                	fld	fs8,56(sp)
     f3c:	3cc2                	fld	fs9,48(sp)
     f3e:	3d22                	fld	fs10,40(sp)
     f40:	3d82                	fld	fs11,32(sp)
     f42:	2e62                	fld	ft8,24(sp)
     f44:	2ec2                	fld	ft9,16(sp)
     f46:	2f22                	fld	ft10,8(sp)
     f48:	2f82                	fld	ft11,0(sp)
     f4a:	6171                	addi	sp,sp,336
     f4c:	30200073          	mret
     f50:	0000                	unimp
	...

00000f54 <handler_irq_fast_timer_3>:
{
     f54:	714d                	addi	sp,sp,-336
     f56:	14112623          	sw	ra,332(sp)
     f5a:	14512423          	sw	t0,328(sp)
     f5e:	003022f3          	frcsr	t0
     f62:	14512223          	sw	t0,324(sp)
     f66:	14612023          	sw	t1,320(sp)
     f6a:	12712e23          	sw	t2,316(sp)
     f6e:	12a12c23          	sw	a0,312(sp)
     f72:	12b12a23          	sw	a1,308(sp)
     f76:	12c12823          	sw	a2,304(sp)
     f7a:	12d12623          	sw	a3,300(sp)
     f7e:	12e12423          	sw	a4,296(sp)
     f82:	12f12223          	sw	a5,292(sp)
     f86:	13012023          	sw	a6,288(sp)
     f8a:	11112e23          	sw	a7,284(sp)
     f8e:	11c12c23          	sw	t3,280(sp)
     f92:	11d12a23          	sw	t4,276(sp)
     f96:	11e12823          	sw	t5,272(sp)
     f9a:	11f12623          	sw	t6,268(sp)
     f9e:	bd82                	fsd	ft0,248(sp)
     fa0:	b986                	fsd	ft1,240(sp)
     fa2:	b58a                	fsd	ft2,232(sp)
     fa4:	b18e                	fsd	ft3,224(sp)
     fa6:	ad92                	fsd	ft4,216(sp)
     fa8:	a996                	fsd	ft5,208(sp)
     faa:	a59a                	fsd	ft6,200(sp)
     fac:	a19e                	fsd	ft7,192(sp)
     fae:	bd22                	fsd	fs0,184(sp)
     fb0:	b926                	fsd	fs1,176(sp)
     fb2:	b52a                	fsd	fa0,168(sp)
     fb4:	b12e                	fsd	fa1,160(sp)
     fb6:	ad32                	fsd	fa2,152(sp)
     fb8:	a936                	fsd	fa3,144(sp)
     fba:	a53a                	fsd	fa4,136(sp)
     fbc:	a13e                	fsd	fa5,128(sp)
     fbe:	bcc2                	fsd	fa6,120(sp)
     fc0:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     fc2:	200607b7          	lui	a5,0x20060
{
     fc6:	b4ca                	fsd	fs2,104(sp)
     fc8:	b0ce                	fsd	fs3,96(sp)
     fca:	acd2                	fsd	fs4,88(sp)
     fcc:	a8d6                	fsd	fs5,80(sp)
     fce:	a4da                	fsd	fs6,72(sp)
     fd0:	a0de                	fsd	fs7,64(sp)
     fd2:	bc62                	fsd	fs8,56(sp)
     fd4:	b866                	fsd	fs9,48(sp)
     fd6:	b46a                	fsd	fs10,40(sp)
     fd8:	b06e                	fsd	fs11,32(sp)
     fda:	ac72                	fsd	ft8,24(sp)
     fdc:	a876                	fsd	ft9,16(sp)
     fde:	a47a                	fsd	ft10,8(sp)
     fe0:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
     fe2:	4711                	li	a4,4
     fe4:	c3d8                	sw	a4,4(a5)
    fic_irq_timer_3();
     fe6:	d44ff0ef          	jal	52a <fic_irq_timer_1>
}
     fea:	14c12083          	lw	ra,332(sp)
     fee:	14412283          	lw	t0,324(sp)
     ff2:	00329073          	fscsr	t0
     ff6:	14812283          	lw	t0,328(sp)
     ffa:	14012303          	lw	t1,320(sp)
     ffe:	13c12383          	lw	t2,316(sp)
    1002:	13812503          	lw	a0,312(sp)
    1006:	13412583          	lw	a1,308(sp)
    100a:	13012603          	lw	a2,304(sp)
    100e:	12c12683          	lw	a3,300(sp)
    1012:	12812703          	lw	a4,296(sp)
    1016:	12412783          	lw	a5,292(sp)
    101a:	12012803          	lw	a6,288(sp)
    101e:	11c12883          	lw	a7,284(sp)
    1022:	11812e03          	lw	t3,280(sp)
    1026:	11412e83          	lw	t4,276(sp)
    102a:	11012f03          	lw	t5,272(sp)
    102e:	10c12f83          	lw	t6,268(sp)
    1032:	306e                	fld	ft0,248(sp)
    1034:	30ce                	fld	ft1,240(sp)
    1036:	312e                	fld	ft2,232(sp)
    1038:	318e                	fld	ft3,224(sp)
    103a:	226e                	fld	ft4,216(sp)
    103c:	22ce                	fld	ft5,208(sp)
    103e:	232e                	fld	ft6,200(sp)
    1040:	238e                	fld	ft7,192(sp)
    1042:	346a                	fld	fs0,184(sp)
    1044:	34ca                	fld	fs1,176(sp)
    1046:	352a                	fld	fa0,168(sp)
    1048:	358a                	fld	fa1,160(sp)
    104a:	266a                	fld	fa2,152(sp)
    104c:	26ca                	fld	fa3,144(sp)
    104e:	272a                	fld	fa4,136(sp)
    1050:	278a                	fld	fa5,128(sp)
    1052:	3866                	fld	fa6,120(sp)
    1054:	38c6                	fld	fa7,112(sp)
    1056:	3926                	fld	fs2,104(sp)
    1058:	3986                	fld	fs3,96(sp)
    105a:	2a66                	fld	fs4,88(sp)
    105c:	2ac6                	fld	fs5,80(sp)
    105e:	2b26                	fld	fs6,72(sp)
    1060:	2b86                	fld	fs7,64(sp)
    1062:	3c62                	fld	fs8,56(sp)
    1064:	3cc2                	fld	fs9,48(sp)
    1066:	3d22                	fld	fs10,40(sp)
    1068:	3d82                	fld	fs11,32(sp)
    106a:	2e62                	fld	ft8,24(sp)
    106c:	2ec2                	fld	ft9,16(sp)
    106e:	2f22                	fld	ft10,8(sp)
    1070:	2f82                	fld	ft11,0(sp)
    1072:	6171                	addi	sp,sp,336
    1074:	30200073          	mret
    1078:	0000                	unimp
	...

0000107c <handler_irq_fast_external_peripheral>:
{
    107c:	714d                	addi	sp,sp,-336
    107e:	14112623          	sw	ra,332(sp)
    1082:	14512423          	sw	t0,328(sp)
    1086:	003022f3          	frcsr	t0
    108a:	14512223          	sw	t0,324(sp)
    108e:	14612023          	sw	t1,320(sp)
    1092:	12712e23          	sw	t2,316(sp)
    1096:	12a12c23          	sw	a0,312(sp)
    109a:	12b12a23          	sw	a1,308(sp)
    109e:	12c12823          	sw	a2,304(sp)
    10a2:	12d12623          	sw	a3,300(sp)
    10a6:	12e12423          	sw	a4,296(sp)
    10aa:	12f12223          	sw	a5,292(sp)
    10ae:	13012023          	sw	a6,288(sp)
    10b2:	11112e23          	sw	a7,284(sp)
    10b6:	11c12c23          	sw	t3,280(sp)
    10ba:	11d12a23          	sw	t4,276(sp)
    10be:	11e12823          	sw	t5,272(sp)
    10c2:	11f12623          	sw	t6,268(sp)
    10c6:	bd82                	fsd	ft0,248(sp)
    10c8:	b986                	fsd	ft1,240(sp)
    10ca:	b58a                	fsd	ft2,232(sp)
    10cc:	b18e                	fsd	ft3,224(sp)
    10ce:	ad92                	fsd	ft4,216(sp)
    10d0:	a996                	fsd	ft5,208(sp)
    10d2:	a59a                	fsd	ft6,200(sp)
    10d4:	a19e                	fsd	ft7,192(sp)
    10d6:	bd22                	fsd	fs0,184(sp)
    10d8:	b926                	fsd	fs1,176(sp)
    10da:	b52a                	fsd	fa0,168(sp)
    10dc:	b12e                	fsd	fa1,160(sp)
    10de:	ad32                	fsd	fa2,152(sp)
    10e0:	a936                	fsd	fa3,144(sp)
    10e2:	a53a                	fsd	fa4,136(sp)
    10e4:	a13e                	fsd	fa5,128(sp)
    10e6:	bcc2                	fsd	fa6,120(sp)
    10e8:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    10ea:	200607b7          	lui	a5,0x20060
{
    10ee:	b4ca                	fsd	fs2,104(sp)
    10f0:	b0ce                	fsd	fs3,96(sp)
    10f2:	acd2                	fsd	fs4,88(sp)
    10f4:	a8d6                	fsd	fs5,80(sp)
    10f6:	a4da                	fsd	fs6,72(sp)
    10f8:	a0de                	fsd	fs7,64(sp)
    10fa:	bc62                	fsd	fs8,56(sp)
    10fc:	b866                	fsd	fs9,48(sp)
    10fe:	b46a                	fsd	fs10,40(sp)
    1100:	b06e                	fsd	fs11,32(sp)
    1102:	ac72                	fsd	ft8,24(sp)
    1104:	a876                	fsd	ft9,16(sp)
    1106:	a47a                	fsd	ft10,8(sp)
    1108:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    110a:	6721                	lui	a4,0x8
    110c:	c3d8                	sw	a4,4(a5)
    fic_irq_ext_peripheral();
    110e:	c1cff0ef          	jal	52a <fic_irq_timer_1>
}
    1112:	14c12083          	lw	ra,332(sp)
    1116:	14412283          	lw	t0,324(sp)
    111a:	00329073          	fscsr	t0
    111e:	14812283          	lw	t0,328(sp)
    1122:	14012303          	lw	t1,320(sp)
    1126:	13c12383          	lw	t2,316(sp)
    112a:	13812503          	lw	a0,312(sp)
    112e:	13412583          	lw	a1,308(sp)
    1132:	13012603          	lw	a2,304(sp)
    1136:	12c12683          	lw	a3,300(sp)
    113a:	12812703          	lw	a4,296(sp)
    113e:	12412783          	lw	a5,292(sp)
    1142:	12012803          	lw	a6,288(sp)
    1146:	11c12883          	lw	a7,284(sp)
    114a:	11812e03          	lw	t3,280(sp)
    114e:	11412e83          	lw	t4,276(sp)
    1152:	11012f03          	lw	t5,272(sp)
    1156:	10c12f83          	lw	t6,268(sp)
    115a:	306e                	fld	ft0,248(sp)
    115c:	30ce                	fld	ft1,240(sp)
    115e:	312e                	fld	ft2,232(sp)
    1160:	318e                	fld	ft3,224(sp)
    1162:	226e                	fld	ft4,216(sp)
    1164:	22ce                	fld	ft5,208(sp)
    1166:	232e                	fld	ft6,200(sp)
    1168:	238e                	fld	ft7,192(sp)
    116a:	346a                	fld	fs0,184(sp)
    116c:	34ca                	fld	fs1,176(sp)
    116e:	352a                	fld	fa0,168(sp)
    1170:	358a                	fld	fa1,160(sp)
    1172:	266a                	fld	fa2,152(sp)
    1174:	26ca                	fld	fa3,144(sp)
    1176:	272a                	fld	fa4,136(sp)
    1178:	278a                	fld	fa5,128(sp)
    117a:	3866                	fld	fa6,120(sp)
    117c:	38c6                	fld	fa7,112(sp)
    117e:	3926                	fld	fs2,104(sp)
    1180:	3986                	fld	fs3,96(sp)
    1182:	2a66                	fld	fs4,88(sp)
    1184:	2ac6                	fld	fs5,80(sp)
    1186:	2b26                	fld	fs6,72(sp)
    1188:	2b86                	fld	fs7,64(sp)
    118a:	3c62                	fld	fs8,56(sp)
    118c:	3cc2                	fld	fs9,48(sp)
    118e:	3d22                	fld	fs10,40(sp)
    1190:	3d82                	fld	fs11,32(sp)
    1192:	2e62                	fld	ft8,24(sp)
    1194:	2ec2                	fld	ft9,16(sp)
    1196:	2f22                	fld	ft10,8(sp)
    1198:	2f82                	fld	ft11,0(sp)
    119a:	6171                	addi	sp,sp,336
    119c:	30200073          	mret
    11a0:	0000                	unimp
	...

000011a4 <handler_irq_fast_gpio_0>:

void handler_irq_fast_gpio_0(void)
{
    11a4:	714d                	addi	sp,sp,-336
    11a6:	14112623          	sw	ra,332(sp)
    11aa:	14512423          	sw	t0,328(sp)
    11ae:	003022f3          	frcsr	t0
    11b2:	14512223          	sw	t0,324(sp)
    11b6:	14612023          	sw	t1,320(sp)
    11ba:	12712e23          	sw	t2,316(sp)
    11be:	12a12c23          	sw	a0,312(sp)
    11c2:	12b12a23          	sw	a1,308(sp)
    11c6:	12c12823          	sw	a2,304(sp)
    11ca:	12d12623          	sw	a3,300(sp)
    11ce:	12e12423          	sw	a4,296(sp)
    11d2:	12f12223          	sw	a5,292(sp)
    11d6:	13012023          	sw	a6,288(sp)
    11da:	11112e23          	sw	a7,284(sp)
    11de:	11c12c23          	sw	t3,280(sp)
    11e2:	11d12a23          	sw	t4,276(sp)
    11e6:	11e12823          	sw	t5,272(sp)
    11ea:	11f12623          	sw	t6,268(sp)
    11ee:	bd82                	fsd	ft0,248(sp)
    11f0:	b986                	fsd	ft1,240(sp)
    11f2:	b58a                	fsd	ft2,232(sp)
    11f4:	b18e                	fsd	ft3,224(sp)
    11f6:	ad92                	fsd	ft4,216(sp)
    11f8:	a996                	fsd	ft5,208(sp)
    11fa:	a59a                	fsd	ft6,200(sp)
    11fc:	a19e                	fsd	ft7,192(sp)
    11fe:	bd22                	fsd	fs0,184(sp)
    1200:	b926                	fsd	fs1,176(sp)
    1202:	b52a                	fsd	fa0,168(sp)
    1204:	b12e                	fsd	fa1,160(sp)
    1206:	ad32                	fsd	fa2,152(sp)
    1208:	a936                	fsd	fa3,144(sp)
    120a:	a53a                	fsd	fa4,136(sp)
    120c:	a13e                	fsd	fa5,128(sp)
    120e:	bcc2                	fsd	fa6,120(sp)
    1210:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1212:	200607b7          	lui	a5,0x20060
{
    1216:	b4ca                	fsd	fs2,104(sp)
    1218:	b0ce                	fsd	fs3,96(sp)
    121a:	acd2                	fsd	fs4,88(sp)
    121c:	a8d6                	fsd	fs5,80(sp)
    121e:	a4da                	fsd	fs6,72(sp)
    1220:	a0de                	fsd	fs7,64(sp)
    1222:	bc62                	fsd	fs8,56(sp)
    1224:	b866                	fsd	fs9,48(sp)
    1226:	b46a                	fsd	fs10,40(sp)
    1228:	b06e                	fsd	fs11,32(sp)
    122a:	ac72                	fsd	ft8,24(sp)
    122c:	a876                	fsd	ft9,16(sp)
    122e:	a47a                	fsd	ft10,8(sp)
    1230:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1232:	04000713          	li	a4,64
    1236:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_0_fic_e);
    // call the weak fic handler
    fic_irq_gpio_0();
    1238:	af2ff0ef          	jal	52a <fic_irq_timer_1>
}
    123c:	14c12083          	lw	ra,332(sp)
    1240:	14412283          	lw	t0,324(sp)
    1244:	00329073          	fscsr	t0
    1248:	14812283          	lw	t0,328(sp)
    124c:	14012303          	lw	t1,320(sp)
    1250:	13c12383          	lw	t2,316(sp)
    1254:	13812503          	lw	a0,312(sp)
    1258:	13412583          	lw	a1,308(sp)
    125c:	13012603          	lw	a2,304(sp)
    1260:	12c12683          	lw	a3,300(sp)
    1264:	12812703          	lw	a4,296(sp)
    1268:	12412783          	lw	a5,292(sp)
    126c:	12012803          	lw	a6,288(sp)
    1270:	11c12883          	lw	a7,284(sp)
    1274:	11812e03          	lw	t3,280(sp)
    1278:	11412e83          	lw	t4,276(sp)
    127c:	11012f03          	lw	t5,272(sp)
    1280:	10c12f83          	lw	t6,268(sp)
    1284:	306e                	fld	ft0,248(sp)
    1286:	30ce                	fld	ft1,240(sp)
    1288:	312e                	fld	ft2,232(sp)
    128a:	318e                	fld	ft3,224(sp)
    128c:	226e                	fld	ft4,216(sp)
    128e:	22ce                	fld	ft5,208(sp)
    1290:	232e                	fld	ft6,200(sp)
    1292:	238e                	fld	ft7,192(sp)
    1294:	346a                	fld	fs0,184(sp)
    1296:	34ca                	fld	fs1,176(sp)
    1298:	352a                	fld	fa0,168(sp)
    129a:	358a                	fld	fa1,160(sp)
    129c:	266a                	fld	fa2,152(sp)
    129e:	26ca                	fld	fa3,144(sp)
    12a0:	272a                	fld	fa4,136(sp)
    12a2:	278a                	fld	fa5,128(sp)
    12a4:	3866                	fld	fa6,120(sp)
    12a6:	38c6                	fld	fa7,112(sp)
    12a8:	3926                	fld	fs2,104(sp)
    12aa:	3986                	fld	fs3,96(sp)
    12ac:	2a66                	fld	fs4,88(sp)
    12ae:	2ac6                	fld	fs5,80(sp)
    12b0:	2b26                	fld	fs6,72(sp)
    12b2:	2b86                	fld	fs7,64(sp)
    12b4:	3c62                	fld	fs8,56(sp)
    12b6:	3cc2                	fld	fs9,48(sp)
    12b8:	3d22                	fld	fs10,40(sp)
    12ba:	3d82                	fld	fs11,32(sp)
    12bc:	2e62                	fld	ft8,24(sp)
    12be:	2ec2                	fld	ft9,16(sp)
    12c0:	2f22                	fld	ft10,8(sp)
    12c2:	2f82                	fld	ft11,0(sp)
    12c4:	6171                	addi	sp,sp,336
    12c6:	30200073          	mret
	...

000012cc <handler_irq_fast_gpio_1>:

void handler_irq_fast_gpio_1(void)
{
    12cc:	714d                	addi	sp,sp,-336
    12ce:	14112623          	sw	ra,332(sp)
    12d2:	14512423          	sw	t0,328(sp)
    12d6:	003022f3          	frcsr	t0
    12da:	14512223          	sw	t0,324(sp)
    12de:	14612023          	sw	t1,320(sp)
    12e2:	12712e23          	sw	t2,316(sp)
    12e6:	12a12c23          	sw	a0,312(sp)
    12ea:	12b12a23          	sw	a1,308(sp)
    12ee:	12c12823          	sw	a2,304(sp)
    12f2:	12d12623          	sw	a3,300(sp)
    12f6:	12e12423          	sw	a4,296(sp)
    12fa:	12f12223          	sw	a5,292(sp)
    12fe:	13012023          	sw	a6,288(sp)
    1302:	11112e23          	sw	a7,284(sp)
    1306:	11c12c23          	sw	t3,280(sp)
    130a:	11d12a23          	sw	t4,276(sp)
    130e:	11e12823          	sw	t5,272(sp)
    1312:	11f12623          	sw	t6,268(sp)
    1316:	bd82                	fsd	ft0,248(sp)
    1318:	b986                	fsd	ft1,240(sp)
    131a:	b58a                	fsd	ft2,232(sp)
    131c:	b18e                	fsd	ft3,224(sp)
    131e:	ad92                	fsd	ft4,216(sp)
    1320:	a996                	fsd	ft5,208(sp)
    1322:	a59a                	fsd	ft6,200(sp)
    1324:	a19e                	fsd	ft7,192(sp)
    1326:	bd22                	fsd	fs0,184(sp)
    1328:	b926                	fsd	fs1,176(sp)
    132a:	b52a                	fsd	fa0,168(sp)
    132c:	b12e                	fsd	fa1,160(sp)
    132e:	ad32                	fsd	fa2,152(sp)
    1330:	a936                	fsd	fa3,144(sp)
    1332:	a53a                	fsd	fa4,136(sp)
    1334:	a13e                	fsd	fa5,128(sp)
    1336:	bcc2                	fsd	fa6,120(sp)
    1338:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    133a:	200607b7          	lui	a5,0x20060
{
    133e:	b4ca                	fsd	fs2,104(sp)
    1340:	b0ce                	fsd	fs3,96(sp)
    1342:	acd2                	fsd	fs4,88(sp)
    1344:	a8d6                	fsd	fs5,80(sp)
    1346:	a4da                	fsd	fs6,72(sp)
    1348:	a0de                	fsd	fs7,64(sp)
    134a:	bc62                	fsd	fs8,56(sp)
    134c:	b866                	fsd	fs9,48(sp)
    134e:	b46a                	fsd	fs10,40(sp)
    1350:	b06e                	fsd	fs11,32(sp)
    1352:	ac72                	fsd	ft8,24(sp)
    1354:	a876                	fsd	ft9,16(sp)
    1356:	a47a                	fsd	ft10,8(sp)
    1358:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    135a:	08000713          	li	a4,128
    135e:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_1_fic_e);
    // call the weak fic handler
    fic_irq_gpio_1();
    1360:	9caff0ef          	jal	52a <fic_irq_timer_1>
}
    1364:	14c12083          	lw	ra,332(sp)
    1368:	14412283          	lw	t0,324(sp)
    136c:	00329073          	fscsr	t0
    1370:	14812283          	lw	t0,328(sp)
    1374:	14012303          	lw	t1,320(sp)
    1378:	13c12383          	lw	t2,316(sp)
    137c:	13812503          	lw	a0,312(sp)
    1380:	13412583          	lw	a1,308(sp)
    1384:	13012603          	lw	a2,304(sp)
    1388:	12c12683          	lw	a3,300(sp)
    138c:	12812703          	lw	a4,296(sp)
    1390:	12412783          	lw	a5,292(sp)
    1394:	12012803          	lw	a6,288(sp)
    1398:	11c12883          	lw	a7,284(sp)
    139c:	11812e03          	lw	t3,280(sp)
    13a0:	11412e83          	lw	t4,276(sp)
    13a4:	11012f03          	lw	t5,272(sp)
    13a8:	10c12f83          	lw	t6,268(sp)
    13ac:	306e                	fld	ft0,248(sp)
    13ae:	30ce                	fld	ft1,240(sp)
    13b0:	312e                	fld	ft2,232(sp)
    13b2:	318e                	fld	ft3,224(sp)
    13b4:	226e                	fld	ft4,216(sp)
    13b6:	22ce                	fld	ft5,208(sp)
    13b8:	232e                	fld	ft6,200(sp)
    13ba:	238e                	fld	ft7,192(sp)
    13bc:	346a                	fld	fs0,184(sp)
    13be:	34ca                	fld	fs1,176(sp)
    13c0:	352a                	fld	fa0,168(sp)
    13c2:	358a                	fld	fa1,160(sp)
    13c4:	266a                	fld	fa2,152(sp)
    13c6:	26ca                	fld	fa3,144(sp)
    13c8:	272a                	fld	fa4,136(sp)
    13ca:	278a                	fld	fa5,128(sp)
    13cc:	3866                	fld	fa6,120(sp)
    13ce:	38c6                	fld	fa7,112(sp)
    13d0:	3926                	fld	fs2,104(sp)
    13d2:	3986                	fld	fs3,96(sp)
    13d4:	2a66                	fld	fs4,88(sp)
    13d6:	2ac6                	fld	fs5,80(sp)
    13d8:	2b26                	fld	fs6,72(sp)
    13da:	2b86                	fld	fs7,64(sp)
    13dc:	3c62                	fld	fs8,56(sp)
    13de:	3cc2                	fld	fs9,48(sp)
    13e0:	3d22                	fld	fs10,40(sp)
    13e2:	3d82                	fld	fs11,32(sp)
    13e4:	2e62                	fld	ft8,24(sp)
    13e6:	2ec2                	fld	ft9,16(sp)
    13e8:	2f22                	fld	ft10,8(sp)
    13ea:	2f82                	fld	ft11,0(sp)
    13ec:	6171                	addi	sp,sp,336
    13ee:	30200073          	mret
	...

000013f4 <handler_irq_fast_gpio_2>:

void handler_irq_fast_gpio_2(void)
{
    13f4:	714d                	addi	sp,sp,-336
    13f6:	14112623          	sw	ra,332(sp)
    13fa:	14512423          	sw	t0,328(sp)
    13fe:	003022f3          	frcsr	t0
    1402:	14512223          	sw	t0,324(sp)
    1406:	14612023          	sw	t1,320(sp)
    140a:	12712e23          	sw	t2,316(sp)
    140e:	12a12c23          	sw	a0,312(sp)
    1412:	12b12a23          	sw	a1,308(sp)
    1416:	12c12823          	sw	a2,304(sp)
    141a:	12d12623          	sw	a3,300(sp)
    141e:	12e12423          	sw	a4,296(sp)
    1422:	12f12223          	sw	a5,292(sp)
    1426:	13012023          	sw	a6,288(sp)
    142a:	11112e23          	sw	a7,284(sp)
    142e:	11c12c23          	sw	t3,280(sp)
    1432:	11d12a23          	sw	t4,276(sp)
    1436:	11e12823          	sw	t5,272(sp)
    143a:	11f12623          	sw	t6,268(sp)
    143e:	bd82                	fsd	ft0,248(sp)
    1440:	b986                	fsd	ft1,240(sp)
    1442:	b58a                	fsd	ft2,232(sp)
    1444:	b18e                	fsd	ft3,224(sp)
    1446:	ad92                	fsd	ft4,216(sp)
    1448:	a996                	fsd	ft5,208(sp)
    144a:	a59a                	fsd	ft6,200(sp)
    144c:	a19e                	fsd	ft7,192(sp)
    144e:	bd22                	fsd	fs0,184(sp)
    1450:	b926                	fsd	fs1,176(sp)
    1452:	b52a                	fsd	fa0,168(sp)
    1454:	b12e                	fsd	fa1,160(sp)
    1456:	ad32                	fsd	fa2,152(sp)
    1458:	a936                	fsd	fa3,144(sp)
    145a:	a53a                	fsd	fa4,136(sp)
    145c:	a13e                	fsd	fa5,128(sp)
    145e:	bcc2                	fsd	fa6,120(sp)
    1460:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1462:	200607b7          	lui	a5,0x20060
{
    1466:	b4ca                	fsd	fs2,104(sp)
    1468:	b0ce                	fsd	fs3,96(sp)
    146a:	acd2                	fsd	fs4,88(sp)
    146c:	a8d6                	fsd	fs5,80(sp)
    146e:	a4da                	fsd	fs6,72(sp)
    1470:	a0de                	fsd	fs7,64(sp)
    1472:	bc62                	fsd	fs8,56(sp)
    1474:	b866                	fsd	fs9,48(sp)
    1476:	b46a                	fsd	fs10,40(sp)
    1478:	b06e                	fsd	fs11,32(sp)
    147a:	ac72                	fsd	ft8,24(sp)
    147c:	a876                	fsd	ft9,16(sp)
    147e:	a47a                	fsd	ft10,8(sp)
    1480:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1482:	10000713          	li	a4,256
    1486:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_2_fic_e);
    // call the weak fic handler
    fic_irq_gpio_2();
    1488:	8a2ff0ef          	jal	52a <fic_irq_timer_1>
}
    148c:	14c12083          	lw	ra,332(sp)
    1490:	14412283          	lw	t0,324(sp)
    1494:	00329073          	fscsr	t0
    1498:	14812283          	lw	t0,328(sp)
    149c:	14012303          	lw	t1,320(sp)
    14a0:	13c12383          	lw	t2,316(sp)
    14a4:	13812503          	lw	a0,312(sp)
    14a8:	13412583          	lw	a1,308(sp)
    14ac:	13012603          	lw	a2,304(sp)
    14b0:	12c12683          	lw	a3,300(sp)
    14b4:	12812703          	lw	a4,296(sp)
    14b8:	12412783          	lw	a5,292(sp)
    14bc:	12012803          	lw	a6,288(sp)
    14c0:	11c12883          	lw	a7,284(sp)
    14c4:	11812e03          	lw	t3,280(sp)
    14c8:	11412e83          	lw	t4,276(sp)
    14cc:	11012f03          	lw	t5,272(sp)
    14d0:	10c12f83          	lw	t6,268(sp)
    14d4:	306e                	fld	ft0,248(sp)
    14d6:	30ce                	fld	ft1,240(sp)
    14d8:	312e                	fld	ft2,232(sp)
    14da:	318e                	fld	ft3,224(sp)
    14dc:	226e                	fld	ft4,216(sp)
    14de:	22ce                	fld	ft5,208(sp)
    14e0:	232e                	fld	ft6,200(sp)
    14e2:	238e                	fld	ft7,192(sp)
    14e4:	346a                	fld	fs0,184(sp)
    14e6:	34ca                	fld	fs1,176(sp)
    14e8:	352a                	fld	fa0,168(sp)
    14ea:	358a                	fld	fa1,160(sp)
    14ec:	266a                	fld	fa2,152(sp)
    14ee:	26ca                	fld	fa3,144(sp)
    14f0:	272a                	fld	fa4,136(sp)
    14f2:	278a                	fld	fa5,128(sp)
    14f4:	3866                	fld	fa6,120(sp)
    14f6:	38c6                	fld	fa7,112(sp)
    14f8:	3926                	fld	fs2,104(sp)
    14fa:	3986                	fld	fs3,96(sp)
    14fc:	2a66                	fld	fs4,88(sp)
    14fe:	2ac6                	fld	fs5,80(sp)
    1500:	2b26                	fld	fs6,72(sp)
    1502:	2b86                	fld	fs7,64(sp)
    1504:	3c62                	fld	fs8,56(sp)
    1506:	3cc2                	fld	fs9,48(sp)
    1508:	3d22                	fld	fs10,40(sp)
    150a:	3d82                	fld	fs11,32(sp)
    150c:	2e62                	fld	ft8,24(sp)
    150e:	2ec2                	fld	ft9,16(sp)
    1510:	2f22                	fld	ft10,8(sp)
    1512:	2f82                	fld	ft11,0(sp)
    1514:	6171                	addi	sp,sp,336
    1516:	30200073          	mret
	...

0000151c <handler_irq_fast_gpio_3>:

void handler_irq_fast_gpio_3(void)
{
    151c:	714d                	addi	sp,sp,-336
    151e:	14112623          	sw	ra,332(sp)
    1522:	14512423          	sw	t0,328(sp)
    1526:	003022f3          	frcsr	t0
    152a:	14512223          	sw	t0,324(sp)
    152e:	14612023          	sw	t1,320(sp)
    1532:	12712e23          	sw	t2,316(sp)
    1536:	12a12c23          	sw	a0,312(sp)
    153a:	12b12a23          	sw	a1,308(sp)
    153e:	12c12823          	sw	a2,304(sp)
    1542:	12d12623          	sw	a3,300(sp)
    1546:	12e12423          	sw	a4,296(sp)
    154a:	12f12223          	sw	a5,292(sp)
    154e:	13012023          	sw	a6,288(sp)
    1552:	11112e23          	sw	a7,284(sp)
    1556:	11c12c23          	sw	t3,280(sp)
    155a:	11d12a23          	sw	t4,276(sp)
    155e:	11e12823          	sw	t5,272(sp)
    1562:	11f12623          	sw	t6,268(sp)
    1566:	bd82                	fsd	ft0,248(sp)
    1568:	b986                	fsd	ft1,240(sp)
    156a:	b58a                	fsd	ft2,232(sp)
    156c:	b18e                	fsd	ft3,224(sp)
    156e:	ad92                	fsd	ft4,216(sp)
    1570:	a996                	fsd	ft5,208(sp)
    1572:	a59a                	fsd	ft6,200(sp)
    1574:	a19e                	fsd	ft7,192(sp)
    1576:	bd22                	fsd	fs0,184(sp)
    1578:	b926                	fsd	fs1,176(sp)
    157a:	b52a                	fsd	fa0,168(sp)
    157c:	b12e                	fsd	fa1,160(sp)
    157e:	ad32                	fsd	fa2,152(sp)
    1580:	a936                	fsd	fa3,144(sp)
    1582:	a53a                	fsd	fa4,136(sp)
    1584:	a13e                	fsd	fa5,128(sp)
    1586:	bcc2                	fsd	fa6,120(sp)
    1588:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    158a:	200607b7          	lui	a5,0x20060
{
    158e:	b4ca                	fsd	fs2,104(sp)
    1590:	b0ce                	fsd	fs3,96(sp)
    1592:	acd2                	fsd	fs4,88(sp)
    1594:	a8d6                	fsd	fs5,80(sp)
    1596:	a4da                	fsd	fs6,72(sp)
    1598:	a0de                	fsd	fs7,64(sp)
    159a:	bc62                	fsd	fs8,56(sp)
    159c:	b866                	fsd	fs9,48(sp)
    159e:	b46a                	fsd	fs10,40(sp)
    15a0:	b06e                	fsd	fs11,32(sp)
    15a2:	ac72                	fsd	ft8,24(sp)
    15a4:	a876                	fsd	ft9,16(sp)
    15a6:	a47a                	fsd	ft10,8(sp)
    15a8:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    15aa:	20000713          	li	a4,512
    15ae:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_3_fic_e);
    // call the weak fic handler
    fic_irq_gpio_3();
    15b0:	f7bfe0ef          	jal	52a <fic_irq_timer_1>
}
    15b4:	14c12083          	lw	ra,332(sp)
    15b8:	14412283          	lw	t0,324(sp)
    15bc:	00329073          	fscsr	t0
    15c0:	14812283          	lw	t0,328(sp)
    15c4:	14012303          	lw	t1,320(sp)
    15c8:	13c12383          	lw	t2,316(sp)
    15cc:	13812503          	lw	a0,312(sp)
    15d0:	13412583          	lw	a1,308(sp)
    15d4:	13012603          	lw	a2,304(sp)
    15d8:	12c12683          	lw	a3,300(sp)
    15dc:	12812703          	lw	a4,296(sp)
    15e0:	12412783          	lw	a5,292(sp)
    15e4:	12012803          	lw	a6,288(sp)
    15e8:	11c12883          	lw	a7,284(sp)
    15ec:	11812e03          	lw	t3,280(sp)
    15f0:	11412e83          	lw	t4,276(sp)
    15f4:	11012f03          	lw	t5,272(sp)
    15f8:	10c12f83          	lw	t6,268(sp)
    15fc:	306e                	fld	ft0,248(sp)
    15fe:	30ce                	fld	ft1,240(sp)
    1600:	312e                	fld	ft2,232(sp)
    1602:	318e                	fld	ft3,224(sp)
    1604:	226e                	fld	ft4,216(sp)
    1606:	22ce                	fld	ft5,208(sp)
    1608:	232e                	fld	ft6,200(sp)
    160a:	238e                	fld	ft7,192(sp)
    160c:	346a                	fld	fs0,184(sp)
    160e:	34ca                	fld	fs1,176(sp)
    1610:	352a                	fld	fa0,168(sp)
    1612:	358a                	fld	fa1,160(sp)
    1614:	266a                	fld	fa2,152(sp)
    1616:	26ca                	fld	fa3,144(sp)
    1618:	272a                	fld	fa4,136(sp)
    161a:	278a                	fld	fa5,128(sp)
    161c:	3866                	fld	fa6,120(sp)
    161e:	38c6                	fld	fa7,112(sp)
    1620:	3926                	fld	fs2,104(sp)
    1622:	3986                	fld	fs3,96(sp)
    1624:	2a66                	fld	fs4,88(sp)
    1626:	2ac6                	fld	fs5,80(sp)
    1628:	2b26                	fld	fs6,72(sp)
    162a:	2b86                	fld	fs7,64(sp)
    162c:	3c62                	fld	fs8,56(sp)
    162e:	3cc2                	fld	fs9,48(sp)
    1630:	3d22                	fld	fs10,40(sp)
    1632:	3d82                	fld	fs11,32(sp)
    1634:	2e62                	fld	ft8,24(sp)
    1636:	2ec2                	fld	ft9,16(sp)
    1638:	2f22                	fld	ft10,8(sp)
    163a:	2f82                	fld	ft11,0(sp)
    163c:	6171                	addi	sp,sp,336
    163e:	30200073          	mret
	...

00001644 <handler_irq_fast_gpio_4>:

void handler_irq_fast_gpio_4(void)
{
    1644:	714d                	addi	sp,sp,-336
    1646:	14112623          	sw	ra,332(sp)
    164a:	14512423          	sw	t0,328(sp)
    164e:	003022f3          	frcsr	t0
    1652:	14512223          	sw	t0,324(sp)
    1656:	14612023          	sw	t1,320(sp)
    165a:	12712e23          	sw	t2,316(sp)
    165e:	12a12c23          	sw	a0,312(sp)
    1662:	12b12a23          	sw	a1,308(sp)
    1666:	12c12823          	sw	a2,304(sp)
    166a:	12d12623          	sw	a3,300(sp)
    166e:	12e12423          	sw	a4,296(sp)
    1672:	12f12223          	sw	a5,292(sp)
    1676:	13012023          	sw	a6,288(sp)
    167a:	11112e23          	sw	a7,284(sp)
    167e:	11c12c23          	sw	t3,280(sp)
    1682:	11d12a23          	sw	t4,276(sp)
    1686:	11e12823          	sw	t5,272(sp)
    168a:	11f12623          	sw	t6,268(sp)
    168e:	bd82                	fsd	ft0,248(sp)
    1690:	b986                	fsd	ft1,240(sp)
    1692:	b58a                	fsd	ft2,232(sp)
    1694:	b18e                	fsd	ft3,224(sp)
    1696:	ad92                	fsd	ft4,216(sp)
    1698:	a996                	fsd	ft5,208(sp)
    169a:	a59a                	fsd	ft6,200(sp)
    169c:	a19e                	fsd	ft7,192(sp)
    169e:	bd22                	fsd	fs0,184(sp)
    16a0:	b926                	fsd	fs1,176(sp)
    16a2:	b52a                	fsd	fa0,168(sp)
    16a4:	b12e                	fsd	fa1,160(sp)
    16a6:	ad32                	fsd	fa2,152(sp)
    16a8:	a936                	fsd	fa3,144(sp)
    16aa:	a53a                	fsd	fa4,136(sp)
    16ac:	a13e                	fsd	fa5,128(sp)
    16ae:	bcc2                	fsd	fa6,120(sp)
    16b0:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    16b2:	200607b7          	lui	a5,0x20060
{
    16b6:	b4ca                	fsd	fs2,104(sp)
    16b8:	b0ce                	fsd	fs3,96(sp)
    16ba:	acd2                	fsd	fs4,88(sp)
    16bc:	a8d6                	fsd	fs5,80(sp)
    16be:	a4da                	fsd	fs6,72(sp)
    16c0:	a0de                	fsd	fs7,64(sp)
    16c2:	bc62                	fsd	fs8,56(sp)
    16c4:	b866                	fsd	fs9,48(sp)
    16c6:	b46a                	fsd	fs10,40(sp)
    16c8:	b06e                	fsd	fs11,32(sp)
    16ca:	ac72                	fsd	ft8,24(sp)
    16cc:	a876                	fsd	ft9,16(sp)
    16ce:	a47a                	fsd	ft10,8(sp)
    16d0:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    16d2:	40000713          	li	a4,1024
    16d6:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_4_fic_e);
    // call the weak fic handler
    fic_irq_gpio_4();
    16d8:	e53fe0ef          	jal	52a <fic_irq_timer_1>
}
    16dc:	14c12083          	lw	ra,332(sp)
    16e0:	14412283          	lw	t0,324(sp)
    16e4:	00329073          	fscsr	t0
    16e8:	14812283          	lw	t0,328(sp)
    16ec:	14012303          	lw	t1,320(sp)
    16f0:	13c12383          	lw	t2,316(sp)
    16f4:	13812503          	lw	a0,312(sp)
    16f8:	13412583          	lw	a1,308(sp)
    16fc:	13012603          	lw	a2,304(sp)
    1700:	12c12683          	lw	a3,300(sp)
    1704:	12812703          	lw	a4,296(sp)
    1708:	12412783          	lw	a5,292(sp)
    170c:	12012803          	lw	a6,288(sp)
    1710:	11c12883          	lw	a7,284(sp)
    1714:	11812e03          	lw	t3,280(sp)
    1718:	11412e83          	lw	t4,276(sp)
    171c:	11012f03          	lw	t5,272(sp)
    1720:	10c12f83          	lw	t6,268(sp)
    1724:	306e                	fld	ft0,248(sp)
    1726:	30ce                	fld	ft1,240(sp)
    1728:	312e                	fld	ft2,232(sp)
    172a:	318e                	fld	ft3,224(sp)
    172c:	226e                	fld	ft4,216(sp)
    172e:	22ce                	fld	ft5,208(sp)
    1730:	232e                	fld	ft6,200(sp)
    1732:	238e                	fld	ft7,192(sp)
    1734:	346a                	fld	fs0,184(sp)
    1736:	34ca                	fld	fs1,176(sp)
    1738:	352a                	fld	fa0,168(sp)
    173a:	358a                	fld	fa1,160(sp)
    173c:	266a                	fld	fa2,152(sp)
    173e:	26ca                	fld	fa3,144(sp)
    1740:	272a                	fld	fa4,136(sp)
    1742:	278a                	fld	fa5,128(sp)
    1744:	3866                	fld	fa6,120(sp)
    1746:	38c6                	fld	fa7,112(sp)
    1748:	3926                	fld	fs2,104(sp)
    174a:	3986                	fld	fs3,96(sp)
    174c:	2a66                	fld	fs4,88(sp)
    174e:	2ac6                	fld	fs5,80(sp)
    1750:	2b26                	fld	fs6,72(sp)
    1752:	2b86                	fld	fs7,64(sp)
    1754:	3c62                	fld	fs8,56(sp)
    1756:	3cc2                	fld	fs9,48(sp)
    1758:	3d22                	fld	fs10,40(sp)
    175a:	3d82                	fld	fs11,32(sp)
    175c:	2e62                	fld	ft8,24(sp)
    175e:	2ec2                	fld	ft9,16(sp)
    1760:	2f22                	fld	ft10,8(sp)
    1762:	2f82                	fld	ft11,0(sp)
    1764:	6171                	addi	sp,sp,336
    1766:	30200073          	mret
	...

0000176c <handler_irq_fast_gpio_5>:

void handler_irq_fast_gpio_5(void)
{
    176c:	714d                	addi	sp,sp,-336
    176e:	14112623          	sw	ra,332(sp)
    1772:	14512423          	sw	t0,328(sp)
    1776:	003022f3          	frcsr	t0
    177a:	14512223          	sw	t0,324(sp)
    177e:	14612023          	sw	t1,320(sp)
    1782:	12712e23          	sw	t2,316(sp)
    1786:	12a12c23          	sw	a0,312(sp)
    178a:	12b12a23          	sw	a1,308(sp)
    178e:	12c12823          	sw	a2,304(sp)
    1792:	12d12623          	sw	a3,300(sp)
    1796:	12e12423          	sw	a4,296(sp)
    179a:	12f12223          	sw	a5,292(sp)
    179e:	13012023          	sw	a6,288(sp)
    17a2:	11112e23          	sw	a7,284(sp)
    17a6:	11c12c23          	sw	t3,280(sp)
    17aa:	11d12a23          	sw	t4,276(sp)
    17ae:	11e12823          	sw	t5,272(sp)
    17b2:	11f12623          	sw	t6,268(sp)
    17b6:	bd82                	fsd	ft0,248(sp)
    17b8:	b986                	fsd	ft1,240(sp)
    17ba:	b58a                	fsd	ft2,232(sp)
    17bc:	b18e                	fsd	ft3,224(sp)
    17be:	ad92                	fsd	ft4,216(sp)
    17c0:	a996                	fsd	ft5,208(sp)
    17c2:	a59a                	fsd	ft6,200(sp)
    17c4:	a19e                	fsd	ft7,192(sp)
    17c6:	bd22                	fsd	fs0,184(sp)
    17c8:	b926                	fsd	fs1,176(sp)
    17ca:	b52a                	fsd	fa0,168(sp)
    17cc:	b12e                	fsd	fa1,160(sp)
    17ce:	ad32                	fsd	fa2,152(sp)
    17d0:	a936                	fsd	fa3,144(sp)
    17d2:	a53a                	fsd	fa4,136(sp)
    17d4:	a13e                	fsd	fa5,128(sp)
    17d6:	bcc2                	fsd	fa6,120(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    17d8:	6785                	lui	a5,0x1
{
    17da:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    17dc:	80078793          	addi	a5,a5,-2048 # 800 <spi_error_handler.isra.0+0xb4>
{
    17e0:	b4ca                	fsd	fs2,104(sp)
    17e2:	b0ce                	fsd	fs3,96(sp)
    17e4:	acd2                	fsd	fs4,88(sp)
    17e6:	a8d6                	fsd	fs5,80(sp)
    17e8:	a4da                	fsd	fs6,72(sp)
    17ea:	a0de                	fsd	fs7,64(sp)
    17ec:	bc62                	fsd	fs8,56(sp)
    17ee:	b866                	fsd	fs9,48(sp)
    17f0:	b46a                	fsd	fs10,40(sp)
    17f2:	b06e                	fsd	fs11,32(sp)
    17f4:	ac72                	fsd	ft8,24(sp)
    17f6:	a876                	fsd	ft9,16(sp)
    17f8:	a47a                	fsd	ft10,8(sp)
    17fa:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    17fc:	20060737          	lui	a4,0x20060
    1800:	c35c                	sw	a5,4(a4)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_5_fic_e);
    // call the weak fic handler
    fic_irq_gpio_5();
    1802:	d29fe0ef          	jal	52a <fic_irq_timer_1>
}
    1806:	14c12083          	lw	ra,332(sp)
    180a:	14412283          	lw	t0,324(sp)
    180e:	00329073          	fscsr	t0
    1812:	14812283          	lw	t0,328(sp)
    1816:	14012303          	lw	t1,320(sp)
    181a:	13c12383          	lw	t2,316(sp)
    181e:	13812503          	lw	a0,312(sp)
    1822:	13412583          	lw	a1,308(sp)
    1826:	13012603          	lw	a2,304(sp)
    182a:	12c12683          	lw	a3,300(sp)
    182e:	12812703          	lw	a4,296(sp)
    1832:	12412783          	lw	a5,292(sp)
    1836:	12012803          	lw	a6,288(sp)
    183a:	11c12883          	lw	a7,284(sp)
    183e:	11812e03          	lw	t3,280(sp)
    1842:	11412e83          	lw	t4,276(sp)
    1846:	11012f03          	lw	t5,272(sp)
    184a:	10c12f83          	lw	t6,268(sp)
    184e:	306e                	fld	ft0,248(sp)
    1850:	30ce                	fld	ft1,240(sp)
    1852:	312e                	fld	ft2,232(sp)
    1854:	318e                	fld	ft3,224(sp)
    1856:	226e                	fld	ft4,216(sp)
    1858:	22ce                	fld	ft5,208(sp)
    185a:	232e                	fld	ft6,200(sp)
    185c:	238e                	fld	ft7,192(sp)
    185e:	346a                	fld	fs0,184(sp)
    1860:	34ca                	fld	fs1,176(sp)
    1862:	352a                	fld	fa0,168(sp)
    1864:	358a                	fld	fa1,160(sp)
    1866:	266a                	fld	fa2,152(sp)
    1868:	26ca                	fld	fa3,144(sp)
    186a:	272a                	fld	fa4,136(sp)
    186c:	278a                	fld	fa5,128(sp)
    186e:	3866                	fld	fa6,120(sp)
    1870:	38c6                	fld	fa7,112(sp)
    1872:	3926                	fld	fs2,104(sp)
    1874:	3986                	fld	fs3,96(sp)
    1876:	2a66                	fld	fs4,88(sp)
    1878:	2ac6                	fld	fs5,80(sp)
    187a:	2b26                	fld	fs6,72(sp)
    187c:	2b86                	fld	fs7,64(sp)
    187e:	3c62                	fld	fs8,56(sp)
    1880:	3cc2                	fld	fs9,48(sp)
    1882:	3d22                	fld	fs10,40(sp)
    1884:	3d82                	fld	fs11,32(sp)
    1886:	2e62                	fld	ft8,24(sp)
    1888:	2ec2                	fld	ft9,16(sp)
    188a:	2f22                	fld	ft10,8(sp)
    188c:	2f82                	fld	ft11,0(sp)
    188e:	6171                	addi	sp,sp,336
    1890:	30200073          	mret
    1894:	0000                	unimp
	...

00001898 <handler_irq_fast_gpio_6>:

void handler_irq_fast_gpio_6(void)
{
    1898:	714d                	addi	sp,sp,-336
    189a:	14112623          	sw	ra,332(sp)
    189e:	14512423          	sw	t0,328(sp)
    18a2:	003022f3          	frcsr	t0
    18a6:	14512223          	sw	t0,324(sp)
    18aa:	14612023          	sw	t1,320(sp)
    18ae:	12712e23          	sw	t2,316(sp)
    18b2:	12a12c23          	sw	a0,312(sp)
    18b6:	12b12a23          	sw	a1,308(sp)
    18ba:	12c12823          	sw	a2,304(sp)
    18be:	12d12623          	sw	a3,300(sp)
    18c2:	12e12423          	sw	a4,296(sp)
    18c6:	12f12223          	sw	a5,292(sp)
    18ca:	13012023          	sw	a6,288(sp)
    18ce:	11112e23          	sw	a7,284(sp)
    18d2:	11c12c23          	sw	t3,280(sp)
    18d6:	11d12a23          	sw	t4,276(sp)
    18da:	11e12823          	sw	t5,272(sp)
    18de:	11f12623          	sw	t6,268(sp)
    18e2:	bd82                	fsd	ft0,248(sp)
    18e4:	b986                	fsd	ft1,240(sp)
    18e6:	b58a                	fsd	ft2,232(sp)
    18e8:	b18e                	fsd	ft3,224(sp)
    18ea:	ad92                	fsd	ft4,216(sp)
    18ec:	a996                	fsd	ft5,208(sp)
    18ee:	a59a                	fsd	ft6,200(sp)
    18f0:	a19e                	fsd	ft7,192(sp)
    18f2:	bd22                	fsd	fs0,184(sp)
    18f4:	b926                	fsd	fs1,176(sp)
    18f6:	b52a                	fsd	fa0,168(sp)
    18f8:	b12e                	fsd	fa1,160(sp)
    18fa:	ad32                	fsd	fa2,152(sp)
    18fc:	a936                	fsd	fa3,144(sp)
    18fe:	a53a                	fsd	fa4,136(sp)
    1900:	a13e                	fsd	fa5,128(sp)
    1902:	bcc2                	fsd	fa6,120(sp)
    1904:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1906:	200607b7          	lui	a5,0x20060
{
    190a:	b4ca                	fsd	fs2,104(sp)
    190c:	b0ce                	fsd	fs3,96(sp)
    190e:	acd2                	fsd	fs4,88(sp)
    1910:	a8d6                	fsd	fs5,80(sp)
    1912:	a4da                	fsd	fs6,72(sp)
    1914:	a0de                	fsd	fs7,64(sp)
    1916:	bc62                	fsd	fs8,56(sp)
    1918:	b866                	fsd	fs9,48(sp)
    191a:	b46a                	fsd	fs10,40(sp)
    191c:	b06e                	fsd	fs11,32(sp)
    191e:	ac72                	fsd	ft8,24(sp)
    1920:	a876                	fsd	ft9,16(sp)
    1922:	a47a                	fsd	ft10,8(sp)
    1924:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1926:	6705                	lui	a4,0x1
    1928:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_6_fic_e);
    // call the weak fic handler
    fic_irq_gpio_6();
    192a:	c01fe0ef          	jal	52a <fic_irq_timer_1>
}
    192e:	14c12083          	lw	ra,332(sp)
    1932:	14412283          	lw	t0,324(sp)
    1936:	00329073          	fscsr	t0
    193a:	14812283          	lw	t0,328(sp)
    193e:	14012303          	lw	t1,320(sp)
    1942:	13c12383          	lw	t2,316(sp)
    1946:	13812503          	lw	a0,312(sp)
    194a:	13412583          	lw	a1,308(sp)
    194e:	13012603          	lw	a2,304(sp)
    1952:	12c12683          	lw	a3,300(sp)
    1956:	12812703          	lw	a4,296(sp)
    195a:	12412783          	lw	a5,292(sp)
    195e:	12012803          	lw	a6,288(sp)
    1962:	11c12883          	lw	a7,284(sp)
    1966:	11812e03          	lw	t3,280(sp)
    196a:	11412e83          	lw	t4,276(sp)
    196e:	11012f03          	lw	t5,272(sp)
    1972:	10c12f83          	lw	t6,268(sp)
    1976:	306e                	fld	ft0,248(sp)
    1978:	30ce                	fld	ft1,240(sp)
    197a:	312e                	fld	ft2,232(sp)
    197c:	318e                	fld	ft3,224(sp)
    197e:	226e                	fld	ft4,216(sp)
    1980:	22ce                	fld	ft5,208(sp)
    1982:	232e                	fld	ft6,200(sp)
    1984:	238e                	fld	ft7,192(sp)
    1986:	346a                	fld	fs0,184(sp)
    1988:	34ca                	fld	fs1,176(sp)
    198a:	352a                	fld	fa0,168(sp)
    198c:	358a                	fld	fa1,160(sp)
    198e:	266a                	fld	fa2,152(sp)
    1990:	26ca                	fld	fa3,144(sp)
    1992:	272a                	fld	fa4,136(sp)
    1994:	278a                	fld	fa5,128(sp)
    1996:	3866                	fld	fa6,120(sp)
    1998:	38c6                	fld	fa7,112(sp)
    199a:	3926                	fld	fs2,104(sp)
    199c:	3986                	fld	fs3,96(sp)
    199e:	2a66                	fld	fs4,88(sp)
    19a0:	2ac6                	fld	fs5,80(sp)
    19a2:	2b26                	fld	fs6,72(sp)
    19a4:	2b86                	fld	fs7,64(sp)
    19a6:	3c62                	fld	fs8,56(sp)
    19a8:	3cc2                	fld	fs9,48(sp)
    19aa:	3d22                	fld	fs10,40(sp)
    19ac:	3d82                	fld	fs11,32(sp)
    19ae:	2e62                	fld	ft8,24(sp)
    19b0:	2ec2                	fld	ft9,16(sp)
    19b2:	2f22                	fld	ft10,8(sp)
    19b4:	2f82                	fld	ft11,0(sp)
    19b6:	6171                	addi	sp,sp,336
    19b8:	30200073          	mret
    19bc:	0000                	unimp
	...

000019c0 <handler_irq_fast_gpio_7>:

void handler_irq_fast_gpio_7(void)
{
    19c0:	714d                	addi	sp,sp,-336
    19c2:	14112623          	sw	ra,332(sp)
    19c6:	14512423          	sw	t0,328(sp)
    19ca:	003022f3          	frcsr	t0
    19ce:	14512223          	sw	t0,324(sp)
    19d2:	14612023          	sw	t1,320(sp)
    19d6:	12712e23          	sw	t2,316(sp)
    19da:	12a12c23          	sw	a0,312(sp)
    19de:	12b12a23          	sw	a1,308(sp)
    19e2:	12c12823          	sw	a2,304(sp)
    19e6:	12d12623          	sw	a3,300(sp)
    19ea:	12e12423          	sw	a4,296(sp)
    19ee:	12f12223          	sw	a5,292(sp)
    19f2:	13012023          	sw	a6,288(sp)
    19f6:	11112e23          	sw	a7,284(sp)
    19fa:	11c12c23          	sw	t3,280(sp)
    19fe:	11d12a23          	sw	t4,276(sp)
    1a02:	11e12823          	sw	t5,272(sp)
    1a06:	11f12623          	sw	t6,268(sp)
    1a0a:	bd82                	fsd	ft0,248(sp)
    1a0c:	b986                	fsd	ft1,240(sp)
    1a0e:	b58a                	fsd	ft2,232(sp)
    1a10:	b18e                	fsd	ft3,224(sp)
    1a12:	ad92                	fsd	ft4,216(sp)
    1a14:	a996                	fsd	ft5,208(sp)
    1a16:	a59a                	fsd	ft6,200(sp)
    1a18:	a19e                	fsd	ft7,192(sp)
    1a1a:	bd22                	fsd	fs0,184(sp)
    1a1c:	b926                	fsd	fs1,176(sp)
    1a1e:	b52a                	fsd	fa0,168(sp)
    1a20:	b12e                	fsd	fa1,160(sp)
    1a22:	ad32                	fsd	fa2,152(sp)
    1a24:	a936                	fsd	fa3,144(sp)
    1a26:	a53a                	fsd	fa4,136(sp)
    1a28:	a13e                	fsd	fa5,128(sp)
    1a2a:	bcc2                	fsd	fa6,120(sp)
    1a2c:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1a2e:	200607b7          	lui	a5,0x20060
{
    1a32:	b4ca                	fsd	fs2,104(sp)
    1a34:	b0ce                	fsd	fs3,96(sp)
    1a36:	acd2                	fsd	fs4,88(sp)
    1a38:	a8d6                	fsd	fs5,80(sp)
    1a3a:	a4da                	fsd	fs6,72(sp)
    1a3c:	a0de                	fsd	fs7,64(sp)
    1a3e:	bc62                	fsd	fs8,56(sp)
    1a40:	b866                	fsd	fs9,48(sp)
    1a42:	b46a                	fsd	fs10,40(sp)
    1a44:	b06e                	fsd	fs11,32(sp)
    1a46:	ac72                	fsd	ft8,24(sp)
    1a48:	a876                	fsd	ft9,16(sp)
    1a4a:	a47a                	fsd	ft10,8(sp)
    1a4c:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1a4e:	6709                	lui	a4,0x2
    1a50:	c3d8                	sw	a4,4(a5)
    // The interrupt is cleared.
    clear_fast_interrupt(kGpio_7_fic_e);
    // call the weak fic handler
    fic_irq_gpio_7();
    1a52:	ad9fe0ef          	jal	52a <fic_irq_timer_1>
}
    1a56:	14c12083          	lw	ra,332(sp)
    1a5a:	14412283          	lw	t0,324(sp)
    1a5e:	00329073          	fscsr	t0
    1a62:	14812283          	lw	t0,328(sp)
    1a66:	14012303          	lw	t1,320(sp)
    1a6a:	13c12383          	lw	t2,316(sp)
    1a6e:	13812503          	lw	a0,312(sp)
    1a72:	13412583          	lw	a1,308(sp)
    1a76:	13012603          	lw	a2,304(sp)
    1a7a:	12c12683          	lw	a3,300(sp)
    1a7e:	12812703          	lw	a4,296(sp)
    1a82:	12412783          	lw	a5,292(sp)
    1a86:	12012803          	lw	a6,288(sp)
    1a8a:	11c12883          	lw	a7,284(sp)
    1a8e:	11812e03          	lw	t3,280(sp)
    1a92:	11412e83          	lw	t4,276(sp)
    1a96:	11012f03          	lw	t5,272(sp)
    1a9a:	10c12f83          	lw	t6,268(sp)
    1a9e:	306e                	fld	ft0,248(sp)
    1aa0:	30ce                	fld	ft1,240(sp)
    1aa2:	312e                	fld	ft2,232(sp)
    1aa4:	318e                	fld	ft3,224(sp)
    1aa6:	226e                	fld	ft4,216(sp)
    1aa8:	22ce                	fld	ft5,208(sp)
    1aaa:	232e                	fld	ft6,200(sp)
    1aac:	238e                	fld	ft7,192(sp)
    1aae:	346a                	fld	fs0,184(sp)
    1ab0:	34ca                	fld	fs1,176(sp)
    1ab2:	352a                	fld	fa0,168(sp)
    1ab4:	358a                	fld	fa1,160(sp)
    1ab6:	266a                	fld	fa2,152(sp)
    1ab8:	26ca                	fld	fa3,144(sp)
    1aba:	272a                	fld	fa4,136(sp)
    1abc:	278a                	fld	fa5,128(sp)
    1abe:	3866                	fld	fa6,120(sp)
    1ac0:	38c6                	fld	fa7,112(sp)
    1ac2:	3926                	fld	fs2,104(sp)
    1ac4:	3986                	fld	fs3,96(sp)
    1ac6:	2a66                	fld	fs4,88(sp)
    1ac8:	2ac6                	fld	fs5,80(sp)
    1aca:	2b26                	fld	fs6,72(sp)
    1acc:	2b86                	fld	fs7,64(sp)
    1ace:	3c62                	fld	fs8,56(sp)
    1ad0:	3cc2                	fld	fs9,48(sp)
    1ad2:	3d22                	fld	fs10,40(sp)
    1ad4:	3d82                	fld	fs11,32(sp)
    1ad6:	2e62                	fld	ft8,24(sp)
    1ad8:	2ec2                	fld	ft9,16(sp)
    1ada:	2f22                	fld	ft10,8(sp)
    1adc:	2f82                	fld	ft11,0(sp)
    1ade:	6171                	addi	sp,sp,336
    1ae0:	30200073          	mret
    1ae4:	0000                	unimp
	...

00001ae8 <handler_irq_fast_dma_done>:
{
    1ae8:	714d                	addi	sp,sp,-336
    1aea:	14112623          	sw	ra,332(sp)
    1aee:	14512423          	sw	t0,328(sp)
    1af2:	003022f3          	frcsr	t0
    1af6:	14512223          	sw	t0,324(sp)
    1afa:	14612023          	sw	t1,320(sp)
    1afe:	12712e23          	sw	t2,316(sp)
    1b02:	12a12c23          	sw	a0,312(sp)
    1b06:	12b12a23          	sw	a1,308(sp)
    1b0a:	12c12823          	sw	a2,304(sp)
    1b0e:	12d12623          	sw	a3,300(sp)
    1b12:	12e12423          	sw	a4,296(sp)
    1b16:	12f12223          	sw	a5,292(sp)
    1b1a:	13012023          	sw	a6,288(sp)
    1b1e:	11112e23          	sw	a7,284(sp)
    1b22:	11c12c23          	sw	t3,280(sp)
    1b26:	11d12a23          	sw	t4,276(sp)
    1b2a:	11e12823          	sw	t5,272(sp)
    1b2e:	11f12623          	sw	t6,268(sp)
    1b32:	bd82                	fsd	ft0,248(sp)
    1b34:	b986                	fsd	ft1,240(sp)
    1b36:	b58a                	fsd	ft2,232(sp)
    1b38:	b18e                	fsd	ft3,224(sp)
    1b3a:	ad92                	fsd	ft4,216(sp)
    1b3c:	a996                	fsd	ft5,208(sp)
    1b3e:	a59a                	fsd	ft6,200(sp)
    1b40:	a19e                	fsd	ft7,192(sp)
    1b42:	bd22                	fsd	fs0,184(sp)
    1b44:	b926                	fsd	fs1,176(sp)
    1b46:	b52a                	fsd	fa0,168(sp)
    1b48:	b12e                	fsd	fa1,160(sp)
    1b4a:	ad32                	fsd	fa2,152(sp)
    1b4c:	a936                	fsd	fa3,144(sp)
    1b4e:	a53a                	fsd	fa4,136(sp)
    1b50:	a13e                	fsd	fa5,128(sp)
    1b52:	bcc2                	fsd	fa6,120(sp)
    1b54:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1b56:	200607b7          	lui	a5,0x20060
{
    1b5a:	b4ca                	fsd	fs2,104(sp)
    1b5c:	b0ce                	fsd	fs3,96(sp)
    1b5e:	acd2                	fsd	fs4,88(sp)
    1b60:	a8d6                	fsd	fs5,80(sp)
    1b62:	a4da                	fsd	fs6,72(sp)
    1b64:	a0de                	fsd	fs7,64(sp)
    1b66:	bc62                	fsd	fs8,56(sp)
    1b68:	b866                	fsd	fs9,48(sp)
    1b6a:	b46a                	fsd	fs10,40(sp)
    1b6c:	b06e                	fsd	fs11,32(sp)
    1b6e:	ac72                	fsd	ft8,24(sp)
    1b70:	a876                	fsd	ft9,16(sp)
    1b72:	a47a                	fsd	ft10,8(sp)
    1b74:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1b76:	4721                	li	a4,8
    1b78:	c3d8                	sw	a4,4(a5)
    fic_irq_dma_done();
    1b7a:	92dfe0ef          	jal	4a6 <fic_irq_dma_done>
}
    1b7e:	14c12083          	lw	ra,332(sp)
    1b82:	14412283          	lw	t0,324(sp)
    1b86:	00329073          	fscsr	t0
    1b8a:	14812283          	lw	t0,328(sp)
    1b8e:	14012303          	lw	t1,320(sp)
    1b92:	13c12383          	lw	t2,316(sp)
    1b96:	13812503          	lw	a0,312(sp)
    1b9a:	13412583          	lw	a1,308(sp)
    1b9e:	13012603          	lw	a2,304(sp)
    1ba2:	12c12683          	lw	a3,300(sp)
    1ba6:	12812703          	lw	a4,296(sp)
    1baa:	12412783          	lw	a5,292(sp)
    1bae:	12012803          	lw	a6,288(sp)
    1bb2:	11c12883          	lw	a7,284(sp)
    1bb6:	11812e03          	lw	t3,280(sp)
    1bba:	11412e83          	lw	t4,276(sp)
    1bbe:	11012f03          	lw	t5,272(sp)
    1bc2:	10c12f83          	lw	t6,268(sp)
    1bc6:	306e                	fld	ft0,248(sp)
    1bc8:	30ce                	fld	ft1,240(sp)
    1bca:	312e                	fld	ft2,232(sp)
    1bcc:	318e                	fld	ft3,224(sp)
    1bce:	226e                	fld	ft4,216(sp)
    1bd0:	22ce                	fld	ft5,208(sp)
    1bd2:	232e                	fld	ft6,200(sp)
    1bd4:	238e                	fld	ft7,192(sp)
    1bd6:	346a                	fld	fs0,184(sp)
    1bd8:	34ca                	fld	fs1,176(sp)
    1bda:	352a                	fld	fa0,168(sp)
    1bdc:	358a                	fld	fa1,160(sp)
    1bde:	266a                	fld	fa2,152(sp)
    1be0:	26ca                	fld	fa3,144(sp)
    1be2:	272a                	fld	fa4,136(sp)
    1be4:	278a                	fld	fa5,128(sp)
    1be6:	3866                	fld	fa6,120(sp)
    1be8:	38c6                	fld	fa7,112(sp)
    1bea:	3926                	fld	fs2,104(sp)
    1bec:	3986                	fld	fs3,96(sp)
    1bee:	2a66                	fld	fs4,88(sp)
    1bf0:	2ac6                	fld	fs5,80(sp)
    1bf2:	2b26                	fld	fs6,72(sp)
    1bf4:	2b86                	fld	fs7,64(sp)
    1bf6:	3c62                	fld	fs8,56(sp)
    1bf8:	3cc2                	fld	fs9,48(sp)
    1bfa:	3d22                	fld	fs10,40(sp)
    1bfc:	3d82                	fld	fs11,32(sp)
    1bfe:	2e62                	fld	ft8,24(sp)
    1c00:	2ec2                	fld	ft9,16(sp)
    1c02:	2f22                	fld	ft10,8(sp)
    1c04:	2f82                	fld	ft11,0(sp)
    1c06:	6171                	addi	sp,sp,336
    1c08:	30200073          	mret
    1c0c:	0000                	unimp
	...

00001c10 <handler_irq_fast_dma_window>:
{
    1c10:	714d                	addi	sp,sp,-336
    1c12:	14112623          	sw	ra,332(sp)
    1c16:	14512423          	sw	t0,328(sp)
    1c1a:	003022f3          	frcsr	t0
    1c1e:	14512223          	sw	t0,324(sp)
    1c22:	14612023          	sw	t1,320(sp)
    1c26:	12712e23          	sw	t2,316(sp)
    1c2a:	12a12c23          	sw	a0,312(sp)
    1c2e:	12b12a23          	sw	a1,308(sp)
    1c32:	12c12823          	sw	a2,304(sp)
    1c36:	12d12623          	sw	a3,300(sp)
    1c3a:	12e12423          	sw	a4,296(sp)
    1c3e:	12f12223          	sw	a5,292(sp)
    1c42:	13012023          	sw	a6,288(sp)
    1c46:	11112e23          	sw	a7,284(sp)
    1c4a:	11c12c23          	sw	t3,280(sp)
    1c4e:	11d12a23          	sw	t4,276(sp)
    1c52:	11e12823          	sw	t5,272(sp)
    1c56:	11f12623          	sw	t6,268(sp)
    1c5a:	bd82                	fsd	ft0,248(sp)
    1c5c:	b986                	fsd	ft1,240(sp)
    1c5e:	b58a                	fsd	ft2,232(sp)
    1c60:	b18e                	fsd	ft3,224(sp)
    1c62:	ad92                	fsd	ft4,216(sp)
    1c64:	a996                	fsd	ft5,208(sp)
    1c66:	a59a                	fsd	ft6,200(sp)
    1c68:	a19e                	fsd	ft7,192(sp)
    1c6a:	bd22                	fsd	fs0,184(sp)
    1c6c:	b926                	fsd	fs1,176(sp)
    1c6e:	b52a                	fsd	fa0,168(sp)
    1c70:	b12e                	fsd	fa1,160(sp)
    1c72:	ad32                	fsd	fa2,152(sp)
    1c74:	a936                	fsd	fa3,144(sp)
    1c76:	a53a                	fsd	fa4,136(sp)
    1c78:	a13e                	fsd	fa5,128(sp)
    1c7a:	bcc2                	fsd	fa6,120(sp)
    1c7c:	b8c6                	fsd	fa7,112(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1c7e:	200607b7          	lui	a5,0x20060
{
    1c82:	b4ca                	fsd	fs2,104(sp)
    1c84:	b0ce                	fsd	fs3,96(sp)
    1c86:	acd2                	fsd	fs4,88(sp)
    1c88:	a8d6                	fsd	fs5,80(sp)
    1c8a:	a4da                	fsd	fs6,72(sp)
    1c8c:	a0de                	fsd	fs7,64(sp)
    1c8e:	bc62                	fsd	fs8,56(sp)
    1c90:	b866                	fsd	fs9,48(sp)
    1c92:	b46a                	fsd	fs10,40(sp)
    1c94:	b06e                	fsd	fs11,32(sp)
    1c96:	ac72                	fsd	ft8,24(sp)
    1c98:	a876                	fsd	ft9,16(sp)
    1c9a:	a47a                	fsd	ft10,8(sp)
    1c9c:	a07e                	fsd	ft11,0(sp)
    fast_intr_ctrl_peri->FAST_INTR_CLEAR = reg;
    1c9e:	6711                	lui	a4,0x4
    1ca0:	c3d8                	sw	a4,4(a5)
    fic_irq_dma_window();
    1ca2:	fb0fe0ef          	jal	452 <fic_irq_dma_window>
}
    1ca6:	14c12083          	lw	ra,332(sp)
    1caa:	14412283          	lw	t0,324(sp)
    1cae:	00329073          	fscsr	t0
    1cb2:	14812283          	lw	t0,328(sp)
    1cb6:	14012303          	lw	t1,320(sp)
    1cba:	13c12383          	lw	t2,316(sp)
    1cbe:	13812503          	lw	a0,312(sp)
    1cc2:	13412583          	lw	a1,308(sp)
    1cc6:	13012603          	lw	a2,304(sp)
    1cca:	12c12683          	lw	a3,300(sp)
    1cce:	12812703          	lw	a4,296(sp)
    1cd2:	12412783          	lw	a5,292(sp)
    1cd6:	12012803          	lw	a6,288(sp)
    1cda:	11c12883          	lw	a7,284(sp)
    1cde:	11812e03          	lw	t3,280(sp)
    1ce2:	11412e83          	lw	t4,276(sp)
    1ce6:	11012f03          	lw	t5,272(sp)
    1cea:	10c12f83          	lw	t6,268(sp)
    1cee:	306e                	fld	ft0,248(sp)
    1cf0:	30ce                	fld	ft1,240(sp)
    1cf2:	312e                	fld	ft2,232(sp)
    1cf4:	318e                	fld	ft3,224(sp)
    1cf6:	226e                	fld	ft4,216(sp)
    1cf8:	22ce                	fld	ft5,208(sp)
    1cfa:	232e                	fld	ft6,200(sp)
    1cfc:	238e                	fld	ft7,192(sp)
    1cfe:	346a                	fld	fs0,184(sp)
    1d00:	34ca                	fld	fs1,176(sp)
    1d02:	352a                	fld	fa0,168(sp)
    1d04:	358a                	fld	fa1,160(sp)
    1d06:	266a                	fld	fa2,152(sp)
    1d08:	26ca                	fld	fa3,144(sp)
    1d0a:	272a                	fld	fa4,136(sp)
    1d0c:	278a                	fld	fa5,128(sp)
    1d0e:	3866                	fld	fa6,120(sp)
    1d10:	38c6                	fld	fa7,112(sp)
    1d12:	3926                	fld	fs2,104(sp)
    1d14:	3986                	fld	fs3,96(sp)
    1d16:	2a66                	fld	fs4,88(sp)
    1d18:	2ac6                	fld	fs5,80(sp)
    1d1a:	2b26                	fld	fs6,72(sp)
    1d1c:	2b86                	fld	fs7,64(sp)
    1d1e:	3c62                	fld	fs8,56(sp)
    1d20:	3cc2                	fld	fs9,48(sp)
    1d22:	3d22                	fld	fs10,40(sp)
    1d24:	3d82                	fld	fs11,32(sp)
    1d26:	2e62                	fld	ft8,24(sp)
    1d28:	2ec2                	fld	ft9,16(sp)
    1d2a:	2f22                	fld	ft10,8(sp)
    1d2c:	2f82                	fld	ft11,0(sp)
    1d2e:	6171                	addi	sp,sp,336
    1d30:	30200073          	mret
    1d34:	0000                	unimp
	...

00001d38 <handler_exception>:
  };
}

// Below functions are default weak exception handlers meant to be overriden
__attribute__((weak)) void handler_exception(void) {
    1d38:	714d                	addi	sp,sp,-336
    1d3a:	14112623          	sw	ra,332(sp)
    1d3e:	14512423          	sw	t0,328(sp)
    1d42:	003022f3          	frcsr	t0
    1d46:	14512223          	sw	t0,324(sp)
    1d4a:	14612023          	sw	t1,320(sp)
    1d4e:	12712e23          	sw	t2,316(sp)
    1d52:	12a12c23          	sw	a0,312(sp)
    1d56:	12b12a23          	sw	a1,308(sp)
    1d5a:	12c12823          	sw	a2,304(sp)
    1d5e:	12d12623          	sw	a3,300(sp)
    1d62:	12e12423          	sw	a4,296(sp)
    1d66:	12f12223          	sw	a5,292(sp)
    1d6a:	13012023          	sw	a6,288(sp)
    1d6e:	11112e23          	sw	a7,284(sp)
    1d72:	11c12c23          	sw	t3,280(sp)
    1d76:	11d12a23          	sw	t4,276(sp)
    1d7a:	11e12823          	sw	t5,272(sp)
    1d7e:	11f12623          	sw	t6,268(sp)
    1d82:	bd82                	fsd	ft0,248(sp)
    1d84:	b986                	fsd	ft1,240(sp)
    1d86:	b58a                	fsd	ft2,232(sp)
    1d88:	b18e                	fsd	ft3,224(sp)
    1d8a:	ad92                	fsd	ft4,216(sp)
    1d8c:	a996                	fsd	ft5,208(sp)
    1d8e:	a59a                	fsd	ft6,200(sp)
    1d90:	a19e                	fsd	ft7,192(sp)
    1d92:	bd22                	fsd	fs0,184(sp)
    1d94:	b926                	fsd	fs1,176(sp)
    1d96:	b52a                	fsd	fa0,168(sp)
    1d98:	b12e                	fsd	fa1,160(sp)
    1d9a:	ad32                	fsd	fa2,152(sp)
    1d9c:	a936                	fsd	fa3,144(sp)
    1d9e:	a53a                	fsd	fa4,136(sp)
    1da0:	a13e                	fsd	fa5,128(sp)
    1da2:	bcc2                	fsd	fa6,120(sp)
    1da4:	b8c6                	fsd	fa7,112(sp)
    1da6:	b4ca                	fsd	fs2,104(sp)
    1da8:	b0ce                	fsd	fs3,96(sp)
    1daa:	acd2                	fsd	fs4,88(sp)
    1dac:	a8d6                	fsd	fs5,80(sp)
    1dae:	a4da                	fsd	fs6,72(sp)
    1db0:	a0de                	fsd	fs7,64(sp)
    1db2:	bc62                	fsd	fs8,56(sp)
    1db4:	b866                	fsd	fs9,48(sp)
    1db6:	b46a                	fsd	fs10,40(sp)
    1db8:	b06e                	fsd	fs11,32(sp)
    1dba:	ac72                	fsd	ft8,24(sp)
    1dbc:	a876                	fsd	ft9,16(sp)
    1dbe:	a47a                	fsd	ft10,8(sp)
    1dc0:	a07e                	fsd	ft11,0(sp)
  uint32_t mcause;
  exc_id_t exc_cause;

  CSR_READ(CSR_REG_MCAUSE, &mcause);
    1dc2:	342027f3          	csrr	a5,mcause
  exc_cause = (exc_id_t)(mcause & kIdMax);

  switch (exc_cause) {
    1dc6:	472d                	li	a4,11
  exc_cause = (exc_id_t)(mcause & kIdMax);
    1dc8:	8bfd                	andi	a5,a5,31
  switch (exc_cause) {
    1dca:	00f76963          	bltu	a4,a5,1ddc <handler_exception+0xa4>
    1dce:	670d                	lui	a4,0x3
    1dd0:	078a                	slli	a5,a5,0x2
    1dd2:	57470713          	addi	a4,a4,1396 # 3574 <data_inputs.0+0x50>
    1dd6:	97ba                	add	a5,a5,a4
    1dd8:	439c                	lw	a5,0(a5)
    1dda:	8782                	jr	a5
      break;
    case kECall:
      handler_ecall();
      break;
    default:
      while (1) {
    1ddc:	a001                	j	1ddc <handler_exception+0xa4>
__attribute__((weak)) void handler_bkpt(void) {
  print_exc_msg("Breakpoint triggerd, mtval shows the breakpoint address\n");
}

__attribute__((weak)) void handler_lsu_fault(void) {
  print_exc_msg("Load/Store fault, mtval shows the fault address\n");
    1dde:	6511                	lui	a0,0x4
    1de0:	87450513          	addi	a0,a0,-1932 # 3874 <data_inputs.0+0x350>
    1de4:	ad1fe0ef          	jal	8b4 <print_exc_msg>
  print_exc_msg("Instruction access fault, mtval shows fault address\n");
    1de8:	650d                	lui	a0,0x3
    1dea:	7c450513          	addi	a0,a0,1988 # 37c4 <data_inputs.0+0x2a0>
    1dee:	ac7fe0ef          	jal	8b4 <print_exc_msg>
  print_exc_msg( "Illegal Instruction fault, mtval shows instruction content\n");
    1df2:	650d                	lui	a0,0x3
    1df4:	7fc50513          	addi	a0,a0,2044 # 37fc <data_inputs.0+0x2d8>
    1df8:	abdfe0ef          	jal	8b4 <print_exc_msg>
  print_exc_msg("Breakpoint triggerd, mtval shows the breakpoint address\n");
    1dfc:	6511                	lui	a0,0x4
    1dfe:	83850513          	addi	a0,a0,-1992 # 3838 <data_inputs.0+0x314>
    1e02:	ab3fe0ef          	jal	8b4 <print_exc_msg>
}

__attribute__((weak)) void handler_ecall(void) {
  _writestr("Environment call encountered\n");
    1e06:	6511                	lui	a0,0x4
    1e08:	8a850513          	addi	a0,a0,-1880 # 38a8 <data_inputs.0+0x384>
    1e0c:	a8dfe0ef          	jal	898 <_writestr>
  while (1) {
    1e10:	a001                	j	1e10 <handler_exception+0xd8>
	...

00001e14 <handler_irq_software>:
__attribute__((weak)) void handler_irq_software(void) {
    1e14:	714d                	addi	sp,sp,-336
    1e16:	14112623          	sw	ra,332(sp)
    1e1a:	14512423          	sw	t0,328(sp)
    1e1e:	003022f3          	frcsr	t0
    1e22:	12a12c23          	sw	a0,312(sp)
  _writestr("Software IRQ triggered!\n"); 
    1e26:	6511                	lui	a0,0x4
__attribute__((weak)) void handler_irq_software(void) {
    1e28:	14512223          	sw	t0,324(sp)
    1e2c:	14612023          	sw	t1,320(sp)
    1e30:	12712e23          	sw	t2,316(sp)
    1e34:	12b12a23          	sw	a1,308(sp)
    1e38:	12c12823          	sw	a2,304(sp)
    1e3c:	12d12623          	sw	a3,300(sp)
    1e40:	12e12423          	sw	a4,296(sp)
    1e44:	12f12223          	sw	a5,292(sp)
    1e48:	13012023          	sw	a6,288(sp)
    1e4c:	11112e23          	sw	a7,284(sp)
    1e50:	11c12c23          	sw	t3,280(sp)
    1e54:	11d12a23          	sw	t4,276(sp)
    1e58:	11e12823          	sw	t5,272(sp)
    1e5c:	11f12623          	sw	t6,268(sp)
    1e60:	bd82                	fsd	ft0,248(sp)
    1e62:	b986                	fsd	ft1,240(sp)
    1e64:	b58a                	fsd	ft2,232(sp)
    1e66:	b18e                	fsd	ft3,224(sp)
    1e68:	ad92                	fsd	ft4,216(sp)
    1e6a:	a996                	fsd	ft5,208(sp)
    1e6c:	a59a                	fsd	ft6,200(sp)
    1e6e:	a19e                	fsd	ft7,192(sp)
    1e70:	bd22                	fsd	fs0,184(sp)
    1e72:	b926                	fsd	fs1,176(sp)
    1e74:	b52a                	fsd	fa0,168(sp)
    1e76:	b12e                	fsd	fa1,160(sp)
    1e78:	ad32                	fsd	fa2,152(sp)
    1e7a:	a936                	fsd	fa3,144(sp)
    1e7c:	a53a                	fsd	fa4,136(sp)
    1e7e:	a13e                	fsd	fa5,128(sp)
    1e80:	bcc2                	fsd	fa6,120(sp)
  _writestr("Software IRQ triggered!\n"); 
    1e82:	8c850513          	addi	a0,a0,-1848 # 38c8 <data_inputs.0+0x3a4>
__attribute__((weak)) void handler_irq_software(void) {
    1e86:	b8c6                	fsd	fa7,112(sp)
    1e88:	b4ca                	fsd	fs2,104(sp)
    1e8a:	b0ce                	fsd	fs3,96(sp)
    1e8c:	acd2                	fsd	fs4,88(sp)
    1e8e:	a8d6                	fsd	fs5,80(sp)
    1e90:	a4da                	fsd	fs6,72(sp)
    1e92:	a0de                	fsd	fs7,64(sp)
    1e94:	bc62                	fsd	fs8,56(sp)
    1e96:	b866                	fsd	fs9,48(sp)
    1e98:	b46a                	fsd	fs10,40(sp)
    1e9a:	b06e                	fsd	fs11,32(sp)
    1e9c:	ac72                	fsd	ft8,24(sp)
    1e9e:	a876                	fsd	ft9,16(sp)
    1ea0:	a47a                	fsd	ft10,8(sp)
    1ea2:	a07e                	fsd	ft11,0(sp)
  _writestr("Software IRQ triggered!\n"); 
    1ea4:	9f5fe0ef          	jal	898 <_writestr>
  while (1) {
    1ea8:	a001                	j	1ea8 <handler_irq_software+0x94>
	...

00001eac <handler_irq_timer>:
__attribute__((weak)) void handler_irq_timer(void) {
    1eac:	714d                	addi	sp,sp,-336
    1eae:	14112623          	sw	ra,332(sp)
    1eb2:	14512423          	sw	t0,328(sp)
    1eb6:	003022f3          	frcsr	t0
    1eba:	12a12c23          	sw	a0,312(sp)
  _writestr("Timer IRQ triggered!\n"); 
    1ebe:	6511                	lui	a0,0x4
__attribute__((weak)) void handler_irq_timer(void) {
    1ec0:	14512223          	sw	t0,324(sp)
    1ec4:	14612023          	sw	t1,320(sp)
    1ec8:	12712e23          	sw	t2,316(sp)
    1ecc:	12b12a23          	sw	a1,308(sp)
    1ed0:	12c12823          	sw	a2,304(sp)
    1ed4:	12d12623          	sw	a3,300(sp)
    1ed8:	12e12423          	sw	a4,296(sp)
    1edc:	12f12223          	sw	a5,292(sp)
    1ee0:	13012023          	sw	a6,288(sp)
    1ee4:	11112e23          	sw	a7,284(sp)
    1ee8:	11c12c23          	sw	t3,280(sp)
    1eec:	11d12a23          	sw	t4,276(sp)
    1ef0:	11e12823          	sw	t5,272(sp)
    1ef4:	11f12623          	sw	t6,268(sp)
    1ef8:	bd82                	fsd	ft0,248(sp)
    1efa:	b986                	fsd	ft1,240(sp)
    1efc:	b58a                	fsd	ft2,232(sp)
    1efe:	b18e                	fsd	ft3,224(sp)
    1f00:	ad92                	fsd	ft4,216(sp)
    1f02:	a996                	fsd	ft5,208(sp)
    1f04:	a59a                	fsd	ft6,200(sp)
    1f06:	a19e                	fsd	ft7,192(sp)
    1f08:	bd22                	fsd	fs0,184(sp)
    1f0a:	b926                	fsd	fs1,176(sp)
    1f0c:	b52a                	fsd	fa0,168(sp)
    1f0e:	b12e                	fsd	fa1,160(sp)
    1f10:	ad32                	fsd	fa2,152(sp)
    1f12:	a936                	fsd	fa3,144(sp)
    1f14:	a53a                	fsd	fa4,136(sp)
    1f16:	a13e                	fsd	fa5,128(sp)
    1f18:	bcc2                	fsd	fa6,120(sp)
  _writestr("Timer IRQ triggered!\n"); 
    1f1a:	8e450513          	addi	a0,a0,-1820 # 38e4 <data_inputs.0+0x3c0>
__attribute__((weak)) void handler_irq_timer(void) {
    1f1e:	b8c6                	fsd	fa7,112(sp)
    1f20:	b4ca                	fsd	fs2,104(sp)
    1f22:	b0ce                	fsd	fs3,96(sp)
    1f24:	acd2                	fsd	fs4,88(sp)
    1f26:	a8d6                	fsd	fs5,80(sp)
    1f28:	a4da                	fsd	fs6,72(sp)
    1f2a:	a0de                	fsd	fs7,64(sp)
    1f2c:	bc62                	fsd	fs8,56(sp)
    1f2e:	b866                	fsd	fs9,48(sp)
    1f30:	b46a                	fsd	fs10,40(sp)
    1f32:	b06e                	fsd	fs11,32(sp)
    1f34:	ac72                	fsd	ft8,24(sp)
    1f36:	a876                	fsd	ft9,16(sp)
    1f38:	a47a                	fsd	ft10,8(sp)
    1f3a:	a07e                	fsd	ft11,0(sp)
  _writestr("Timer IRQ triggered!\n"); 
    1f3c:	95dfe0ef          	jal	898 <_writestr>
  while (1) {
    1f40:	a001                	j	1f40 <handler_irq_timer+0x94>
	...

00001f44 <init>:
#endif

int init()
{
    return 0;
}
    1f44:	4501                	li	a0,0
    1f46:	8082                	ret

00001f48 <_close>:
}
    1f48:	557d                	li	a0,-1
    1f4a:	8082                	ret

00001f4c <_exit>:
  ((volatile uint32_t *)base.base)[offset / sizeof(uint32_t)] = value;
    1f4c:	200007b7          	lui	a5,0x20000
    1f50:	c3c8                	sw	a0,4(a5)
  ((volatile uint8_t *)base.base)[offset / sizeof(uint8_t)] = value;
    1f52:	4705                	li	a4,1
    1f54:	00e78023          	sb	a4,0(a5) # 20000000 <_sp+0x1ffc13c0>
    asm volatile("wfi");
    1f58:	10500073          	wfi

00001f5c <_fstat>:
    st->st_mode = S_IFCHR;
    1f5c:	6789                	lui	a5,0x2
    1f5e:	c1dc                	sw	a5,4(a1)
}
    1f60:	4501                	li	a0,0
    1f62:	8082                	ret

00001f64 <_isatty>:
    return (file == STDOUT_FILENO);
    1f64:	157d                	addi	a0,a0,-1
}
    1f66:	00153513          	seqz	a0,a0
    1f6a:	8082                	ret

00001f6c <_lseek>:
}
    1f6c:	4501                	li	a0,0
    1f6e:	8082                	ret

00001f70 <_read>:
}
    1f70:	4501                	li	a0,0
    1f72:	8082                	ret

00001f74 <_write_r>:
    return _write(fd,buf,cnt);
    1f74:	852e                	mv	a0,a1
    1f76:	85b2                	mv	a1,a2
    1f78:	8636                	mv	a2,a3
    1f7a:	dc2fe06f          	j	53c <_write>

00001f7e <_sbrk>:

void *_sbrk(ptrdiff_t incr)
{
    char *old_brk = brk;

    if (__heap_start == __heap_end) {
    1f7e:	00027737          	lui	a4,0x27
    1f82:	c4018693          	addi	a3,gp,-960 # ec40 <__BSS_END__>
    1f86:	c4070713          	addi	a4,a4,-960 # 26c40 <__heap_end>
{
    1f8a:	87aa                	mv	a5,a0
    char *old_brk = brk;
    1f8c:	9301a503          	lw	a0,-1744(gp) # e930 <brk>
    if (__heap_start == __heap_end) {
    1f90:	00e68c63          	beq	a3,a4,1fa8 <_sbrk+0x2a>
        return NULL; 
    }

    if (brk + incr < __heap_end && brk + incr >= __heap_start) {
    1f94:	97aa                	add	a5,a5,a0
    1f96:	00e7f763          	bgeu	a5,a4,1fa4 <_sbrk+0x26>
    1f9a:	00d7e563          	bltu	a5,a3,1fa4 <_sbrk+0x26>
        brk += incr;
    1f9e:	92f1a823          	sw	a5,-1744(gp) # e930 <brk>
    } else {
        return (void *)-1; 
    }
    return old_brk;
    1fa2:	8082                	ret
        return (void *)-1; 
    1fa4:	557d                	li	a0,-1
}
    1fa6:	8082                	ret
        return NULL; 
    1fa8:	4501                	li	a0,0
    1faa:	8082                	ret

00001fac <atexit>:
    1fac:	85aa                	mv	a1,a0
    1fae:	4681                	li	a3,0
    1fb0:	4601                	li	a2,0
    1fb2:	4501                	li	a0,0
    1fb4:	a6b1                	j	2300 <__register_exitproc>

00001fb6 <exit>:
    1fb6:	1141                	addi	sp,sp,-16
    1fb8:	c422                	sw	s0,8(sp)
    1fba:	c606                	sw	ra,12(sp)
    1fbc:	00000797          	auipc	a5,0x0
    1fc0:	3b878793          	addi	a5,a5,952 # 2374 <__call_exitprocs>
    1fc4:	842a                	mv	s0,a0
    1fc6:	c399                	beqz	a5,1fcc <exit+0x16>
    1fc8:	4581                	li	a1,0
    1fca:	266d                	jal	2374 <__call_exitprocs>
    1fcc:	c2c1a783          	lw	a5,-980(gp) # ec2c <__stdio_exit_handler>
    1fd0:	c391                	beqz	a5,1fd4 <exit+0x1e>
    1fd2:	9782                	jalr	a5
    1fd4:	8522                	mv	a0,s0
    1fd6:	3f9d                	jal	1f4c <_exit>

00001fd8 <std>:
    1fd8:	1141                	addi	sp,sp,-16
    1fda:	c422                	sw	s0,8(sp)
    1fdc:	c606                	sw	ra,12(sp)
    1fde:	842a                	mv	s0,a0
    1fe0:	00b51623          	sh	a1,12(a0)
    1fe4:	00c51723          	sh	a2,14(a0)
    1fe8:	00052023          	sw	zero,0(a0)
    1fec:	00052223          	sw	zero,4(a0)
    1ff0:	00052423          	sw	zero,8(a0)
    1ff4:	06052223          	sw	zero,100(a0)
    1ff8:	00052823          	sw	zero,16(a0)
    1ffc:	00052a23          	sw	zero,20(a0)
    2000:	00052c23          	sw	zero,24(a0)
    2004:	4621                	li	a2,8
    2006:	4581                	li	a1,0
    2008:	05c50513          	addi	a0,a0,92
    200c:	c1cfe0ef          	jal	428 <memset>
    2010:	00000797          	auipc	a5,0x0
    2014:	14078793          	addi	a5,a5,320 # 2150 <__sread>
    2018:	d05c                	sw	a5,36(s0)
    201a:	00000797          	auipc	a5,0x0
    201e:	16678793          	addi	a5,a5,358 # 2180 <__swrite>
    2022:	d41c                	sw	a5,40(s0)
    2024:	00000797          	auipc	a5,0x0
    2028:	1aa78793          	addi	a5,a5,426 # 21ce <__sseek>
    202c:	d45c                	sw	a5,44(s0)
    202e:	00000797          	auipc	a5,0x0
    2032:	1d678793          	addi	a5,a5,470 # 2204 <__sclose>
    2036:	40b2                	lw	ra,12(sp)
    2038:	d000                	sw	s0,32(s0)
    203a:	d81c                	sw	a5,48(s0)
    203c:	4422                	lw	s0,8(sp)
    203e:	0141                	addi	sp,sp,16
    2040:	8082                	ret

00002042 <stdio_exit_handler>:
    2042:	0000d617          	auipc	a2,0xd
    2046:	89660613          	addi	a2,a2,-1898 # e8d8 <__sglue>
    204a:	00000597          	auipc	a1,0x0
    204e:	72c58593          	addi	a1,a1,1836 # 2776 <_fflush_r>
    2052:	0000d517          	auipc	a0,0xd
    2056:	89250513          	addi	a0,a0,-1902 # e8e4 <_impure_data>
    205a:	a079                	j	20e8 <_fwalk_sglue>

0000205c <cleanup_stdio>:
    205c:	414c                	lw	a1,4(a0)
    205e:	1141                	addi	sp,sp,-16
    2060:	c422                	sw	s0,8(sp)
    2062:	c606                	sw	ra,12(sp)
    2064:	a6818793          	addi	a5,gp,-1432 # ea68 <__sf>
    2068:	842a                	mv	s0,a0
    206a:	00f58463          	beq	a1,a5,2072 <cleanup_stdio+0x16>
    206e:	708000ef          	jal	2776 <_fflush_r>
    2072:	440c                	lw	a1,8(s0)
    2074:	ad018793          	addi	a5,gp,-1328 # ead0 <__sf+0x68>
    2078:	00f58563          	beq	a1,a5,2082 <cleanup_stdio+0x26>
    207c:	8522                	mv	a0,s0
    207e:	6f8000ef          	jal	2776 <_fflush_r>
    2082:	444c                	lw	a1,12(s0)
    2084:	b3818793          	addi	a5,gp,-1224 # eb38 <__sf+0xd0>
    2088:	00f58763          	beq	a1,a5,2096 <cleanup_stdio+0x3a>
    208c:	8522                	mv	a0,s0
    208e:	4422                	lw	s0,8(sp)
    2090:	40b2                	lw	ra,12(sp)
    2092:	0141                	addi	sp,sp,16
    2094:	a5cd                	j	2776 <_fflush_r>
    2096:	40b2                	lw	ra,12(sp)
    2098:	4422                	lw	s0,8(sp)
    209a:	0141                	addi	sp,sp,16
    209c:	8082                	ret

0000209e <global_stdio_init.part.0>:
    209e:	1141                	addi	sp,sp,-16
    20a0:	00000797          	auipc	a5,0x0
    20a4:	fa278793          	addi	a5,a5,-94 # 2042 <stdio_exit_handler>
    20a8:	4601                	li	a2,0
    20aa:	4591                	li	a1,4
    20ac:	a6818513          	addi	a0,gp,-1432 # ea68 <__sf>
    20b0:	c606                	sw	ra,12(sp)
    20b2:	c2f1a623          	sw	a5,-980(gp) # ec2c <__stdio_exit_handler>
    20b6:	370d                	jal	1fd8 <std>
    20b8:	4605                	li	a2,1
    20ba:	45a5                	li	a1,9
    20bc:	ad018513          	addi	a0,gp,-1328 # ead0 <__sf+0x68>
    20c0:	3f21                	jal	1fd8 <std>
    20c2:	40b2                	lw	ra,12(sp)
    20c4:	4609                	li	a2,2
    20c6:	45c9                	li	a1,18
    20c8:	b3818513          	addi	a0,gp,-1224 # eb38 <__sf+0xd0>
    20cc:	0141                	addi	sp,sp,16
    20ce:	b729                	j	1fd8 <std>

000020d0 <__sinit>:
    20d0:	511c                	lw	a5,32(a0)
    20d2:	eb91                	bnez	a5,20e6 <__sinit+0x16>
    20d4:	00000797          	auipc	a5,0x0
    20d8:	f8878793          	addi	a5,a5,-120 # 205c <cleanup_stdio>
    20dc:	d11c                	sw	a5,32(a0)
    20de:	c2c1a783          	lw	a5,-980(gp) # ec2c <__stdio_exit_handler>
    20e2:	e391                	bnez	a5,20e6 <__sinit+0x16>
    20e4:	bf6d                	j	209e <global_stdio_init.part.0>
    20e6:	8082                	ret

000020e8 <_fwalk_sglue>:
    20e8:	7179                	addi	sp,sp,-48
    20ea:	d422                	sw	s0,40(sp)
    20ec:	d04a                	sw	s2,32(sp)
    20ee:	ce4e                	sw	s3,28(sp)
    20f0:	cc52                	sw	s4,24(sp)
    20f2:	c85a                	sw	s6,16(sp)
    20f4:	c65e                	sw	s7,12(sp)
    20f6:	d606                	sw	ra,44(sp)
    20f8:	d226                	sw	s1,36(sp)
    20fa:	ca56                	sw	s5,20(sp)
    20fc:	89aa                	mv	s3,a0
    20fe:	8a2e                	mv	s4,a1
    2100:	8432                	mv	s0,a2
    2102:	4901                	li	s2,0
    2104:	4b05                	li	s6,1
    2106:	5bfd                	li	s7,-1
    2108:	4404                	lw	s1,8(s0)
    210a:	00442a83          	lw	s5,4(s0)
    210e:	1afd                	addi	s5,s5,-1
    2110:	020ad063          	bgez	s5,2130 <_fwalk_sglue+0x48>
    2114:	4000                	lw	s0,0(s0)
    2116:	f86d                	bnez	s0,2108 <_fwalk_sglue+0x20>
    2118:	50b2                	lw	ra,44(sp)
    211a:	5422                	lw	s0,40(sp)
    211c:	5492                	lw	s1,36(sp)
    211e:	49f2                	lw	s3,28(sp)
    2120:	4a62                	lw	s4,24(sp)
    2122:	4ad2                	lw	s5,20(sp)
    2124:	4b42                	lw	s6,16(sp)
    2126:	4bb2                	lw	s7,12(sp)
    2128:	854a                	mv	a0,s2
    212a:	5902                	lw	s2,32(sp)
    212c:	6145                	addi	sp,sp,48
    212e:	8082                	ret
    2130:	00c4d783          	lhu	a5,12(s1)
    2134:	00fb7b63          	bgeu	s6,a5,214a <_fwalk_sglue+0x62>
    2138:	00e49783          	lh	a5,14(s1)
    213c:	01778763          	beq	a5,s7,214a <_fwalk_sglue+0x62>
    2140:	85a6                	mv	a1,s1
    2142:	854e                	mv	a0,s3
    2144:	9a02                	jalr	s4
    2146:	00a96933          	or	s2,s2,a0
    214a:	06848493          	addi	s1,s1,104
    214e:	b7c1                	j	210e <_fwalk_sglue+0x26>

00002150 <__sread>:
    2150:	1141                	addi	sp,sp,-16
    2152:	c422                	sw	s0,8(sp)
    2154:	842e                	mv	s0,a1
    2156:	00e59583          	lh	a1,14(a1)
    215a:	c606                	sw	ra,12(sp)
    215c:	28fd                	jal	225a <_read_r>
    215e:	00054963          	bltz	a0,2170 <__sread+0x20>
    2162:	487c                	lw	a5,84(s0)
    2164:	97aa                	add	a5,a5,a0
    2166:	c87c                	sw	a5,84(s0)
    2168:	40b2                	lw	ra,12(sp)
    216a:	4422                	lw	s0,8(sp)
    216c:	0141                	addi	sp,sp,16
    216e:	8082                	ret
    2170:	00c45783          	lhu	a5,12(s0)
    2174:	777d                	lui	a4,0xfffff
    2176:	177d                	addi	a4,a4,-1 # ffffefff <_lma_data_end+0xbfff03bf>
    2178:	8ff9                	and	a5,a5,a4
    217a:	00f41623          	sh	a5,12(s0)
    217e:	b7ed                	j	2168 <__sread+0x18>

00002180 <__swrite>:
    2180:	00c5d783          	lhu	a5,12(a1)
    2184:	1101                	addi	sp,sp,-32
    2186:	cc22                	sw	s0,24(sp)
    2188:	ca26                	sw	s1,20(sp)
    218a:	c84a                	sw	s2,16(sp)
    218c:	c64e                	sw	s3,12(sp)
    218e:	ce06                	sw	ra,28(sp)
    2190:	1007f793          	andi	a5,a5,256
    2194:	84aa                	mv	s1,a0
    2196:	842e                	mv	s0,a1
    2198:	8932                	mv	s2,a2
    219a:	89b6                	mv	s3,a3
    219c:	c791                	beqz	a5,21a8 <__swrite+0x28>
    219e:	00e59583          	lh	a1,14(a1)
    21a2:	4689                	li	a3,2
    21a4:	4601                	li	a2,0
    21a6:	2069                	jal	2230 <_lseek_r>
    21a8:	00c45783          	lhu	a5,12(s0)
    21ac:	777d                	lui	a4,0xfffff
    21ae:	177d                	addi	a4,a4,-1 # ffffefff <_lma_data_end+0xbfff03bf>
    21b0:	8ff9                	and	a5,a5,a4
    21b2:	00e41583          	lh	a1,14(s0)
    21b6:	00f41623          	sh	a5,12(s0)
    21ba:	4462                	lw	s0,24(sp)
    21bc:	40f2                	lw	ra,28(sp)
    21be:	86ce                	mv	a3,s3
    21c0:	864a                	mv	a2,s2
    21c2:	49b2                	lw	s3,12(sp)
    21c4:	4942                	lw	s2,16(sp)
    21c6:	8526                	mv	a0,s1
    21c8:	44d2                	lw	s1,20(sp)
    21ca:	6105                	addi	sp,sp,32
    21cc:	b365                	j	1f74 <_write_r>

000021ce <__sseek>:
    21ce:	1141                	addi	sp,sp,-16
    21d0:	c422                	sw	s0,8(sp)
    21d2:	842e                	mv	s0,a1
    21d4:	00e59583          	lh	a1,14(a1)
    21d8:	c606                	sw	ra,12(sp)
    21da:	2899                	jal	2230 <_lseek_r>
    21dc:	577d                	li	a4,-1
    21de:	00c41783          	lh	a5,12(s0)
    21e2:	00e51b63          	bne	a0,a4,21f8 <__sseek+0x2a>
    21e6:	777d                	lui	a4,0xfffff
    21e8:	177d                	addi	a4,a4,-1 # ffffefff <_lma_data_end+0xbfff03bf>
    21ea:	8ff9                	and	a5,a5,a4
    21ec:	00f41623          	sh	a5,12(s0)
    21f0:	40b2                	lw	ra,12(sp)
    21f2:	4422                	lw	s0,8(sp)
    21f4:	0141                	addi	sp,sp,16
    21f6:	8082                	ret
    21f8:	6705                	lui	a4,0x1
    21fa:	8fd9                	or	a5,a5,a4
    21fc:	00f41623          	sh	a5,12(s0)
    2200:	c868                	sw	a0,84(s0)
    2202:	b7fd                	j	21f0 <__sseek+0x22>

00002204 <__sclose>:
    2204:	00e59583          	lh	a1,14(a1)
    2208:	a009                	j	220a <_close_r>

0000220a <_close_r>:
    220a:	1141                	addi	sp,sp,-16
    220c:	c422                	sw	s0,8(sp)
    220e:	842a                	mv	s0,a0
    2210:	852e                	mv	a0,a1
    2212:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    2216:	c606                	sw	ra,12(sp)
    2218:	3b05                	jal	1f48 <_close>
    221a:	57fd                	li	a5,-1
    221c:	00f51663          	bne	a0,a5,2228 <_close_r+0x1e>
    2220:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    2224:	c391                	beqz	a5,2228 <_close_r+0x1e>
    2226:	c01c                	sw	a5,0(s0)
    2228:	40b2                	lw	ra,12(sp)
    222a:	4422                	lw	s0,8(sp)
    222c:	0141                	addi	sp,sp,16
    222e:	8082                	ret

00002230 <_lseek_r>:
    2230:	1141                	addi	sp,sp,-16
    2232:	c422                	sw	s0,8(sp)
    2234:	842a                	mv	s0,a0
    2236:	852e                	mv	a0,a1
    2238:	85b2                	mv	a1,a2
    223a:	8636                	mv	a2,a3
    223c:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    2240:	c606                	sw	ra,12(sp)
    2242:	332d                	jal	1f6c <_lseek>
    2244:	57fd                	li	a5,-1
    2246:	00f51663          	bne	a0,a5,2252 <_lseek_r+0x22>
    224a:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    224e:	c391                	beqz	a5,2252 <_lseek_r+0x22>
    2250:	c01c                	sw	a5,0(s0)
    2252:	40b2                	lw	ra,12(sp)
    2254:	4422                	lw	s0,8(sp)
    2256:	0141                	addi	sp,sp,16
    2258:	8082                	ret

0000225a <_read_r>:
    225a:	1141                	addi	sp,sp,-16
    225c:	c422                	sw	s0,8(sp)
    225e:	842a                	mv	s0,a0
    2260:	852e                	mv	a0,a1
    2262:	85b2                	mv	a1,a2
    2264:	8636                	mv	a2,a3
    2266:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    226a:	c606                	sw	ra,12(sp)
    226c:	3311                	jal	1f70 <_read>
    226e:	57fd                	li	a5,-1
    2270:	00f51663          	bne	a0,a5,227c <_read_r+0x22>
    2274:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    2278:	c391                	beqz	a5,227c <_read_r+0x22>
    227a:	c01c                	sw	a5,0(s0)
    227c:	40b2                	lw	ra,12(sp)
    227e:	4422                	lw	s0,8(sp)
    2280:	0141                	addi	sp,sp,16
    2282:	8082                	ret

00002284 <__libc_init_array>:
    2284:	1141                	addi	sp,sp,-16
    2286:	c422                	sw	s0,8(sp)
    2288:	c226                	sw	s1,4(sp)
    228a:	00000413          	li	s0,0
    228e:	00000493          	li	s1,0
    2292:	8c81                	sub	s1,s1,s0
    2294:	c04a                	sw	s2,0(sp)
    2296:	c606                	sw	ra,12(sp)
    2298:	8489                	srai	s1,s1,0x2
    229a:	4901                	li	s2,0
    229c:	02991163          	bne	s2,s1,22be <__libc_init_array+0x3a>
    22a0:	00000413          	li	s0,0
    22a4:	00000493          	li	s1,0
    22a8:	8c81                	sub	s1,s1,s0
    22aa:	8489                	srai	s1,s1,0x2
    22ac:	4901                	li	s2,0
    22ae:	00991d63          	bne	s2,s1,22c8 <__libc_init_array+0x44>
    22b2:	40b2                	lw	ra,12(sp)
    22b4:	4422                	lw	s0,8(sp)
    22b6:	4492                	lw	s1,4(sp)
    22b8:	4902                	lw	s2,0(sp)
    22ba:	0141                	addi	sp,sp,16
    22bc:	8082                	ret
    22be:	401c                	lw	a5,0(s0)
    22c0:	0905                	addi	s2,s2,1
    22c2:	0411                	addi	s0,s0,4
    22c4:	9782                	jalr	a5
    22c6:	bfd9                	j	229c <__libc_init_array+0x18>
    22c8:	401c                	lw	a5,0(s0)
    22ca:	0905                	addi	s2,s2,1
    22cc:	0411                	addi	s0,s0,4
    22ce:	9782                	jalr	a5
    22d0:	bff9                	j	22ae <__libc_init_array+0x2a>

000022d2 <__libc_fini_array>:
    22d2:	1141                	addi	sp,sp,-16
    22d4:	c422                	sw	s0,8(sp)
    22d6:	c226                	sw	s1,4(sp)
    22d8:	00000413          	li	s0,0
    22dc:	00000493          	li	s1,0
    22e0:	8c05                	sub	s0,s0,s1
    22e2:	c606                	sw	ra,12(sp)
    22e4:	8409                	srai	s0,s0,0x2
    22e6:	e411                	bnez	s0,22f2 <__libc_fini_array+0x20>
    22e8:	40b2                	lw	ra,12(sp)
    22ea:	4422                	lw	s0,8(sp)
    22ec:	4492                	lw	s1,4(sp)
    22ee:	0141                	addi	sp,sp,16
    22f0:	8082                	ret
    22f2:	147d                	addi	s0,s0,-1
    22f4:	00241793          	slli	a5,s0,0x2
    22f8:	97a6                	add	a5,a5,s1
    22fa:	439c                	lw	a5,0(a5)
    22fc:	9782                	jalr	a5
    22fe:	b7e5                	j	22e6 <__libc_fini_array+0x14>

00002300 <__register_exitproc>:
    2300:	c3418713          	addi	a4,gp,-972 # ec34 <__atexit>
    2304:	431c                	lw	a5,0(a4)
    2306:	88aa                	mv	a7,a0
    2308:	ef81                	bnez	a5,2320 <__register_exitproc+0x20>
    230a:	ba018793          	addi	a5,gp,-1120 # eba0 <__atexit0>
    230e:	c31c                	sw	a5,0(a4)
    2310:	00000713          	li	a4,0
    2314:	c701                	beqz	a4,231c <__register_exitproc+0x1c>
    2316:	4318                	lw	a4,0(a4)
    2318:	08e7a423          	sw	a4,136(a5)
    231c:	ba018793          	addi	a5,gp,-1120 # eba0 <__atexit0>
    2320:	43d8                	lw	a4,4(a5)
    2322:	487d                	li	a6,31
    2324:	557d                	li	a0,-1
    2326:	04e84663          	blt	a6,a4,2372 <__register_exitproc+0x72>
    232a:	02088d63          	beqz	a7,2364 <__register_exitproc+0x64>
    232e:	0887a803          	lw	a6,136(a5)
    2332:	04080063          	beqz	a6,2372 <__register_exitproc+0x72>
    2336:	00271513          	slli	a0,a4,0x2
    233a:	9542                	add	a0,a0,a6
    233c:	c110                	sw	a2,0(a0)
    233e:	10082303          	lw	t1,256(a6)
    2342:	4605                	li	a2,1
    2344:	00e61633          	sll	a2,a2,a4
    2348:	00c36333          	or	t1,t1,a2
    234c:	10682023          	sw	t1,256(a6)
    2350:	08d52023          	sw	a3,128(a0)
    2354:	4689                	li	a3,2
    2356:	00d89763          	bne	a7,a3,2364 <__register_exitproc+0x64>
    235a:	10482683          	lw	a3,260(a6)
    235e:	8ed1                	or	a3,a3,a2
    2360:	10d82223          	sw	a3,260(a6)
    2364:	00170693          	addi	a3,a4,1 # 1001 <handler_irq_fast_timer_3+0xad>
    2368:	070a                	slli	a4,a4,0x2
    236a:	c3d4                	sw	a3,4(a5)
    236c:	97ba                	add	a5,a5,a4
    236e:	c78c                	sw	a1,8(a5)
    2370:	4501                	li	a0,0
    2372:	8082                	ret

00002374 <__call_exitprocs>:
    2374:	7179                	addi	sp,sp,-48
    2376:	ca56                	sw	s5,20(sp)
    2378:	c85a                	sw	s6,16(sp)
    237a:	c65e                	sw	s7,12(sp)
    237c:	c462                	sw	s8,8(sp)
    237e:	d606                	sw	ra,44(sp)
    2380:	d422                	sw	s0,40(sp)
    2382:	d226                	sw	s1,36(sp)
    2384:	d04a                	sw	s2,32(sp)
    2386:	ce4e                	sw	s3,28(sp)
    2388:	cc52                	sw	s4,24(sp)
    238a:	c266                	sw	s9,4(sp)
    238c:	8b2a                	mv	s6,a0
    238e:	8aae                	mv	s5,a1
    2390:	c3418b93          	addi	s7,gp,-972 # ec34 <__atexit>
    2394:	4c05                	li	s8,1
    2396:	000ba483          	lw	s1,0(s7)
    239a:	cc81                	beqz	s1,23b2 <__call_exitprocs+0x3e>
    239c:	40c0                	lw	s0,4(s1)
    239e:	0884a983          	lw	s3,136(s1)
    23a2:	fff40913          	addi	s2,s0,-1
    23a6:	040a                	slli	s0,s0,0x2
    23a8:	00898a33          	add	s4,s3,s0
    23ac:	9426                	add	s0,s0,s1
    23ae:	00095f63          	bgez	s2,23cc <__call_exitprocs+0x58>
    23b2:	50b2                	lw	ra,44(sp)
    23b4:	5422                	lw	s0,40(sp)
    23b6:	5492                	lw	s1,36(sp)
    23b8:	5902                	lw	s2,32(sp)
    23ba:	49f2                	lw	s3,28(sp)
    23bc:	4a62                	lw	s4,24(sp)
    23be:	4ad2                	lw	s5,20(sp)
    23c0:	4b42                	lw	s6,16(sp)
    23c2:	4bb2                	lw	s7,12(sp)
    23c4:	4c22                	lw	s8,8(sp)
    23c6:	4c92                	lw	s9,4(sp)
    23c8:	6145                	addi	sp,sp,48
    23ca:	8082                	ret
    23cc:	000a8c63          	beqz	s5,23e4 <__call_exitprocs+0x70>
    23d0:	00099663          	bnez	s3,23dc <__call_exitprocs+0x68>
    23d4:	197d                	addi	s2,s2,-1
    23d6:	1a71                	addi	s4,s4,-4
    23d8:	1471                	addi	s0,s0,-4
    23da:	bfd1                	j	23ae <__call_exitprocs+0x3a>
    23dc:	07ca2783          	lw	a5,124(s4)
    23e0:	ff579ae3          	bne	a5,s5,23d4 <__call_exitprocs+0x60>
    23e4:	40d8                	lw	a4,4(s1)
    23e6:	405c                	lw	a5,4(s0)
    23e8:	177d                	addi	a4,a4,-1
    23ea:	03271863          	bne	a4,s2,241a <__call_exitprocs+0xa6>
    23ee:	0124a223          	sw	s2,4(s1)
    23f2:	d3ed                	beqz	a5,23d4 <__call_exitprocs+0x60>
    23f4:	0044ac83          	lw	s9,4(s1)
    23f8:	00098863          	beqz	s3,2408 <__call_exitprocs+0x94>
    23fc:	1009a683          	lw	a3,256(s3)
    2400:	012c1733          	sll	a4,s8,s2
    2404:	8ef9                	and	a3,a3,a4
    2406:	ee89                	bnez	a3,2420 <__call_exitprocs+0xac>
    2408:	9782                	jalr	a5
    240a:	40d8                	lw	a4,4(s1)
    240c:	000ba783          	lw	a5,0(s7)
    2410:	f99713e3          	bne	a4,s9,2396 <__call_exitprocs+0x22>
    2414:	fcf480e3          	beq	s1,a5,23d4 <__call_exitprocs+0x60>
    2418:	bfbd                	j	2396 <__call_exitprocs+0x22>
    241a:	00042223          	sw	zero,4(s0)
    241e:	bfd1                	j	23f2 <__call_exitprocs+0x7e>
    2420:	1049a683          	lw	a3,260(s3)
    2424:	ffca2583          	lw	a1,-4(s4)
    2428:	8f75                	and	a4,a4,a3
    242a:	e701                	bnez	a4,2432 <__call_exitprocs+0xbe>
    242c:	855a                	mv	a0,s6
    242e:	9782                	jalr	a5
    2430:	bfe9                	j	240a <__call_exitprocs+0x96>
    2432:	852e                	mv	a0,a1
    2434:	9782                	jalr	a5
    2436:	bfd1                	j	240a <__call_exitprocs+0x96>

00002438 <_free_r>:
    2438:	cdd1                	beqz	a1,24d4 <_free_r+0x9c>
    243a:	ffc5a783          	lw	a5,-4(a1)
    243e:	1101                	addi	sp,sp,-32
    2440:	cc22                	sw	s0,24(sp)
    2442:	ce06                	sw	ra,28(sp)
    2444:	ffc58413          	addi	s0,a1,-4
    2448:	0007d363          	bgez	a5,244e <_free_r+0x16>
    244c:	943e                	add	s0,s0,a5
    244e:	c62a                	sw	a0,12(sp)
    2450:	2acd                	jal	2642 <__malloc_lock>
    2452:	c3c18713          	addi	a4,gp,-964 # ec3c <__malloc_free_list>
    2456:	431c                	lw	a5,0(a4)
    2458:	4532                	lw	a0,12(sp)
    245a:	eb81                	bnez	a5,246a <_free_r+0x32>
    245c:	00042223          	sw	zero,4(s0)
    2460:	c300                	sw	s0,0(a4)
    2462:	4462                	lw	s0,24(sp)
    2464:	40f2                	lw	ra,28(sp)
    2466:	6105                	addi	sp,sp,32
    2468:	aaf1                	j	2644 <__malloc_unlock>
    246a:	00f47d63          	bgeu	s0,a5,2484 <_free_r+0x4c>
    246e:	4010                	lw	a2,0(s0)
    2470:	00c406b3          	add	a3,s0,a2
    2474:	00d79663          	bne	a5,a3,2480 <_free_r+0x48>
    2478:	4394                	lw	a3,0(a5)
    247a:	43dc                	lw	a5,4(a5)
    247c:	96b2                	add	a3,a3,a2
    247e:	c014                	sw	a3,0(s0)
    2480:	c05c                	sw	a5,4(s0)
    2482:	bff9                	j	2460 <_free_r+0x28>
    2484:	873e                	mv	a4,a5
    2486:	43dc                	lw	a5,4(a5)
    2488:	c399                	beqz	a5,248e <_free_r+0x56>
    248a:	fef47de3          	bgeu	s0,a5,2484 <_free_r+0x4c>
    248e:	4314                	lw	a3,0(a4)
    2490:	00d70633          	add	a2,a4,a3
    2494:	00861f63          	bne	a2,s0,24b2 <_free_r+0x7a>
    2498:	4010                	lw	a2,0(s0)
    249a:	96b2                	add	a3,a3,a2
    249c:	c314                	sw	a3,0(a4)
    249e:	00d70633          	add	a2,a4,a3
    24a2:	fcc790e3          	bne	a5,a2,2462 <_free_r+0x2a>
    24a6:	4390                	lw	a2,0(a5)
    24a8:	43dc                	lw	a5,4(a5)
    24aa:	96b2                	add	a3,a3,a2
    24ac:	c314                	sw	a3,0(a4)
    24ae:	c35c                	sw	a5,4(a4)
    24b0:	bf4d                	j	2462 <_free_r+0x2a>
    24b2:	00c47563          	bgeu	s0,a2,24bc <_free_r+0x84>
    24b6:	47b1                	li	a5,12
    24b8:	c11c                	sw	a5,0(a0)
    24ba:	b765                	j	2462 <_free_r+0x2a>
    24bc:	4010                	lw	a2,0(s0)
    24be:	00c406b3          	add	a3,s0,a2
    24c2:	00d79663          	bne	a5,a3,24ce <_free_r+0x96>
    24c6:	4394                	lw	a3,0(a5)
    24c8:	43dc                	lw	a5,4(a5)
    24ca:	96b2                	add	a3,a3,a2
    24cc:	c014                	sw	a3,0(s0)
    24ce:	c05c                	sw	a5,4(s0)
    24d0:	c340                	sw	s0,4(a4)
    24d2:	bf41                	j	2462 <_free_r+0x2a>
    24d4:	8082                	ret

000024d6 <sbrk_aligned>:
    24d6:	1141                	addi	sp,sp,-16
    24d8:	c04a                	sw	s2,0(sp)
    24da:	c3818913          	addi	s2,gp,-968 # ec38 <__malloc_sbrk_start>
    24de:	00092783          	lw	a5,0(s2)
    24e2:	c422                	sw	s0,8(sp)
    24e4:	c226                	sw	s1,4(sp)
    24e6:	c606                	sw	ra,12(sp)
    24e8:	84aa                	mv	s1,a0
    24ea:	842e                	mv	s0,a1
    24ec:	e789                	bnez	a5,24f6 <sbrk_aligned+0x20>
    24ee:	4581                	li	a1,0
    24f0:	2c7d                	jal	27ae <_sbrk_r>
    24f2:	00a92023          	sw	a0,0(s2)
    24f6:	85a2                	mv	a1,s0
    24f8:	8526                	mv	a0,s1
    24fa:	2c55                	jal	27ae <_sbrk_r>
    24fc:	597d                	li	s2,-1
    24fe:	01251a63          	bne	a0,s2,2512 <sbrk_aligned+0x3c>
    2502:	547d                	li	s0,-1
    2504:	40b2                	lw	ra,12(sp)
    2506:	8522                	mv	a0,s0
    2508:	4422                	lw	s0,8(sp)
    250a:	4492                	lw	s1,4(sp)
    250c:	4902                	lw	s2,0(sp)
    250e:	0141                	addi	sp,sp,16
    2510:	8082                	ret
    2512:	00350413          	addi	s0,a0,3
    2516:	9871                	andi	s0,s0,-4
    2518:	fe8506e3          	beq	a0,s0,2504 <sbrk_aligned+0x2e>
    251c:	40a405b3          	sub	a1,s0,a0
    2520:	8526                	mv	a0,s1
    2522:	2471                	jal	27ae <_sbrk_r>
    2524:	ff2510e3          	bne	a0,s2,2504 <sbrk_aligned+0x2e>
    2528:	bfe9                	j	2502 <sbrk_aligned+0x2c>

0000252a <_malloc_r>:
    252a:	1101                	addi	sp,sp,-32
    252c:	ca26                	sw	s1,20(sp)
    252e:	00358493          	addi	s1,a1,3
    2532:	98f1                	andi	s1,s1,-4
    2534:	c84a                	sw	s2,16(sp)
    2536:	ce06                	sw	ra,28(sp)
    2538:	cc22                	sw	s0,24(sp)
    253a:	c64e                	sw	s3,12(sp)
    253c:	c452                	sw	s4,8(sp)
    253e:	04a1                	addi	s1,s1,8
    2540:	47b1                	li	a5,12
    2542:	892a                	mv	s2,a0
    2544:	06f4f363          	bgeu	s1,a5,25aa <_malloc_r+0x80>
    2548:	84be                	mv	s1,a5
    254a:	06b4e263          	bltu	s1,a1,25ae <_malloc_r+0x84>
    254e:	854a                	mv	a0,s2
    2550:	28cd                	jal	2642 <__malloc_lock>
    2552:	c3c18993          	addi	s3,gp,-964 # ec3c <__malloc_free_list>
    2556:	0009a783          	lw	a5,0(s3)
    255a:	843e                	mv	s0,a5
    255c:	e425                	bnez	s0,25c4 <_malloc_r+0x9a>
    255e:	85a6                	mv	a1,s1
    2560:	854a                	mv	a0,s2
    2562:	3f95                	jal	24d6 <sbrk_aligned>
    2564:	57fd                	li	a5,-1
    2566:	842a                	mv	s0,a0
    2568:	0cf51b63          	bne	a0,a5,263e <_malloc_r+0x114>
    256c:	0009a403          	lw	s0,0(s3)
    2570:	87a2                	mv	a5,s0
    2572:	e7d5                	bnez	a5,261e <_malloc_r+0xf4>
    2574:	cc5d                	beqz	s0,2632 <_malloc_r+0x108>
    2576:	00042a03          	lw	s4,0(s0)
    257a:	4581                	li	a1,0
    257c:	854a                	mv	a0,s2
    257e:	9a22                	add	s4,s4,s0
    2580:	243d                	jal	27ae <_sbrk_r>
    2582:	0aaa1863          	bne	s4,a0,2632 <_malloc_r+0x108>
    2586:	401c                	lw	a5,0(s0)
    2588:	854a                	mv	a0,s2
    258a:	8c9d                	sub	s1,s1,a5
    258c:	85a6                	mv	a1,s1
    258e:	37a1                	jal	24d6 <sbrk_aligned>
    2590:	57fd                	li	a5,-1
    2592:	0af50063          	beq	a0,a5,2632 <_malloc_r+0x108>
    2596:	401c                	lw	a5,0(s0)
    2598:	97a6                	add	a5,a5,s1
    259a:	c01c                	sw	a5,0(s0)
    259c:	0009a783          	lw	a5,0(s3)
    25a0:	43d8                	lw	a4,4(a5)
    25a2:	e349                	bnez	a4,2624 <_malloc_r+0xfa>
    25a4:	c201ae23          	sw	zero,-964(gp) # ec3c <__malloc_free_list>
    25a8:	a83d                	j	25e6 <_malloc_r+0xbc>
    25aa:	fa04d0e3          	bgez	s1,254a <_malloc_r+0x20>
    25ae:	00f92023          	sw	a5,0(s2)
    25b2:	4501                	li	a0,0
    25b4:	40f2                	lw	ra,28(sp)
    25b6:	4462                	lw	s0,24(sp)
    25b8:	44d2                	lw	s1,20(sp)
    25ba:	4942                	lw	s2,16(sp)
    25bc:	49b2                	lw	s3,12(sp)
    25be:	4a22                	lw	s4,8(sp)
    25c0:	6105                	addi	sp,sp,32
    25c2:	8082                	ret
    25c4:	4014                	lw	a3,0(s0)
    25c6:	8e85                	sub	a3,a3,s1
    25c8:	0406c863          	bltz	a3,2618 <_malloc_r+0xee>
    25cc:	472d                	li	a4,11
    25ce:	02d77d63          	bgeu	a4,a3,2608 <_malloc_r+0xde>
    25d2:	c004                	sw	s1,0(s0)
    25d4:	00940733          	add	a4,s0,s1
    25d8:	02879663          	bne	a5,s0,2604 <_malloc_r+0xda>
    25dc:	00e9a023          	sw	a4,0(s3)
    25e0:	405c                	lw	a5,4(s0)
    25e2:	c314                	sw	a3,0(a4)
    25e4:	c35c                	sw	a5,4(a4)
    25e6:	854a                	mv	a0,s2
    25e8:	28b1                	jal	2644 <__malloc_unlock>
    25ea:	00b40513          	addi	a0,s0,11
    25ee:	00440793          	addi	a5,s0,4
    25f2:	9961                	andi	a0,a0,-8
    25f4:	40f50733          	sub	a4,a0,a5
    25f8:	faf50ee3          	beq	a0,a5,25b4 <_malloc_r+0x8a>
    25fc:	943a                	add	s0,s0,a4
    25fe:	8f89                	sub	a5,a5,a0
    2600:	c01c                	sw	a5,0(s0)
    2602:	bf4d                	j	25b4 <_malloc_r+0x8a>
    2604:	c3d8                	sw	a4,4(a5)
    2606:	bfe9                	j	25e0 <_malloc_r+0xb6>
    2608:	4058                	lw	a4,4(s0)
    260a:	00879563          	bne	a5,s0,2614 <_malloc_r+0xea>
    260e:	00e9a023          	sw	a4,0(s3)
    2612:	bfd1                	j	25e6 <_malloc_r+0xbc>
    2614:	c3d8                	sw	a4,4(a5)
    2616:	bfc1                	j	25e6 <_malloc_r+0xbc>
    2618:	87a2                	mv	a5,s0
    261a:	4040                	lw	s0,4(s0)
    261c:	b781                	j	255c <_malloc_r+0x32>
    261e:	843e                	mv	s0,a5
    2620:	43dc                	lw	a5,4(a5)
    2622:	bf81                	j	2572 <_malloc_r+0x48>
    2624:	873e                	mv	a4,a5
    2626:	43dc                	lw	a5,4(a5)
    2628:	fe879ee3          	bne	a5,s0,2624 <_malloc_r+0xfa>
    262c:	00072223          	sw	zero,4(a4)
    2630:	bf5d                	j	25e6 <_malloc_r+0xbc>
    2632:	47b1                	li	a5,12
    2634:	00f92023          	sw	a5,0(s2)
    2638:	854a                	mv	a0,s2
    263a:	2029                	jal	2644 <__malloc_unlock>
    263c:	bf9d                	j	25b2 <_malloc_r+0x88>
    263e:	c104                	sw	s1,0(a0)
    2640:	b75d                	j	25e6 <_malloc_r+0xbc>

00002642 <__malloc_lock>:
    2642:	8082                	ret

00002644 <__malloc_unlock>:
    2644:	8082                	ret

00002646 <__sflush_r>:
    2646:	00c59783          	lh	a5,12(a1)
    264a:	1101                	addi	sp,sp,-32
    264c:	cc22                	sw	s0,24(sp)
    264e:	ca26                	sw	s1,20(sp)
    2650:	ce06                	sw	ra,28(sp)
    2652:	c84a                	sw	s2,16(sp)
    2654:	c64e                	sw	s3,12(sp)
    2656:	0087f713          	andi	a4,a5,8
    265a:	84aa                	mv	s1,a0
    265c:	842e                	mv	s0,a1
    265e:	e369                	bnez	a4,2720 <__sflush_r+0xda>
    2660:	41d8                	lw	a4,4(a1)
    2662:	00e04563          	bgtz	a4,266c <__sflush_r+0x26>
    2666:	41b8                	lw	a4,64(a1)
    2668:	0ae05a63          	blez	a4,271c <__sflush_r+0xd6>
    266c:	5458                	lw	a4,44(s0)
    266e:	c75d                	beqz	a4,271c <__sflush_r+0xd6>
    2670:	0004a903          	lw	s2,0(s1)
    2674:	01379693          	slli	a3,a5,0x13
    2678:	0004a023          	sw	zero,0(s1)
    267c:	0606dd63          	bgez	a3,26f6 <__sflush_r+0xb0>
    2680:	4870                	lw	a2,84(s0)
    2682:	00c45783          	lhu	a5,12(s0)
    2686:	8b91                	andi	a5,a5,4
    2688:	c799                	beqz	a5,2696 <__sflush_r+0x50>
    268a:	405c                	lw	a5,4(s0)
    268c:	8e1d                	sub	a2,a2,a5
    268e:	585c                	lw	a5,52(s0)
    2690:	c399                	beqz	a5,2696 <__sflush_r+0x50>
    2692:	403c                	lw	a5,64(s0)
    2694:	8e1d                	sub	a2,a2,a5
    2696:	545c                	lw	a5,44(s0)
    2698:	500c                	lw	a1,32(s0)
    269a:	4681                	li	a3,0
    269c:	8526                	mv	a0,s1
    269e:	9782                	jalr	a5
    26a0:	577d                	li	a4,-1
    26a2:	00c41783          	lh	a5,12(s0)
    26a6:	00e51d63          	bne	a0,a4,26c0 <__sflush_r+0x7a>
    26aa:	4094                	lw	a3,0(s1)
    26ac:	4775                	li	a4,29
    26ae:	0ad76463          	bltu	a4,a3,2756 <__sflush_r+0x110>
    26b2:	20400737          	lui	a4,0x20400
    26b6:	0705                	addi	a4,a4,1 # 20400001 <_sp+0x203c13c1>
    26b8:	00d75733          	srl	a4,a4,a3
    26bc:	8b05                	andi	a4,a4,1
    26be:	cf41                	beqz	a4,2756 <__sflush_r+0x110>
    26c0:	4818                	lw	a4,16(s0)
    26c2:	00042223          	sw	zero,4(s0)
    26c6:	c018                	sw	a4,0(s0)
    26c8:	01379713          	slli	a4,a5,0x13
    26cc:	00075863          	bgez	a4,26dc <__sflush_r+0x96>
    26d0:	57fd                	li	a5,-1
    26d2:	00f51463          	bne	a0,a5,26da <__sflush_r+0x94>
    26d6:	409c                	lw	a5,0(s1)
    26d8:	e391                	bnez	a5,26dc <__sflush_r+0x96>
    26da:	c868                	sw	a0,84(s0)
    26dc:	584c                	lw	a1,52(s0)
    26de:	0124a023          	sw	s2,0(s1)
    26e2:	cd8d                	beqz	a1,271c <__sflush_r+0xd6>
    26e4:	04440793          	addi	a5,s0,68
    26e8:	00f58463          	beq	a1,a5,26f0 <__sflush_r+0xaa>
    26ec:	8526                	mv	a0,s1
    26ee:	33a9                	jal	2438 <_free_r>
    26f0:	02042a23          	sw	zero,52(s0)
    26f4:	a025                	j	271c <__sflush_r+0xd6>
    26f6:	500c                	lw	a1,32(s0)
    26f8:	4601                	li	a2,0
    26fa:	4685                	li	a3,1
    26fc:	8526                	mv	a0,s1
    26fe:	9702                	jalr	a4
    2700:	57fd                	li	a5,-1
    2702:	862a                	mv	a2,a0
    2704:	f6f51fe3          	bne	a0,a5,2682 <__sflush_r+0x3c>
    2708:	409c                	lw	a5,0(s1)
    270a:	dfa5                	beqz	a5,2682 <__sflush_r+0x3c>
    270c:	4775                	li	a4,29
    270e:	00e78563          	beq	a5,a4,2718 <__sflush_r+0xd2>
    2712:	4759                	li	a4,22
    2714:	02e79f63          	bne	a5,a4,2752 <__sflush_r+0x10c>
    2718:	0124a023          	sw	s2,0(s1)
    271c:	4501                	li	a0,0
    271e:	a089                	j	2760 <__sflush_r+0x11a>
    2720:	0105a983          	lw	s3,16(a1)
    2724:	fe098ce3          	beqz	s3,271c <__sflush_r+0xd6>
    2728:	0005a903          	lw	s2,0(a1)
    272c:	8b8d                	andi	a5,a5,3
    272e:	0135a023          	sw	s3,0(a1)
    2732:	41390933          	sub	s2,s2,s3
    2736:	4701                	li	a4,0
    2738:	e391                	bnez	a5,273c <__sflush_r+0xf6>
    273a:	49d8                	lw	a4,20(a1)
    273c:	c418                	sw	a4,8(s0)
    273e:	fd205fe3          	blez	s2,271c <__sflush_r+0xd6>
    2742:	541c                	lw	a5,40(s0)
    2744:	500c                	lw	a1,32(s0)
    2746:	86ca                	mv	a3,s2
    2748:	864e                	mv	a2,s3
    274a:	8526                	mv	a0,s1
    274c:	9782                	jalr	a5
    274e:	02a04063          	bgtz	a0,276e <__sflush_r+0x128>
    2752:	00c41783          	lh	a5,12(s0)
    2756:	0407e793          	ori	a5,a5,64
    275a:	00f41623          	sh	a5,12(s0)
    275e:	557d                	li	a0,-1
    2760:	40f2                	lw	ra,28(sp)
    2762:	4462                	lw	s0,24(sp)
    2764:	44d2                	lw	s1,20(sp)
    2766:	4942                	lw	s2,16(sp)
    2768:	49b2                	lw	s3,12(sp)
    276a:	6105                	addi	sp,sp,32
    276c:	8082                	ret
    276e:	99aa                	add	s3,s3,a0
    2770:	40a90933          	sub	s2,s2,a0
    2774:	b7e9                	j	273e <__sflush_r+0xf8>

00002776 <_fflush_r>:
    2776:	499c                	lw	a5,16(a1)
    2778:	cb8d                	beqz	a5,27aa <w25q.c.a2dff0dd+0x30>
    277a:	1101                	addi	sp,sp,-32
    277c:	cc22                	sw	s0,24(sp)
    277e:	ce06                	sw	ra,28(sp)
    2780:	842a                	mv	s0,a0
    2782:	c519                	beqz	a0,2790 <w25q.c.a2dff0dd+0x16>
    2784:	511c                	lw	a5,32(a0)
    2786:	e789                	bnez	a5,2790 <w25q.c.a2dff0dd+0x16>
    2788:	c62e                	sw	a1,12(sp)
    278a:	947ff0ef          	jal	20d0 <__sinit>
    278e:	45b2                	lw	a1,12(sp)
    2790:	00c59783          	lh	a5,12(a1)
    2794:	c791                	beqz	a5,27a0 <w25q.c.a2dff0dd+0x26>
    2796:	8522                	mv	a0,s0
    2798:	4462                	lw	s0,24(sp)
    279a:	40f2                	lw	ra,28(sp)
    279c:	6105                	addi	sp,sp,32
    279e:	b565                	j	2646 <__sflush_r>
    27a0:	40f2                	lw	ra,28(sp)
    27a2:	4462                	lw	s0,24(sp)
    27a4:	4501                	li	a0,0
    27a6:	6105                	addi	sp,sp,32
    27a8:	8082                	ret
    27aa:	4501                	li	a0,0
    27ac:	8082                	ret

000027ae <_sbrk_r>:
    27ae:	1141                	addi	sp,sp,-16
    27b0:	c422                	sw	s0,8(sp)
    27b2:	842a                	mv	s0,a0
    27b4:	852e                	mv	a0,a1
    27b6:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    27ba:	c606                	sw	ra,12(sp)
    27bc:	fc2ff0ef          	jal	1f7e <_sbrk>
    27c0:	57fd                	li	a5,-1
    27c2:	00f51663          	bne	a0,a5,27ce <_sbrk_r+0x20>
    27c6:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    27ca:	c391                	beqz	a5,27ce <_sbrk_r+0x20>
    27cc:	c01c                	sw	a5,0(s0)
    27ce:	40b2                	lw	ra,12(sp)
    27d0:	4422                	lw	s0,8(sp)
    27d2:	0141                	addi	sp,sp,16
    27d4:	8082                	ret

000027d6 <iprintf>:
    27d6:	7139                	addi	sp,sp,-64
    27d8:	da3e                	sw	a5,52(sp)
    27da:	9341a783          	lw	a5,-1740(gp) # e934 <_impure_ptr>
    27de:	d432                	sw	a2,40(sp)
    27e0:	d636                	sw	a3,44(sp)
    27e2:	d22e                	sw	a1,36(sp)
    27e4:	d83a                	sw	a4,48(sp)
    27e6:	dc42                	sw	a6,56(sp)
    27e8:	de46                	sw	a7,60(sp)
    27ea:	478c                	lw	a1,8(a5)
    27ec:	1054                	addi	a3,sp,36
    27ee:	862a                	mv	a2,a0
    27f0:	853e                	mv	a0,a5
    27f2:	ce06                	sw	ra,28(sp)
    27f4:	c636                	sw	a3,12(sp)
    27f6:	2451                	jal	2a7a <_vfiprintf_r>
    27f8:	40f2                	lw	ra,28(sp)
    27fa:	6121                	addi	sp,sp,64
    27fc:	8082                	ret

000027fe <_puts_r>:
    27fe:	511c                	lw	a5,32(a0)
    2800:	1101                	addi	sp,sp,-32
    2802:	cc22                	sw	s0,24(sp)
    2804:	ca26                	sw	s1,20(sp)
    2806:	c84a                	sw	s2,16(sp)
    2808:	ce06                	sw	ra,28(sp)
    280a:	c64e                	sw	s3,12(sp)
    280c:	c452                	sw	s4,8(sp)
    280e:	4500                	lw	s0,8(a0)
    2810:	84aa                	mv	s1,a0
    2812:	892e                	mv	s2,a1
    2814:	e399                	bnez	a5,281a <_puts_r+0x1c>
    2816:	8bbff0ef          	jal	20d0 <__sinit>
    281a:	00c45783          	lhu	a5,12(s0)
    281e:	8ba1                	andi	a5,a5,8
    2820:	c399                	beqz	a5,2826 <_puts_r+0x28>
    2822:	481c                	lw	a5,16(s0)
    2824:	e7a5                	bnez	a5,288c <_puts_r+0x8e>
    2826:	85a2                	mv	a1,s0
    2828:	8526                	mv	a0,s1
    282a:	2a21                	jal	2942 <__swsetup_r>
    282c:	c125                	beqz	a0,288c <_puts_r+0x8e>
    282e:	557d                	li	a0,-1
    2830:	40f2                	lw	ra,28(sp)
    2832:	4462                	lw	s0,24(sp)
    2834:	44d2                	lw	s1,20(sp)
    2836:	4942                	lw	s2,16(sp)
    2838:	49b2                	lw	s3,12(sp)
    283a:	4a22                	lw	s4,8(sp)
    283c:	6105                	addi	sp,sp,32
    283e:	8082                	ret
    2840:	c41c                	sw	a5,8(s0)
    2842:	0905                	addi	s2,s2,1
    2844:	0007d763          	bgez	a5,2852 <_puts_r+0x54>
    2848:	4c18                	lw	a4,24(s0)
    284a:	02e7cb63          	blt	a5,a4,2880 <_puts_r+0x82>
    284e:	03458963          	beq	a1,s4,2880 <_puts_r+0x82>
    2852:	401c                	lw	a5,0(s0)
    2854:	00178713          	addi	a4,a5,1
    2858:	c018                	sw	a4,0(s0)
    285a:	00b78023          	sb	a1,0(a5)
    285e:	441c                	lw	a5,8(s0)
    2860:	00094583          	lbu	a1,0(s2)
    2864:	17fd                	addi	a5,a5,-1
    2866:	fde9                	bnez	a1,2840 <_puts_r+0x42>
    2868:	c41c                	sw	a5,8(s0)
    286a:	0207d463          	bgez	a5,2892 <_puts_r+0x94>
    286e:	8622                	mv	a2,s0
    2870:	45a9                	li	a1,10
    2872:	8526                	mv	a0,s1
    2874:	281d                	jal	28aa <__swbuf_r>
    2876:	57fd                	li	a5,-1
    2878:	faf50be3          	beq	a0,a5,282e <_puts_r+0x30>
    287c:	4529                	li	a0,10
    287e:	bf4d                	j	2830 <_puts_r+0x32>
    2880:	8622                	mv	a2,s0
    2882:	8526                	mv	a0,s1
    2884:	201d                	jal	28aa <__swbuf_r>
    2886:	fd351ce3          	bne	a0,s3,285e <_puts_r+0x60>
    288a:	b755                	j	282e <_puts_r+0x30>
    288c:	59fd                	li	s3,-1
    288e:	4a29                	li	s4,10
    2890:	b7f9                	j	285e <_puts_r+0x60>
    2892:	401c                	lw	a5,0(s0)
    2894:	00178713          	addi	a4,a5,1
    2898:	c018                	sw	a4,0(s0)
    289a:	4729                	li	a4,10
    289c:	00e78023          	sb	a4,0(a5)
    28a0:	bff1                	j	287c <_puts_r+0x7e>

000028a2 <puts>:
    28a2:	85aa                	mv	a1,a0
    28a4:	9341a503          	lw	a0,-1740(gp) # e934 <_impure_ptr>
    28a8:	bf99                	j	27fe <_puts_r>

000028aa <__swbuf_r>:
    28aa:	1101                	addi	sp,sp,-32
    28ac:	cc22                	sw	s0,24(sp)
    28ae:	ca26                	sw	s1,20(sp)
    28b0:	c84a                	sw	s2,16(sp)
    28b2:	ce06                	sw	ra,28(sp)
    28b4:	c64e                	sw	s3,12(sp)
    28b6:	892a                	mv	s2,a0
    28b8:	84ae                	mv	s1,a1
    28ba:	8432                	mv	s0,a2
    28bc:	c509                	beqz	a0,28c6 <__swbuf_r+0x1c>
    28be:	511c                	lw	a5,32(a0)
    28c0:	e399                	bnez	a5,28c6 <__swbuf_r+0x1c>
    28c2:	80fff0ef          	jal	20d0 <__sinit>
    28c6:	4c1c                	lw	a5,24(s0)
    28c8:	c41c                	sw	a5,8(s0)
    28ca:	00c45783          	lhu	a5,12(s0)
    28ce:	8ba1                	andi	a5,a5,8
    28d0:	c399                	beqz	a5,28d6 <__swbuf_r+0x2c>
    28d2:	481c                	lw	a5,16(s0)
    28d4:	ef91                	bnez	a5,28f0 <__swbuf_r+0x46>
    28d6:	85a2                	mv	a1,s0
    28d8:	854a                	mv	a0,s2
    28da:	20a5                	jal	2942 <__swsetup_r>
    28dc:	c911                	beqz	a0,28f0 <__swbuf_r+0x46>
    28de:	54fd                	li	s1,-1
    28e0:	40f2                	lw	ra,28(sp)
    28e2:	4462                	lw	s0,24(sp)
    28e4:	4942                	lw	s2,16(sp)
    28e6:	49b2                	lw	s3,12(sp)
    28e8:	8526                	mv	a0,s1
    28ea:	44d2                	lw	s1,20(sp)
    28ec:	6105                	addi	sp,sp,32
    28ee:	8082                	ret
    28f0:	401c                	lw	a5,0(s0)
    28f2:	4818                	lw	a4,16(s0)
    28f4:	0ff4f993          	zext.b	s3,s1
    28f8:	0ff4f493          	zext.b	s1,s1
    28fc:	40e78533          	sub	a0,a5,a4
    2900:	485c                	lw	a5,20(s0)
    2902:	00f54663          	blt	a0,a5,290e <__swbuf_r+0x64>
    2906:	85a2                	mv	a1,s0
    2908:	854a                	mv	a0,s2
    290a:	35b5                	jal	2776 <_fflush_r>
    290c:	f969                	bnez	a0,28de <__swbuf_r+0x34>
    290e:	441c                	lw	a5,8(s0)
    2910:	17fd                	addi	a5,a5,-1
    2912:	c41c                	sw	a5,8(s0)
    2914:	401c                	lw	a5,0(s0)
    2916:	00178713          	addi	a4,a5,1
    291a:	c018                	sw	a4,0(s0)
    291c:	01378023          	sb	s3,0(a5)
    2920:	4858                	lw	a4,20(s0)
    2922:	00150793          	addi	a5,a0,1
    2926:	00f70963          	beq	a4,a5,2938 <__swbuf_r+0x8e>
    292a:	00c45783          	lhu	a5,12(s0)
    292e:	8b85                	andi	a5,a5,1
    2930:	dbc5                	beqz	a5,28e0 <__swbuf_r+0x36>
    2932:	47a9                	li	a5,10
    2934:	faf496e3          	bne	s1,a5,28e0 <__swbuf_r+0x36>
    2938:	85a2                	mv	a1,s0
    293a:	854a                	mv	a0,s2
    293c:	3d2d                	jal	2776 <_fflush_r>
    293e:	d14d                	beqz	a0,28e0 <__swbuf_r+0x36>
    2940:	bf79                	j	28de <__swbuf_r+0x34>

00002942 <__swsetup_r>:
    2942:	1141                	addi	sp,sp,-16
    2944:	c226                	sw	s1,4(sp)
    2946:	84aa                	mv	s1,a0
    2948:	9341a503          	lw	a0,-1740(gp) # e934 <_impure_ptr>
    294c:	c422                	sw	s0,8(sp)
    294e:	c606                	sw	ra,12(sp)
    2950:	842e                	mv	s0,a1
    2952:	c509                	beqz	a0,295c <__swsetup_r+0x1a>
    2954:	511c                	lw	a5,32(a0)
    2956:	e399                	bnez	a5,295c <__swsetup_r+0x1a>
    2958:	f78ff0ef          	jal	20d0 <__sinit>
    295c:	00c41783          	lh	a5,12(s0)
    2960:	0087f713          	andi	a4,a5,8
    2964:	e729                	bnez	a4,29ae <__swsetup_r+0x6c>
    2966:	0107f713          	andi	a4,a5,16
    296a:	eb09                	bnez	a4,297c <__swsetup_r+0x3a>
    296c:	4725                	li	a4,9
    296e:	c098                	sw	a4,0(s1)
    2970:	0407e793          	ori	a5,a5,64
    2974:	00f41623          	sh	a5,12(s0)
    2978:	557d                	li	a0,-1
    297a:	a0b5                	j	29e6 <__swsetup_r+0xa4>
    297c:	0047f713          	andi	a4,a5,4
    2980:	c31d                	beqz	a4,29a6 <__swsetup_r+0x64>
    2982:	584c                	lw	a1,52(s0)
    2984:	c989                	beqz	a1,2996 <__swsetup_r+0x54>
    2986:	04440793          	addi	a5,s0,68
    298a:	00f58463          	beq	a1,a5,2992 <__swsetup_r+0x50>
    298e:	8526                	mv	a0,s1
    2990:	3465                	jal	2438 <_free_r>
    2992:	02042a23          	sw	zero,52(s0)
    2996:	00c41783          	lh	a5,12(s0)
    299a:	4818                	lw	a4,16(s0)
    299c:	00042223          	sw	zero,4(s0)
    29a0:	fdb7f793          	andi	a5,a5,-37
    29a4:	c018                	sw	a4,0(s0)
    29a6:	0087e793          	ori	a5,a5,8
    29aa:	00f41623          	sh	a5,12(s0)
    29ae:	4818                	lw	a4,16(s0)
    29b0:	eb11                	bnez	a4,29c4 <__swsetup_r+0x82>
    29b2:	2807f793          	andi	a5,a5,640
    29b6:	20000713          	li	a4,512
    29ba:	00e78563          	beq	a5,a4,29c4 <__swsetup_r+0x82>
    29be:	85a2                	mv	a1,s0
    29c0:	8526                	mv	a0,s1
    29c2:	25dd                	jal	30a8 <__smakebuf_r>
    29c4:	00c41783          	lh	a5,12(s0)
    29c8:	0017f713          	andi	a4,a5,1
    29cc:	c315                	beqz	a4,29f0 <__swsetup_r+0xae>
    29ce:	4858                	lw	a4,20(s0)
    29d0:	00042423          	sw	zero,8(s0)
    29d4:	40e00733          	neg	a4,a4
    29d8:	cc18                	sw	a4,24(s0)
    29da:	4818                	lw	a4,16(s0)
    29dc:	4501                	li	a0,0
    29de:	e701                	bnez	a4,29e6 <__swsetup_r+0xa4>
    29e0:	0807f713          	andi	a4,a5,128
    29e4:	f751                	bnez	a4,2970 <__swsetup_r+0x2e>
    29e6:	40b2                	lw	ra,12(sp)
    29e8:	4422                	lw	s0,8(sp)
    29ea:	4492                	lw	s1,4(sp)
    29ec:	0141                	addi	sp,sp,16
    29ee:	8082                	ret
    29f0:	0027f713          	andi	a4,a5,2
    29f4:	4681                	li	a3,0
    29f6:	e311                	bnez	a4,29fa <__swsetup_r+0xb8>
    29f8:	4854                	lw	a3,20(s0)
    29fa:	c414                	sw	a3,8(s0)
    29fc:	bff9                	j	29da <__swsetup_r+0x98>

000029fe <strlen>:
    29fe:	87aa                	mv	a5,a0
    2a00:	0007c703          	lbu	a4,0(a5)
    2a04:	0785                	addi	a5,a5,1
    2a06:	ff6d                	bnez	a4,2a00 <strlen+0x2>
    2a08:	40a78533          	sub	a0,a5,a0
    2a0c:	157d                	addi	a0,a0,-1
    2a0e:	8082                	ret

00002a10 <__sfputc_r>:
    2a10:	461c                	lw	a5,8(a2)
    2a12:	17fd                	addi	a5,a5,-1
    2a14:	c61c                	sw	a5,8(a2)
    2a16:	0007d963          	bgez	a5,2a28 <__sfputc_r+0x18>
    2a1a:	4e18                	lw	a4,24(a2)
    2a1c:	00e7c563          	blt	a5,a4,2a26 <__sfputc_r+0x16>
    2a20:	47a9                	li	a5,10
    2a22:	00f59363          	bne	a1,a5,2a28 <__sfputc_r+0x18>
    2a26:	b551                	j	28aa <__swbuf_r>
    2a28:	421c                	lw	a5,0(a2)
    2a2a:	852e                	mv	a0,a1
    2a2c:	00178713          	addi	a4,a5,1
    2a30:	c218                	sw	a4,0(a2)
    2a32:	00b78023          	sb	a1,0(a5)
    2a36:	8082                	ret

00002a38 <__sfputs_r>:
    2a38:	1101                	addi	sp,sp,-32
    2a3a:	cc22                	sw	s0,24(sp)
    2a3c:	ca26                	sw	s1,20(sp)
    2a3e:	c84a                	sw	s2,16(sp)
    2a40:	c64e                	sw	s3,12(sp)
    2a42:	c452                	sw	s4,8(sp)
    2a44:	ce06                	sw	ra,28(sp)
    2a46:	892a                	mv	s2,a0
    2a48:	89ae                	mv	s3,a1
    2a4a:	8432                	mv	s0,a2
    2a4c:	00d604b3          	add	s1,a2,a3
    2a50:	5a7d                	li	s4,-1
    2a52:	00941463          	bne	s0,s1,2a5a <__sfputs_r+0x22>
    2a56:	4501                	li	a0,0
    2a58:	a809                	j	2a6a <__sfputs_r+0x32>
    2a5a:	00044583          	lbu	a1,0(s0)
    2a5e:	864e                	mv	a2,s3
    2a60:	854a                	mv	a0,s2
    2a62:	377d                	jal	2a10 <__sfputc_r>
    2a64:	0405                	addi	s0,s0,1
    2a66:	ff4516e3          	bne	a0,s4,2a52 <__sfputs_r+0x1a>
    2a6a:	40f2                	lw	ra,28(sp)
    2a6c:	4462                	lw	s0,24(sp)
    2a6e:	44d2                	lw	s1,20(sp)
    2a70:	4942                	lw	s2,16(sp)
    2a72:	49b2                	lw	s3,12(sp)
    2a74:	4a22                	lw	s4,8(sp)
    2a76:	6105                	addi	sp,sp,32
    2a78:	8082                	ret

00002a7a <_vfiprintf_r>:
    2a7a:	7135                	addi	sp,sp,-160
    2a7c:	cd22                	sw	s0,152(sp)
    2a7e:	cb26                	sw	s1,148(sp)
    2a80:	c94a                	sw	s2,144(sp)
    2a82:	c74e                	sw	s3,140(sp)
    2a84:	cf06                	sw	ra,156(sp)
    2a86:	c552                	sw	s4,136(sp)
    2a88:	c356                	sw	s5,132(sp)
    2a8a:	c15a                	sw	s6,128(sp)
    2a8c:	dede                	sw	s7,124(sp)
    2a8e:	dce2                	sw	s8,120(sp)
    2a90:	dae6                	sw	s9,116(sp)
    2a92:	89aa                	mv	s3,a0
    2a94:	892e                	mv	s2,a1
    2a96:	84b2                	mv	s1,a2
    2a98:	8436                	mv	s0,a3
    2a9a:	c509                	beqz	a0,2aa4 <_vfiprintf_r+0x2a>
    2a9c:	511c                	lw	a5,32(a0)
    2a9e:	e399                	bnez	a5,2aa4 <_vfiprintf_r+0x2a>
    2aa0:	e30ff0ef          	jal	20d0 <__sinit>
    2aa4:	00c95783          	lhu	a5,12(s2)
    2aa8:	8ba1                	andi	a5,a5,8
    2aaa:	c7f9                	beqz	a5,2b78 <_vfiprintf_r+0xfe>
    2aac:	01092783          	lw	a5,16(s2)
    2ab0:	c7e1                	beqz	a5,2b78 <_vfiprintf_r+0xfe>
    2ab2:	02000793          	li	a5,32
    2ab6:	02f104a3          	sb	a5,41(sp)
    2aba:	03000793          	li	a5,48
    2abe:	d202                	sw	zero,36(sp)
    2ac0:	02f10523          	sb	a5,42(sp)
    2ac4:	c622                	sw	s0,12(sp)
    2ac6:	02500b93          	li	s7,37
    2aca:	5afd                	li	s5,-1
    2acc:	4c05                	li	s8,1
    2ace:	4b29                	li	s6,10
    2ad0:	8426                	mv	s0,s1
    2ad2:	00044783          	lbu	a5,0(s0)
    2ad6:	c399                	beqz	a5,2adc <_vfiprintf_r+0x62>
    2ad8:	0d779263          	bne	a5,s7,2b9c <_vfiprintf_r+0x122>
    2adc:	40940cb3          	sub	s9,s0,s1
    2ae0:	00940c63          	beq	s0,s1,2af8 <_vfiprintf_r+0x7e>
    2ae4:	86e6                	mv	a3,s9
    2ae6:	8626                	mv	a2,s1
    2ae8:	85ca                	mv	a1,s2
    2aea:	854e                	mv	a0,s3
    2aec:	37b1                	jal	2a38 <__sfputs_r>
    2aee:	1d550563          	beq	a0,s5,2cb8 <_vfiprintf_r+0x23e>
    2af2:	5792                	lw	a5,36(sp)
    2af4:	97e6                	add	a5,a5,s9
    2af6:	d23e                	sw	a5,36(sp)
    2af8:	00044783          	lbu	a5,0(s0)
    2afc:	1a078e63          	beqz	a5,2cb8 <_vfiprintf_r+0x23e>
    2b00:	00140493          	addi	s1,s0,1
    2b04:	c802                	sw	zero,16(sp)
    2b06:	ce02                	sw	zero,28(sp)
    2b08:	ca56                	sw	s5,20(sp)
    2b0a:	cc02                	sw	zero,24(sp)
    2b0c:	040109a3          	sb	zero,83(sp)
    2b10:	d482                	sw	zero,104(sp)
    2b12:	00001c97          	auipc	s9,0x1
    2b16:	deac8c93          	addi	s9,s9,-534 # 38fc <data_inputs.0+0x3d8>
    2b1a:	0004c583          	lbu	a1,0(s1)
    2b1e:	4615                	li	a2,5
    2b20:	00001517          	auipc	a0,0x1
    2b24:	ddc50513          	addi	a0,a0,-548 # 38fc <data_inputs.0+0x3d8>
    2b28:	2511                	jal	312c <memchr>
    2b2a:	4742                	lw	a4,16(sp)
    2b2c:	87aa                	mv	a5,a0
    2b2e:	00148413          	addi	s0,s1,1
    2b32:	e53d                	bnez	a0,2ba0 <_vfiprintf_r+0x126>
    2b34:	01077793          	andi	a5,a4,16
    2b38:	c789                	beqz	a5,2b42 <_vfiprintf_r+0xc8>
    2b3a:	02000793          	li	a5,32
    2b3e:	04f109a3          	sb	a5,83(sp)
    2b42:	00877793          	andi	a5,a4,8
    2b46:	c789                	beqz	a5,2b50 <_vfiprintf_r+0xd6>
    2b48:	02b00793          	li	a5,43
    2b4c:	04f109a3          	sb	a5,83(sp)
    2b50:	0004c683          	lbu	a3,0(s1)
    2b54:	02a00793          	li	a5,42
    2b58:	04f68c63          	beq	a3,a5,2bb0 <_vfiprintf_r+0x136>
    2b5c:	47f2                	lw	a5,28(sp)
    2b5e:	8426                	mv	s0,s1
    2b60:	4681                	li	a3,0
    2b62:	4625                	li	a2,9
    2b64:	00044703          	lbu	a4,0(s0)
    2b68:	00140593          	addi	a1,s0,1
    2b6c:	fd070713          	addi	a4,a4,-48
    2b70:	08e67663          	bgeu	a2,a4,2bfc <_vfiprintf_r+0x182>
    2b74:	e6a9                	bnez	a3,2bbe <_vfiprintf_r+0x144>
    2b76:	a8a1                	j	2bce <_vfiprintf_r+0x154>
    2b78:	85ca                	mv	a1,s2
    2b7a:	854e                	mv	a0,s3
    2b7c:	33d9                	jal	2942 <__swsetup_r>
    2b7e:	d915                	beqz	a0,2ab2 <_vfiprintf_r+0x38>
    2b80:	557d                	li	a0,-1
    2b82:	40fa                	lw	ra,156(sp)
    2b84:	446a                	lw	s0,152(sp)
    2b86:	44da                	lw	s1,148(sp)
    2b88:	494a                	lw	s2,144(sp)
    2b8a:	49ba                	lw	s3,140(sp)
    2b8c:	4a2a                	lw	s4,136(sp)
    2b8e:	4a9a                	lw	s5,132(sp)
    2b90:	4b0a                	lw	s6,128(sp)
    2b92:	5bf6                	lw	s7,124(sp)
    2b94:	5c66                	lw	s8,120(sp)
    2b96:	5cd6                	lw	s9,116(sp)
    2b98:	610d                	addi	sp,sp,160
    2b9a:	8082                	ret
    2b9c:	0405                	addi	s0,s0,1
    2b9e:	bf15                	j	2ad2 <_vfiprintf_r+0x58>
    2ba0:	419787b3          	sub	a5,a5,s9
    2ba4:	00fc17b3          	sll	a5,s8,a5
    2ba8:	8fd9                	or	a5,a5,a4
    2baa:	c83e                	sw	a5,16(sp)
    2bac:	84a2                	mv	s1,s0
    2bae:	b7b5                	j	2b1a <_vfiprintf_r+0xa0>
    2bb0:	47b2                	lw	a5,12(sp)
    2bb2:	00478693          	addi	a3,a5,4
    2bb6:	439c                	lw	a5,0(a5)
    2bb8:	c636                	sw	a3,12(sp)
    2bba:	0007c463          	bltz	a5,2bc2 <_vfiprintf_r+0x148>
    2bbe:	ce3e                	sw	a5,28(sp)
    2bc0:	a039                	j	2bce <_vfiprintf_r+0x154>
    2bc2:	40f007b3          	neg	a5,a5
    2bc6:	00276713          	ori	a4,a4,2
    2bca:	ce3e                	sw	a5,28(sp)
    2bcc:	c83a                	sw	a4,16(sp)
    2bce:	00044703          	lbu	a4,0(s0)
    2bd2:	02e00793          	li	a5,46
    2bd6:	04f71763          	bne	a4,a5,2c24 <_vfiprintf_r+0x1aa>
    2bda:	00144703          	lbu	a4,1(s0)
    2bde:	02a00793          	li	a5,42
    2be2:	02f71363          	bne	a4,a5,2c08 <_vfiprintf_r+0x18e>
    2be6:	47b2                	lw	a5,12(sp)
    2be8:	0409                	addi	s0,s0,2
    2bea:	00478713          	addi	a4,a5,4
    2bee:	439c                	lw	a5,0(a5)
    2bf0:	c63a                	sw	a4,12(sp)
    2bf2:	0007d363          	bgez	a5,2bf8 <_vfiprintf_r+0x17e>
    2bf6:	57fd                	li	a5,-1
    2bf8:	ca3e                	sw	a5,20(sp)
    2bfa:	a02d                	j	2c24 <_vfiprintf_r+0x1aa>
    2bfc:	036787b3          	mul	a5,a5,s6
    2c00:	842e                	mv	s0,a1
    2c02:	4685                	li	a3,1
    2c04:	97ba                	add	a5,a5,a4
    2c06:	bfb9                	j	2b64 <_vfiprintf_r+0xea>
    2c08:	0405                	addi	s0,s0,1
    2c0a:	ca02                	sw	zero,20(sp)
    2c0c:	4681                	li	a3,0
    2c0e:	4781                	li	a5,0
    2c10:	4625                	li	a2,9
    2c12:	00044703          	lbu	a4,0(s0)
    2c16:	00140593          	addi	a1,s0,1
    2c1a:	fd070713          	addi	a4,a4,-48
    2c1e:	06e67463          	bgeu	a2,a4,2c86 <_vfiprintf_r+0x20c>
    2c22:	faf9                	bnez	a3,2bf8 <_vfiprintf_r+0x17e>
    2c24:	00044583          	lbu	a1,0(s0)
    2c28:	460d                	li	a2,3
    2c2a:	00001517          	auipc	a0,0x1
    2c2e:	cda50513          	addi	a0,a0,-806 # 3904 <data_inputs.0+0x3e0>
    2c32:	29ed                	jal	312c <memchr>
    2c34:	cd11                	beqz	a0,2c50 <_vfiprintf_r+0x1d6>
    2c36:	00001797          	auipc	a5,0x1
    2c3a:	cce78793          	addi	a5,a5,-818 # 3904 <data_inputs.0+0x3e0>
    2c3e:	8d1d                	sub	a0,a0,a5
    2c40:	47c2                	lw	a5,16(sp)
    2c42:	04000713          	li	a4,64
    2c46:	00a71733          	sll	a4,a4,a0
    2c4a:	8fd9                	or	a5,a5,a4
    2c4c:	0405                	addi	s0,s0,1
    2c4e:	c83e                	sw	a5,16(sp)
    2c50:	00044583          	lbu	a1,0(s0)
    2c54:	4619                	li	a2,6
    2c56:	00001517          	auipc	a0,0x1
    2c5a:	cb250513          	addi	a0,a0,-846 # 3908 <data_inputs.0+0x3e4>
    2c5e:	00140493          	addi	s1,s0,1
    2c62:	02b10423          	sb	a1,40(sp)
    2c66:	21d9                	jal	312c <memchr>
    2c68:	c125                	beqz	a0,2cc8 <_vfiprintf_r+0x24e>
    2c6a:	00000793          	li	a5,0
    2c6e:	e795                	bnez	a5,2c9a <_vfiprintf_r+0x220>
    2c70:	4742                	lw	a4,16(sp)
    2c72:	47b2                	lw	a5,12(sp)
    2c74:	10077713          	andi	a4,a4,256
    2c78:	cf09                	beqz	a4,2c92 <_vfiprintf_r+0x218>
    2c7a:	0791                	addi	a5,a5,4
    2c7c:	c63e                	sw	a5,12(sp)
    2c7e:	5792                	lw	a5,36(sp)
    2c80:	97d2                	add	a5,a5,s4
    2c82:	d23e                	sw	a5,36(sp)
    2c84:	b5b1                	j	2ad0 <_vfiprintf_r+0x56>
    2c86:	036787b3          	mul	a5,a5,s6
    2c8a:	842e                	mv	s0,a1
    2c8c:	4685                	li	a3,1
    2c8e:	97ba                	add	a5,a5,a4
    2c90:	b749                	j	2c12 <_vfiprintf_r+0x198>
    2c92:	079d                	addi	a5,a5,7
    2c94:	9be1                	andi	a5,a5,-8
    2c96:	07a1                	addi	a5,a5,8
    2c98:	b7d5                	j	2c7c <_vfiprintf_r+0x202>
    2c9a:	0078                	addi	a4,sp,12
    2c9c:	00000697          	auipc	a3,0x0
    2ca0:	d9c68693          	addi	a3,a3,-612 # 2a38 <__sfputs_r>
    2ca4:	864a                	mv	a2,s2
    2ca6:	080c                	addi	a1,sp,16
    2ca8:	854e                	mv	a0,s3
    2caa:	00000097          	auipc	ra,0x0
    2cae:	000000e7          	jalr	zero # 0 <__vector_start>
    2cb2:	8a2a                	mv	s4,a0
    2cb4:	fd5515e3          	bne	a0,s5,2c7e <_vfiprintf_r+0x204>
    2cb8:	00c95783          	lhu	a5,12(s2)
    2cbc:	0407f793          	andi	a5,a5,64
    2cc0:	ec0790e3          	bnez	a5,2b80 <_vfiprintf_r+0x106>
    2cc4:	5512                	lw	a0,36(sp)
    2cc6:	bd75                	j	2b82 <_vfiprintf_r+0x108>
    2cc8:	0078                	addi	a4,sp,12
    2cca:	00000697          	auipc	a3,0x0
    2cce:	d6e68693          	addi	a3,a3,-658 # 2a38 <__sfputs_r>
    2cd2:	864a                	mv	a2,s2
    2cd4:	080c                	addi	a1,sp,16
    2cd6:	854e                	mv	a0,s3
    2cd8:	2a19                	jal	2dee <_printf_i>
    2cda:	bfe1                	j	2cb2 <_vfiprintf_r+0x238>

00002cdc <_printf_common>:
    2cdc:	7179                	addi	sp,sp,-48
    2cde:	ca56                	sw	s5,20(sp)
    2ce0:	499c                	lw	a5,16(a1)
    2ce2:	8aba                	mv	s5,a4
    2ce4:	4598                	lw	a4,8(a1)
    2ce6:	d422                	sw	s0,40(sp)
    2ce8:	d04a                	sw	s2,32(sp)
    2cea:	ce4e                	sw	s3,28(sp)
    2cec:	cc52                	sw	s4,24(sp)
    2cee:	d606                	sw	ra,44(sp)
    2cf0:	d226                	sw	s1,36(sp)
    2cf2:	c85a                	sw	s6,16(sp)
    2cf4:	c65e                	sw	s7,12(sp)
    2cf6:	89aa                	mv	s3,a0
    2cf8:	842e                	mv	s0,a1
    2cfa:	8932                	mv	s2,a2
    2cfc:	8a36                	mv	s4,a3
    2cfe:	00e7d363          	bge	a5,a4,2d04 <_printf_common+0x28>
    2d02:	87ba                	mv	a5,a4
    2d04:	00f92023          	sw	a5,0(s2)
    2d08:	04344703          	lbu	a4,67(s0)
    2d0c:	c701                	beqz	a4,2d14 <_printf_common+0x38>
    2d0e:	0785                	addi	a5,a5,1
    2d10:	00f92023          	sw	a5,0(s2)
    2d14:	401c                	lw	a5,0(s0)
    2d16:	0207f793          	andi	a5,a5,32
    2d1a:	c791                	beqz	a5,2d26 <_printf_common+0x4a>
    2d1c:	00092783          	lw	a5,0(s2)
    2d20:	0789                	addi	a5,a5,2
    2d22:	00f92023          	sw	a5,0(s2)
    2d26:	4004                	lw	s1,0(s0)
    2d28:	8899                	andi	s1,s1,6
    2d2a:	e891                	bnez	s1,2d3e <_printf_common+0x62>
    2d2c:	01940b13          	addi	s6,s0,25
    2d30:	5bfd                	li	s7,-1
    2d32:	445c                	lw	a5,12(s0)
    2d34:	00092703          	lw	a4,0(s2)
    2d38:	8f99                	sub	a5,a5,a4
    2d3a:	04f4cd63          	blt	s1,a5,2d94 <_printf_common+0xb8>
    2d3e:	04344783          	lbu	a5,67(s0)
    2d42:	00f036b3          	snez	a3,a5
    2d46:	401c                	lw	a5,0(s0)
    2d48:	0207f793          	andi	a5,a5,32
    2d4c:	ebad                	bnez	a5,2dbe <_printf_common+0xe2>
    2d4e:	04340613          	addi	a2,s0,67
    2d52:	85d2                	mv	a1,s4
    2d54:	854e                	mv	a0,s3
    2d56:	9a82                	jalr	s5
    2d58:	57fd                	li	a5,-1
    2d5a:	04f50463          	beq	a0,a5,2da2 <_printf_common+0xc6>
    2d5e:	401c                	lw	a5,0(s0)
    2d60:	4711                	li	a4,4
    2d62:	4481                	li	s1,0
    2d64:	8b99                	andi	a5,a5,6
    2d66:	00e79a63          	bne	a5,a4,2d7a <_printf_common+0x9e>
    2d6a:	00092783          	lw	a5,0(s2)
    2d6e:	4444                	lw	s1,12(s0)
    2d70:	8c9d                	sub	s1,s1,a5
    2d72:	fff4c793          	not	a5,s1
    2d76:	87fd                	srai	a5,a5,0x1f
    2d78:	8cfd                	and	s1,s1,a5
    2d7a:	441c                	lw	a5,8(s0)
    2d7c:	4818                	lw	a4,16(s0)
    2d7e:	00f75463          	bge	a4,a5,2d86 <_printf_common+0xaa>
    2d82:	8f99                	sub	a5,a5,a4
    2d84:	94be                	add	s1,s1,a5
    2d86:	4901                	li	s2,0
    2d88:	0469                	addi	s0,s0,26
    2d8a:	5b7d                	li	s6,-1
    2d8c:	05249863          	bne	s1,s2,2ddc <_printf_common+0x100>
    2d90:	4501                	li	a0,0
    2d92:	a809                	j	2da4 <_printf_common+0xc8>
    2d94:	4685                	li	a3,1
    2d96:	865a                	mv	a2,s6
    2d98:	85d2                	mv	a1,s4
    2d9a:	854e                	mv	a0,s3
    2d9c:	9a82                	jalr	s5
    2d9e:	01751e63          	bne	a0,s7,2dba <_printf_common+0xde>
    2da2:	557d                	li	a0,-1
    2da4:	50b2                	lw	ra,44(sp)
    2da6:	5422                	lw	s0,40(sp)
    2da8:	5492                	lw	s1,36(sp)
    2daa:	5902                	lw	s2,32(sp)
    2dac:	49f2                	lw	s3,28(sp)
    2dae:	4a62                	lw	s4,24(sp)
    2db0:	4ad2                	lw	s5,20(sp)
    2db2:	4b42                	lw	s6,16(sp)
    2db4:	4bb2                	lw	s7,12(sp)
    2db6:	6145                	addi	sp,sp,48
    2db8:	8082                	ret
    2dba:	0485                	addi	s1,s1,1
    2dbc:	bf9d                	j	2d32 <_printf_common+0x56>
    2dbe:	00d40733          	add	a4,s0,a3
    2dc2:	03000613          	li	a2,48
    2dc6:	04c701a3          	sb	a2,67(a4)
    2dca:	04544703          	lbu	a4,69(s0)
    2dce:	00168793          	addi	a5,a3,1
    2dd2:	97a2                	add	a5,a5,s0
    2dd4:	0689                	addi	a3,a3,2
    2dd6:	04e781a3          	sb	a4,67(a5)
    2dda:	bf95                	j	2d4e <_printf_common+0x72>
    2ddc:	4685                	li	a3,1
    2dde:	8622                	mv	a2,s0
    2de0:	85d2                	mv	a1,s4
    2de2:	854e                	mv	a0,s3
    2de4:	9a82                	jalr	s5
    2de6:	fb650ee3          	beq	a0,s6,2da2 <_printf_common+0xc6>
    2dea:	0905                	addi	s2,s2,1
    2dec:	b745                	j	2d8c <_printf_common+0xb0>

00002dee <_printf_i>:
    2dee:	7179                	addi	sp,sp,-48
    2df0:	d422                	sw	s0,40(sp)
    2df2:	d226                	sw	s1,36(sp)
    2df4:	d04a                	sw	s2,32(sp)
    2df6:	ce4e                	sw	s3,28(sp)
    2df8:	d606                	sw	ra,44(sp)
    2dfa:	cc52                	sw	s4,24(sp)
    2dfc:	ca56                	sw	s5,20(sp)
    2dfe:	c85a                	sw	s6,16(sp)
    2e00:	0185c803          	lbu	a6,24(a1)
    2e04:	07800793          	li	a5,120
    2e08:	84aa                	mv	s1,a0
    2e0a:	842e                	mv	s0,a1
    2e0c:	8932                	mv	s2,a2
    2e0e:	89b6                	mv	s3,a3
    2e10:	0307e263          	bltu	a5,a6,2e34 <_printf_i+0x46>
    2e14:	06200793          	li	a5,98
    2e18:	04358693          	addi	a3,a1,67
    2e1c:	0307e163          	bltu	a5,a6,2e3e <_printf_i+0x50>
    2e20:	1a080e63          	beqz	a6,2fdc <_printf_i+0x1ee>
    2e24:	05800793          	li	a5,88
    2e28:	00001617          	auipc	a2,0x1
    2e2c:	ae860613          	addi	a2,a2,-1304 # 3910 <data_inputs.0+0x3ec>
    2e30:	14f80163          	beq	a6,a5,2f72 <_printf_i+0x184>
    2e34:	04240a93          	addi	s5,s0,66
    2e38:	05040123          	sb	a6,66(s0)
    2e3c:	a815                	j	2e70 <_printf_i+0x82>
    2e3e:	f9d80793          	addi	a5,a6,-99
    2e42:	0ff7f793          	zext.b	a5,a5
    2e46:	4655                	li	a2,21
    2e48:	fef666e3          	bltu	a2,a5,2e34 <_printf_i+0x46>
    2e4c:	00000617          	auipc	a2,0x0
    2e50:	75860613          	addi	a2,a2,1880 # 35a4 <data_inputs.0+0x80>
    2e54:	078a                	slli	a5,a5,0x2
    2e56:	97b2                	add	a5,a5,a2
    2e58:	439c                	lw	a5,0(a5)
    2e5a:	97b2                	add	a5,a5,a2
    2e5c:	8782                	jr	a5
    2e5e:	431c                	lw	a5,0(a4)
    2e60:	04258a93          	addi	s5,a1,66
    2e64:	00478693          	addi	a3,a5,4
    2e68:	439c                	lw	a5,0(a5)
    2e6a:	c314                	sw	a3,0(a4)
    2e6c:	04f58123          	sb	a5,66(a1)
    2e70:	4785                	li	a5,1
    2e72:	aa41                	j	3002 <_printf_i+0x214>
    2e74:	419c                	lw	a5,0(a1)
    2e76:	4308                	lw	a0,0(a4)
    2e78:	0807f613          	andi	a2,a5,128
    2e7c:	00450593          	addi	a1,a0,4
    2e80:	c20d                	beqz	a2,2ea2 <_printf_i+0xb4>
    2e82:	411c                	lw	a5,0(a0)
    2e84:	c30c                	sw	a1,0(a4)
    2e86:	0007d863          	bgez	a5,2e96 <_printf_i+0xa8>
    2e8a:	02d00713          	li	a4,45
    2e8e:	40f007b3          	neg	a5,a5
    2e92:	04e401a3          	sb	a4,67(s0)
    2e96:	00001617          	auipc	a2,0x1
    2e9a:	a7a60613          	addi	a2,a2,-1414 # 3910 <data_inputs.0+0x3ec>
    2e9e:	4829                	li	a6,10
    2ea0:	a089                	j	2ee2 <_printf_i+0xf4>
    2ea2:	0407f613          	andi	a2,a5,64
    2ea6:	411c                	lw	a5,0(a0)
    2ea8:	c30c                	sw	a1,0(a4)
    2eaa:	de71                	beqz	a2,2e86 <_printf_i+0x98>
    2eac:	07c2                	slli	a5,a5,0x10
    2eae:	87c1                	srai	a5,a5,0x10
    2eb0:	bfd9                	j	2e86 <_printf_i+0x98>
    2eb2:	418c                	lw	a1,0(a1)
    2eb4:	4310                	lw	a2,0(a4)
    2eb6:	0805f513          	andi	a0,a1,128
    2eba:	421c                	lw	a5,0(a2)
    2ebc:	0611                	addi	a2,a2,4
    2ebe:	e511                	bnez	a0,2eca <_printf_i+0xdc>
    2ec0:	0405f593          	andi	a1,a1,64
    2ec4:	c199                	beqz	a1,2eca <_printf_i+0xdc>
    2ec6:	07c2                	slli	a5,a5,0x10
    2ec8:	83c1                	srli	a5,a5,0x10
    2eca:	c310                	sw	a2,0(a4)
    2ecc:	06f00713          	li	a4,111
    2ed0:	00001617          	auipc	a2,0x1
    2ed4:	a4060613          	addi	a2,a2,-1472 # 3910 <data_inputs.0+0x3ec>
    2ed8:	0ce81c63          	bne	a6,a4,2fb0 <_printf_i+0x1c2>
    2edc:	4821                	li	a6,8
    2ede:	040401a3          	sb	zero,67(s0)
    2ee2:	4058                	lw	a4,4(s0)
    2ee4:	c418                	sw	a4,8(s0)
    2ee6:	00074863          	bltz	a4,2ef6 <_printf_i+0x108>
    2eea:	400c                	lw	a1,0(s0)
    2eec:	8f5d                	or	a4,a4,a5
    2eee:	8ab6                	mv	s5,a3
    2ef0:	99ed                	andi	a1,a1,-5
    2ef2:	c00c                	sw	a1,0(s0)
    2ef4:	cf19                	beqz	a4,2f12 <_printf_i+0x124>
    2ef6:	8ab6                	mv	s5,a3
    2ef8:	0307f733          	remu	a4,a5,a6
    2efc:	1afd                	addi	s5,s5,-1
    2efe:	9732                	add	a4,a4,a2
    2f00:	00074703          	lbu	a4,0(a4)
    2f04:	00ea8023          	sb	a4,0(s5)
    2f08:	873e                	mv	a4,a5
    2f0a:	0307d7b3          	divu	a5,a5,a6
    2f0e:	ff0775e3          	bgeu	a4,a6,2ef8 <_printf_i+0x10a>
    2f12:	47a1                	li	a5,8
    2f14:	00f81e63          	bne	a6,a5,2f30 <_printf_i+0x142>
    2f18:	401c                	lw	a5,0(s0)
    2f1a:	8b85                	andi	a5,a5,1
    2f1c:	cb91                	beqz	a5,2f30 <_printf_i+0x142>
    2f1e:	4058                	lw	a4,4(s0)
    2f20:	481c                	lw	a5,16(s0)
    2f22:	00e7c763          	blt	a5,a4,2f30 <_printf_i+0x142>
    2f26:	03000793          	li	a5,48
    2f2a:	fefa8fa3          	sb	a5,-1(s5)
    2f2e:	1afd                	addi	s5,s5,-1
    2f30:	415686b3          	sub	a3,a3,s5
    2f34:	c814                	sw	a3,16(s0)
    2f36:	874e                	mv	a4,s3
    2f38:	86ca                	mv	a3,s2
    2f3a:	0070                	addi	a2,sp,12
    2f3c:	85a2                	mv	a1,s0
    2f3e:	8526                	mv	a0,s1
    2f40:	3b71                	jal	2cdc <_printf_common>
    2f42:	5a7d                	li	s4,-1
    2f44:	0d451363          	bne	a0,s4,300a <_printf_i+0x21c>
    2f48:	557d                	li	a0,-1
    2f4a:	50b2                	lw	ra,44(sp)
    2f4c:	5422                	lw	s0,40(sp)
    2f4e:	5492                	lw	s1,36(sp)
    2f50:	5902                	lw	s2,32(sp)
    2f52:	49f2                	lw	s3,28(sp)
    2f54:	4a62                	lw	s4,24(sp)
    2f56:	4ad2                	lw	s5,20(sp)
    2f58:	4b42                	lw	s6,16(sp)
    2f5a:	6145                	addi	sp,sp,48
    2f5c:	8082                	ret
    2f5e:	419c                	lw	a5,0(a1)
    2f60:	0207e793          	ori	a5,a5,32
    2f64:	c19c                	sw	a5,0(a1)
    2f66:	07800813          	li	a6,120
    2f6a:	00001617          	auipc	a2,0x1
    2f6e:	9ba60613          	addi	a2,a2,-1606 # 3924 <data_inputs.0+0x400>
    2f72:	050402a3          	sb	a6,69(s0)
    2f76:	400c                	lw	a1,0(s0)
    2f78:	4308                	lw	a0,0(a4)
    2f7a:	0805f813          	andi	a6,a1,128
    2f7e:	411c                	lw	a5,0(a0)
    2f80:	0511                	addi	a0,a0,4
    2f82:	00081863          	bnez	a6,2f92 <_printf_i+0x1a4>
    2f86:	0405f813          	andi	a6,a1,64
    2f8a:	00080463          	beqz	a6,2f92 <_printf_i+0x1a4>
    2f8e:	07c2                	slli	a5,a5,0x10
    2f90:	83c1                	srli	a5,a5,0x10
    2f92:	c308                	sw	a0,0(a4)
    2f94:	0015f713          	andi	a4,a1,1
    2f98:	c701                	beqz	a4,2fa0 <_printf_i+0x1b2>
    2f9a:	0205e593          	ori	a1,a1,32
    2f9e:	c00c                	sw	a1,0(s0)
    2fa0:	c399                	beqz	a5,2fa6 <_printf_i+0x1b8>
    2fa2:	4841                	li	a6,16
    2fa4:	bf2d                	j	2ede <_printf_i+0xf0>
    2fa6:	4018                	lw	a4,0(s0)
    2fa8:	fdf77713          	andi	a4,a4,-33
    2fac:	c018                	sw	a4,0(s0)
    2fae:	bfd5                	j	2fa2 <_printf_i+0x1b4>
    2fb0:	4829                	li	a6,10
    2fb2:	b735                	j	2ede <_printf_i+0xf0>
    2fb4:	4190                	lw	a2,0(a1)
    2fb6:	431c                	lw	a5,0(a4)
    2fb8:	49cc                	lw	a1,20(a1)
    2fba:	08067813          	andi	a6,a2,128
    2fbe:	00478513          	addi	a0,a5,4
    2fc2:	00080663          	beqz	a6,2fce <_printf_i+0x1e0>
    2fc6:	c308                	sw	a0,0(a4)
    2fc8:	439c                	lw	a5,0(a5)
    2fca:	c38c                	sw	a1,0(a5)
    2fcc:	a801                	j	2fdc <_printf_i+0x1ee>
    2fce:	c308                	sw	a0,0(a4)
    2fd0:	04067613          	andi	a2,a2,64
    2fd4:	439c                	lw	a5,0(a5)
    2fd6:	da75                	beqz	a2,2fca <_printf_i+0x1dc>
    2fd8:	00b79023          	sh	a1,0(a5)
    2fdc:	00042823          	sw	zero,16(s0)
    2fe0:	8ab6                	mv	s5,a3
    2fe2:	bf91                	j	2f36 <_printf_i+0x148>
    2fe4:	431c                	lw	a5,0(a4)
    2fe6:	41d0                	lw	a2,4(a1)
    2fe8:	4581                	li	a1,0
    2fea:	00478693          	addi	a3,a5,4
    2fee:	c314                	sw	a3,0(a4)
    2ff0:	0007aa83          	lw	s5,0(a5)
    2ff4:	8556                	mv	a0,s5
    2ff6:	2a1d                	jal	312c <memchr>
    2ff8:	c501                	beqz	a0,3000 <_printf_i+0x212>
    2ffa:	41550533          	sub	a0,a0,s5
    2ffe:	c048                	sw	a0,4(s0)
    3000:	405c                	lw	a5,4(s0)
    3002:	c81c                	sw	a5,16(s0)
    3004:	040401a3          	sb	zero,67(s0)
    3008:	b73d                	j	2f36 <_printf_i+0x148>
    300a:	4814                	lw	a3,16(s0)
    300c:	8656                	mv	a2,s5
    300e:	85ca                	mv	a1,s2
    3010:	8526                	mv	a0,s1
    3012:	9982                	jalr	s3
    3014:	f3450ae3          	beq	a0,s4,2f48 <_printf_i+0x15a>
    3018:	401c                	lw	a5,0(s0)
    301a:	8b89                	andi	a5,a5,2
    301c:	e78d                	bnez	a5,3046 <_printf_i+0x258>
    301e:	47b2                	lw	a5,12(sp)
    3020:	4448                	lw	a0,12(s0)
    3022:	f2f554e3          	bge	a0,a5,2f4a <_printf_i+0x15c>
    3026:	853e                	mv	a0,a5
    3028:	b70d                	j	2f4a <_printf_i+0x15c>
    302a:	4685                	li	a3,1
    302c:	865a                	mv	a2,s6
    302e:	85ca                	mv	a1,s2
    3030:	8526                	mv	a0,s1
    3032:	9982                	jalr	s3
    3034:	f1450ae3          	beq	a0,s4,2f48 <_printf_i+0x15a>
    3038:	0a85                	addi	s5,s5,1
    303a:	445c                	lw	a5,12(s0)
    303c:	4732                	lw	a4,12(sp)
    303e:	8f99                	sub	a5,a5,a4
    3040:	fefac5e3          	blt	s5,a5,302a <_printf_i+0x23c>
    3044:	bfe9                	j	301e <_printf_i+0x230>
    3046:	4a81                	li	s5,0
    3048:	01940b13          	addi	s6,s0,25
    304c:	b7fd                	j	303a <_printf_i+0x24c>

0000304e <__swhatbuf_r>:
    304e:	7159                	addi	sp,sp,-112
    3050:	d4a2                	sw	s0,104(sp)
    3052:	842e                	mv	s0,a1
    3054:	00e59583          	lh	a1,14(a1)
    3058:	d2a6                	sw	s1,100(sp)
    305a:	d0ca                	sw	s2,96(sp)
    305c:	d686                	sw	ra,108(sp)
    305e:	84b2                	mv	s1,a2
    3060:	8936                	mv	s2,a3
    3062:	0205d363          	bgez	a1,3088 <__swhatbuf_r+0x3a>
    3066:	00c45783          	lhu	a5,12(s0)
    306a:	0807f793          	andi	a5,a5,128
    306e:	eb8d                	bnez	a5,30a0 <__swhatbuf_r+0x52>
    3070:	40000713          	li	a4,1024
    3074:	50b6                	lw	ra,108(sp)
    3076:	5426                	lw	s0,104(sp)
    3078:	00f92023          	sw	a5,0(s2)
    307c:	c098                	sw	a4,0(s1)
    307e:	5906                	lw	s2,96(sp)
    3080:	5496                	lw	s1,100(sp)
    3082:	4501                	li	a0,0
    3084:	6165                	addi	sp,sp,112
    3086:	8082                	ret
    3088:	0030                	addi	a2,sp,8
    308a:	2875                	jal	3146 <_fstat_r>
    308c:	fc054de3          	bltz	a0,3066 <__swhatbuf_r+0x18>
    3090:	47b2                	lw	a5,12(sp)
    3092:	673d                	lui	a4,0xf
    3094:	8ff9                	and	a5,a5,a4
    3096:	7779                	lui	a4,0xffffe
    3098:	97ba                	add	a5,a5,a4
    309a:	0017b793          	seqz	a5,a5
    309e:	bfc9                	j	3070 <__swhatbuf_r+0x22>
    30a0:	4781                	li	a5,0
    30a2:	04000713          	li	a4,64
    30a6:	b7f9                	j	3074 <__swhatbuf_r+0x26>

000030a8 <__smakebuf_r>:
    30a8:	00c5d783          	lhu	a5,12(a1)
    30ac:	1101                	addi	sp,sp,-32
    30ae:	cc22                	sw	s0,24(sp)
    30b0:	ce06                	sw	ra,28(sp)
    30b2:	ca26                	sw	s1,20(sp)
    30b4:	c84a                	sw	s2,16(sp)
    30b6:	8b89                	andi	a5,a5,2
    30b8:	842e                	mv	s0,a1
    30ba:	cf89                	beqz	a5,30d4 <__smakebuf_r+0x2c>
    30bc:	04740793          	addi	a5,s0,71
    30c0:	c01c                	sw	a5,0(s0)
    30c2:	c81c                	sw	a5,16(s0)
    30c4:	4785                	li	a5,1
    30c6:	c85c                	sw	a5,20(s0)
    30c8:	40f2                	lw	ra,28(sp)
    30ca:	4462                	lw	s0,24(sp)
    30cc:	44d2                	lw	s1,20(sp)
    30ce:	4942                	lw	s2,16(sp)
    30d0:	6105                	addi	sp,sp,32
    30d2:	8082                	ret
    30d4:	0074                	addi	a3,sp,12
    30d6:	0030                	addi	a2,sp,8
    30d8:	84aa                	mv	s1,a0
    30da:	3f95                	jal	304e <__swhatbuf_r>
    30dc:	4922                	lw	s2,8(sp)
    30de:	8526                	mv	a0,s1
    30e0:	85ca                	mv	a1,s2
    30e2:	c48ff0ef          	jal	252a <_malloc_r>
    30e6:	00c41783          	lh	a5,12(s0)
    30ea:	e911                	bnez	a0,30fe <__smakebuf_r+0x56>
    30ec:	2007f713          	andi	a4,a5,512
    30f0:	ff61                	bnez	a4,30c8 <__smakebuf_r+0x20>
    30f2:	9bf1                	andi	a5,a5,-4
    30f4:	0027e793          	ori	a5,a5,2
    30f8:	00f41623          	sh	a5,12(s0)
    30fc:	b7c1                	j	30bc <__smakebuf_r+0x14>
    30fe:	0807e793          	ori	a5,a5,128
    3102:	00f41623          	sh	a5,12(s0)
    3106:	47b2                	lw	a5,12(sp)
    3108:	c008                	sw	a0,0(s0)
    310a:	c808                	sw	a0,16(s0)
    310c:	01242a23          	sw	s2,20(s0)
    3110:	dfc5                	beqz	a5,30c8 <__smakebuf_r+0x20>
    3112:	00e41583          	lh	a1,14(s0)
    3116:	8526                	mv	a0,s1
    3118:	28a1                	jal	3170 <_isatty_r>
    311a:	d55d                	beqz	a0,30c8 <__smakebuf_r+0x20>
    311c:	00c45783          	lhu	a5,12(s0)
    3120:	9bf1                	andi	a5,a5,-4
    3122:	0017e793          	ori	a5,a5,1
    3126:	00f41623          	sh	a5,12(s0)
    312a:	bf79                	j	30c8 <__smakebuf_r+0x20>

0000312c <memchr>:
    312c:	0ff5f593          	zext.b	a1,a1
    3130:	962a                	add	a2,a2,a0
    3132:	00c51463          	bne	a0,a2,313a <memchr+0xe>
    3136:	4501                	li	a0,0
    3138:	8082                	ret
    313a:	00054783          	lbu	a5,0(a0)
    313e:	feb78de3          	beq	a5,a1,3138 <memchr+0xc>
    3142:	0505                	addi	a0,a0,1
    3144:	b7fd                	j	3132 <memchr+0x6>

00003146 <_fstat_r>:
    3146:	1141                	addi	sp,sp,-16
    3148:	c422                	sw	s0,8(sp)
    314a:	842a                	mv	s0,a0
    314c:	852e                	mv	a0,a1
    314e:	85b2                	mv	a1,a2
    3150:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    3154:	c606                	sw	ra,12(sp)
    3156:	e07fe0ef          	jal	1f5c <_fstat>
    315a:	57fd                	li	a5,-1
    315c:	00f51663          	bne	a0,a5,3168 <_fstat_r+0x22>
    3160:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    3164:	c391                	beqz	a5,3168 <_fstat_r+0x22>
    3166:	c01c                	sw	a5,0(s0)
    3168:	40b2                	lw	ra,12(sp)
    316a:	4422                	lw	s0,8(sp)
    316c:	0141                	addi	sp,sp,16
    316e:	8082                	ret

00003170 <_isatty_r>:
    3170:	1141                	addi	sp,sp,-16
    3172:	c422                	sw	s0,8(sp)
    3174:	842a                	mv	s0,a0
    3176:	852e                	mv	a0,a1
    3178:	c201a823          	sw	zero,-976(gp) # ec30 <errno>
    317c:	c606                	sw	ra,12(sp)
    317e:	de7fe0ef          	jal	1f64 <_isatty>
    3182:	57fd                	li	a5,-1
    3184:	00f51663          	bne	a0,a5,3190 <_isatty_r+0x20>
    3188:	c301a783          	lw	a5,-976(gp) # ec30 <errno>
    318c:	c391                	beqz	a5,3190 <_isatty_r+0x20>
    318e:	c01c                	sw	a5,0(s0)
    3190:	40b2                	lw	ra,12(sp)
    3192:	4422                	lw	s0,8(sp)
    3194:	0141                	addi	sp,sp,16
    3196:	8082                	ret

00003198 <main>:
    // GAMMA1 = 131072, raw in [0, 262143]
    // Result should be in [-(GAMMA1-1), GAMMA1] = [-131071, 131072]
    return (int32_t)GAMMA1 - (int32_t)raw18;
}

int main(void) {
    3198:	be010113          	addi	sp,sp,-1056
        0x10000000,  // larger value testing
        0xFFFFFFFF,  // All ones (masked appropriately)
        0x55555555,  // Alternating pattern
    };

    int32_t out_sw[NTESTS][4] = {0};
    319c:	14000613          	li	a2,320
    31a0:	4581                	li	a1,0
    31a2:	1008                	addi	a0,sp,32
int main(void) {
    31a4:	40112e23          	sw	ra,1052(sp)
    31a8:	40912a23          	sw	s1,1044(sp)
    31ac:	40812c23          	sw	s0,1048(sp)
    31b0:	41212823          	sw	s2,1040(sp)
    31b4:	41312623          	sw	s3,1036(sp)
    31b8:	41412423          	sw	s4,1032(sp)
    31bc:	41512223          	sw	s5,1028(sp)
    31c0:	41612023          	sw	s6,1024(sp)
    31c4:	3f712e23          	sw	s7,1020(sp)
    31c8:	3f812c23          	sw	s8,1016(sp)
    31cc:	3f912a23          	sw	s9,1012(sp)
    31d0:	3fa12823          	sw	s10,1008(sp)
    31d4:	3fb12623          	sw	s11,1004(sp)
    int32_t out_sw[NTESTS][4] = {0};
    31d8:	a50fd0ef          	jal	428 <memset>
    int32_t out_hw[NTESTS][4] = {0};
    31dc:	4581                	li	a1,0
    31de:	1288                	addi	a0,sp,352
    31e0:	14000613          	li	a2,320
    31e4:	a44fd0ef          	jal	428 <memset>
    int all_pass_sw = 1;
    int all_pass_hw = 1;

    // Generate golden values
    int32_t golden[NTESTS][4];
    for (int i = 0; i < NTESTS; i++) {
    31e8:	151c                	addi	a5,sp,672
    31ea:	630d                	lui	t1,0x3
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    31ec:	00040537          	lui	a0,0x40
    31f0:	52430493          	addi	s1,t1,1316 # 3524 <data_inputs.0>
    31f4:	c83e                	sw	a5,16(sp)
    int32_t out_hw[NTESTS][4] = {0};
    31f6:	85be                	mv	a1,a5
    31f8:	52430313          	addi	t1,t1,1316
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    31fc:	157d                	addi	a0,a0,-1 # 3ffff <_sp+0x13bf>
    switch (selector & 0x3) {
    31fe:	4889                	li	a7,2
    3200:	4e0d                	li	t3,3
    3202:	4e85                	li	t4,1
    return (int32_t)GAMMA1 - (int32_t)raw18;
    3204:	00020837          	lui	a6,0x20
        for (int sel = 0; sel < 4; sel++) {
    3208:	4701                	li	a4,0
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
    320a:	00032683          	lw	a3,0(t1)
    320e:	862e                	mv	a2,a1
    switch (selector & 0x3) {
    3210:	03170163          	beq	a4,a7,3232 <main+0x9a>
    3214:	03c70363          	beq	a4,t3,323a <main+0xa2>
        case 1: raw18 = (data >> 2) & 0x3FFFF;  break;  // bits [19:2]
    3218:	0026d793          	srli	a5,a3,0x2
    switch (selector & 0x3) {
    321c:	01d70d63          	beq	a4,t4,3236 <main+0x9e>
        case 0: raw18 = data & 0x3FFFF;         break;  // bits [17:0]
    3220:	00a6f7b3          	and	a5,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
    3224:	40f807b3          	sub	a5,a6,a5
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
    3228:	c21c                	sw	a5,0(a2)
        for (int sel = 0; sel < 4; sel++) {
    322a:	0705                	addi	a4,a4,1 # ffffe001 <_lma_data_end+0xbffef3c1>
    322c:	0611                	addi	a2,a2,4
    switch (selector & 0x3) {
    322e:	ff1713e3          	bne	a4,a7,3214 <main+0x7c>
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    3232:	0046d793          	srli	a5,a3,0x4
    3236:	8fe9                	and	a5,a5,a0
    3238:	b7f5                	j	3224 <main+0x8c>
        case 3: raw18 = (data >> 6) & 0x3FFFF;  break;  // bits [23:6]
    323a:	8299                	srli	a3,a3,0x6
    323c:	8ee9                	and	a3,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
    323e:	40d806b3          	sub	a3,a6,a3
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
    3242:	c5d4                	sw	a3,12(a1)
    for (int i = 0; i < NTESTS; i++) {
    3244:	179c                	addi	a5,sp,992
    3246:	05c1                	addi	a1,a1,16
    3248:	0311                	addi	t1,t1,4
    324a:	faf59fe3          	bne	a1,a5,3208 <main+0x70>
        }
    }

    unsigned cycles_sw = 0;
#if SW_TEST_ENABLED
    CSR_CLEAR_BITS(CSR_REG_MCOUNTINHIBIT, 0x1);
    324e:	4e85                	li	t4,1
    3250:	320eb073          	csrc	mcountinhibit,t4
    CSR_WRITE(CSR_REG_MCYCLE, 0);
    3254:	4781                	li	a5,0
    3256:	b0079073          	csrw	mcycle,a5
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    325a:	00040537          	lui	a0,0x40
    325e:	02010a13          	addi	s4,sp,32
    CSR_WRITE(CSR_REG_MCYCLE, 0);
    3262:	85d2                	mv	a1,s4
    3264:	8e26                	mv	t3,s1
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    3266:	157d                	addi	a0,a0,-1 # 3ffff <_sp+0x13bf>
    switch (selector & 0x3) {
    3268:	4889                	li	a7,2
    326a:	430d                	li	t1,3
    return (int32_t)GAMMA1 - (int32_t)raw18;
    326c:	00020837          	lui	a6,0x20

    for (int i = 0; i < NTESTS; i++) {
        for (int sel = 0; sel < 4; sel++) {
    3270:	4701                	li	a4,0
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
    3272:	000e2683          	lw	a3,0(t3)
    3276:	862e                	mv	a2,a1
    switch (selector & 0x3) {
    3278:	03170163          	beq	a4,a7,329a <main+0x102>
    327c:	02670363          	beq	a4,t1,32a2 <main+0x10a>
        case 1: raw18 = (data >> 2) & 0x3FFFF;  break;  // bits [19:2]
    3280:	0026d793          	srli	a5,a3,0x2
    switch (selector & 0x3) {
    3284:	01d70d63          	beq	a4,t4,329e <main+0x106>
        case 0: raw18 = data & 0x3FFFF;         break;  // bits [17:0]
    3288:	00a6f7b3          	and	a5,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
    328c:	40f807b3          	sub	a5,a6,a5
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
    3290:	c21c                	sw	a5,0(a2)
        for (int sel = 0; sel < 4; sel++) {
    3292:	0705                	addi	a4,a4,1
    3294:	0611                	addi	a2,a2,4
    switch (selector & 0x3) {
    3296:	ff1713e3          	bne	a4,a7,327c <main+0xe4>
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
    329a:	0046d793          	srli	a5,a3,0x4
    329e:	8fe9                	and	a5,a5,a0
    32a0:	b7f5                	j	328c <main+0xf4>
        case 3: raw18 = (data >> 6) & 0x3FFFF;  break;  // bits [23:6]
    32a2:	8299                	srli	a3,a3,0x6
    32a4:	8ee9                	and	a3,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
    32a6:	40d806b3          	sub	a3,a6,a3
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
    32aa:	c5d4                	sw	a3,12(a1)
    for (int i = 0; i < NTESTS; i++) {
    32ac:	129c                	addi	a5,sp,352
    32ae:	05c1                	addi	a1,a1,16
    32b0:	0e11                	addi	t3,t3,4
    32b2:	faf59fe3          	bne	a1,a5,3270 <main+0xd8>
        }
    }

    CSR_READ(CSR_REG_MCYCLE, &cycles_sw);
    32b6:	b00027f3          	csrr	a5,mcycle
    printf("Software Cycles: %u\n", cycles_sw);
    32ba:	650d                	lui	a0,0x3
    32bc:	85be                	mv	a1,a5
    32be:	5fc50513          	addi	a0,a0,1532 # 35fc <data_inputs.0+0xd8>
    CSR_READ(CSR_REG_MCYCLE, &cycles_sw);
    32c2:	cc3e                	sw	a5,24(sp)
    printf("Software Cycles: %u\n", cycles_sw);
    32c4:	d12ff0ef          	jal	27d6 <iprintf>
    32c8:	4d42                	lw	s10,16(sp)
    32ca:	05048c13          	addi	s8,s1,80
    32ce:	89a6                	mv	s3,s1

    for (int i = 0; i < NTESTS; i++) {
    32d0:	4d81                	li	s11,0
    int all_pass_sw = 1;
    32d2:	4b85                	li	s7,1
        for (int sel = 0; sel < 4; sel++) {
            if (out_sw[i][sel] != golden[i][sel]) {
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    32d4:	6c8d                	lui	s9,0x3
        for (int sel = 0; sel < 4; sel++) {
    32d6:	4911                	li	s2,4
    CSR_WRITE(CSR_REG_MCYCLE, 0);
    32d8:	8b6a                	mv	s6,s10
    32da:	8ad2                	mv	s5,s4
        for (int sel = 0; sel < 4; sel++) {
    32dc:	4401                	li	s0,0
            if (out_sw[i][sel] != golden[i][sel]) {
    32de:	000aa783          	lw	a5,0(s5)
    32e2:	000b2703          	lw	a4,0(s6)
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    32e6:	8622                	mv	a2,s0
    32e8:	85ee                	mv	a1,s11
    32ea:	614c8513          	addi	a0,s9,1556 # 3614 <data_inputs.0+0xf0>
            if (out_sw[i][sel] != golden[i][sel]) {
    32ee:	00e78763          	beq	a5,a4,32fc <main+0x164>
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    32f2:	0009a683          	lw	a3,0(s3)
                       i, sel, data_inputs[i], golden[i][sel], out_sw[i][sel]);
                all_pass_sw = 0;
    32f6:	4b81                	li	s7,0
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    32f8:	cdeff0ef          	jal	27d6 <iprintf>
        for (int sel = 0; sel < 4; sel++) {
    32fc:	0405                	addi	s0,s0,1
    32fe:	0a91                	addi	s5,s5,4
    3300:	0b11                	addi	s6,s6,4
    3302:	fd241ee3          	bne	s0,s2,32de <main+0x146>
    for (int i = 0; i < NTESTS; i++) {
    3306:	0991                	addi	s3,s3,4
    3308:	0d85                	addi	s11,s11,1
    330a:	0a41                	addi	s4,s4,16
    330c:	0d41                	addi	s10,s10,16
    330e:	fd8995e3          	bne	s3,s8,32d8 <main+0x140>
    }
#else
    printf("--- SOFTWARE TEST SKIPPED ---\n\n");
#endif

    CSR_CLEAR_BITS(CSR_REG_MCOUNTINHIBIT, 0x1);
    3312:	4885                	li	a7,1
    3314:	3208b073          	csrc	mcountinhibit,a7
    unsigned cycles_hw;
    CSR_WRITE(CSR_REG_MCYCLE, 0);
    3318:	4781                	li	a5,0
    331a:	b0079073          	csrw	mcycle,a5

    // Hardware test: OP_UNPACK_Z uses funct7=0x4B (0b1000011)
    // Instruction encoding: .insn r 0x3b, 0x7, 0x4B, rd, rs1, rs2
    for (int i = 0; i < NTESTS; i++) {
    331e:	4581                	li	a1,0
    CSR_WRITE(CSR_REG_MCYCLE, 0);
    3320:	8826                	mv	a6,s1
            ".insn r 0x3b, 0x7, 0x4B, %[dst], a3, a4\n\t"
            : [dst] "=r" (out_hw[i][1])
            : [src] "r" (data_inputs[i]), [sel] "r" (1)
            : "a3", "a4"
        );
        asm volatile (
    3322:	4e89                	li	t4,2
            ".insn r 0x3b, 0x7, 0x4B, %[dst], a3, a4\n\t"
            : [dst] "=r" (out_hw[i][2])
            : [src] "r" (data_inputs[i]), [sel] "r" (2)
            : "a3", "a4"
        );
        asm volatile (
    3324:	4e0d                	li	t3,3
    for (int i = 0; i < NTESTS; i++) {
    3326:	4351                	li	t1,20
        asm volatile (
    3328:	00082603          	lw	a2,0(a6) # 20000 <__heap_size+0x8000>
    332c:	4501                	li	a0,0
    332e:	86b2                	mv	a3,a2
    3330:	872a                	mv	a4,a0
    3332:	96e6f53b          	.insn	4, 0x96e6f53b
    3336:	00459793          	slli	a5,a1,0x4
    333a:	978a                	add	a5,a5,sp
    333c:	16a7a023          	sw	a0,352(a5)
        asm volatile (
    3340:	86b2                	mv	a3,a2
    3342:	8746                	mv	a4,a7
    3344:	96e6f53b          	.insn	4, 0x96e6f53b
    3348:	16a7a223          	sw	a0,356(a5)
        asm volatile (
    334c:	86b2                	mv	a3,a2
    334e:	8776                	mv	a4,t4
    3350:	96e6f53b          	.insn	4, 0x96e6f53b
    3354:	16a7a423          	sw	a0,360(a5)
        asm volatile (
    3358:	86b2                	mv	a3,a2
    335a:	8772                	mv	a4,t3
    335c:	96e6f63b          	.insn	4, 0x96e6f63b
    3360:	16c7a623          	sw	a2,364(a5)
    for (int i = 0; i < NTESTS; i++) {
    3364:	0585                	addi	a1,a1,1
    3366:	0811                	addi	a6,a6,4
    3368:	fc6590e3          	bne	a1,t1,3328 <main+0x190>
            : [src] "r" (data_inputs[i]), [sel] "r" (3)
            : "a3", "a4"
        );
    }

    CSR_READ(CSR_REG_MCYCLE, &cycles_hw);
    336c:	b00027f3          	csrr	a5,mcycle
    printf("Hardware Cycles: %u\n", cycles_hw);
    3370:	650d                	lui	a0,0x3
    3372:	85be                	mv	a1,a5
    3374:	64c50513          	addi	a0,a0,1612 # 364c <data_inputs.0+0x128>
    CSR_READ(CSR_REG_MCYCLE, &cycles_hw);
    3378:	ce3e                	sw	a5,28(sp)
    printf("Hardware Cycles: %u\n", cycles_hw);
    337a:	c5cff0ef          	jal	27d6 <iprintf>

    for (int i = 0; i < NTESTS; i++) {
    337e:	129c                	addi	a5,sp,352
    printf("Hardware Cycles: %u\n", cycles_hw);
    3380:	4ac2                	lw	s5,16(sp)
    3382:	ca3e                	sw	a5,20(sp)
    3384:	8b3e                	mv	s6,a5
    int all_pass_hw = 1;
    3386:	4785                	li	a5,1
    printf("Hardware Cycles: %u\n", cycles_hw);
    3388:	8926                	mv	s2,s1
    for (int i = 0; i < NTESTS; i++) {
    338a:	4981                	li	s3,0
    int all_pass_hw = 1;
    338c:	c63e                	sw	a5,12(sp)
        for (int sel = 0; sel < 4; sel++) {
            if (out_hw[i][sel] != golden[i][sel]) {
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    338e:	6c8d                	lui	s9,0x3
        for (int sel = 0; sel < 4; sel++) {
    3390:	4d91                	li	s11,4
    for (int i = 0; i < NTESTS; i++) {
    3392:	8d56                	mv	s10,s5
    3394:	8a5a                	mv	s4,s6
        for (int sel = 0; sel < 4; sel++) {
    3396:	4401                	li	s0,0
            if (out_hw[i][sel] != golden[i][sel]) {
    3398:	000a2783          	lw	a5,0(s4)
    339c:	000d2703          	lw	a4,0(s10)
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    33a0:	8622                	mv	a2,s0
    33a2:	85ce                	mv	a1,s3
    33a4:	664c8513          	addi	a0,s9,1636 # 3664 <data_inputs.0+0x140>
            if (out_hw[i][sel] != golden[i][sel]) {
    33a8:	00e78763          	beq	a5,a4,33b6 <main+0x21e>
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
    33ac:	00092683          	lw	a3,0(s2)
    33b0:	c26ff0ef          	jal	27d6 <iprintf>
                       i, sel, data_inputs[i], golden[i][sel], out_hw[i][sel]);
                all_pass_hw = 0;
    33b4:	c602                	sw	zero,12(sp)
        for (int sel = 0; sel < 4; sel++) {
    33b6:	0405                	addi	s0,s0,1
    33b8:	0a11                	addi	s4,s4,4
    33ba:	0d11                	addi	s10,s10,4
    33bc:	fdb41ee3          	bne	s0,s11,3398 <main+0x200>
    for (int i = 0; i < NTESTS; i++) {
    33c0:	0911                	addi	s2,s2,4
    33c2:	0985                	addi	s3,s3,1
    33c4:	0b41                	addi	s6,s6,16
    33c6:	0ac1                	addi	s5,s5,16
    33c8:	fd8915e3          	bne	s2,s8,3392 <main+0x1fa>
            }
        }
    }

    if (cycles_sw > 0 && cycles_hw > 0) {
    33cc:	47e2                	lw	a5,24(sp)
    33ce:	c781                	beqz	a5,33d6 <main+0x23e>
    33d0:	47f2                	lw	a5,28(sp)
    33d2:	10079f63          	bnez	a5,34f0 <main+0x358>
        printf("SW Cycles: %u | HW Cycles: %u\n", cycles_sw, cycles_hw);
        printf("Speedup: %u.%02ux\n", cycles_sw / cycles_hw, ((cycles_sw * 100) / cycles_hw) % 100);
    }

    // Print sample results
    printf("\n=== Sample Results ===\n");
    33d6:	650d                	lui	a0,0x3
    33d8:	6d050513          	addi	a0,a0,1744 # 36d0 <data_inputs.0+0x1ac>
    33dc:	cc6ff0ef          	jal	28a2 <puts>
    printf("Data       | Sel | Raw18  | Coeff (HW)  | Expected\n");
    33e0:	650d                	lui	a0,0x3
    33e2:	6e850513          	addi	a0,a0,1768 # 36e8 <data_inputs.0+0x1c4>
    33e6:	cbcff0ef          	jal	28a2 <puts>
    printf("-----------|-----|--------|-------------|----------\n");
    33ea:	650d                	lui	a0,0x3
    33ec:	71c50513          	addi	a0,a0,1820 # 371c <data_inputs.0+0x1f8>
    for (int i = 0; i < 5; i++) {
        for (int sel = 0; sel < 4; sel++) {
            uint32_t raw18;
            switch (sel) {
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
    33f0:	00040a37          	lui	s4,0x40
    printf("-----------|-----|--------|-------------|----------\n");
    33f4:	caeff0ef          	jal	28a2 <puts>
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
    33f8:	1a7d                	addi	s4,s4,-1 # 3ffff <_sp+0x13bf>
    for (int i = 0; i < 5; i++) {
    33fa:	4a81                	li	s5,0
    33fc:	6b0d                	lui	s6,0x3
            switch (sel) {
    33fe:	4c09                	li	s8,2
    3400:	4c8d                	li	s9,3
    for (int i = 0; i < 5; i++) {
    3402:	4d95                	li	s11,5
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
    3404:	49d2                	lw	s3,20(sp)
    3406:	4942                	lw	s2,16(sp)
    3408:	408c                	lw	a1,0(s1)
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
                case 2: raw18 = (data_inputs[i] >> 4) & 0x3FFFF; break;
                case 3: raw18 = (data_inputs[i] >> 6) & 0x3FFFF; break;
                default: raw18 = 0;
            }
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    340a:	0009a703          	lw	a4,0(s3)
    340e:	00092783          	lw	a5,0(s2)
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
    3412:	4401                	li	s0,0
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    3414:	8622                	mv	a2,s0
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
    3416:	0145f6b3          	and	a3,a1,s4
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    341a:	750b0513          	addi	a0,s6,1872 # 3750 <data_inputs.0+0x22c>
        for (int sel = 0; sel < 4; sel++) {
    341e:	0405                	addi	s0,s0,1
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    3420:	bb6ff0ef          	jal	27d6 <iprintf>
            switch (sel) {
    3424:	03840863          	beq	s0,s8,3454 <main+0x2bc>
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
    3428:	408c                	lw	a1,0(s1)
            switch (sel) {
    342a:	03940b63          	beq	s0,s9,3460 <main+0x2c8>
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
    342e:	0025d693          	srli	a3,a1,0x2
    3432:	4405                	li	s0,1
    3434:	0146f6b3          	and	a3,a3,s4
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    3438:	00492783          	lw	a5,4(s2)
    343c:	0049a703          	lw	a4,4(s3)
    3440:	8622                	mv	a2,s0
    3442:	750b0513          	addi	a0,s6,1872
        for (int sel = 0; sel < 4; sel++) {
    3446:	0405                	addi	s0,s0,1
    3448:	0991                	addi	s3,s3,4
    344a:	0911                	addi	s2,s2,4
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    344c:	b8aff0ef          	jal	27d6 <iprintf>
            switch (sel) {
    3450:	fd841ce3          	bne	s0,s8,3428 <main+0x290>
                case 2: raw18 = (data_inputs[i] >> 4) & 0x3FFFF; break;
    3454:	408c                	lw	a1,0(s1)
    3456:	0045d693          	srli	a3,a1,0x4
    345a:	0146f6b3          	and	a3,a3,s4
    345e:	bfe9                	j	3438 <main+0x2a0>
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    3460:	004a9713          	slli	a4,s5,0x4
    3464:	970a                	add	a4,a4,sp
    3466:	2ac72783          	lw	a5,684(a4)
    346a:	16c72703          	lw	a4,364(a4)
                case 3: raw18 = (data_inputs[i] >> 6) & 0x3FFFF; break;
    346e:	0065d693          	srli	a3,a1,0x6
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
    3472:	8622                	mv	a2,s0
    3474:	0146f6b3          	and	a3,a3,s4
    3478:	750b0513          	addi	a0,s6,1872
    347c:	b5aff0ef          	jal	27d6 <iprintf>
    for (int i = 0; i < 5; i++) {
    3480:	47d2                	lw	a5,20(sp)
    3482:	0a85                	addi	s5,s5,1
    3484:	0491                	addi	s1,s1,4
    3486:	07c1                	addi	a5,a5,16
    3488:	ca3e                	sw	a5,20(sp)
    348a:	47c2                	lw	a5,16(sp)
    348c:	07c1                	addi	a5,a5,16
    348e:	c83e                	sw	a5,16(sp)
    3490:	f7ba9ae3          	bne	s5,s11,3404 <main+0x26c>
                   data_inputs[i], sel, raw18, out_hw[i][sel], golden[i][sel]);
        }
    }

    if (all_pass_sw && all_pass_hw) {
    3494:	000b8463          	beqz	s7,349c <main+0x304>
    3498:	47b2                	lw	a5,12(sp)
    349a:	e7a1                	bnez	a5,34e2 <main+0x34a>
        printf("\nUNPACK_Z: All tests passed.\n");
    } else {
        printf("\nUNPACK_Z: Some tests FAILED.\n");
    349c:	650d                	lui	a0,0x3
    349e:	79450513          	addi	a0,a0,1940 # 3794 <data_inputs.0+0x270>
    34a2:	c00ff0ef          	jal	28a2 <puts>
    }

    return (all_pass_sw && all_pass_hw) ? 0 : 1;
    34a6:	4505                	li	a0,1
}
    34a8:	41c12083          	lw	ra,1052(sp)
    34ac:	41812403          	lw	s0,1048(sp)
    34b0:	41412483          	lw	s1,1044(sp)
    34b4:	41012903          	lw	s2,1040(sp)
    34b8:	40c12983          	lw	s3,1036(sp)
    34bc:	40812a03          	lw	s4,1032(sp)
    34c0:	40412a83          	lw	s5,1028(sp)
    34c4:	40012b03          	lw	s6,1024(sp)
    34c8:	3fc12b83          	lw	s7,1020(sp)
    34cc:	3f812c03          	lw	s8,1016(sp)
    34d0:	3f412c83          	lw	s9,1012(sp)
    34d4:	3f012d03          	lw	s10,1008(sp)
    34d8:	3ec12d83          	lw	s11,1004(sp)
    34dc:	42010113          	addi	sp,sp,1056
    34e0:	8082                	ret
        printf("\nUNPACK_Z: All tests passed.\n");
    34e2:	650d                	lui	a0,0x3
    34e4:	77450513          	addi	a0,a0,1908 # 3774 <data_inputs.0+0x250>
    34e8:	bbaff0ef          	jal	28a2 <puts>
    return (all_pass_sw && all_pass_hw) ? 0 : 1;
    34ec:	4501                	li	a0,0
    34ee:	bf6d                	j	34a8 <main+0x310>
        printf("SW Cycles: %u | HW Cycles: %u\n", cycles_sw, cycles_hw);
    34f0:	4462                	lw	s0,24(sp)
    34f2:	650d                	lui	a0,0x3
    34f4:	863e                	mv	a2,a5
    34f6:	85a2                	mv	a1,s0
    34f8:	69c50513          	addi	a0,a0,1692 # 369c <data_inputs.0+0x178>
    34fc:	893e                	mv	s2,a5
    34fe:	ad8ff0ef          	jal	27d6 <iprintf>
        printf("Speedup: %u.%02ux\n", cycles_sw / cycles_hw, ((cycles_sw * 100) / cycles_hw) % 100);
    3502:	06400613          	li	a2,100
    3506:	02c407b3          	mul	a5,s0,a2
    350a:	650d                	lui	a0,0x3
    350c:	6bc50513          	addi	a0,a0,1724 # 36bc <data_inputs.0+0x198>
    3510:	0327d7b3          	divu	a5,a5,s2
    3514:	032455b3          	divu	a1,s0,s2
    3518:	02c7f633          	remu	a2,a5,a2
    351c:	abaff0ef          	jal	27d6 <iprintf>
    3520:	bd5d                	j	33d6 <main+0x23e>
	...

00003524 <data_inputs.0>:
    3524:	0000 0000 0000 0002 ffff 0003 0000 0001     ................
    3534:	8000 0000 ffff 0001 0001 0002 0001 0000     ................
    3544:	2345 0001 aaaa 0002 0004 0000 0010 0000     E#..............
    3554:	0100 0000 1000 0000 0000 0001 0000 0010     ................
    3564:	0000 0100 0000 1000 ffff ffff 5555 5555     ............UUUU
    3574:	1de8 0000 1de8 0000 1df2 0000 1dfc 0000     ................
    3584:	1ddc 0000 1dde 0000 1ddc 0000 1dde 0000     ................
    3594:	1ddc 0000 1ddc 0000 1ddc 0000 1e06 0000     ................
    35a4:	f8ba ffff f8d0 ffff f890 ffff f890 ffff     ................
    35b4:	f890 ffff f890 ffff f8d0 ffff f890 ffff     ................
    35c4:	f890 ffff f890 ffff f890 ffff fa10 ffff     ................
    35d4:	f90e ffff f9ba ffff f890 ffff f890 ffff     ................
    35e4:	fa40 ffff f890 ffff f90e ffff f890 ffff     @...............
    35f4:	f890 ffff f9c2 ffff 6f53 7466 6177 6572     ........Software
    3604:	4320 6379 656c 3a73 2520 0a75 0000 0000      Cycles: %u.....
    3614:	2020 535b 5d57 255b 6432 5b5d 6573 3d6c       [SW][%2d][sel=
    3624:	6425 205d 4146 4c49 203a 6164 6174 303d     %d] FAIL: data=0
    3634:	2578 3830 2c78 6520 7078 253d 2c64 6720     x%08x, exp=%d, g
    3644:	746f 253d 0a64 0000 6148 6472 6177 6572     ot=%d...Hardware
    3654:	4320 6379 656c 3a73 2520 0a75 0000 0000      Cycles: %u.....
    3664:	2020 485b 5d57 255b 6432 5b5d 6573 3d6c       [HW][%2d][sel=
    3674:	6425 205d 4146 4c49 203a 6164 6174 303d     %d] FAIL: data=0
    3684:	2578 3830 2c78 6520 7078 253d 2c64 6720     x%08x, exp=%d, g
    3694:	746f 253d 0a64 0000 5753 4320 6379 656c     ot=%d...SW Cycle
    36a4:	3a73 2520 2075 207c 5748 4320 6379 656c     s: %u | HW Cycle
    36b4:	3a73 2520 0a75 0000 7053 6565 7564 3a70     s: %u...Speedup:
    36c4:	2520 2e75 3025 7532 0a78 0000 3d0a 3d3d      %u.%02ux....===
    36d4:	5320 6d61 6c70 2065 6552 7573 746c 2073      Sample Results 
    36e4:	3d3d 003d 6144 6174 2020 2020 2020 7c20     ===.Data       |
    36f4:	5320 6c65 7c20 5220 7761 3831 2020 207c      Sel | Raw18  | 
    3704:	6f43 6665 2066 4828 2957 2020 207c 7845     Coeff (HW)  | Ex
    3714:	6570 7463 6465 0000 2d2d 2d2d 2d2d 2d2d     pected..--------
    3724:	2d2d 7c2d 2d2d 2d2d 7c2d 2d2d 2d2d 2d2d     ---|-----|------
    3734:	2d2d 2d7c 2d2d 2d2d 2d2d 2d2d 2d2d 2d2d     --|-------------
    3744:	2d7c 2d2d 2d2d 2d2d 2d2d 002d 7830 3025     |----------.0x%0
    3754:	7838 7c20 2020 6425 2020 207c 3625 2075     8x |  %d  | %6u 
    3764:	207c 3125 6431 7c20 2520 0a64 0000 0000     | %11d | %d.....
    3774:	550a 504e 4341 5f4b 3a5a 4120 6c6c 7420     .UNPACK_Z: All t
    3784:	7365 7374 7020 7361 6573 2e64 0000 0000     ests passed.....
    3794:	550a 504e 4341 5f4b 3a5a 5320 6d6f 2065     .UNPACK_Z: Some 
    37a4:	6574 7473 2073 4146 4c49 4445 002e 0000     tests FAILED....
    37b4:	544d 4156 204c 6176 756c 2065 7369 0020     MTVAL value is .
    37c4:	6e49 7473 7572 7463 6f69 206e 6361 6563     Instruction acce
    37d4:	7373 6620 7561 746c 202c 746d 6176 206c     ss fault, mtval 
    37e4:	6873 776f 2073 6166 6c75 2074 6461 7264     shows fault addr
    37f4:	7365 0a73 0000 0000 6c49 656c 6167 206c     ess.....Illegal 
    3804:	6e49 7473 7572 7463 6f69 206e 6166 6c75     Instruction faul
    3814:	2c74 6d20 7674 6c61 7320 6f68 7377 6920     t, mtval shows i
    3824:	736e 7274 6375 6974 6e6f 6320 6e6f 6574     nstruction conte
    3834:	746e 000a 7242 6165 706b 696f 746e 7420     nt..Breakpoint t
    3844:	6972 6767 7265 2c64 6d20 7674 6c61 7320     riggerd, mtval s
    3854:	6f68 7377 7420 6568 6220 6572 6b61 6f70     hows the breakpo
    3864:	6e69 2074 6461 7264 7365 0a73 0000 0000     int address.....
    3874:	6f4c 6461 532f 6f74 6572 6620 7561 746c     Load/Store fault
    3884:	202c 746d 6176 206c 6873 776f 2073 6874     , mtval shows th
    3894:	2065 6166 6c75 2074 6461 7264 7365 0a73     e fault address.
    38a4:	0000 0000 6e45 6976 6f72 6d6e 6e65 2074     ....Environment 
    38b4:	6163 6c6c 6520 636e 756f 746e 7265 6465     call encountered
    38c4:	000a 0000 6f53 7466 6177 6572 4920 5152     ....Software IRQ
    38d4:	7420 6972 6767 7265 6465 0a21 0000 0000      triggered!.....
    38e4:	6954 656d 2072 5249 2051 7274 6769 6567     Timer IRQ trigge
    38f4:	6572 2164 000a 0000 2d23 2b30 0020 0000     red!....#-0+ ...
    3904:	6c68 004c 6665 4567 4746 0000 3130 3332     hlL.efgEFG..0123
    3914:	3534 3736 3938 4241 4443 4645 0000 0000     456789ABCDEF....
    3924:	3130 3332 3534 3736 3938 6261 6463 6665     0123456789abcdef
    3934:	0000 0000                                   ....
