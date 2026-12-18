; carry
    sec             ; C=1
    bcc TEST_FAIL
    clc             ; C=0
    bcs TEST_FAIL

; zero
    ld a, 0x00      ; Z=1
    bne TEST_FAIL

    ld b, 0x01      ; Z=0
    beq TEST_FAIL

; negative
    ld c, 0x7F      ; N=0
    bpl OK1
    bra TEST_FAIL
OK1:
    ld c, 0x80      ; N=1
    bpl TEST_FAIL

    ld d, 0xFF      ; N=1
    bmi OK2
    bra TEST_FAIL
OK2:
    ld d, 0x7F      ; N=0
    bmi TEST_FAIL

; interrupt disable
    sei             ; I=1
    push ps
    pop a
    test a, 0x04
    beq TEST_FAIL

    cli             ; I=0
    push ps
    pop a
    test a, 0x04
    bne TEST_FAIL

; overflow
    ld a, 0x7F
    clc
    add a, 0x01     ; V=1
    push ps         ; [0x40]
    pop a
    test a, 0x40
    beq TEST_FAIL

    add a, 0x01     ; V=0
    ld a, 0x80
    clc
    sub a, 0x7F     ; V=1
    push ps         ; [0x40]
    pop a
    test a, 0x40
    beq TEST_FAIL

    add a, 0x01     ; V=0
    
    include lib/test.asm
