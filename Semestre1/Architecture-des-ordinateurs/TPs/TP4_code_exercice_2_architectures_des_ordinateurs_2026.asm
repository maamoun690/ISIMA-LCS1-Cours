
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

;  partie A
mov AX, 0xFFFF

;Proposer une instruction permettant seulement 
;de forcer le Bit N7 d'avoir la valeur 0,
;le resultat sera mis dans BX 

mov BX,AX
 
; Bx = 1 1 1 1  1 1 1 1  1 1 1 1  1 1 1 1 
; val= 1 1 1 1  1 1 1 1  0 1 1 1  1 1 1 1
;    = __________________________________

AND Bx, 0xFF7F 
;    = 1 1 1 1  1 1 1 1  0 1 1 1  1 1 1 1
; BX =    F        F       7       F          ok

;==================================================

;Proposer une instruction permettant seulement 
;de forcer le Bit N14 d'avoir la valeur 0,
;le resultat sera mis dans CX 
          
mov CX,AX         
          
; Cx = 1 1 1 1  1 1 1 1  1 1 1 1  1 1 1 1 
; val= 1 0 1 1  1 1 1 1  1 1 1 1  1 1 1 1
;    = __________________________________


 AND Cx, 0xBFFF 
;    = 1 0 1 1  1 1 1 1  1 1 1 1  1 1 1 1
; CX =    B        F       F       F         ok 


;==================================================
;Proposer une instruction permettant sumultanement
;de forcerle Bit N7 et Bit N14 d'avoir la valeur 0,
;le resultat sera mis dans DX 
   
 mov DX, AX  
; Dx = 1 1 1 1  1 1 1 1  1 1 1 1  1 1 1 1 
; val= 1 0 1 1  1 1 1 1  0 1 1 1  1 1 1 1
;    = __________________________________

 
 AND Dx, 0xBF7F 
;    = 1 0 1 1  1 1 1 1  0 1 1 1  1 1 1 1
; DX =    B        F       7       F         ok 



;================================================
; partie B)

mov AX, 0x0000

;Proposer une instruction permettant seulement 
;de forcer le Bit N2 d'avoir la valeur 1, 
;le resultat sera mis dans BX 

mov Bx,AX
; Bx = 0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0 
; val= 0 0 0 0  0 0 0 0  0 0 0 0  0 1 0 0 
;    = __________________________________
     
     
Or BX, 0x0004h 
; BX = 0 0 0 0  0 0 0 0  0 0 0 0  0 1 0 0 
; BX =  0        0         0         4       ok 
     
     
;================================================
;Proposer une instruction permettant seulement 
;de forcer le Bit N8 d'avoir la valeur 1, 
;le resultat sera mis dans CX 

mov Cx,AX
; Cx = 0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0 
; val= 0 0 0 0  0 0 0 1  0 0 0 0  0 0 0 0 
;    = __________________________________
     
     
Or CX, 0x0100h  
; CX = 0 0 0 0  0 0 0 1  0 0 0 0  0 0 0 0 
; CX =    0        1        0       0         ok


;=================================================
;Proposer une instruction permettant simultanement 
;de forcer le Bit N2 et Bit N8 d'avoir la valeur 1, 
;le resultat sera mis dans DX 

mov Dx,AX
; Dx = 0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0 
; val= 0 0 0 0  0 0 0 1  0 0 0 0  0 1 0 0 
;    = __________________________________
     
     
Or DX, 0x0104  
; DX = 0 0 0 0  0 0 0 1  0 0 0 0  0 1 0 0 
; DX =    0        1         0       4        ok

;===========================================

; partie C)

mov AX,0xDE02

;Proposer une instruction permettant d'inverser 
;seulement le Bit N6, le résultat sera mis dans BX 
mov BX, AX

; Bx = 1 1 0 1   1 1 1 0  0 0 0 0  0 0 1 0
; val= 0 0 0 0   0 0 0 0  0 1 0 0  0 0 0 0 
;    = ___________________________________

Xor BX, 0x0040  
; BX=  1 1 0 1   1 1 1 0  0 1 0 0  0 0 1 0
; BX=     D         E        4        2       ok

;================================================
;Proposer une instruction permettant d'inverser 
;seulement le Bit N15, le résultat sera mis dans CX 
mov CX, AX

; Cx = 1 1 0 1   1 1 1 0  0 0 0 0  0 0 1 0
; val= 1 0 0 0   0 0 0 0  0 0 0 0  0 0 0 0 
;    = ___________________________________

Xor CX, 0x8000  
; CX=  0 1 0 1   1 1 1 0  0 0 0 0  0 0 1 0
; CX=     5         E        0        2       ok    
          
          

;===========================================

;Proposer une instruction permettant d'inverser 
;semultanement le Bit N6 et le Bit N15,
; le résultat sera mis dans DX 
mov DX, AX

; Dx = 1 1 0 1   1 1 1 0  0 0 0 0  0 0 1 0
; val= 1 0 0 0   0 0 0 0  0 1 0 0  0 0 0 0 
;    = ___________________________________

Xor DX, 0x8040  
; DX=  0 1 0 1   1 1 1 0  0 1 0 0  0 0 1 0
; DX=     5         E        4        2      ok




ret




