    ld cd, TESTDATA
    ld a, 0x00
    ld a, (cd+0x01)
    cmp a, 0xFF
    bne TEST_FAIL

    include lib/test.asm
    
TESTDATA:
    data 0x00, 0xFF