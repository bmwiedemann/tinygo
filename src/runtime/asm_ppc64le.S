// ABI: https://openpowerfoundation.org/specifications/64bitelfabi/

.section .text.tinygo_scanCurrentStack,"ax",@progbits
.global  tinygo_scanCurrentStack
.type    tinygo_scanCurrentStack, %function
tinygo_scanCurrentStack:
    // Push callee-saved registers onto the stack. This includes the float and
    // vector registers, as LLVM may keep pointers in them.
    mflr 0
    std  0, 16(1)
    stdu 1, -512(1)
.irp reg, 14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    std  \reg, 32+(\reg-14)*8(1)
    stfd \reg, 176+(\reg-14)*8(1)
.endr
.irp reg, 20,21,22,23,24,25,26,27,28,29,30,31
    li   0, 320+(\reg-20)*16
    stvx \reg, 1, 0
.endr

    // Scan the stack.
    mr   3, 1
    bl   tinygo_scanstack
    nop

    // Restore the stack state and return. The callee-saved registers were not
    // modified.
    addi 1, 1, 512
    ld   0, 16(1)
    mtlr 0
    blr
.size tinygo_scanCurrentStack, .-tinygo_scanCurrentStack


.section .text.tinygo_longjmp,"ax",@progbits
.global  tinygo_longjmp
.type    tinygo_longjmp, %function
tinygo_longjmp:
    // Note: the code we jump to assumes r3 is non-zero, which is already the
    // case because that's the defer frame pointer.
    ld    1, 0(3)  // jumpSP
    ld    4, 8(3)  // jumpPC
    ld    30, 16(3) // base pointer
    ld    31, 24(3) // frame pointer
    mtctr 4
    bctr
.size tinygo_longjmp, .-tinygo_longjmp
