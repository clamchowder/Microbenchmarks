.text

.global clktest
.global addtest
.global eortest
.global maddaddtest
.global cmptest
.global addmultest
.global addmul21test
.global mixaddjmp21test
.global mul32test
.global mul64test
.global latmul64test
.global noptest
.global fusejmptest
.global jmptest
.global mixmuljmptest
.global mixmuljmptest21
.global mixaddjmptest
.global rortest
.global mixmulrortest

.global _clktest
.global _addtest
.global _eortest
.global _maddaddtest
.global _cmptest
.global _addmultest
.global _addmul21test
.global _mixaddjmp21test
.global _mul32test
.global _mul64test
.global _latmul64test
.global _noptest
.global _fusejmptest
.global _jmptest
.global _mixmuljmptest
.global _mixmuljmptest21
.global _mixaddjmptest
.global _rortest
.global _mixmulrortest

.global vecadd128test
.global latvecadd128test
.global vecmul128test
.global latvecmul128test
.global mixvecaddmul128test
.global faddtest
.global latfaddtest
.global latfmultest
.global latvecfadd128test
.global latvecfmul128test
.global vecfadd128test
.global vecfmul128test
.global mixvecfaddfmul128test
.global mixaddvecadd128test
.global mix3to1addvecadd128test
.global mix1to1addvecadd128test
.global mixmulvecmultest
.global mixvecmulfmultest
.global mixvecaddfaddtest
.global mixjmpvecaddtest
.global mixjmpvecmultest
.global vecfma128test
.global latvecfma128test
.global scalarfmatest
.global latscalarfmatest
.global aesetest
.global mixaesevecadd128test
.global pmulltest
.global mixpmulladd128test

.global _vecadd128test
.global _latvecadd128test
.global _vecmul128test
.global _latvecmul128test
.global _mixvecaddmul128test
.global _faddtest
.global _latfaddtest
.global _latfmultest
.global _latvecfadd128test
.global _latvecfmul128test
.global _vecfadd128test
.global _vecfmul128test
.global _mixvecfaddfmul128test
.global _mixaddvecadd128test
.global _mix3to1addvecadd128test
.global _mix1to1addvecadd128test
.global _mixmulvecmultest
.global _mixvecmulfmultest
.global _mixvecaddfaddtest
.global _mixjmpvecaddtest
.global _mixjmpvecmultest
.global _vecfma128test
.global _latvecfma128test
.global _scalarfmatest
.global _latscalarfmatest

.global mixvecfaddfma128test
.global mixvecfmulfma128test
.global loadtest
.global mixloadstoretest
.global mix21loadstoretest
.global vecloadtest
.global vecstoretest

.global _mixvecfaddfma128test
.global _mixvecfmulfma128test
.global _loadtest
.global _mixloadstoretest
.global _mix21loadstoretest
.global _vecloadtest
.global _vecstoretest

//renamer tests
.global indepmovtest
.global depmovtest
.global xorzerotest
.global movzerotest
.global subzerotest
.global addimmtest
.global addimmtest4
.global memrenametest

.global _indepmovtest
.global _depmovtest
.global _xorzerotest
.global _movzerotest
.global _subzerotest
.global _aesetest
.global _mixaesevecadd128test
.global _pmulltest
.global _mixpmulladd128test

// funny sve things
.global whilelotest
.global whileloaddtest

.balign 4

/* x0 = arg = iteration count. all iteration counts must be divisible by 10 */
_clktest:
clktest:
  sub sp, sp, #0x30
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  mov x15, 1
  mov x14, 20
  eor x13, x13, x13
clktest_loop:
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  add x13, x13, x15
  sub x0, x0, x14
  cbnz x0, clktest_loop
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x30
  ret

_noptest:
noptest:
  sub sp, sp, #0x30
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  mov x15, 1
  mov x14, 30
  eor x13, x13, x13
noptest_loop:
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop

  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop

  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  nop
  sub x0, x0, x14
  cbnz x0, noptest_loop
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x30
  ret

_addtest:
addtest:
  sub sp, sp, #0x70
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  stp x6, x7, [sp, #0x50]
  mov x15, 1
  mov x14, 72
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
addtest_loop:
.rept 3
  add x13, x13, x13
  add x13, x13, x13
  add x13, x13, x13
  add x12, x12, x12
  add x12, x12, x12
  add x12, x12, x12
  add x11, x11, x11
  add x11, x11, x11
  add x11, x11, x11
  add x10, x10, x10
  add x10, x10, x10
  add x10, x10, x10
  add x9, x9, x9
  add x9, x9, x9
  add x9, x9, x9
  add x8, x8, x8
  add x8, x8, x8
  add x8, x8, x8
  add x7, x7, x7
  add x7, x7, x7
  add x7, x7, x7
  add x6, x6, x6
  add x6, x6, x6
  add x6, x6, x6
.endr

  subs x0, x0, x14
  b.gt addtest_loop
  ldp x6, x7, [sp, #0x50]
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x70
  ret 

_maddaddtest:
maddaddtest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 20
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  mov x10, 2
  eor x9, x9, x9
  mov x8, 3
maddaddtest_loop:
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  madd x10, x8, x0, x15
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  madd x10, x8, x0, x15 
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  madd x10, x8, x0, x15  
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  madd x10, x8, x0, x15  
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  madd x10, x8, x0, x15  
  sub x0, x0, x14
  cbnz x0, maddaddtest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret 

_eortest:
eortest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 30
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
eortest_loop:
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  eor x13, x13, x15
  eor x12, x12, x15
  eor x11, x11, x15
  eor x10, x10, x15
  eor x9, x9, x15
  sub x0, x0, x14
  cbnz x0, eortest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_cmptest:
cmptest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 30
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
cmptest_loop:
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  cmp x13, x13
  cmp x12, x12
  cmp x11, x11
  cmp x10, x10
  cmp x9, x9 
  sub x0, x0, x14
  cbnz x0, cmptest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret 

_addmultest:
addmultest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 20
  mov x13, 2
  eor x12, x12, x12
  mov x11, 2
  eor x10, x10, x10
  mov x9, 2
  mov x8, 2
addmultest_loop:
  mul w13, w13, w15
  add x12, x12, x15
  mul w11, w11, w15
  add x10, x10, x15
  mul w9, w9, w15
  add x12, x12, x15
  mul w8, w8, w15
  add x10, x10, x15
  mul w13, w13, w15
  add x12, x12, x15
  mul w11, w11, w15
  add x10, x10, x15
  mul w9, w9, w15
  add x12, x12, x15
  mul w8, w8, w15
  add x10, x10, x15
  mul w13, w13, w15
  add x12, x12, x15
  mul w11, w11, w15
  add x10, x10, x15
  sub x0, x0, x14
  cbnz x0, addmultest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_addmul21test:
addmul21test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 24
  mov x13, 2
  eor x12, x12, x12
  mov x11, 2
  eor x10, x10, x10
  mov x9, 2
  mov x8, 2
addmul21test_loop:
  mul w13, w13, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w11, w11, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w9, w9, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w8, w8, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w13, w13, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w11, w11, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w9, w9, w15
  add x12, x12, x15
  add x10, x10, x15
  mul w8, w8, w15
  add x12, x12, x15
  add x10, x10, x15
  sub x0, x0, x14
  cmp x0, 0
  b.gt addmul21test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret 

_mul32test:
mul32test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 20
  mov x13, x15
  mov x12, x15
  mov x11, x15
  mov x10, x15
  mov x9, x15
  mov x8, x15
mul32test_loop:
  mul w13, w13, w15
  mul w12, w12, w15
  mul w11, w11, w15
  mul w10, w10, w15
  mul w9, w9, w15
  mul w8, w8, w15
  mul w13, w13, w15
  mul w12, w12, w15
  mul w11, w11, w15
  mul w10, w10, w15
  mul w9, w9, w15
  mul w8, w8, w15
  mul w13, w13, w15
  mul w12, w12, w15
  mul w11, w11, w15
  mul w10, w10, w15
  mul w9, w9, w15
  mul w8, w8, w15
  mul w13, w13, w15
  mul w12, w12, w15
  sub x0, x0, x14
  cbnz x0, mul32test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mul64test:
mul64test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 20
  mov x13, x15
  mov x12, x15
  mov x11, x15
  mov x10, x15
  mov x9, x15
  mov x8, x15
mul64test_loop:
  mul x13, x13, x15
  mul x12, x12, x15
  mul x11, x11, x15
  mul x10, x10, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x13, x13, x15
  mul x12, x12, x15
  mul x11, x11, x15
  mul x10, x10, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x13, x13, x15
  mul x12, x12, x15
  mul x11, x11, x15
  mul x10, x10, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x13, x13, x15
  mul x12, x12, x15
  sub x0, x0, x14
  cbnz x0, mul64test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_latmul64test:
latmul64test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 20
  mov x13, x15
latmul64test_loop:
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  mul x13, x13, x13
  sub x0, x0, x14
  cbnz x0, latmul64test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

/* needs an additional parameter passed in x1 - ptr to array of 4 floats */
_vecadd128test:
vecadd128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
vecadd128test_loop:
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  add v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  add v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  add v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, vecadd128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latvecadd128test:
latvecadd128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latvecadd128test_loop:
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  add v16.4s, v16.4s, v16.4s
  sub x0, x0, x14
  cbnz x0, latvecadd128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_faddtest:
faddtest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 16
  ldr s16, [x1]
  ldr s17, [x1, #0x4]
  ldr s18, [x1, #0x8]
  ldr s19, [x1, #0xC]
  ldr s20, [x1]
  ldr s21, [x1, #0x4]
faddtest_loop:
  fadd s16, s16, s16
  fadd s17, s17, s17
  fadd s18, s18, s18
  fadd s19, s19, s19
  fadd s20, s20, s20
  fadd s21, s21, s21
  fadd s22, s22, s22
  fadd s23, s23, s23
  fadd s24, s24, s24
  fadd s25, s25, s25
  fadd s26, s26, s26
  fadd s27, s27, s27
  fadd s28, s28, s28
  fadd s29, s29, s29
  fadd s30, s30, s30
  fadd s31, s31, s31
  subs x0, x0, x14
  b.gt faddtest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latfaddtest:
latfaddtest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr s16, [x1]
latfaddtest_loop:
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  fadd s16, s16, s16
  sub x0, x0, x14
  cbnz x0, latfaddtest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latfmultest:
latfmultest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr s16, [x1]
latfmultest_loop:
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  fmul s16, s16, s16
  sub x0, x0, x14
  cbnz x0, latfmultest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latvecmul128test:
latvecmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latvecmul128test_loop:
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  mul v16.4s, v16.4s, v16.4s
  sub x0, x0, x14
  cbnz x0, latvecmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecmul128test:
vecmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
vecmul128test_loop:
  mul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  mul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  mul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  mul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  mul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  mul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  mul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, vecmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_scalarfmatest:
scalarfmatest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
  ldr q24, [x1]
  ldr q25, [x1]
scalarfmatest_loop:
  fmadd s16, s16, s16, s16
  fmadd s17, s17, s17, s17
  fmadd s18, s18, s18, s18
  fmadd s19, s19, s19, s19
  fmadd s20, s20, s20, s20
  fmadd s21, s21, s21, s21
  fmadd s22, s22, s22, s22
  fmadd s23, s23, s23, s23
  fmadd s24, s24, s24, s24
  fmadd s25, s25, s25, s25
  fmadd s16, s16, s16, s16
  fmadd s17, s17, s17, s17
  fmadd s18, s18, s18, s18
  fmadd s19, s19, s19, s19
  fmadd s20, s20, s20, s20
  fmadd s21, s21, s21, s21
  fmadd s22, s22, s22, s22
  fmadd s23, s23, s23, s23
  fmadd s24, s24, s24, s24
  fmadd s25, s25, s25, s25
  sub x0, x0, x14
  cbnz x0, scalarfmatest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latscalarfmatest:
latscalarfmatest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latscalarfmatest_loop:
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  fmadd s16, s16, s16, s16
  sub x0, x0, x14
  cbnz x0, latscalarfmatest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecfma128test:
vecfma128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
  ldr q24, [x1]
  ldr q25, [x1]
vecfma128test_loop:
  fmla v16.4s, v16.4s, v16.4s
  fmla v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fmla v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fmla v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fmla v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fmla v25.4s, v25.4s, v25.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fmla v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fmla v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fmla v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fmla v25.4s, v25.4s, v25.4s
  sub x0, x0, x14
  cbnz x0, vecfma128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixvecfmulfma128test:
mixvecfmulfma128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
  ldr q24, [x1]
  ldr q25, [x1]
mixvecfmulfma128test_loop:
  fmla v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fmul v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fmul v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fmul v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fmul v25.4s, v25.4s, v25.4s
  fmla v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fmul v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fmul v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fmul v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fmul v25.4s, v25.4s, v25.4s
  sub x0, x0, x14
  cbnz x0, mixvecfmulfma128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixvecfaddfma128test:
mixvecfaddfma128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
  ldr q24, [x1]
  ldr q25, [x1]
mixvecfaddfma128test_loop:
  fmla v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fadd v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fadd v25.4s, v25.4s, v25.4s
  fmla v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fmla v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fmla v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fmla v22.4s, v22.4s, v22.4s
  fadd v23.4s, v23.4s, v23.4s
  fmla v24.4s, v24.4s, v24.4s
  fadd v25.4s, v25.4s, v25.4s
  sub x0, x0, x14
  cbnz x0, mixvecfaddfma128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latvecfma128test:
latvecfma128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latvecfma128test_loop:
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  fmla v16.4s, v16.4s, v16.4s
  sub x0, x0, x14
  cbnz x0, latvecfma128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecfadd128test:
vecfadd128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
vecfadd128test_loop:
  fadd v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, vecfadd128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latvecfadd128test:
latvecfadd128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latvecfadd128test_loop:
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  fadd v16.4s, v16.4s, v16.4s
  sub x0, x0, x14
  cbnz x0, latvecfadd128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecfmul128test:
vecfmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
vecfmul128test_loop:
  fmul v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fmul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  fmul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fmul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  fmul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fmul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  fmul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, vecfmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_latvecfmul128test:
latvecfmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
latvecfmul128test_loop:
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  fmul v16.4s, v16.4s, v16.4s
  sub x0, x0, x14
  cbnz x0, latvecfmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixvecfaddfmul128test:
mixvecfaddfmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mixvecfaddfmul128test_loop:
  fmul v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fmul v22.4s, v22.4s, v22.4s
  fadd v23.4s, v23.4s, v23.4s
  fmul v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  fadd v21.4s, v21.4s, v21.4s
  fmul v22.4s, v22.4s, v22.4s
  fadd v23.4s, v23.4s, v23.4s
  fmul v16.4s, v16.4s, v16.4s
  fadd v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  fadd v19.4s, v19.4s, v19.4s
  sub x0, x0, x14
  cbnz x0, mixvecfaddfmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixvecaddmul128test:
mixvecaddmul128test:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mixvecaddmul128test_loop:
  mul v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  mul v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  mul v22.4s, v22.4s, v22.4s
  add v23.4s, v23.4s, v23.4s
  mul v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  mul v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  mul v22.4s, v22.4s, v22.4s
  add v23.4s, v23.4s, v23.4s
  mul v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  mul v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  sub x0, x0, x14
  cbnz x0, mixvecaddmul128test_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixaddvecadd128test:
mixaddvecadd128test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 30
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
  eor x8, x8, x8
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mixaddvecadd128test_loop:
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add x10, x10, x15
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add x10, x10, x15
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add x10, x10, x15
  add v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add x10, x10, x15
  add v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add x10, x10, x15
  add v22.4s, v22.4s, v22.4s
  add v23.4s, v23.4s, v23.4s
  sub x0, x0, x14
  cbnz x0, mixaddvecadd128test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mix3to1addvecadd128test:
mix3to1addvecadd128test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 40
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
  eor x8, x8, x8
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mix3to1addvecadd128test_loop:
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v16.4s, v16.4s, v16.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v17.4s, v17.4s, v17.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v19.4s, v19.4s, v19.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v20.4s, v20.4s, v20.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v16.4s, v16.4s, v16.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v17.4s, v17.4s, v17.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v19.4s, v19.4s, v19.4s
  add x13, x13, x15
  add x12, x12, x15
  add x11, x11, x15
  add v20.4s, v20.4s, v20.4s
  sub x0, x0, x14
  cbnz x0, mix3to1addvecadd128test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mix1to1addvecadd128test:
mix1to1addvecadd128test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 40
  eor x13, x13, x13
  eor x12, x12, x12
  eor x11, x11, x11
  eor x10, x10, x10
  eor x9, x9, x9
  eor x8, x8, x8
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mix1to1addvecadd128test_loop:
  add x13, x13, x15
  add v16.4s, v16.4s, v16.4s
  add x12, x12, x15
  add v17.4s, v17.4s, v17.4s
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x10, x10, x15
  add v19.4s, v19.4s, v19.4s

  add x13, x13, x15
  add v16.4s, v16.4s, v16.4s
  add x12, x12, x15
  add v17.4s, v17.4s, v17.4s
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x10, x10, x15
  add v19.4s, v19.4s, v19.4s

  add x13, x13, x15
  add v16.4s, v16.4s, v16.4s
  add x12, x12, x15
  add v17.4s, v17.4s, v17.4s
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x10, x10, x15
  add v19.4s, v19.4s, v19.4s

  add x13, x13, x15
  add v16.4s, v16.4s, v16.4s
  add x12, x12, x15
  add v17.4s, v17.4s, v17.4s
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x10, x10, x15
  add v19.4s, v19.4s, v19.4s

  add x13, x13, x15
  add v16.4s, v16.4s, v16.4s
  add x12, x12, x15
  add v17.4s, v17.4s, v17.4s
  add x11, x11, x15
  add v18.4s, v18.4s, v18.4s
  add x10, x10, x15
  add v19.4s, v19.4s, v19.4s

  sub x0, x0, x14
  cbnz x0, mix1to1addvecadd128test_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixmulvecmultest:
mixmulvecmultest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 2
  mov x14, 20
  mov x13, x15
  mov x12, x15
  mov x11, x15
  mov x10, x15
  mov x9, x15
  mov x8, x15
  mov x7, x15
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1]
  ldr q22, [x1]
  ldr q23, [x1]
mixmulvecmultest_loop:
  mul w8, w8, w15
  mul v16.4s, v16.4s, v16.4s
  mul w9, w9, w15
  mul v17.4s, v17.4s, v17.4s
  mul w10, w10, w15
  mul v18.4s, v18.4s, v18.4s
  mul w11, w11, w15
  mul v19.4s, v19.4s, v19.4s
  mul w12, w12, w15
  mul v20.4s, v20.4s, v20.4s
  mul w8, w8, w15
  mul v16.4s, v16.4s, v16.4s
  mul w9, w9, w15
  mul v17.4s, v17.4s, v17.4s
  mul w10, w10, w15
  mul v18.4s, v18.4s, v18.4s
  mul w11, w11, w15
  mul v19.4s, v19.4s, v19.4s
  mul w12, w12, w15
  mul v20.4s, v20.4s, v20.4s
  sub x0, x0, x14
  cbnz x0, mixmulvecmultest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixvecmulfmultest:
mixvecmulfmultest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x2]
  ldr q18, [x1]
  ldr q19, [x2]
  ldr q20, [x1]
  ldr q21, [x2]
mixvecmulfmultest_loop:
  fmul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  fmul v18.4s, v18.4s, v18.4s
  mul v19.4s, v19.4s, v19.4s
  fmul v20.4s, v20.4s, v20.4s
  mul v21.4s, v21.4s, v21.4s
  fmul v16.4s, v16.4s, v16.4s
  mul v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, mixvecmulfmultest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixvecaddfaddtest:
mixvecaddfaddtest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x2]
  ldr q18, [x1]
  ldr q19, [x2]
  ldr q20, [x1]
  ldr q21, [x2]
mixvecaddfaddtest_loop:
  fadd v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  fadd v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  fadd v20.4s, v20.4s, v20.4s
  add v21.4s, v21.4s, v21.4s
  fadd v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  sub x0, x0, x14
  cbnz x0, mixvecaddfaddtest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixjmpvecaddtest:
mixjmpvecaddtest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 30
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
mixjmpvecaddtest_loop:
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v20.4s, v20.4s, v20.4s
  add v16.4s, v16.4s, v16.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v17.4s, v17.4s, v17.4s
  add v18.4s, v18.4s, v18.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v19.4s, v19.4s, v19.4s
  add v20.4s, v20.4s, v20.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v16.4s, v16.4s, v16.4s
  add v17.4s, v17.4s, v17.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v18.4s, v18.4s, v18.4s
  add v19.4s, v19.4s, v19.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v20.4s, v20.4s, v20.4s
  add v16.4s, v16.4s, v16.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v17.4s, v17.4s, v17.4s
  add v18.4s, v18.4s, v18.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  add v19.4s, v19.4s, v19.4s
  add v20.4s, v20.4s, v20.4s
  cbz x0, mixjmpvecaddtest_jellydonut
  sub x0, x0, x14
  cbnz x0, mixjmpvecaddtest_loop
mixjmpvecaddtest_jellydonut:
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixjmpvecmultest:
mixjmpvecmultest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
mixjmpvecmultest_loop:
  mul v16.4s, v16.4s, v16.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v17.4s, v17.4s, v17.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v18.4s, v18.4s, v18.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v19.4s, v19.4s, v19.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v20.4s, v20.4s, v20.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v16.4s, v16.4s, v16.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v17.4s, v17.4s, v17.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v18.4s, v18.4s, v18.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v19.4s, v19.4s, v19.4s
  cbz x0, mixjmpvecmultest_jellydonut
  mul v20.4s, v20.4s, v20.4s
  cbz x0, mixjmpvecmultest_jellydonut
  sub x0, x0, x14
  cbnz x0, mixjmpvecmultest_loop
mixjmpvecmultest_jellydonut:
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecloadtest:
vecloadtest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
vecloadtest_loop:
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  sub x0, x0, x14
  cbnz x0, vecloadtest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_vecstoretest:
vecstoretest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
vecstoretest_loop:
  str q16, [x2]
  str q17, [x2]
  str q18, [x2]
  str q19, [x2]
  str q20, [x2]
  str q16, [x2]
  str q17, [x2]
  str q18, [x2]
  str q19, [x2]
  str q20, [x2]
  str q16, [x2]
  str q17, [x2]
  str q18, [x2]
  str q19, [x2]
  str q20, [x2]
  str q16, [x2]
  str q17, [x2]
  str q18, [x2]
  str q19, [x2]
  str q20, [x2]
  sub x0, x0, x14
  cbnz x0, vecstoretest_loop
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_loadtest:
loadtest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x14, 20
loadtest_loop:
  ldr x10, [x1]
  ldr x11, [x1]
  ldr x12, [x1]
  ldr x13, [x1]
  ldr x15, [x1]
  ldr x10, [x1]
  ldr x11, [x1]
  ldr x12, [x1]
  ldr x13, [x1]
  ldr x15, [x1]
  ldr x10, [x1]
  ldr x11, [x1]
  ldr x12, [x1]
  ldr x13, [x1]
  ldr x15, [x1]
  ldr x10, [x1]
  ldr x11, [x1]
  ldr x12, [x1]
  ldr x13, [x1]
  ldr x15, [x1]
  sub x0, x0, x14
  cbnz x0, loadtest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixloadstoretest:
mixloadstoretest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x14, 20
mixloadstoretest_loop:
  ldr x10, [x1]
  str x14, [x2]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  str x14, [x2]
  ldr x13, [x1]
  str x14, [x2]
  ldr x15, [x1]
  str x14, [x2]
  ldr x10, [x1]
  str x14, [x2]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  str x14, [x2]
  ldr x13, [x1]
  str x14, [x2]
  ldr x15, [x1]
  str x14, [x2]
  sub x0, x0, x14
  cbnz x0, mixloadstoretest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mix21loadstoretest:
mix21loadstoretest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x14, 30
mix21loadstoretest_loop:
  ldr x10, [x1]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  ldr x13, [x1]
  str x14, [x2]
  ldr x10, [x1]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  ldr x13, [x1]
  str x14, [x2]
  ldr x10, [x1]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  ldr x13, [x1]
  str x14, [x2]
  ldr x10, [x1]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  ldr x13, [x1]
  str x14, [x2]
  ldr x10, [x1]
  ldr x11, [x1]
  str x14, [x2]
  ldr x12, [x1]
  ldr x13, [x1]
  str x14, [x2]
  sub x0, x0, x14
  cbnz x0, mix21loadstoretest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_jmptest:
jmptest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 20
jmptest_loop:
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  cbz x0, jmptest_jellydonut
  sub x0, x0, x14
  cbnz x0, jmptest_loop
jmptest_jellydonut:
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_fusejmptest:
fusejmptest:
  sub sp, sp, #0x20
  stp x14, x15, [sp, #0x10]
  mov x14, 24
fusejmptest_loop:
  nop
  nop
  cmp x0, 0
  b.eq jmptest_jellydonut
  nop
  cmp x0, 0
  b.eq jmptest_jellydonut 

  cmp x0, 0
  b.eq jmptest_jellydonut
  nop
  nop
  cmp x0, 0
  b.eq jmptest_jellydonut
  nop 

  nop
  nop
  cmp x0, 0
  b.eq jmptest_jellydonut
  nop
  cmp x0, 0
  b.eq jmptest_jellydonut 

  sub x0, x0, x14
  cmp x0, 0
  b.gt fusejmptest_loop
fusejmptest_jellydonut:
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x20
  ret

_mixmuljmptest:
mixmuljmptest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x14, 20
mixmuljmptest_loop:
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  sub x0, x0, x14
  cbnz x0, mixmuljmptest_loop
mixmuljmptest_jellydonut:
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixmuljmptest21:
mixmuljmptest21:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x14, 30
mixmuljmptest21_loop:
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  cbz x0, mixmuljmptest21_jellydonut
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  mul x9, x9, x15
  mul x8, x8, x15
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  sub x0, x0, x14
  cbnz x0, mixmuljmptest21_loop
mixmuljmptest21_jellydonut:
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixaddjmptest:
mixaddjmptest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x14, 20
mixaddjmptest_loop:
  add x10, x10, x15
  add x11, x11, x15
  add x12, x12, x15
  add x13, x13, x15
  add x9, x9, x15
  add x8, x8, x15
  add x10, x10, x15
  add x11, x11, x15
  add x12, x12, x15
  add x13, x13, x15
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixaddjmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  cbz x0, mixmuljmptest_jellydonut
  sub x0, x0, x14
  cbnz x0, mixmuljmptest_loop
mixaddjmptest_jellydonut:
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_mixaddjmp21test:
mixaddjmp21test:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40] 
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x14, 15
mixaddjmp21test_loop:
  add x10, x10, x15
  add x11, x11, x15
  cbz x0, mixaddjmp21test_jellydonut
  
  add x12, x12, x15
  add x13, x13, x15
  cbz x0, mixaddjmp21test_jellydonut
  
  add x9, x9, x15
  add x8, x8, x15
  cbz x0, mixaddjmp21test_jellydonut
  
  add x10, x10, x15
  add x11, x11, x15
  cbz x0, mixaddjmp21test_jellydonut
  
  add x12, x12, x15
  add x13, x13, x15
  cbz x0, mixaddjmp21test_jellydonut

  sub x0, x0, x14
  cmp x0, 0
  b.gt mixaddjmp21test_loop
mixaddjmp21test_jellydonut:
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50 
  ret

_mixmulrortest:
mixmulrortest:
  sub sp, sp, #0x80
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  stp x19, x20, [sp, #0x50]
  stp x21, x22, [sp, #0x60]
  stp x23, x24, [sp, #0x70]
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x19, x8
  mov x20, x8
  mov x21, x8
  mov x22, x8
  mov x23, x8
  mov x24, x8
  mov x14, 20
mixmulrortest_loop:
  ror x24, x24, 1
  ror x23, x23, 1
  ror x22, x22, 1
  ror x21, x21, 1
  ror x20, x20, 1
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  mul x9, x9, x15
  ror x24, x24, 1
  ror x23, x23, 1
  ror x22, x22, 1
  ror x21, x21, 1
  ror x20, x20, 1
  mul x8, x8, x15
  mul x10, x10, x15
  mul x11, x11, x15
  mul x12, x12, x15
  mul x13, x13, x15
  sub x0, x0, x14
  cbnz x0, mixmulrortest_loop
  ldp x23, x24, [sp, #0x70]
  ldp x21, x22, [sp, #0x60]
  ldp x19, x20, [sp, #0x50]
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x80
  ret

_rortest:
rortest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x8, 7
  mov x9, 6
  mov x10, 1
  mov x11, 2
  mov x12, 3
  mov x13, 4
  mov x15, 5
  mov x14, 20
rortest_loop:
  ror x10, x10, 1
  ror x11, x11, 1
  ror x12, x12, 1
  ror x13, x13, 1
  ror x9, x9, 1
  ror x8, x8, 1
  ror x10, x10, 1
  ror x11, x11, 1
  ror x12, x12, 1
  ror x13, x13, 1
  ror x10, x10, 1
  ror x11, x11, 1
  ror x12, x12, 1
  ror x13, x13, 1
  ror x9, x9, 1
  ror x8, x8, 1
  ror x10, x10, 1
  ror x11, x11, 1
  ror x12, x12, 1
  ror x13, x13, 1
  sub x0, x0, x14
  cbnz x0, rortest_loop
rortest_jellydonut:
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

// Intel Golden Cove+ and Skymont+ can eliminate
// adds with small immediates at the renamer
addimmtest:
  sub sp, sp, #0x40
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]  
  mov x15, 1
  mov x14, 20
  mov x13, 0
addimmtest_loop:
.rept 20
  add x13, x13, 1
.endr
  sub x0, x0, x14
  cbnz x0, addimmtest_loop
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x40
  ret  

addimmtest4:
  sub sp, sp, #0x40
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]  
  mov x15, 1
  mov x14, 20
  mov x13, 0
addimmtest4_loop:
.rept 10
  add x13, x13, 128
  nop
  add x13, x13, 127
  nop
.endr
  sub x0, x0, x14
  cbnz x0, addimmtest4_loop
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x40
  ret   

// AMD Zen 2 and Intel ICL can do move elimination
// memory operands
memrenametest:
  sub sp, sp, #0x40
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]  
  mov x15, 1
  mov x14, 20
memrenametest_loop:
.rept 20
  str x13, [x1]
  ldr x13, [x1]
.endr
  sub x0, x0, x14
  cbnz x0, memrenametest_loop
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x40
  ret   
  

_depmovtest:
depmovtest:
  sub sp, sp, #0x40
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  mov x15, 1
  mov x14, 20
  eor x13, x13, x13
depmovtest_loop:
  mov x12, x15
  nop
  mov x10, x12
  nop
  mov x13, x10
  nop
  mov x11, x13
  nop
  mov x15, x11
  nop
  mov x12, x15
  nop
  mov x10, x12
  nop
  mov x13, x10
  nop
  mov x11, x13
  nop
  mov x15, x11
  nop
  mov x12, x15
  nop
  mov x10, x12
  nop
  mov x13, x10
  nop
  mov x11, x13
  nop
  mov x15, x11
  nop
  mov x12, x15
  nop
  mov x10, x12
  nop
  mov x13, x10
  nop
  mov x11, x13
  nop
  mov x15, x11
  sub x0, x0, x14
  cbnz x0, depmovtest_loop
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x40
  ret

_indepmovtest:
indepmovtest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 20
  eor x13, x13, x13
indepmovtest_loop:
  mov x10, x15
  mov x11, x14
  mov x12, x13
  mov x9, x15
  mov x8, x14
  mov x10, x15
  mov x11, x14
  mov x12, x13
  mov x9, x15
  mov x8, x14
  mov x10, x15
  mov x11, x14
  mov x12, x13
  mov x9, x15
  mov x8, x14
  mov x10, x15
  mov x11, x14
  mov x12, x13
  mov x9, x15
  mov x8, x14
  sub x0, x0, x14
  cbnz x0, indepmovtest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_xorzerotest:
xorzerotest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 20
xorzerotest_loop:
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  eor x15, x15, x15
  sub x0, x0, x14
  cbnz x0, xorzerotest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_movzerotest:
movzerotest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 20
movzerotest_loop:
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  mov x15, 0
  sub x0, x0, x14
  cbnz x0, movzerotest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_subzerotest:
subzerotest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40]
  mov x15, 1
  mov x14, 20
subzerotest_loop:
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x15, x15, x15
  sub x0, x0, x14
  cbnz x0, subzerotest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10]
  add sp, sp, #0x50
  ret

_aesetest:
aesetest:
  sub sp, sp, #0x50
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1] 
  mov x14, 20
aesetest_loop:
  aese v0.16b, v16.16b
  aese v1.16b, v17.16b
  aese v2.16b, v18.16b
  aese v3.16b, v19.16b
  aese v4.16b, v20.16b
  aese v0.16b, v16.16b
  aese v1.16b, v17.16b
  aese v2.16b, v18.16b
  aese v3.16b, v19.16b
  aese v4.16b, v20.16b 
  aese v0.16b, v16.16b
  aese v1.16b, v17.16b
  aese v2.16b, v18.16b
  aese v3.16b, v19.16b
  aese v4.16b, v20.16b  
  aese v0.16b, v16.16b
  aese v1.16b, v17.16b
  aese v2.16b, v18.16b
  aese v3.16b, v19.16b
  aese v4.16b, v20.16b 
  sub x0, x0, x14
  cbnz x0, aesetest_loop
  add sp, sp, #0x50
  ret

_mixaesevecadd128test:
mixaesevecadd128test:
  sub sp, sp, #0x50
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1] 
  mov x14, 20
mixaesevecadd128test_loop:
  aese v0.16b, v16.16b
  add v5.4s, v9.4s, v16.4s
  aese v1.16b, v17.16b
  add v6.4s, v10.4s, v16.4s
  aese v2.16b, v18.16b
  add v7.4s, v11.4s, v16.4s
  aese v3.16b, v19.16b
  add v31.4s, v12.4s, v16.4s
  aese v4.16b, v20.16b
  add v30.4s, v13.4s, v16.4s
  aese v0.16b, v16.16b
  add v5.4s, v9.4s, v16.4s
  aese v1.16b, v17.16b
  add v6.4s, v10.4s, v16.4s
  aese v2.16b, v18.16b
  add v7.4s, v11.4s, v16.4s
  aese v3.16b, v19.16b
  add v31.4s, v12.4s, v16.4s
  aese v4.16b, v20.16b
  add v30.4s, v13.4s, v16.4s 
  sub x0, x0, x14
  cbnz x0, mixaesevecadd128test_loop
  add sp, sp, #0x50
  ret 

_pmulltest:
pmulltest:
  sub sp, sp, #0x50
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1] 
  mov x14, 20
pmulltest_loop:
  pmull v0.1q, v16.1d, v17.1d
  pmull v1.1q, v16.1d, v17.1d
  pmull v2.1q, v16.1d, v17.1d
  pmull v3.1q, v16.1d, v17.1d
  pmull v4.1q, v16.1d, v17.1d
  pmull v0.1q, v16.1d, v17.1d
  pmull v1.1q, v16.1d, v17.1d
  pmull v2.1q, v16.1d, v17.1d
  pmull v3.1q, v16.1d, v17.1d
  pmull v4.1q, v16.1d, v17.1d 
  pmull v0.1q, v16.1d, v17.1d
  pmull v1.1q, v16.1d, v17.1d
  pmull v2.1q, v16.1d, v17.1d
  pmull v3.1q, v16.1d, v17.1d
  pmull v4.1q, v16.1d, v17.1d 
  pmull v0.1q, v16.1d, v17.1d
  pmull v1.1q, v16.1d, v17.1d
  pmull v2.1q, v16.1d, v17.1d
  pmull v3.1q, v16.1d, v17.1d
  pmull v4.1q, v16.1d, v17.1d 
  sub x0, x0, x14
  cbnz x0, pmulltest_loop
  add sp, sp, #0x50
  ret 

_mixpmulladd128test:
mixpmulladd128test:
  sub sp, sp, #0x50
  ldr q16, [x1]
  ldr q17, [x1]
  ldr q18, [x1]
  ldr q19, [x1]
  ldr q20, [x1]
  ldr q21, [x1] 
  mov x14, 20
mixpmulladd128test_loop:
  pmull v0.1q, v16.1d, v17.1d
  add v5.4s, v9.4s, v16.4s
  pmull v1.1q, v16.1d, v17.1d
  add v6.4s, v9.4s, v16.4s
  pmull v2.1q, v16.1d, v17.1d
  add v7.4s, v9.4s, v16.4s
  pmull v3.1q, v16.1d, v17.1d
  add v31.4s, v9.4s, v16.4s
  pmull v4.1q, v16.1d, v17.1d
  add v30.4s, v9.4s, v16.4s
  pmull v0.1q, v16.1d, v17.1d
  add v5.4s, v9.4s, v16.4s
  pmull v1.1q, v16.1d, v17.1d
  add v6.4s, v9.4s, v16.4s
  pmull v2.1q, v16.1d, v17.1d
  add v7.4s, v9.4s, v16.4s
  pmull v3.1q, v16.1d, v17.1d
  add v31.4s, v9.4s, v16.4s
  pmull v4.1q, v16.1d, v17.1d
  add v30.4s, v9.4s, v16.4s 
  sub x0, x0, x14
  cbnz x0, mixpmulladd128test_loop
  add sp, sp, #0x50
  ret 

_whilelotest:
whilelotest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40] 
  mov x15, 8
  mov x14, 9
  mov x13, 10
  mov x12, 11
  mov x11, 12
  mov x10, 13
whilelotest_loop:
.rept 4
  whilelo p0.s, x15, x14
  whilelo p0.s, x15, x13
  whilelo p0.s, x15, x12
  whilelo p0.s, x15, x11
  whilelo p0.s, x15, x10
.endr
  subs x0, x0, 20
  b.gt whilelotest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10] 
  add sp, sp, #0x50
  ret

_whileloaddtest:
whileloaddtest:
  sub sp, sp, #0x50
  stp x14, x15, [sp, #0x10]
  stp x12, x13, [sp, #0x20]
  stp x10, x11, [sp, #0x30]
  stp x8, x9, [sp, #0x40] 
  mov x15, 8
  mov x14, 9
  mov x13, 10
  mov x12, 11
  mov x11, 12
  mov x10, 13
  fmov s16, w15
  fmov s17, w14
  fmov s18, w13
  fmov s19, w12
  fmov s20, w11
  fmov s21, w10
  dup v16.4s, v16.s[0]
  dup v17.4s, v17.s[0]
  dup v18.4s, v18.s[0]
  dup v19.4s, v19.s[0]
  dup v20.4s, v20.s[0]
  dup v21.4s, v21.s[0]
whileloaddtest_loop:
.rept 4
  whilelo p0.s, x15, x14
  whilelo p0.s, x15, x13
  whilelo p0.s, x15, x12
  whilelo p0.s, x15, x11
  whilelo p0.s, x15, x10
  add v16.4s, v16.4s, v21.4s
  add v17.4s, v17.4s, v21.4s
  add v18.4s, v18.4s, v21.4s
  add v19.4s, v19.4s, v21.4s
  add v20.4s, v20.4s, v21.4s
  add v16.4s, v16.4s, v21.4s
  add v17.4s, v17.4s, v21.4s
  add v18.4s, v18.4s, v21.4s
  add v19.4s, v19.4s, v21.4s
  add v20.4s, v20.4s, v21.4s 
.endr
  subs x0, x0, 60
  b.gt whileloaddtest_loop
  ldp x8, x9, [sp, #0x40]
  ldp x10, x11, [sp, #0x30]
  ldp x12, x13, [sp, #0x20]
  ldp x14, x15, [sp, #0x10] 
  add sp, sp, #0x50
  ret

// sme things
.macro saveneon
  sub sp, sp, #0x200
  stp q0, q1, [sp]
  stp q2, q3, [sp, #0x20]
  stp q4, q5, [sp, #0x40]
  stp q6, q7, [sp, #0x60]
  stp q8, q9, [sp, #0x80]
  stp q10, q11, [sp, #0xA0]
  stp q12, q13, [sp, #0xC0]
  stp q14, q15, [sp, #0xE0]
  stp q16, q17, [sp, #0x100]
  stp q18, q19, [sp, #0x120]
  stp q20, q21, [sp, #0x140]
  stp q22, q23, [sp, #0x160]
  stp q24, q25, [sp, #0x180]
  stp q26, q27, [sp, #0x1A0]
  stp q28, q29, [sp, #0x1C0]
  stp q30, q31, [sp, #0x1E0]
.endm

.macro restoreneon
  ldp q0, q1, [sp]
  ldp q2, q3, [sp, #0x20]
  ldp q4, q5, [sp, #0x40]
  ldp q6, q7, [sp, #0x60]
  ldp q8, q9, [sp, #0x80]
  ldp q10, q11, [sp, #0xA0]
  ldp q12, q13, [sp, #0xC0]
  ldp q14, q15, [sp, #0xE0]
  ldp q16, q17, [sp, #0x100]
  ldp q18, q19, [sp, #0x120]
  ldp q20, q21, [sp, #0x140]
  ldp q22, q23, [sp, #0x160]
  ldp q24, q25, [sp, #0x180]
  ldp q26, q27, [sp, #0x1A0]
  ldp q28, q29, [sp, #0x1C0]
  ldp q30, q31, [sp, #0x1E0] 
  add sp, sp, #0x200
.endm

// isolate cost of entering and exiting streaming sve mode
.global ssveswitchtest
ssveswitchtest:
  saveneon
  sub sp, sp, #0x50
ssveswitchtest_loop:
  smstart sm
  smstop sm
  sub x0, x0, #1
  cbnz x0, ssveswitchtest_loop
  add sp, sp, #0x50
  restoreneon
  ret

.global ssveswitchtest_add
ssveswitchtest_add:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10]
  adr x15, fp32_data
  mov x16, 64
  add x16, x15, x16
ssveswitchtest_add_loop:
  ldr q5, [x15]
  ldr q6, [x15, #0x10]
  fadd v5.4s, v5.4s, v6.4s
  nop
  nop
  smstart sm
  nop
  nop
  nop
  nop
  ldr z0, [x15]
  ldr z1, [x16]
  fadd z0.s, z0.s, z1.s
  nop
  nop
  nop
  nop
  smstop sm
  sub x0, x0, #1
  cbnz x0, ssveswitchtest_add_loop
  ldp x15, x16, [sp, #0x10]
  add sp, sp, #0x50
  restoreneon
  ret 

.global smeswitchtest
smeswitchtest:
  saveneon
  sub sp, sp, #0x50
smeswitchtest_loop:
  smstart za
  smstop za
  sub x0, x0, #1
  cbnz x0, smeswitchtest_loop
  add sp, sp, #0x50
  restoreneon
  ret

.global ssve_fadd_latency
ssve_fadd_latency:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15]
ssve_fadd_latency_loop:
.rept 20
  fadd z0.s, z0.s, z0.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fadd_latency_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon
  ret

.global ssve_fmul_latency
ssve_fmul_latency:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15]
ssve_fmul_latency_loop:
.rept 20
  fmul z0.s, z0.s, z0.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fmul_latency_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon
  ret 

.global ssve_fadd
ssve_fadd:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 50
  smstart sm
  ldr z0, [x15] 
  ldr z1, [x15] 
ssve_fadd_loop:
.rept 50
  fadd z7.s, z0.s, z1.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fadd_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret

.global ssve_fmul
ssve_fmul:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 50
  smstart sm
  ldr z0, [x15] 
  ldr z1, [x15] 
ssve_fmul_loop:
.rept 50
  fmul z7.s, z0.s, z1.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fmul_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret 

.global ssve_fmla
ssve_fmla:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15] 
  add x15, x15, #0x80
  ldr z1, [x15] 
  add x15, x15, #0x80
  ldr z2, [x15] 
  add x15, x15, #0x80
  ldr z3, [x15] 
  add x15, x15, #0x80
  ldr z4, [x15] 
  add x15, x15, #0x80
  ldr z5, [x15] 
  add x15, x15, #0x80
  ldr z6, [x15] 
  add x15, x15, #0x80
  ldr z7, [x15] 
ssve_fmla_loop:
.rept 4
  fmla z8.s, p0/m, z1.s, z2.s 
  fmla z9.s, p0/m, z3.s, z4.s 
  fmla z10.s, p0/m, z5.s, z6.s 
  fmla z11.s, p0/m, z7.s, z2.s 
  fmla z12.s, p0/m, z1.s, z2.s 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fmla_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret

// accumulator input dependency
.global ssve_fmla_latency
ssve_fmla_latency:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15]
  ldr z1, [x15]
  ldr z2, [x15]
ssve_fmla_latency_loop:
.rept 20
  fmla z0.s, p0/m, z1.s, z2.s 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fmla_latency_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon
  ret  

// multiplicand input dependency
.global ssve_fmla_latency_m
ssve_fmla_latency_m:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, fp32_data
  mov x14, 10
  smstart sm
  ldr z0, [x15]
  ldr z1, [x15]
  ldr z2, [x15]
ssve_fmla_latency_m_loop:
.rept 10
  fmla z0.s, p0/m, z1.s, z2.s 
  fmla z2.s, p0/m, z1.s, z0.s 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_fmla_latency_m_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon
  ret   

.global ssve_add
ssve_add:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15] 
  ldr z1, [x15] 
ssve_add_loop:
.rept 20
  add z7.s, z0.s, z1.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_add_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret 

.global sme_fmopa_f32
sme_fmopa_f32:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  smstart
  mov w13, 0
  ldr z0, [x15] 
  ldr z1, [x15] 
  ldr z2, [x15] 
  ldr z3, [x15] 
  ldr z4, [x15] 
  ldr z5, [x15] 
  ldr z6, [x15] 
  ldr z7, [x15] 
  ldr za[w14, 0], [x15, 0, mul vl]
  ldr za[w14, 1], [x15, 1, mul vl]
  ldr za[w14, 2], [x15, 2, mul vl]
  ldr za[w14, 3], [x15, 3, mul vl]
  ptrue p0.s
  mov x14, 20
fmopa_f32_loop:
.rept 4
  fmopa za0.s, p0/m, p0/m, z0.s, z1.s 
  fmopa za1.s, p0/m, p0/m, z2.s, z3.s 
  fmopa za2.s, p0/m, p0/m, z4.s, z5.s 
  fmopa za3.s, p0/m, p0/m, z6.s, z7.s 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt fmopa_f32_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret  

.global ssve_add_latency
ssve_add_latency:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 20
  smstart sm
  ldr z0, [x15] 
  ldr z1, [x15] 
ssve_add_latency_loop:
.rept 20
  add z0.s, z0.s, z1.s
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_add_latency_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret  

.global ssve_loadadd
ssve_loadadd:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  mov x14, 40
  smstart sm
  ldr z0, [x15] 
ssve_loadadd_loop:
  adr x15, int32_data
.rept 20
  add z7.s, z0.s, z1.s
  ldr z3, [x15] 
  add x15, x15, #64
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_loadadd_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret  

.global ssve_load
ssve_load:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  mov x14, 20
  smstart sm
ssve_load_loop:
  adr x15, int32_data
.rept 20
  ldr z3, [x15] 
  add x15, x15, #64
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_load_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret   

.global ssve_loadsame
ssve_loadsame:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  mov x14, 20
  adr x15, int32_data
  smstart sm
ssve_load_same_loop:
.rept 20
  ldr z3, [x15] 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_load_same_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret    

.global ssve_i2v_latency
ssve_i2v_latency:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 20
  smstart sm
  ldr w5, [x15] 
ssve_i2v_latency_loop:
.rept 20
  fmov s6, w5
  fmov w5, s6 
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_i2v_latency_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret    

.global i2v_latency
i2v_latency:
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 20
  ldr w5, [x15] 
i2v_latency_loop:
.rept 20
  fmov s6, w5
  fmov w5, s6
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt i2v_latency_loop
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  ret     

.global ssve_movdep
ssve_movdep:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 8
  smstart sm
  ldr z0, [x15] 
ssve_movdep_loop:
  mov z1.d, z0.d
  mov z2.d, z1.d
  mov z3.d, z2.d
  mov z4.d, z3.d
  mov z5.d, z4.d
  mov z6.d, z5.d
  mov z7.d, z6.d
  mov z0.d, z7.d
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_movdep_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret     

.global ssve_movindep
ssve_movindep:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 8
  smstart sm
  ldr z0, [x15] 
ssve_movindep_loop:
  mov z1.d, z0.d
  mov z2.d, z0.d
  mov z3.d, z0.d
  mov z4.d, z0.d
  mov z5.d, z0.d
  mov z6.d, z0.d
  mov z7.d, z0.d
  mov z8.d, z0.d
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_movindep_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret

.global ssve_ptrue
ssve_ptrue:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 8
  smstart sm
  ldr z0, [x15] 
ssve_ptrue_loop:
  ptrue p0.s
  ptrue p1.s
  ptrue p2.s
  ptrue p3.s
  ptrue p4.s
  ptrue p5.s
  ptrue p6.s
  ptrue p7.s
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_ptrue_loop
  smstop sm
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret       

.global ssve_ptrue_add
ssve_ptrue_add:
  saveneon
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  stp x12, x11, [sp, #0x30] 
  adr x15, int32_data
  mov x14, 24
  smstart sm
  ldr z0, [x15] 
  add x16, x15, 64
  ldr z1, [x16] 
  add x12, x16, 64
  add x11, x12, 64
ssve_ptrue_add_loop:
.rept 2
  ptrue p0.s
  ptrue p1.s
  add z2.s, z0.s, z1.s
  // ldr z3, [x15]
  ptrue p2.s
  ptrue p3.s
  add z2.s, z0.s, z1.s
  // ldr z3, [x16]
  ptrue p4.s
  ptrue p5.s
  add z2.s, z0.s, z1.s
  // ldr z3, [x12]
  ptrue p6.s
  ptrue p7.s
  add z2.s, z0.s, z1.s
  // ldr z3, [x11]
.endr
  sub x0, x0, x14
  cmp x0, 0
  b.gt ssve_ptrue_add_loop
  smstop sm
  ldp x12, x11, [sp, #0x30] 
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  restoreneon  
  ret        

.global ptruetest
ptruetest:
  sub sp, sp, #0x50
  stp x15, x16, [sp, #0x10] 
  stp x13, x14, [sp, #0x20] 
  adr x15, int32_data
  mov x14, 8
  ldr z0, [x15] 
ptruetest_loop:
  ptrue p0.s
  ptrue p1.s
  ptrue p2.s
  ptrue p3.s
  ptrue p4.s
  ptrue p5.s
  ptrue p6.s
  ptrue p7.s
  sub x0, x0, x14
  cmp x0, 0
  b.gt ptruetest_loop
  ldp x13, x14, [sp, #0x20] 
  ldp x15, x16, [sp, #0x10] 
  add sp, sp, #0x50
  ret       
 
.data
fp32_data:
.rept 512
  .quad 0x3f8ccccd40066666
  .quad 0x40466666404ccccd
.endr

int32_data:
.rept 256
  .quad 0x0000000100000002
  .quad 0x0000000300000005
.endr 
