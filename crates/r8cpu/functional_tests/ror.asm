; ror R, S
    ld a, 0x80
    sec
    ror a, 0x01
    bcs TEST_FAIL
    cmp a, 0xC0
    bne TEST_FAIL

    clc
    ror a, 0x00
    bcs TEST_FAIL
    cmp a, 0x60     ; min shift 1
    bne TEST_FAIL

    clc
    ror a, 0x02
    cmp a, 0x18
    bne TEST_FAIL

    sec
    ror a, 0x04
    bcc TEST_FAIL
    cmp a, 0x11
    bne TEST_FAIL

; ror R1, R2
    ld g, 0x80
    ld h, 0xFF
    sec
    ror g, h
    cmp g, 0x01
    bne TEST_FAIL   ; max shift 8
    
    include lib/test.asm