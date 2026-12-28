//go:build scheduler.tasks && ppc64le

package task

import "unsafe"

// calleeSavedRegs are the registers that are saved when switching between tasks.
// task_stack_ppc64le.S relies on the exact layout of this struct.
type calleeSavedRegs struct {
	backChain uintptr
	pc        uintptr // aka lr
	cr        uintptr
	_         uintptr

	r14 uintptr
	r15 uintptr
	_   [16]uintptr // r16-r31

	_ [18]uintptr    // f14-f31
	_ [12][2]uintptr // v20-v31, aligned to 16 bytes
}

// archInit runs architecture-specific setup for the goroutine startup.
func (s *state) archInit(r *calleeSavedRegs, fn uintptr, args unsafe.Pointer) {
	// Store the initial sp for the startTask function (implemented in assembly).
	s.sp = uintptr(unsafe.Pointer(r))

	// The first resume of the goroutine loads these registers and starts
	// tinygo_startTask, which calls the function in r14 with the argument in r15.
	r.pc = uintptr(unsafe.Pointer(&startTask))
	r.r14 = fn
	r.r15 = uintptr(args)
}
