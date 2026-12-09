    ld a, 0xFF
    ld cd, TESTDATA
    ld (cd), a
    ld b, (cd)
    cmp b, a
    bne TEST_FAIL
    
    ld b, 0xFE
    ld cd, TESTDATA
    ld (cd), b
    ld a, (cd)
    cmp a, b
    bne TEST_FAIL
    
    ld c, 0xFD
    ld ef, TESTDATA
    ld (ef), c
    ld a, (ef)
    cmp a, c
    bne TEST_FAIL
    
    ld d, 0xFC
    ld ef, TESTDATA
    ld (ef), d
    ld a, (ef)
    cmp a, d
    bne TEST_FAIL
    
    ld e, 0xFB
    ld cd, TESTDATA
    ld (cd), e
    ld a, (cd)
    cmp a, e
    bne TEST_FAIL
    
    ld f, 0xFA
    ld cd, TESTDATA
    ld (cd), f
    ld a, (cd)
    cmp a, f
    bne TEST_FAIL
    
    ld g, 0xF9
    ld cd, TESTDATA
    ld (cd), g
    ld a, (cd)
    cmp a, g
    bne TEST_FAIL
    
    ld h, 0xF8
    ld ef, sp
    ld sp, TESTDATA
    ld (sp), h
    ld a, (sp)
    cmp a, h
    bne TEST_FAIL
    ld sp, ef
    
    include lib/test.asm

TESTDATA:
    data 0x00