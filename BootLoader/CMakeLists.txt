add_custom_command(
	OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/boot
	COMMAND nasm -f bin -I ${CMAKE_CURRENT_SOURCE_DIR}/ ${CMAKE_CURRENT_SOURCE_DIR}/boot.asm -o ${CMAKE_CURRENT_BINARY_DIR}/boot
	DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/boot.asm
	DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/io.asm
)

add_custom_target(
	Disk ALL
	COMMAND dd if=/dev/zero of=${CMAKE_CURRENT_BINARY_DIR}/disk.img bs=512 count=2880
	COMMAND dd conv=notrunc if=${CMAKE_CURRENT_BINARY_DIR}/boot of=${CMAKE_CURRENT_BINARY_DIR}/disk.img bs=512 count=1 seek=0
	DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/boot
)