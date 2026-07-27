cmake_minimum_required(VERSION 3.27)

project(OperatingSystem ASM_NASM C)

add_subdirectory(BootLoader)
add_subdirectory(Kernel)

add_custom_target(
	Disk ALL
	COMMAND dd if=/dev/zero of=${CMAKE_CURRENT_BINARY_DIR}/disk.img bs=512 count=2880
	COMMAND dd conv=notrunc if=${CMAKE_CURRENT_BINARY_DIR}/BootLoader/boot.bin of=${CMAKE_CURRENT_BINARY_DIR}/disk.img bs=512 count=1 seek=0
	COMMAND dd conv=notrunc if=${CMAKE_CURRENT_BINARY_DIR}/Kernel/kernel.bin of=${CMAKE_CURRENT_BINARY_DIR}/disk.img bs=512 seek=1
	DEPENDS BootLoader Kernel
	COMMENT "Building floppy disk image"
)