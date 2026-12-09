    ld cd, TESTDATA
    ld (cd), 0xFF
    ld a, 0x00
    ld a, (cd)
    cmp a, 0xFF
    bne TEST_FAIL
    
    include lib/test.asm

TESTDATA:
    data 0x00