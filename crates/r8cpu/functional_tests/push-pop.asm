    ld sp, 0xBFFF
    ld a, 0x01
    push a          ; [0x01]
    pop b           ; []
    cmp b, 0x01
    bne TEST_FAIL

    inc b
    push b          ; [0x02]
    push a          ; [0x02, 0x01]
    pop c           ; [0x02]
    cmp c, 0x01
    bne TEST_FAIL
    pop d           ; []
    cmp d, 0x02
    bne TEST_FAIL

    inc d
    push d          ; [0x03]
    push c          ; [0x03, 0x01]
    pop e           ; [0x03]
    cmp e, 0x01
    bne TEST_FAIL
    push b          ; [0x03, 0x02]
    
    pop gh          ; []
    cmp gh, 0x0203
    bne TEST_FAIL

    push gh         ; [0x03, 0x02]
    ld a, (sp+0x01)
    cmp a, 0x02
    bne TEST_FAIL
    ld b, (sp+0x02)
    cmp b, 0x03
    bne TEST_FAIL

    clc             ; C=0
    cli             ; I=0
    ld a, 0x00      ; Z=1, N=0, V=0
    push ps         ; [0x02]
    pop b
    cmp b, 0x02
    bne TEST_FAIL

    inc a           ; A=1
    ld b, 0x01
    push b          ; [0x01]
    pop ps          ; N=0, V=0, I=0, Z=0, C=1
    bmi TEST_FAIL
    trapv
    beq TEST_FAIL
    bcc TEST_FAIL
    
    include lib/test.asm