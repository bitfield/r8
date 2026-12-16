; lsr R, S
    ld a, 0x80
    lsr a, 0x01
    cmp a, 0x40
    bne TEST_FAIL

    lsr a, 0x00
    cmp a, 0x20     ; min shift 1
    bne TEST_FAIL

    lsr a, 0x02
    cmp a, 0x08
    bne TEST_FAIL

    clc
    lsr a, 0x04
    bne TEST_FAIL
    bcc TEST_FAIL

; lsr R1, R2
    ld g, 0x80
    ld h, 0xFF
    lsr g, h
    bne TEST_FAIL   ; max shift 8
    
    include lib/test.asm