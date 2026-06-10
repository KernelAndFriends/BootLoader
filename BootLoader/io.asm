; Input/Output stuff
; BIOS boots into standard VGA text mode (80 cols x 25 rows)

MovCursor:
	mov ah,0x02		; Set cursor position
	; DH already has Y coordinate
	; DL already has X coordinate
	xor bh,bh		; Page 0
	int 0x10		; BIOS Video Services interrupt
	ret

PutChar:
	mov ah,0x09		; Write character and attribute
	; AL already consists of character to print
	; BL already consists of text color
	; CX already consists of number of times to repeat
	xor bh,bh		; Page 0
	int 0x10		; BIOS Video Services interrupt
	ret

Print:
	; String start memory address is at DS:SI
	lodsb			; Loads byte from [DS:SI] into AL and increments SI
	test al,al		; Check if 0 (null)
	jz .PrintDone	; Go to PrintDone if null
	mov cx,1		; Counter 1
	mov bl,0x0F		; Black background, bright white foreground
	call PutChar	; Print
	inc dl			; Increment X coord
	cmp dl,80		; Check if cursor reached right edge
	jl .SetCursor	; If not, continue
	xor dl,dl		; If yes, carriage return
	inc dh			; Increase Y coord
	cmp dh,25		; Check if cursor reached bottom edge
	jl .SetCursor	; If not, continue
	xor dh,dh		; If yes, go to top left
.SetCursor:
	call MovCursor	; Move cursor
	jmp Print 		; Continue

.PrintDone:
	ret