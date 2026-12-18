    ld cd, TEST_FAIL
    ld 0x0002, d
    ld 0x0003, c    ; vector 0x01 (OVERFLOW) = TEST_FAIL

    ld a, 0x7E
    clc
    add a, 0x01     ; V=0
    trapv           ; should not trap
    ld cd, TEST_PASS
    ld 0x0002, d
    ld 0x0003, c    ; vector 0x01 (OVERFLOW) = TEST_PASS
    
    add a, 0x01     ; V=1
    trapv           ; should trap
    bra TEST_FAIL
    
    include lib/test.asm