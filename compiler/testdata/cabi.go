package main

// Small integers in C functions are sign or zero extended.
// This includes 32-bit integers on ppc64le and riscv64.

//export extern
func extern(a int8, b uint8, c int16, d uint16, e int32, f uint32, g int64, h bool, i string, j uint8) uint32

type number int32

// CGo creates such a declaration for C.exported.
//
//export exported
func declared(a number, b int8) bool

//export exported
func exported(a number, b int8) bool {
	return a == number(b)
}

func internal(a int32) uint32 {
	return extern(1, 2, 3, 4, a, 6, 7, declared(number(a), 7), "", 8)
}

// A C struct of floats must be passed as a float array, not inside a struct.
//
//export externFloats
func externFloats(a struct{ x [4]float32 }, b int32)

func internalFloats(a struct{ x [4]float32 }) {
	externFloats(a, 1)
}
