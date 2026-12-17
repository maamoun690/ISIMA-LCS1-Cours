
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h   

; ok verifier

.data
Tab1 db 1, 2, 3, -6, 5, 6, 7 , 8, 9, 10 
LG1 EQU $-Tab1 
.code 
Mov SI,0
Mov AL, Tab1[SI]
Mov CX, LG1-1 
Label2:
Inc SI
ADD AL,Tab1[SI] 
Loopnz Label2
ret




;=============================================  
; mov SI, 0        ==>  SI = 0000
;Mov AL, Tab1[SI]  ==> AL = Tab1[0]= 1
;Mov CX, LG1-1     ==> CX = 10 - 1 = 9  
; Label2 :
;Inc SI      ==> SI=SI+1   ==> SI=1
;ADD AL, Tab1[1]     ==>   AL = AL + Tab1[1] = 1 + 2 = 3       avec ZF = 0

;LoopnZ label2    ==> CX=CX-1 = 8     et puisque ZF=0  ==>  saut vers label2
;    inc SI   ==> SI = SI + 1 = 2
;    ADD AL, Tab1[2] ==> AL = AL + 3 = 6        avec ZF = 0
;Loopnz label2    ==> CX=CX-1 = 7   et  puisque ZF = 0   ==>  saut vers label2  
;    inc SI   ==> SI = SI + 1 = 3
;    ADD AL, Tab1[3] ==> AL = AL + -6 = 0       avec ZF = 1
;LoopnZ label2    ==> CX=CX-1 = 6   et puisque ZF =1   ==>  pas saut vers label2
;                     et doit sortir du boucle et on passe vers l'instruction suivante

; ret   ==> fin execution     












 