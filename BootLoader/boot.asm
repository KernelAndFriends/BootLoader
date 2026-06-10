;Simple Bootloader

ORG 0x7C00
BITS 16

start: 
	jmp boot

msg db "Booted!",0H

boot:
	cli				;No Interrupts
	cld				;Clear direction flag
	xor dx,dx		;Clear DX for cursor
	call MovCursor	;Set cursor to top left
	xor ax,ax		;Clear AX
	mov ds,ax		;Set segment to 0
	mov si,msg		;Set offset to message start
	call Print		;Print message
	hlt				;Halt

%include "io.asm"

; Clear rest with 0
times 510 - ($-$$) db 0
dw 0xAA55	; Boot signature