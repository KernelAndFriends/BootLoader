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

	; Set ES:BX to 0x50:0x0 to denote that the sector needs to be loaded at that address
	mov ax,0x50
	mov es,ax
	xor bx,bx

	mov al,1		;Read 1 sector
	mov ch,0		;Track 0
	mov cl,2		;Read 2nd sector
	mov dh,0		;Head 0
	mov dl,0		;Drive 0

	mov ah,0x02		;Read sector from disk
	int 0x13		;Call BIOS routine
	jmp 0x0:0x500	;Far jump and execute sector. Changed it from 0x50:0x0 to 0x0:0x500 due to gdb considering only eip and not cs:eip

	hlt				;Halt

%include "io.asm"

; Clear rest with 0
times 510 - ($-$$) db 0
dw 0xAA55	; Boot signature