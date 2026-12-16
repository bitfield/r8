    ld a, 0xFF
    and a, 0x80
    cmp a, 0x80
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x40
    cmp a, 0x40
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x20
    cmp a, 0x20
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x10
    cmp a, 0x10
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x08
    cmp a, 0x08
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x04
    cmp a, 0x04
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x02
    cmp a, 0x02
    bne TEST_FAIL

    ld a, 0xFF
    and a, 0x01
    cmp a, 0x01
    bne TEST_FAIL

    ld a, 0xFF
    ld b, 0x00
    and a, b
    cmp a, 0x00
    bne TEST_FAIL
    
    include lib/test.asm