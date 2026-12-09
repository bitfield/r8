    ld a, 0x00
    ld b, 0xFF
    ld a, b
    cmp a, 0xFF
    bne TEST_FAIL

    ld a, 0x00
    ld c, 0xFF
    ld a, c
    cmp a, 0xFF
    bne TEST_FAIL
    
    ld a, 0x00
    ld d, 0xFF
    ld a, d
    cmp a, 0xFF
    bne TEST_FAIL
    
    ld a, 0x00
    ld e, 0xFF
    ld a, e
    cmp a, 0xFF
    bne TEST_FAIL
    
    ld a, 0x00
    ld f, 0xFF
    ld a, f
    cmp a, 0xFF
    bne TEST_FAIL
    
    ld a, 0x00
    ld g, 0xFF
    ld a, g
    cmp a, 0xFF
    bne TEST_FAIL
    
    ld a, 0x00
    ld h, 0xFF
    ld a, h
    cmp a, 0xFF
    bne TEST_FAIL

    ld cd, 0x0000
    ld ab, 0xABCD
    ld cd, ab
    cmp cd, 0xABCD
    bne TEST_FAIL

    ld ef, 0x0000
    ld ab, 0xABCD
    ld ef, ab
    cmp ef, 0xABCD
    bne TEST_FAIL

    ld gh, 0x0000
    ld ab, 0xABCD
    ld gh, ab
    cmp gh, 0xABCD
    bne TEST_FAIL

    ld gh, sp
    ld sp, 0x0000
    ld ab, 0xABCD
    ld sp, ab
    cmp sp, 0xABCD
    bne TEST_FAIL
    ld sp, gh
    
    include lib/test.asm
