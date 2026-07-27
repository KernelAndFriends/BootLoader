add_custom_command(
	OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/boot.bin
	COMMAND nasm -f elf -I ${CMAKE_CURRENT_SOURCE_DIR}/ ${CMAKE_CURRENT_SOURCE_DIR}/boot.asm -F dwarf -g -o ${CMAKE_CURRENT_BINARY_DIR}/boot.o
	COMMAND ld -m elf_i386 -T ${CMAKE_CURRENT_SOURCE_DIR}/boot.lds ${CMAKE_CURRENT_BINARY_DIR}/boot.o -o ${CMAKE_CURRENT_BINARY_DIR}/boot.elf 
	COMMAND objcopy -O binary ${CMAKE_CURRENT_BINARY_DIR}/boot.elf ${CMAKE_CURRENT_BINARY_DIR}/boot.bin
	COMMENT "Assembling, linking and extracting bootloader binary"
	DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/boot.asm
	DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/io.asm
	DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/boot.lds
)

add_custom_target(BootLoader ALL DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/boot.bin)