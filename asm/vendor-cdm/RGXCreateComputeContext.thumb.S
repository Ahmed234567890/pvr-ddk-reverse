# thumb=True start=0x3674c size=20
    3674c: 80b5             push     {r7, lr}
    3674e: 6f46             mov      r7, sp
    36750: 82b0             sub      sp, #8  ; vsnprintf@LIBC+0x8
    36752: 0092             str      r2, [sp]
    36754: 0022             movs     r2, #0  ; vsnprintf@LIBC
    36756: 0023             movs     r3, #0  ; vsnprintf@LIBC
    36758: 00f002f8         bl       #0x36760  ; RGXCreateComputeContextCCB
    3675c: 02b0             add      sp, #8  ; vsnprintf@LIBC+0x8
    3675e: 80bd             pop      {r7, pc}
