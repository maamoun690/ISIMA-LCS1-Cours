
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov SI, 3
mov DI, 5
mov BP, 0xA
mov BX, word ptr [0004h]
mov AH, byte ptr [0003h]
add AL, BL
mov [0008], AL
Xchg BH, AL
mov [DI], AX
mov [BP], BL
mov DX, [0005h]
mov cL, [0006h]
mov AX, 0x3BC5
mov [BP], AL
mov Cx, 0x87DF
mov [BP+DI], Cx
mov [SI], BX
mov [BP+ SI], AH
mov BL, [BP + SI]
mov DX, [SI]

ret




