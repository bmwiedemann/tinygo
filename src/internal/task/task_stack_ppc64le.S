// ABI: https://openpowerfoundation.org/specifications/64bitelfabi/

.section .text.tinygo_startTask,"ax",@progbits
.global  tinygo_startTask
.type    tinygo_startTask, %function
tinygo_startTask:
    .cfi_startproc
    // Start a goroutine. This already runs on the new stack, where archInit
    // stored the function to call in r14 and its only argument in r15.

    // There is nothing to unwind, this is the root frame.
    .cfi_undefined lr

    // Create a stack frame, as the called function stores lr in it. The back
    // chain is zero in the root frame.
    li    0, 0
    stdu  0, -32(1)

    // Call the goroutine start wrapper. It needs its own address in r12.
    mr    3, 15
    mr    12, 14
    mtctr 12
    bctrl

    // After return, exit this goroutine. This call does not return.
    bl    tinygo_task_exit
    nop
    .cfi_endproc
.size tinygo_startTask, .-tinygo_startTask


.section .text.tinygo_swapTask,"ax",@progbits
.global  tinygo_swapTask
.type    tinygo_swapTask, %function
tinygo_swapTask:
    // Parameters: r3 = newStack uintptr, r4 = oldStack *uintptr
    // The TOC pointer (r2) is the same for all goroutines.

    // Save all callee-saved registers. The layout must match the
    // calleeSavedRegs struct.
    stdu 1, -512(1)
    mflr 0
    std  0, 8(1)
    mfcr 0
    std  0, 16(1)
.irp reg, 14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    std  \reg, 32+(\reg-14)*8(1)
    stfd \reg, 176+(\reg-14)*8(1)
.endr
.irp reg, 20,21,22,23,24,25,26,27,28,29,30,31
    li   0, 320+(\reg-20)*16
    stvx \reg, 1, 0
.endr

    // Save the current stack pointer in oldStack.
    std  1, 0(4)

    // Switch to the new stack pointer.
    mr   1, 3

    // Restore all callee-saved registers and return into the new task.
    ld   0, 8(1)
    mtlr 0
    ld   0, 16(1)
    mtcr 0
.irp reg, 14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
    ld   \reg, 32+(\reg-14)*8(1)
    lfd  \reg, 176+(\reg-14)*8(1)
.endr
.irp reg, 20,21,22,23,24,25,26,27,28,29,30,31
    li   0, 320+(\reg-20)*16
    lvx  \reg, 1, 0
.endr
    addi 1, 1, 512
    blr
.size tinygo_swapTask, .-tinygo_swapTask
