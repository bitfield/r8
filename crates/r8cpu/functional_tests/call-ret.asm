    ld sp, 0xBFFF
    clc
    call SUBR
    bcc TEST_FAIL
    bra TEST_PASS
    
SUBR:
    ld a, (sp+0x01)
    cmp a, 0x07
    bne TEST_FAIL
    ld b, (sp+0x02)
    cmp b, 0x01
    bne TEST_FAIL
    sec
    ret

    include lib/test.asm