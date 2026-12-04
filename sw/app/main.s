
/home/thesis/giuseppe.maganuco/HORCRUX/hw/vendor/x-heep/sw/build/CMakeFiles/main.elf.dir//home/thesis/giuseppe.maganuco/HORCRUX/sw/applications/tests/mldsa-unpack-z/main.c.obj:     file format elf32-littleriscv


Disassembly of section .text.startup.main:

00000000 <main>:
    // GAMMA1 = 131072, raw in [0, 262143]
    // Result should be in [-(GAMMA1-1), GAMMA1] = [-131071, 131072]
    return (int32_t)GAMMA1 - (int32_t)raw18;
}

int main(void) {
   0:	be010113          	addi	sp,sp,-1056
        0x10000000,  // larger value testing
        0xFFFFFFFF,  // All ones (masked appropriately)
        0x55555555,  // Alternating pattern
    };

    int32_t out_sw[NTESTS][4] = {0};
   4:	14000613          	li	a2,320
   8:	4581                	li	a1,0
   a:	1008                	addi	a0,sp,32
int main(void) {
   c:	40112e23          	sw	ra,1052(sp)
  10:	40912a23          	sw	s1,1044(sp)
  14:	40812c23          	sw	s0,1048(sp)
  18:	41212823          	sw	s2,1040(sp)
  1c:	41312623          	sw	s3,1036(sp)
  20:	41412423          	sw	s4,1032(sp)
  24:	41512223          	sw	s5,1028(sp)
  28:	41612023          	sw	s6,1024(sp)
  2c:	3f712e23          	sw	s7,1020(sp)
  30:	3f812c23          	sw	s8,1016(sp)
  34:	3f912a23          	sw	s9,1012(sp)
  38:	3fa12823          	sw	s10,1008(sp)
  3c:	3fb12623          	sw	s11,1004(sp)
    int32_t out_sw[NTESTS][4] = {0};
  40:	00000097          	auipc	ra,0x0
  44:	000080e7          	jalr	ra # 40 <main+0x40>

00000048 <.LVL0>:
    int32_t out_hw[NTESTS][4] = {0};
  48:	4581                	li	a1,0
  4a:	1288                	addi	a0,sp,352
  4c:	14000613          	li	a2,320
  50:	00000097          	auipc	ra,0x0
  54:	000080e7          	jalr	ra # 50 <.LVL0+0x8>

00000058 <.LBB18>:
    int all_pass_sw = 1;
    int all_pass_hw = 1;

    // Generate golden values
    int32_t golden[NTESTS][4];
    for (int i = 0; i < NTESTS; i++) {
  58:	151c                	addi	a5,sp,672
  5a:	00000337          	lui	t1,0x0

0000005e <.LBB19>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
  5e:	00040537          	lui	a0,0x40
  62:	00030493          	mv	s1,t1
  66:	c83e                	sw	a5,16(sp)

00000068 <.LBE18>:
    int32_t out_hw[NTESTS][4] = {0};
  68:	85be                	mv	a1,a5
  6a:	00030313          	mv	t1,t1

0000006e <.LBB26>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
  6e:	157d                	addi	a0,a0,-1 # 3ffff <.LFE5+0x3fc1b>
    switch (selector & 0x3) {
  70:	4889                	li	a7,2
  72:	4e0d                	li	t3,3
  74:	4e85                	li	t4,1
    return (int32_t)GAMMA1 - (int32_t)raw18;
  76:	00020837          	lui	a6,0x20

0000007a <.L2>:
        for (int sel = 0; sel < 4; sel++) {
  7a:	4701                	li	a4,0

0000007c <.LBB27>:
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
  7c:	00032683          	lw	a3,0(t1) # 0 <main>
  80:	862e                	mv	a2,a1

00000082 <.LBB28>:
    switch (selector & 0x3) {
  82:	03170163          	beq	a4,a7,a4 <.L3>

00000086 <.L61>:
  86:	03c70363          	beq	a4,t3,ac <.L4>
        case 1: raw18 = (data >> 2) & 0x3FFFF;  break;  // bits [19:2]
  8a:	0026d793          	srli	a5,a3,0x2
    switch (selector & 0x3) {
  8e:	01d70d63          	beq	a4,t4,a8 <.L58>
        case 0: raw18 = data & 0x3FFFF;         break;  // bits [17:0]
  92:	00a6f7b3          	and	a5,a3,a0

00000096 <.L6>:
    return (int32_t)GAMMA1 - (int32_t)raw18;
  96:	40f807b3          	sub	a5,a6,a5

0000009a <.LBE28>:
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
  9a:	c21c                	sw	a5,0(a2)
        for (int sel = 0; sel < 4; sel++) {
  9c:	0705                	addi	a4,a4,1
  9e:	0611                	addi	a2,a2,4

000000a0 <.LBB29>:
    switch (selector & 0x3) {
  a0:	ff1713e3          	bne	a4,a7,86 <.L61>

000000a4 <.L3>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
  a4:	0046d793          	srli	a5,a3,0x4

000000a8 <.L58>:
  a8:	8fe9                	and	a5,a5,a0

000000aa <.LVL7>:
  aa:	b7f5                	j	96 <.L6>

000000ac <.L4>:
        case 3: raw18 = (data >> 6) & 0x3FFFF;  break;  // bits [23:6]
  ac:	8299                	srli	a3,a3,0x6
  ae:	8ee9                	and	a3,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
  b0:	40d806b3          	sub	a3,a6,a3

000000b4 <.LBE29>:
            golden[i][sel] = unpack_z_sw(data_inputs[i], sel);
  b4:	c5d4                	sw	a3,12(a1)

000000b6 <.LBE30>:
    for (int i = 0; i < NTESTS; i++) {
  b6:	179c                	addi	a5,sp,992
  b8:	05c1                	addi	a1,a1,16
  ba:	0311                	addi	t1,t1,4
  bc:	faf59fe3          	bne	a1,a5,7a <.L2>

000000c0 <.LBE31>:
        }
    }

    unsigned cycles_sw = 0;
#if SW_TEST_ENABLED
    CSR_CLEAR_BITS(CSR_REG_MCOUNTINHIBIT, 0x1);
  c0:	4e85                	li	t4,1
  c2:	320eb073          	csrc	mcountinhibit,t4
    CSR_WRITE(CSR_REG_MCYCLE, 0);
  c6:	4781                	li	a5,0
  c8:	b0079073          	csrw	mcycle,a5

000000cc <.LBB32>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
  cc:	00040537          	lui	a0,0x40
  d0:	02010a13          	addi	s4,sp,32

000000d4 <.LBE32>:
    CSR_WRITE(CSR_REG_MCYCLE, 0);
  d4:	85d2                	mv	a1,s4
  d6:	8e26                	mv	t3,s1

000000d8 <.LBB40>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
  d8:	157d                	addi	a0,a0,-1 # 3ffff <.LFE5+0x3fc1b>
    switch (selector & 0x3) {
  da:	4889                	li	a7,2
  dc:	430d                	li	t1,3
    return (int32_t)GAMMA1 - (int32_t)raw18;
  de:	00020837          	lui	a6,0x20

000000e2 <.L9>:

    for (int i = 0; i < NTESTS; i++) {
        for (int sel = 0; sel < 4; sel++) {
  e2:	4701                	li	a4,0

000000e4 <.LBB41>:
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
  e4:	000e2683          	lw	a3,0(t3)
  e8:	862e                	mv	a2,a1

000000ea <.LBB42>:
    switch (selector & 0x3) {
  ea:	03170163          	beq	a4,a7,10c <.L10>

000000ee <.L62>:
  ee:	02670363          	beq	a4,t1,114 <.L11>
        case 1: raw18 = (data >> 2) & 0x3FFFF;  break;  // bits [19:2]
  f2:	0026d793          	srli	a5,a3,0x2
    switch (selector & 0x3) {
  f6:	01d70d63          	beq	a4,t4,110 <.L59>
        case 0: raw18 = data & 0x3FFFF;         break;  // bits [17:0]
  fa:	00a6f7b3          	and	a5,a3,a0

000000fe <.L13>:
    return (int32_t)GAMMA1 - (int32_t)raw18;
  fe:	40f807b3          	sub	a5,a6,a5

00000102 <.LBE42>:
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
 102:	c21c                	sw	a5,0(a2)
        for (int sel = 0; sel < 4; sel++) {
 104:	0705                	addi	a4,a4,1
 106:	0611                	addi	a2,a2,4

00000108 <.LBB43>:
    switch (selector & 0x3) {
 108:	ff1713e3          	bne	a4,a7,ee <.L62>

0000010c <.L10>:
        case 2: raw18 = (data >> 4) & 0x3FFFF;  break;  // bits [21:4]
 10c:	0046d793          	srli	a5,a3,0x4

00000110 <.L59>:
 110:	8fe9                	and	a5,a5,a0

00000112 <.LVL17>:
 112:	b7f5                	j	fe <.L13>

00000114 <.L11>:
        case 3: raw18 = (data >> 6) & 0x3FFFF;  break;  // bits [23:6]
 114:	8299                	srli	a3,a3,0x6
 116:	8ee9                	and	a3,a3,a0
    return (int32_t)GAMMA1 - (int32_t)raw18;
 118:	40d806b3          	sub	a3,a6,a3

0000011c <.LBE43>:
            out_sw[i][sel] = unpack_z_sw(data_inputs[i], sel);
 11c:	c5d4                	sw	a3,12(a1)

0000011e <.LBE44>:
    for (int i = 0; i < NTESTS; i++) {
 11e:	129c                	addi	a5,sp,352
 120:	05c1                	addi	a1,a1,16
 122:	0e11                	addi	t3,t3,4
 124:	faf59fe3          	bne	a1,a5,e2 <.L9>

00000128 <.LBE45>:
        }
    }

    CSR_READ(CSR_REG_MCYCLE, &cycles_sw);
 128:	b00027f3          	csrr	a5,mcycle

0000012c <.LVL20>:
    printf("Software Cycles: %u\n", cycles_sw);
 12c:	00000537          	lui	a0,0x0
 130:	85be                	mv	a1,a5
 132:	00050513          	mv	a0,a0
    CSR_READ(CSR_REG_MCYCLE, &cycles_sw);
 136:	cc3e                	sw	a5,24(sp)

00000138 <.LVL21>:
    printf("Software Cycles: %u\n", cycles_sw);
 138:	00000097          	auipc	ra,0x0
 13c:	000080e7          	jalr	ra # 138 <.LVL21>

00000140 <.LBB46>:
 140:	4d42                	lw	s10,16(sp)
 142:	05048c13          	addi	s8,s1,80
 146:	89a6                	mv	s3,s1

00000148 <.LBB49>:

    for (int i = 0; i < NTESTS; i++) {
 148:	4d81                	li	s11,0

0000014a <.LBE49>:
    int all_pass_sw = 1;
 14a:	4b85                	li	s7,1

0000014c <.LBB47>:
        for (int sel = 0; sel < 4; sel++) {
            if (out_sw[i][sel] != golden[i][sel]) {
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 14c:	00000cb7          	lui	s9,0x0
        for (int sel = 0; sel < 4; sel++) {
 150:	4911                	li	s2,4

00000152 <.L16>:
    CSR_WRITE(CSR_REG_MCYCLE, 0);
 152:	8b6a                	mv	s6,s10
 154:	8ad2                	mv	s5,s4

00000156 <.LBB48>:
        for (int sel = 0; sel < 4; sel++) {
 156:	4401                	li	s0,0

00000158 <.L18>:
            if (out_sw[i][sel] != golden[i][sel]) {
 158:	000aa783          	lw	a5,0(s5)
 15c:	000b2703          	lw	a4,0(s6)
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 160:	8622                	mv	a2,s0
 162:	85ee                	mv	a1,s11
 164:	000c8513          	mv	a0,s9
            if (out_sw[i][sel] != golden[i][sel]) {
 168:	00e78963          	beq	a5,a4,17a <.L17>

0000016c <.LVL25>:
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 16c:	0009a683          	lw	a3,0(s3)
                       i, sel, data_inputs[i], golden[i][sel], out_sw[i][sel]);
                all_pass_sw = 0;
 170:	4b81                	li	s7,0

00000172 <.LVL26>:
                printf("  [SW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 172:	00000097          	auipc	ra,0x0
 176:	000080e7          	jalr	ra # 172 <.LVL26>

0000017a <.L17>:
        for (int sel = 0; sel < 4; sel++) {
 17a:	0405                	addi	s0,s0,1
 17c:	0a91                	addi	s5,s5,4
 17e:	0b11                	addi	s6,s6,4
 180:	fd241ce3          	bne	s0,s2,158 <.L18>

00000184 <.LBE48>:
    for (int i = 0; i < NTESTS; i++) {
 184:	0991                	addi	s3,s3,4
 186:	0d85                	addi	s11,s11,1
 188:	0a41                	addi	s4,s4,16
 18a:	0d41                	addi	s10,s10,16
 18c:	fd8993e3          	bne	s3,s8,152 <.L16>

00000190 <.LBE51>:
    }
#else
    printf("--- SOFTWARE TEST SKIPPED ---\n\n");
#endif

    CSR_CLEAR_BITS(CSR_REG_MCOUNTINHIBIT, 0x1);
 190:	4885                	li	a7,1
 192:	3208b073          	csrc	mcountinhibit,a7
    unsigned cycles_hw;
    CSR_WRITE(CSR_REG_MCYCLE, 0);
 196:	4781                	li	a5,0
 198:	b0079073          	csrw	mcycle,a5

0000019c <.LBB52>:

    // Hardware test: OP_UNPACK_Z uses funct7=0x4B (0b1000011)
    // Instruction encoding: .insn r 0x3b, 0x7, 0x4B, rd, rs1, rs2
    for (int i = 0; i < NTESTS; i++) {
 19c:	4581                	li	a1,0

0000019e <.LBE52>:
    CSR_WRITE(CSR_REG_MCYCLE, 0);
 19e:	8826                	mv	a6,s1

000001a0 <.LBB53>:
            ".insn r 0x3b, 0x7, 0x4B, %[dst], a3, a4\n\t"
            : [dst] "=r" (out_hw[i][1])
            : [src] "r" (data_inputs[i]), [sel] "r" (1)
            : "a3", "a4"
        );
        asm volatile (
 1a0:	4e89                	li	t4,2
            ".insn r 0x3b, 0x7, 0x4B, %[dst], a3, a4\n\t"
            : [dst] "=r" (out_hw[i][2])
            : [src] "r" (data_inputs[i]), [sel] "r" (2)
            : "a3", "a4"
        );
        asm volatile (
 1a2:	4e0d                	li	t3,3
    for (int i = 0; i < NTESTS; i++) {
 1a4:	4351                	li	t1,20

000001a6 <.L20>:
        asm volatile (
 1a6:	00082603          	lw	a2,0(a6) # 20000 <.LFE5+0x1fc1c>
 1aa:	4501                	li	a0,0
 1ac:	86b2                	mv	a3,a2
 1ae:	872a                	mv	a4,a0
 1b0:	96e6f53b          	.insn	4, 0x96e6f53b
 1b4:	00459793          	slli	a5,a1,0x4
 1b8:	978a                	add	a5,a5,sp
 1ba:	16a7a023          	sw	a0,352(a5)
        asm volatile (
 1be:	86b2                	mv	a3,a2
 1c0:	8746                	mv	a4,a7
 1c2:	96e6f53b          	.insn	4, 0x96e6f53b
 1c6:	16a7a223          	sw	a0,356(a5)
        asm volatile (
 1ca:	86b2                	mv	a3,a2
 1cc:	8776                	mv	a4,t4
 1ce:	96e6f53b          	.insn	4, 0x96e6f53b
 1d2:	16a7a423          	sw	a0,360(a5)
        asm volatile (
 1d6:	86b2                	mv	a3,a2
 1d8:	8772                	mv	a4,t3
 1da:	96e6f63b          	.insn	4, 0x96e6f63b
 1de:	16c7a623          	sw	a2,364(a5)
    for (int i = 0; i < NTESTS; i++) {
 1e2:	0585                	addi	a1,a1,1
 1e4:	0811                	addi	a6,a6,4
 1e6:	fc6590e3          	bne	a1,t1,1a6 <.L20>

000001ea <.LBE53>:
            : [src] "r" (data_inputs[i]), [sel] "r" (3)
            : "a3", "a4"
        );
    }

    CSR_READ(CSR_REG_MCYCLE, &cycles_hw);
 1ea:	b00027f3          	csrr	a5,mcycle
    printf("Hardware Cycles: %u\n", cycles_hw);
 1ee:	00000537          	lui	a0,0x0
 1f2:	85be                	mv	a1,a5

000001f4 <.LVL33>:
 1f4:	00050513          	mv	a0,a0
    CSR_READ(CSR_REG_MCYCLE, &cycles_hw);
 1f8:	ce3e                	sw	a5,28(sp)

000001fa <.LVL34>:
    printf("Hardware Cycles: %u\n", cycles_hw);
 1fa:	00000097          	auipc	ra,0x0
 1fe:	000080e7          	jalr	ra # 1fa <.LVL34>

00000202 <.LBB54>:

    for (int i = 0; i < NTESTS; i++) {
 202:	129c                	addi	a5,sp,352

00000204 <.LBE54>:
    printf("Hardware Cycles: %u\n", cycles_hw);
 204:	4ac2                	lw	s5,16(sp)
 206:	ca3e                	sw	a5,20(sp)
 208:	8b3e                	mv	s6,a5
    int all_pass_hw = 1;
 20a:	4785                	li	a5,1
    printf("Hardware Cycles: %u\n", cycles_hw);
 20c:	8926                	mv	s2,s1

0000020e <.LBB57>:
    for (int i = 0; i < NTESTS; i++) {
 20e:	4981                	li	s3,0

00000210 <.LBE57>:
    int all_pass_hw = 1;
 210:	c63e                	sw	a5,12(sp)

00000212 <.LBB55>:
        for (int sel = 0; sel < 4; sel++) {
            if (out_hw[i][sel] != golden[i][sel]) {
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 212:	00000cb7          	lui	s9,0x0
        for (int sel = 0; sel < 4; sel++) {
 216:	4d91                	li	s11,4

00000218 <.L21>:
    for (int i = 0; i < NTESTS; i++) {
 218:	8d56                	mv	s10,s5
 21a:	8a5a                	mv	s4,s6

0000021c <.LBB56>:
        for (int sel = 0; sel < 4; sel++) {
 21c:	4401                	li	s0,0

0000021e <.L23>:
            if (out_hw[i][sel] != golden[i][sel]) {
 21e:	000a2783          	lw	a5,0(s4)
 222:	000d2703          	lw	a4,0(s10)
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 226:	8622                	mv	a2,s0
 228:	85ce                	mv	a1,s3
 22a:	000c8513          	mv	a0,s9
            if (out_hw[i][sel] != golden[i][sel]) {
 22e:	00e78963          	beq	a5,a4,240 <.L22>

00000232 <.LVL38>:
                printf("  [HW][%2d][sel=%d] FAIL: data=0x%08x, exp=%d, got=%d\n",
 232:	00092683          	lw	a3,0(s2)
 236:	00000097          	auipc	ra,0x0
 23a:	000080e7          	jalr	ra # 236 <.LVL38+0x4>

0000023e <.LVL39>:
                       i, sel, data_inputs[i], golden[i][sel], out_hw[i][sel]);
                all_pass_hw = 0;
 23e:	c602                	sw	zero,12(sp)

00000240 <.L22>:
        for (int sel = 0; sel < 4; sel++) {
 240:	0405                	addi	s0,s0,1
 242:	0a11                	addi	s4,s4,4
 244:	0d11                	addi	s10,s10,4
 246:	fdb41ce3          	bne	s0,s11,21e <.L23>

0000024a <.LBE56>:
    for (int i = 0; i < NTESTS; i++) {
 24a:	0911                	addi	s2,s2,4
 24c:	0985                	addi	s3,s3,1
 24e:	0b41                	addi	s6,s6,16
 250:	0ac1                	addi	s5,s5,16
 252:	fd8913e3          	bne	s2,s8,218 <.L21>

00000256 <.LBE60>:
            }
        }
    }

    if (cycles_sw > 0 && cycles_hw > 0) {
 256:	47e2                	lw	a5,24(sp)
 258:	c781                	beqz	a5,260 <.L25>
 25a:	47f2                	lw	a5,28(sp)
 25c:	14079563          	bnez	a5,3a6 <.L63>

00000260 <.L25>:
        printf("SW Cycles: %u | HW Cycles: %u\n", cycles_sw, cycles_hw);
        printf("Speedup: %u.%02ux\n", cycles_sw / cycles_hw, ((cycles_sw * 100) / cycles_hw) % 100);
    }

    // Print sample results
    printf("\n=== Sample Results ===\n");
 260:	00000537          	lui	a0,0x0
 264:	00050513          	mv	a0,a0
 268:	00000097          	auipc	ra,0x0
 26c:	000080e7          	jalr	ra # 268 <.L25+0x8>

00000270 <.LVL44>:
    printf("Data       | Sel | Raw18  | Coeff (HW)  | Expected\n");
 270:	00000537          	lui	a0,0x0
 274:	00050513          	mv	a0,a0
 278:	00000097          	auipc	ra,0x0
 27c:	000080e7          	jalr	ra # 278 <.LVL44+0x8>

00000280 <.LVL45>:
    printf("-----------|-----|--------|-------------|----------\n");
 280:	00000537          	lui	a0,0x0
 284:	00050513          	mv	a0,a0

00000288 <.LBB61>:
    for (int i = 0; i < 5; i++) {
        for (int sel = 0; sel < 4; sel++) {
            uint32_t raw18;
            switch (sel) {
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
 288:	00040a37          	lui	s4,0x40

0000028c <.LBE61>:
    printf("-----------|-----|--------|-------------|----------\n");
 28c:	00000097          	auipc	ra,0x0
 290:	000080e7          	jalr	ra # 28c <.LBE61>

00000294 <.LBB64>:
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
 294:	1a7d                	addi	s4,s4,-1 # 3ffff <.LFE5+0x3fc1b>

00000296 <.LBE64>:
    for (int i = 0; i < 5; i++) {
 296:	4a81                	li	s5,0
 298:	00000b37          	lui	s6,0x0

0000029c <.LBB65>:
            switch (sel) {
 29c:	4c09                	li	s8,2
 29e:	4c8d                	li	s9,3

000002a0 <.LBE65>:
    for (int i = 0; i < 5; i++) {
 2a0:	4d95                	li	s11,5

000002a2 <.L26>:
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
 2a2:	49d2                	lw	s3,20(sp)
 2a4:	4942                	lw	s2,16(sp)
 2a6:	408c                	lw	a1,0(s1)
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
                case 2: raw18 = (data_inputs[i] >> 4) & 0x3FFFF; break;
                case 3: raw18 = (data_inputs[i] >> 6) & 0x3FFFF; break;
                default: raw18 = 0;
            }
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2a8:	0009a703          	lw	a4,0(s3)
 2ac:	00092783          	lw	a5,0(s2)
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
 2b0:	4401                	li	s0,0
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2b2:	8622                	mv	a2,s0
                case 0: raw18 = data_inputs[i] & 0x3FFFF; break;
 2b4:	0145f6b3          	and	a3,a1,s4

000002b8 <.LVL48>:
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2b8:	000b0513          	mv	a0,s6

000002bc <.LBE66>:
        for (int sel = 0; sel < 4; sel++) {
 2bc:	0405                	addi	s0,s0,1

000002be <.LBB67>:
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2be:	00000097          	auipc	ra,0x0
 2c2:	000080e7          	jalr	ra # 2be <.LBB67>

000002c6 <.LBB68>:
            switch (sel) {
 2c6:	03840a63          	beq	s0,s8,2fa <.L64>

000002ca <.L56>:
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
 2ca:	408c                	lw	a1,0(s1)
            switch (sel) {
 2cc:	03940d63          	beq	s0,s9,306 <.L27>
                case 1: raw18 = (data_inputs[i] >> 2) & 0x3FFFF; break;
 2d0:	0025d693          	srli	a3,a1,0x2
 2d4:	4405                	li	s0,1

000002d6 <.LVL50>:
 2d6:	0146f6b3          	and	a3,a3,s4

000002da <.L28>:
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2da:	00492783          	lw	a5,4(s2)
 2de:	0049a703          	lw	a4,4(s3)
 2e2:	8622                	mv	a2,s0
 2e4:	000b0513          	mv	a0,s6

000002e8 <.LBE68>:
        for (int sel = 0; sel < 4; sel++) {
 2e8:	0405                	addi	s0,s0,1
 2ea:	0991                	addi	s3,s3,4
 2ec:	0911                	addi	s2,s2,4

000002ee <.LBB69>:
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 2ee:	00000097          	auipc	ra,0x0
 2f2:	000080e7          	jalr	ra # 2ee <.LBB69>

000002f6 <.LBB70>:
            switch (sel) {
 2f6:	fd841ae3          	bne	s0,s8,2ca <.L56>

000002fa <.L64>:
                case 2: raw18 = (data_inputs[i] >> 4) & 0x3FFFF; break;
 2fa:	408c                	lw	a1,0(s1)
 2fc:	0045d693          	srli	a3,a1,0x4
 300:	0146f6b3          	and	a3,a3,s4

00000304 <.LVL53>:
 304:	bfd9                	j	2da <.L28>

00000306 <.L27>:
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 306:	004a9713          	slli	a4,s5,0x4
 30a:	970a                	add	a4,a4,sp
 30c:	2ac72783          	lw	a5,684(a4)
 310:	16c72703          	lw	a4,364(a4)
                case 3: raw18 = (data_inputs[i] >> 6) & 0x3FFFF; break;
 314:	0065d693          	srli	a3,a1,0x6
            printf("0x%08x |  %d  | %6u | %11d | %d\n",
 318:	8622                	mv	a2,s0
 31a:	0146f6b3          	and	a3,a3,s4
 31e:	000b0513          	mv	a0,s6
 322:	00000097          	auipc	ra,0x0
 326:	000080e7          	jalr	ra # 322 <.L27+0x1c>

0000032a <.LBE70>:
    for (int i = 0; i < 5; i++) {
 32a:	47d2                	lw	a5,20(sp)
 32c:	0a85                	addi	s5,s5,1
 32e:	0491                	addi	s1,s1,4
 330:	07c1                	addi	a5,a5,16
 332:	ca3e                	sw	a5,20(sp)
 334:	47c2                	lw	a5,16(sp)
 336:	07c1                	addi	a5,a5,16
 338:	c83e                	sw	a5,16(sp)
 33a:	f7ba94e3          	bne	s5,s11,2a2 <.L26>

0000033e <.LBE74>:
                   data_inputs[i], sel, raw18, out_hw[i][sel], golden[i][sel]);
        }
    }

    if (all_pass_sw && all_pass_hw) {
 33e:	000b8463          	beqz	s7,346 <.L33>
 342:	47b2                	lw	a5,12(sp)
 344:	e7b9                	bnez	a5,392 <.L65>

00000346 <.L33>:
        printf("\nUNPACK_Z: All tests passed.\n");
    } else {
        printf("\nUNPACK_Z: Some tests FAILED.\n");
 346:	00000537          	lui	a0,0x0
 34a:	00050513          	mv	a0,a0
 34e:	00000097          	auipc	ra,0x0
 352:	000080e7          	jalr	ra # 34e <.L33+0x8>

00000356 <.LVL57>:
    }

    return (all_pass_sw && all_pass_hw) ? 0 : 1;
 356:	4505                	li	a0,1

00000358 <.L1>:
}
 358:	41c12083          	lw	ra,1052(sp)
 35c:	41812403          	lw	s0,1048(sp)
 360:	41412483          	lw	s1,1044(sp)
 364:	41012903          	lw	s2,1040(sp)
 368:	40c12983          	lw	s3,1036(sp)
 36c:	40812a03          	lw	s4,1032(sp)
 370:	40412a83          	lw	s5,1028(sp)

00000374 <.LVL58>:
 374:	40012b03          	lw	s6,1024(sp)
 378:	3fc12b83          	lw	s7,1020(sp)

0000037c <.LVL59>:
 37c:	3f812c03          	lw	s8,1016(sp)
 380:	3f412c83          	lw	s9,1012(sp)
 384:	3f012d03          	lw	s10,1008(sp)
 388:	3ec12d83          	lw	s11,1004(sp)
 38c:	42010113          	addi	sp,sp,1056

00000390 <.LVL60>:
 390:	8082                	ret

00000392 <.L65>:
        printf("\nUNPACK_Z: All tests passed.\n");
 392:	00000537          	lui	a0,0x0
 396:	00050513          	mv	a0,a0
 39a:	00000097          	auipc	ra,0x0
 39e:	000080e7          	jalr	ra # 39a <.L65+0x8>

000003a2 <.LVL62>:
    return (all_pass_sw && all_pass_hw) ? 0 : 1;
 3a2:	4501                	li	a0,0
 3a4:	bf55                	j	358 <.L1>

000003a6 <.L63>:
        printf("SW Cycles: %u | HW Cycles: %u\n", cycles_sw, cycles_hw);
 3a6:	4462                	lw	s0,24(sp)

000003a8 <.LVL64>:
 3a8:	00000537          	lui	a0,0x0
 3ac:	863e                	mv	a2,a5
 3ae:	85a2                	mv	a1,s0
 3b0:	00050513          	mv	a0,a0
 3b4:	893e                	mv	s2,a5
 3b6:	00000097          	auipc	ra,0x0
 3ba:	000080e7          	jalr	ra # 3b6 <.LVL64+0xe>

000003be <.LVL65>:
        printf("Speedup: %u.%02ux\n", cycles_sw / cycles_hw, ((cycles_sw * 100) / cycles_hw) % 100);
 3be:	06400613          	li	a2,100
 3c2:	02c407b3          	mul	a5,s0,a2
 3c6:	00000537          	lui	a0,0x0
 3ca:	00050513          	mv	a0,a0
 3ce:	0327d7b3          	divu	a5,a5,s2
 3d2:	032455b3          	divu	a1,s0,s2
 3d6:	02c7f633          	remu	a2,a5,a2
 3da:	00000097          	auipc	ra,0x0
 3de:	000080e7          	jalr	ra # 3da <.LVL65+0x1c>

000003e2 <.LVL66>:
 3e2:	bdbd                	j	260 <.L25>
