#include <stdint.h>
#include <stdio.h>

int main(void) {
    register uint32_t vl asm("a0") = 0;

    /*
     * vsetivli a0, 4, e64, m1, ta, ma
     * Encoding: 0xCD827557
     */
    asm volatile (
        ".word 0xCD827557"
        : "+r"(vl)
        :
        : "memory"
    );

    printf("VSETIVLI returned VL = %u\n", vl);

    if (vl == 4) {
        printf("VECTOR CONFIG TEST PASSED\n");
    } else {
        printf("VECTOR CONFIG TEST FAILED: expected 4, got %u\n", vl);
    }

    return 0;
}
