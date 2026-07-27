ENTRY(start)

SECTIONS
{
	/* BIOS loads at 0x7C00 */
	. = 0x7C00;

	.text : { *(.text) }
	.data : { *(.data) }
	.bss : { *(.bss) }
	/DISCARD/ : { *(.eh_frame) *(.comment) *(.note*) }
}