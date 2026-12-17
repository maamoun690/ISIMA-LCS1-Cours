
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov AX,0x563A
mov [000h], AX
mov BX, 0x3F6E
mov [002h], BX
mov CX, 0x48B6
mov [004h], CX
mov DX, 0x7C9D
mov [006h], DX
mov AH, 0xFD
mov [008h], AH
mov BL, 42
mov [009h], BL
mov AX, 0x12EF
mov [009h], AX
mov BX,0x1B2F
mov [003h], BX
mov [005h], AL

ret




