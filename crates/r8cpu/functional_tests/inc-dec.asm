    ld a, 0x00
    inc a
    cmp a, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec a
    beq 0x03
    jmp TEST_FAIL
    dec a
    cmp a, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld b, 0x00
    inc b
    cmp b, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec b
    beq 0x03
    jmp TEST_FAIL
    dec b
    cmp b, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld c, 0x00
    inc c
    cmp c, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec c
    beq 0x03
    jmp TEST_FAIL
    dec c
    cmp c, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld d, 0x00
    inc d
    cmp d, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec d
    beq 0x03
    jmp TEST_FAIL
    dec d
    cmp d, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld e, 0x00
    inc e
    cmp e, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec e
    beq 0x03
    jmp TEST_FAIL
    dec e
    cmp e, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld f, 0x00
    inc f
    cmp f, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec f
    beq 0x03
    jmp TEST_FAIL
    dec f
    cmp f, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld g, 0x00
    inc g
    cmp g, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec g
    beq 0x03
    jmp TEST_FAIL
    dec g
    cmp g, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld h, 0x00
    inc h
    cmp h, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec h
    beq 0x03
    jmp TEST_FAIL
    dec h
    cmp h, 0xFF
    beq 0x03
    jmp TEST_FAIL

    ld ab, 0x0000
    inc ab
    cmp ab, 0x0001
    beq 0x03
    jmp TEST_FAIL
    dec ab
    beq 0x03
    jmp TEST_FAIL
    dec ab
    cmp ab, 0xFFFF
    beq 0x03
    jmp TEST_FAIL

    ld cd, 0x0000
    inc cd
    cmp cd, 0x0001
    beq 0x03
    jmp TEST_FAIL
    dec cd
    beq 0x03
    jmp TEST_FAIL
    dec cd
    cmp cd, 0xFFFF
    beq 0x03
    jmp TEST_FAIL

    ld ef, 0x0000
    inc ef
    cmp ef, 0x0001
    beq 0x03
    jmp TEST_FAIL
    dec ef
    beq 0x03
    jmp TEST_FAIL
    dec ef
    cmp ef, 0xFFFF
    beq 0x03
    jmp TEST_FAIL

    ld gh, 0x0000
    inc gh
    cmp gh, 0x0001
    beq 0x03
    jmp TEST_FAIL
    dec gh
    beq 0x03
    jmp TEST_FAIL
    dec gh
    cmp gh, 0xFFFF
    beq 0x03
    jmp TEST_FAIL

    ld gh, sp
    ld sp, 0x0000
    inc sp
    cmp sp, 0x0001
    beq 0x03
    jmp TEST_FAIL
    ld sp, gh

    ld ab, TESTDATA
    inc (ab)
    ld c, (ab)
    cmp c, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec (ab)
    ld c, (ab)
    cmp c, 0x00
    beq 0x03
    jmp TEST_FAIL    

    inc (TESTDATA)
    ld c, (ab)
    cmp c, 0x01
    beq 0x03
    jmp TEST_FAIL
    dec (TESTDATA)
    ld c, (ab)
    cmp c, 0x00
    beq 0x03
    jmp TEST_FAIL
    
    include lib/test.asm

TESTDATA:
    data 0x00