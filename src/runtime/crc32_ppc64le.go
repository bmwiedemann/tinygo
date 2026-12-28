package runtime

// The hash/crc32 package always uses this assembly function on ppc64le.
//
//go:linkname crc32_vectorCrc32 hash/crc32.vectorCrc32
func crc32_vectorCrc32(crc, poly uint32, p []byte) uint32 {
	table := crc32_archIeeeTable8
	if poly != 1 { // crcIEEE
		table = crc32_archCastagnoliTable8
	}
	return crc32_slicingUpdate(crc, table, p)
}

//go:linkname crc32_slicingUpdate hash/crc32.slicingUpdate
func crc32_slicingUpdate(crc uint32, table *[8][256]uint32, p []byte) uint32

//go:linkname crc32_archIeeeTable8 hash/crc32.archIeeeTable8
var crc32_archIeeeTable8 *[8][256]uint32

//go:linkname crc32_archCastagnoliTable8 hash/crc32.archCastagnoliTable8
var crc32_archCastagnoliTable8 *[8][256]uint32
