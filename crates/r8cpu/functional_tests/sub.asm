; sub R, N
    ld a, 0x00
    bne TEST_FAIL   ; Z=1
    sec
    sub a, 0x01     ; borrow
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; and carry
    cmp a, 0xFF
    bne TEST_FAIL   ; right result
    
    sub a, 0xFF
    bne TEST_FAIL   ; sets zero
    bcc TEST_FAIL   ; no borrow

    ld b, 0x01
    clc
    sub b, 0x00
    cmp b, 0x00     ; borrow included in sub
    bne TEST_FAIL

; sub R1, R2
    ld a, 0x00
    bne TEST_FAIL   ; Z=1
    ld b, 0x01
    sec
    sub a, b
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; and carry
    cmp a, 0xFF
    bne TEST_FAIL   ; right result

    ld b, 0xFF
    sub a, b
    bne TEST_FAIL   ; sets zero
    bcc TEST_FAIL   ; and carry

    ld b, 0x00
    clc
    sub b, b
    cmp b, 0xFF     ; borrow included in sub
    bne TEST_FAIL

; sub RR, NN
    ld ab, 0x0000
    bne TEST_FAIL   ; Z=1
    sec
    sub ab, 0x0001
    beq TEST_FAIL   ; clears zero flag
    bcs TEST_FAIL   ; and carry
    cmp ab, 0xFFFF
    bne TEST_FAIL   ; right result
    
    sub ab, 0xFFFF
    bne TEST_FAIL   ; sets zero
    bcc TEST_FAIL   ; no borrow

    ld cd, 0x0000
    clc
    sub cd, 0x0000
    cmp cd, 0xFFFF  ; borrow included in sub
    bne TEST_FAIL
    
    include lib/test.asm