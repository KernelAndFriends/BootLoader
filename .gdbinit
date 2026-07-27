define hook-stop
	# Translate segment:offset into a physical address
	print "[%4x:%4x] ", $cs, $eip
	x/i $cs*16+$eip
end

set disassembly-flavor intel
layout asm
layout reg
layout split
set architecture i8086
target remote localhost:26000
symbol-file build/Kernel/kernel.elf
b *0x7c00
b main