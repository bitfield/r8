    ld a, 0xFF
    test a, 0x80
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x40
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x20
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x10
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x08
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x04
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x02
    beq TEST_FAIL

    ld a, 0xFF
    test a, 0x01
    beq TEST_FAIL

    ld a, 0xFF
    ld b, 0x00
    test a, b
    bne TEST_FAIL
    
    include lib/test.asm