;Simple Bootloader

ORG 0x7C00
BITS 16
start: 
	jmp boot

msg db "Welcome!", 0AH, 0DH, 0H

boot:
	cli ;No Interrupts
	cld ;Clear direction flag
	hlt ;Halt

; Clear rest with 0
times 510 - ($-$$) db 0
dw 0xAA55 ; Boot signature