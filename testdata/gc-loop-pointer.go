package main

import "runtime"

var sink [10][]byte

//go:noinline
func makeBytes(n int, c byte) []byte {
	b := make([]byte, n)
	for i := range b {
		b[i] = c
	}
	return b
}

// reuse overwrites the memory that the collector freed.
//
//go:noinline
func reuse(n int) {
	runtime.GC()
	for i := range sink {
		sink[i] = makeBytes(n, 2)
	}
}

// The compiler may only keep a pointer to outside of the object in this loop.
//
//go:noinline
func previous(n int) bool {
	b := makeBytes(n, 1)
	ok := true
	for i := 0; i < n; i++ {
		for j := i; j > 0 && j > i-3; j-- {
			reuse(n)
			if b[j-1] != 1 {
				ok = false
			}
		}
	}
	return ok
}

func main() {
	println("previous:", previous(33))
}
