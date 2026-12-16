; rol R, S
    ld a, 0x80
    sec
    rol a, 0x01
    bcc TEST_FAIL
    cmp a, 0x01
    bne TEST_FAIL
    
    rol a, 0x00
    bcs TEST_FAIL
    cmp a, 0x03     ; min shift 1
    bne TEST_FAIL

    clc
    rol a, 0x02
    cmp a, 0x0C
    bne TEST_FAIL

    sec
    rol a, 0x04
    bcs TEST_FAIL
    cmp a, 0xC8
    bne TEST_FAIL

; rol R1, R2
    ld g, 0x01
    ld h, 0xFF
    sec
    rol g, h
    cmp g, 0x80
    bne TEST_FAIL   ; max shift 8
    
    include lib/test.asm