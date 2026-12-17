
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h


.data
Tab db -9, 6, 2, 7, 3, -8, 4, 1, 6, 4, 1, -9,10, -20
LG_tab  EQU $-Tab  ;  longueur du Tab
.code 
    
    




; on compte le nombre des valeurs negatives dans la variable Tab

mov SI,0 ; indice tab initialiser a 0
mov DI,0 ; initialiser le nombre des valeurs negatives a 0
mov cx, LG_tab    ; nombres iterations a faire lorsque on execute loop egale a nombre des termes
                  ; dans le tab
label1: 
mov ah,tab[SI]
cmp ah,0
JL label2
label3: 
inc SI
loop label1 
jmp fin


label2:
inc DI
jmp label3 

       


fin:
ret






ret




