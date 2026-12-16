    sec
    bcc TEST_FAIL
    
    clc
    bcs TEST_FAIL

    ld a, 0x00
    bne TEST_FAIL

    ld b, 0x01
    beq TEST_FAIL

    ld c, 0x7F
    bpl OK1
    bra TEST_FAIL
OK1:
    ld c, 0x80
    bpl TEST_FAIL

    ld d, 0xFF
    bmi OK2
    bra TEST_FAIL
OK2:
    ld d, 0x7F
    bmi TEST_FAIL

    sei
    push ps
    pop a
    test a, 0x04
    beq TEST_FAIL

    cli
    push ps
    pop a
    test a, 0x04
    bne TEST_FAIL

    include lib/test.asm
