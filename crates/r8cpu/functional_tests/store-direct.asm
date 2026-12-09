    ld a, 0xFF
    ld TESTDATA, a
    ld cd, TESTDATA
    ld b, (cd)
    cmp b, a
    bne TEST_FAIL

    ld b, 0xFE
    ld TESTDATA, b
    ld cd, TESTDATA
    ld a, (cd)
    cmp a, b
    bne TEST_FAIL

    ld c, 0xFD
    ld TESTDATA, c
    ld ef, TESTDATA
    ld a, (ef)
    cmp a, c
    bne TEST_FAIL

    ld d, 0xFC
    ld TESTDATA, d
    ld ef, TESTDATA
    ld a, (ef)
    cmp a, d
    bne TEST_FAIL

    ld e, 0xFB
    ld TESTDATA, e
    ld cd, TESTDATA
    ld a, (cd)
    cmp a, e
    bne TEST_FAIL

    ld f, 0xFA
    ld TESTDATA, f
    ld cd, TESTDATA
    ld a, (cd)
    cmp a, f
    bne TEST_FAIL

    ld g, 0xF9
    ld TESTDATA, g
    ld cd, TESTDATA
    ld a, (cd)
    cmp a, g
    bne TEST_FAIL

    ld h, 0xF8
    ld TESTDATA, h
    ld cd, TESTDATA
    ld a, (cd)
    cmp a, h
    bne TEST_FAIL

    include lib/test.asm
    
TESTDATA:
    data 0x00
