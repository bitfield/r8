    ld a, 0xFF
    ld cd, TESTDATA
    ld (cd+0x01), a
    ld b, (cd+0x01)
    cmp b, a
    bne TEST_FAIL

    ld b, 0xFE
    ld cd, TESTDATA
    ld (cd+0x01), b
    ld a, (cd+0x01)
    cmp a, b
    bne TEST_FAIL

    ld c, 0xFD
    ld ef, TESTDATA
    ld (ef+0x01), c
    ld a, (ef+0x01)
    cmp a, c
    bne TEST_FAIL

    ld d, 0xFC
    ld ef, TESTDATA
    ld (ef+0x01), d
    ld a, (ef+0x01)
    cmp a, d
    bne TEST_FAIL

    ld e, 0xFB
    ld cd, TESTDATA
    ld (cd+0x01), e
    ld a, (cd+0x01)
    cmp a, e
    bne TEST_FAIL

    ld f, 0xFA
    ld cd, TESTDATA
    ld (cd+0x01), f
    ld a, (cd+0x01)
    cmp a, f
    bne TEST_FAIL

    ld g, 0xF9
    ld cd, TESTDATA
    ld (cd+0x01), g
    ld a, (cd+0x01)
    cmp a, g
    bne TEST_FAIL

    ld h, 0xF8
    ld ef, sp
    ld sp, TESTDATA
    ld (sp+0x01), h
    ld a, (sp+0x01)
    cmp a, h
    bne TEST_FAIL
    ld sp, ef
    
    include lib/test.asm

TESTDATA:
    data 0x00, 0x00