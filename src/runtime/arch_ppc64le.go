package runtime

const GOARCH = "ppc64le"

// The bitness of the CPU (e.g. 8, 32, 64).
const TargetBits = 64

const deferExtraRegs = 2 // the base pointer and the frame pointer

const callInstSize = 4 // "bl someFunction" is 4 bytes

const (
	linux_MAP_ANONYMOUS = 0x20
	linux_SIGBUS        = 7
	linux_SIGFPE        = 8
	linux_SIGILL        = 4
	linux_SIGSEGV       = 11
)

// The stack is always aligned on 16 bytes in the ELFv2 ABI.
func align(ptr uintptr) uintptr {
	return (ptr + 15) &^ 15
}

func getCurrentStackPointer() uintptr {
	return uintptr(stacksave())
}
