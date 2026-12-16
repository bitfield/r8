; asr R, S
    ld a, 0x80
    asr a, 0x01
    cmp a, 0xC0
    bne TEST_FAIL

    asr a, 0x00
    cmp a, 0xE0     ; min shift 1
    bne TEST_FAIL

    asr a, 0x02
    cmp a, 0xF8
    bne TEST_FAIL

    clc
    asr a, 0x04
    cmp a, 0xFF
    bne TEST_FAIL
    bcc TEST_FAIL

; asr R1, R2
    ld g, 0x80
    ld h, 0xFF
    asr g, h
    cmp g, 0xFF
    bne TEST_FAIL   ; max shift 8
    
    include lib/test.asm