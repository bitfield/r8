    cpuid 0x00      ; get highest supported query number
    cmp a, 0x04
    bcc TEST_FAIL   ; assert A >= 0x04

    cpuid 0x01      ; vendor ID string
    
    cmp ab, 0x5353  ; 'SS'
    bne TEST_FAIL
    cmp cd, 0x5469  ; 'Ti'
    bne TEST_FAIL
    cmp ef, 0x2020  ; '  '
    bne TEST_FAIL
    cmp gh, 0x2020   ; '  '
    bne TEST_FAIL

    cpuid 0x02      ; family / model / revision
    cmp a, 0x01     ; R8 family
    bne TEST_FAIL

    include lib/test.asm