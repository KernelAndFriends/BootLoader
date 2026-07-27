file(GLOB KERNEL_SRCS "*.c")

set(KERNEL_OBJS)

foreach(SRC ${KERNEL_SRCS})
	get_filename_component(NAME ${SRC} NAME_WE)
	set(OBJ ${CMAKE_CURRENT_BINARY_DIR}/${NAME}.o)

	add_custom_command(
		OUTPUT ${OBJ}
		COMMAND gcc -ffreestanding -nostdlib -gdwarf -m32 -ggdb3 -c ${SRC} -o ${OBJ}
		DEPENDS ${SRC}
		COMMENT "Compiling kernel object ${NAME}.o"
	)

	list(APPEND KERNEL_OBJS ${OBJ})
endforeach()

add_custom_command(
	OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/kernel.bin
	COMMAND ld -m elf_i386 -T ${CMAKE_CURRENT_SOURCE_DIR}/kernel.lds ${KERNEL_OBJS} -o ${CMAKE_CURRENT_BINARY_DIR}/kernel.elf
	COMMAND objcopy -O binary ${CMAKE_CURRENT_BINARY_DIR}/kernel.elf ${CMAKE_CURRENT_BINARY_DIR}/kernel.bin
	COMMENT "Linking and extracting kernel binary"
	DEPENDS ${KERNEL_OBJS} ${CMAKE_CURRENT_SOURCE_DIR}/kernel.lds
)

add_custom_target(Kernel ALL DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/kernel.bin)