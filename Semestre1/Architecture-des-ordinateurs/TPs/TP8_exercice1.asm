
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h 



;condition validee
;val1 equ 0x8008  
;val1 equ 0xAF2B
;val1 equ 0xE56D
;condition non validee
;val1 equ 0x9148
val1 equ 0xAF27
;val1 equ 0x3C48
;val1 equ 0xF456



val1 equ 0x8534

MOV AX, val1 
MOV DX, AX  ;   prendre une copie du valeur a tester a mettre dans DX 
            ; a fin de tester a la fois BitN3 = 1 et le bitN12 = 0  en faisant :
                 ;  XXXX  XXXX  XXXX  XXXX 
            ; AND   0001  0000  0000  1000 
            ;        1     0      0    8
                 ; _______________________
            ;DX =   000X  0000  0000  X000
            ;cmp    0000  0000  0000  1000
            ;         0    0     0      8
            ;      _______________________
            ;               resultat         et ZF = ?  et SF = ?
            ;       si ZF=1 donc (le bitN3 = 1  et le bitN12 = 0 ) si non cette
            ;        condition n'est pas satifaite
                 

AND DX, 1008h
CMP DX, 0008h
JZ label1:    
label2:
MOV CL, 2
ROR AX, CL
MOV CX, 0xB
jmp fin_procedure1
Label1:
MOV CL, 3
SHL AX, CL
MOV CX, 0xA
    
fin_procedure1:
ret




