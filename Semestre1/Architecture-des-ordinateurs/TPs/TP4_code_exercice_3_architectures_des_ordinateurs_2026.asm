
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov AX,0xAD4F
; etat initial AX =    A        D        4        F
;                   1 0 1 0  1 1 0 1  0 1 0 0  1 1 1 1 

; XOR               1 1 0 1  0 0 1 0  1 0 0 0  0 1 1 1
;                       D       2       8        7
;                 _____________________________________

; etat final  AX =  0 1 1 1  1 1 1 1  1 1 0 0  1 0 0 0
;                     7        F        C        8
 
Xor AX, 0xD287    ;  ok 
ret




