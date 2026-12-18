    ld cd, 0x011F
    ld 0x0000, d
    ld 0x0001, c    ; vector 0x00 (ILLEGAL) = HANDLER
    ld 0x0004, d
    ld 0x0005, c    ; vector 0x02 (PANIC) = HANDLER
    ld a, 0xFF

; illegal instruction (`add ???, ???`)
    data 0x5F, 0xFF
    cmp a, 0xFE
    bne TEST_FAIL

; manual trap
    trap 0x02
    cmp a, 0xFD
    bne TEST_FAIL
    bra TEST_PASS
    
HANDLER:
    dec a
    rti

    include lib/test.asm