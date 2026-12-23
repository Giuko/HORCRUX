
/home/thesis/giuseppe.maganuco/HORCRUX/hw/vendor/x-heep/sw/build/CMakeFiles/main.elf.dir//home/thesis/giuseppe.maganuco/HORCRUX/sw/applications/tests/vector-config/main.c.obj:     file format elf32-littleriscv


Disassembly of section .text.startup.main:

00000000 <main>:
#include <stdint.h>
#include <stdio.h>

int main(void) {
   0:	1141                	addi	sp,sp,-16
   2:	c606                	sw	ra,12(sp)
   4:	c422                	sw	s0,8(sp)
    register uint32_t vl asm("a0") = 0;
   6:	4501                	li	a0,0
   8:	cd827557          	.word	0xcd827557
        : "+r"(vl)
        :
        : "memory"
    );

    printf("VSETIVLI returned VL = %u\n", vl);
   c:	842a                	mv	s0,a0
   e:	00000537          	lui	a0,0x0
  12:	85a2                	mv	a1,s0
  14:	00050513          	mv	a0,a0
  18:	00000097          	auipc	ra,0x0
  1c:	000080e7          	jalr	ra # 18 <main+0x18>

00000020 <.LVL0>:

    if (vl == 4) {
  20:	4791                	li	a5,4
  22:	02f40063          	beq	s0,a5,42 <.L6>
        printf("VECTOR CONFIG TEST PASSED\n");
    } else {
        printf("VECTOR CONFIG TEST FAILED: expected 4, got %u\n", vl);
  26:	00000537          	lui	a0,0x0
  2a:	85a2                	mv	a1,s0
  2c:	00050513          	mv	a0,a0
  30:	00000097          	auipc	ra,0x0
  34:	000080e7          	jalr	ra # 30 <.LVL0+0x10>

00000038 <.L3>:
    }

    return 0;
}
  38:	40b2                	lw	ra,12(sp)
  3a:	4422                	lw	s0,8(sp)
  3c:	4501                	li	a0,0
  3e:	0141                	addi	sp,sp,16
  40:	8082                	ret

00000042 <.L6>:
        printf("VECTOR CONFIG TEST PASSED\n");
  42:	00000537          	lui	a0,0x0
  46:	00050513          	mv	a0,a0
  4a:	00000097          	auipc	ra,0x0
  4e:	000080e7          	jalr	ra # 4a <.L6+0x8>

00000052 <.LVL2>:
  52:	b7dd                	j	38 <.L3>
