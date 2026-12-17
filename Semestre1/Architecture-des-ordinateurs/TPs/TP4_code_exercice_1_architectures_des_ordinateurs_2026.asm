
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov Ax,0xC3E7     ; AX = C3E7 
; AX =    1 1 0 0  0 0 1 1   1 1 1 0   0 1 1 1


not AX            ; AX = 3C18

; AX   =  0 0 1 1  1 1 0 0   0 0 0 1   1 0 0 0
; AX         3        C         1        8

mov Bx,0x3FA5     ; BX = 3FA5 

; BX  =  0 0 1 1   1 1 1 1  1 0 1 0    0 1 0 1

Or BX,AX          ; BX = 3FA5 + 3C18 

; AX         3        C         1        8
; AX   =  0 0 1 1  1 1 0 0  0 0 0 1   1 0 0 0
; BX   =  0 0 1 1  1 1 1 1  1 0 1 0   0 1 0 1
;         _____________________________________
 
;         0 0 1 1  1 1 1 1  1 0 1 1   1 1 0 1
; BX          3         F     B          D     

mov Cx,0xE2DA     ; CX = E2DA
;   Cx =   1 1 1 0  0 0 1 0  1 1 0 1  1 0 1 0


AND Cx, AX        ; CX = E2DA . 3C18 
;   Cx =   1 1 1 0  0 0 1 0  1 1 0 1  1 0 1 0
;   AX  =  0 0 1 1  1 1 0 0  0 0 0 1  1 0 0 0 
;       _____________________________________
;          0 0 1 0  0 0 0 0  0 0 0 1  1 0 0 0
;   CX =      2        0       1         8


mov Dx,0x4FE8     ; DX = 4FE8 
; DX  =  0 1 0 0  1 1 1 1  1 1 1 0  1 0 0 0

Xor Dx, AX        ; DX = 4FE8 XOR 3C18
; DX  =  0 1 0 0  1 1 1 1  1 1 1 0  1 0 0 0
; AX  =  0 0 1 1  1 1 0 0  0 0 0 1  1 0 0 0 
;     = ___________________________________
;        0 1 1 1  0 0 1 1  1 1 1 1  0 0 0 0 
;           7        3       F        0 


ret




