    ld a, 0xC0
    xor a, 0x80
    cmp a, 0x40
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x40
    cmp a, 0xC0
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x20
    cmp a, 0xA0
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x10
    cmp a, 0x90
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x08
    cmp a, 0x88
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x04
    cmp a, 0x84
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x02
    cmp a, 0x82
    bne TEST_FAIL

    ld a, 0x80
    xor a, 0x01
    cmp a, 0x81
    bne TEST_FAIL

    ld a, 0x80
    ld b, 0x81
    xor a, b
    cmp a, 0x01
    bne TEST_FAIL
    
    include lib/test.asm