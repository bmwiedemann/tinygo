package main

// A function with an over-aligned stack object needs a frame pointer, which
// must survive a recover.

/*
#include <stdint.h>

static inline __attribute__((always_inline)) int aligned(int n) {
	_Alignas(256) volatile char buf[256];
	buf[n] = n;
	return buf[n] + ((uintptr_t)buf & 255);
}

static inline __attribute__((always_inline)) int variable(int n) {
	volatile char buf[n];
	buf[n-1] = n;
	return buf[n-1];
}
*/
import "C"

import "runtime/volatile"

// Volatile, to keep the compiler from propagating the constant.
var size = volatile.Register32{Reg: 5}

func main() {
	n := int(size.Get())
	println("aligned:", callAligned(n, 10, 20, 30))
	println("both:", callBoth(n, 10, 20, 30))
}

//go:noinline
func callAligned(n, a, b, c int) (result int) {
	defer func() {
		result = recover().(int) + a + b*2 + c*3
	}()
	fail(n + int(C.aligned(C.int(n))))
	return 0
}

// With both kinds of stack objects, a function also needs a base pointer.
//
//go:noinline
func callBoth(n, a, b, c int) (result int) {
	defer func() {
		result = recover().(int) + a + b*2 + c*3
	}()
	fail(int(C.variable(C.int(n))) + int(C.aligned(C.int(n))))
	return 0
}

// This function changes the frame and base pointer before it panics.
//
//go:noinline
func fail(n int) {
	panic(int(C.aligned(C.int(n))) + int(C.variable(C.int(n))) - n)
}
