    ld ab, TESTDATA
    
    ld c, 0x00
    ld c, (ab)
    cmp c, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld d, 0x00
    ld d, (ab)
    cmp d, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld e, 0x00
    ld e, (ab)
    cmp e, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld f, 0x00
    ld f, (ab)
    cmp f, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld g, 0x00
    ld g, (ab)
    cmp g, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld h, 0x00
    ld h, (ab)
    cmp h, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld cd, TESTDATA
    
    ld a, 0x00
    ld a, (cd)
    cmp a, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld b, 0x00
    ld b, (cd)
    cmp b, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld e, 0x00
    ld e, (cd)
    cmp e, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld f, 0x00
    ld f, (cd)
    cmp f, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld g, 0x00
    ld g, (cd)
    cmp g, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld h, 0x00
    ld h, (cd)
    cmp h, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld ef, TESTDATA
    
    ld a, 0x00
    ld a, (ef)
    cmp a, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld b, 0x00
    ld b, (ef)
    cmp b, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld c, 0x00
    ld c, (ef)
    cmp c, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld d, 0x00
    ld d, (ef)
    cmp d, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld g, 0x00
    ld g, (ef)
    cmp g, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld h, 0x00
    ld h, (ef)
    cmp h, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld gh, TESTDATA
    
    ld a, 0x00
    ld a, (gh)
    cmp a, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld b, 0x00
    ld b, (gh)
    cmp b, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld c, 0x00
    ld c, (gh)
    cmp c, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld d, 0x00
    ld d, (gh)
    cmp d, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld e, 0x00
    ld e, (gh)
    cmp e, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld f, 0x00
    ld f, (gh)
    cmp f, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld gh, sp
    ld sp, TESTDATA
    ld a, 0x00
    ld a, (sp)
    cmp a, 0xFF
    beq 0x03
    jmp TEST_FAIL
    ld sp, gh
    
    include lib/test.asm

TESTDATA:
    data 0xFF
