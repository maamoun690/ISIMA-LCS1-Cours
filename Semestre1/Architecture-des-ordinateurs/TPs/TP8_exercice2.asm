
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
   
; condition validee
; val1 equ 0x04AF
; val1 equ 0xAFFF
; val1 equ 0xE004
; condition non validee
; val1 equ 0x80FF
 val1 equ 0x45C2

MOV BX, val1 
MOV DX, BX       ; prendre une copie du valeur a tester a mettre dans DX 
                 ; on commence de tester la 1er condition  BitN6 = 0 
                 ;  XXXX  XXXX  XXXX  XXXX 
            ; AND   0000  0000  0100  0000 
            ;        0      0    4     0
            ;      _______________________
            ;DX =   0000  0000  0X00  0000
            ;cmp    0000  0000  0000  0000
            ;        0     0      0     0
            ;      _______________________
            ;               resultat         et ZF = ?  et SF = ?
            ;       si ZF=1 donc le bitN6 = X = 0  si non ce bitN6 = X= 1
                 
AND DX, 0040h    
CMP DX, 0000h
JZ label1        ; si vraie, on saute directe vers label1 et n'est pas necessaire de 
                  ; tester le bitN13 
                  ; si non on doit recopie la valeur de BX de nouveau dans Dx
                  ; pour tester le BitN13 
MOV DX,BX    
            ;pour tester le BitN13 = 0 (?) 
                 ;  XXXX  XXXX  XXXX  XXXX 
            ; AND   0010  0000  0000  0000 
            ;         2    0      0    0
            ;       _______________________
            ;DX =   00X0  0000  0000  0000
            ;cmp    0010  0000  0000  0000
            ;         2     0     0    0 
            ;      _______________________
            ;               resultat         et ZF = ?  et SF = ?
            ;       si ZF=1 donc le bitN13 = X = 1  si non ce bitN13 = X= 0

AND DX,2000h
cmp DX,2000h
JZ label1         
label2:
MOV CL, 4
ROR BX, CL
MOV CX, 0xD
jmp fin_procedure2
Label1:
MOV CL, 3
ROL BX, CL
MOV CX, 0xC
    
fin_procedure2:
ret











