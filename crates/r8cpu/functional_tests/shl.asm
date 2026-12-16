; shl R, S
    ld a, 0x01
    shl a, 0x01
    cmp a, 0x02
    bne TEST_FAIL

    shl a, 0x00
    cmp a, 0x04     ; min shift 1
    bne TEST_FAIL

    shl a, 0x02
    cmp a, 0x10
    bne TEST_FAIL

    clc
    shl a, 0x04
    bne TEST_FAIL
    bcc TEST_FAIL

; shl R1, R2
    ld g, 0x01
    ld h, 0xFF
    shl g, h
    bne TEST_FAIL   ; max shift 8
    
    include lib/test.asm