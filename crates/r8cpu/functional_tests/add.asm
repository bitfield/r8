; add R, N
    ld a, 0x00
    bne TEST_FAIL   ; Z=1
    clc
    add a, 0x01
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; no carry
    cmp a, 0x01
    bne TEST_FAIL   ; right result
    
    add a, 0xFE
    bne TEST_FAIL   ; wraparound sets zero
    bcc TEST_FAIL   ; and carry

    ld b, 0x00
    add b, 0x00
    cmp b, 0x01     ; carry included in add
    bne TEST_FAIL

; add R1, R2
    ld a, 0x00
    bne TEST_FAIL   ; Z=1
    ld b, 0x01
    clc
    add a, b
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; no carry
    cmp a, 0x01
    bne TEST_FAIL   ; right result

    ld b, 0xFE
    add a, b
    bne TEST_FAIL   ; wraparound sets zero
    bcc TEST_FAIL   ; and carry

    ld b, 0x00
    add b, b
    cmp b, 0x01     ; carry included in add
    bne TEST_FAIL

; add RR, NN
    ld ab, 0x0000
    bne TEST_FAIL   ; Z=1
    clc
    add ab, 0x0001
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; no carry
    cmp ab, 0x0001
    bne TEST_FAIL   ; right result
    
    add ab, 0xFFFE
    bne TEST_FAIL   ; wraparound sets zero
    bcc TEST_FAIL   ; and carry

    ld cd, 0x0000
    add cd, 0x0000
    cmp cd, 0x0001     ; carry included in add
    bne TEST_FAIL
    
    include lib/test.asm