
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h 

; ok verifier 

.data
Tab1 db 1, 2, 3, -6, 5, 6, 7 , 8, 9, 10 
LG1 EQU $-Tab1  
.code 
    
    
Mov SI, 0    
Mov AH, Tab1[SI]
Mov CX, LG1-1 
Label1:
Inc SI
ADD AH,Tab1[SI] 
Loop Label1
  

ret

 
;=============================================  
; mov SI, 0        ==>  SI = 0000
;Mov AH, Tab1[SI]  ==> AH = Tab1[0]= 1
;Mov CX, LG1-1     ==> CX = 10 - 1 = 9  
; Label1 :
;Inc SI      ==> SI=SI+1   ==> SI=1
;ADD AH, Tab1[1]     ==>   AH = AH + Tab1[1] = 1 + 2 = 3

;Loop label1    ==> CX=CX-1 = 8   ==>  saut vers label1
;    inc SI   ==> SI = SI + 1 = 2
;    ADD AH, Tab1[2] ==> AH = AH + 3 = 6
;Loop label1    ==> CX=CX-1 = 7   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 3
;    ADD AH, Tab1[3] ==> AH = AH + -6 = 0
;Loop label1    ==> CX=CX-1 = 6   ==>  saut vers label1 
;    inc SI   ==> SI = SI + 1 = 4
;    ADD AH, Tab1[4] ==> AH = AH + 5 = 5
;Loop label1    ==> CX=CX-1 = 5   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 5
;    ADD AH, Tab1[5] ==> AH = AH + 6 = 0B  (11)    
;Loop label1    ==> CX=CX-1 = 4   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 6
;    ADD AH, Tab1[6] ==> AH = AH + 7 = 12h  (18)  ; 
;Loop label1    ==> CX=CX-1 = 3   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 7
;    ADD AH, Tab1[7] ==> AH = AH + 8 = 1A  (26)  ;  
;Loop label1    ==> CX=CX-1 = 2   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 8
;    ADD AH, Tab1[8] ==> AH = AH + 9 = 23h  (35)  ; 
;Loop label1    ==> CX=CX-1 = 1   ==>  saut vers label1  
;    inc SI   ==> SI = SI + 1 = 9
;    ADD AH, Tab1[9] ==> AH = AH + 10 = 2D  (45)  ; 
 
;Loop label1    ==> CX=CX-1 = 0   ==>   pas de saut   ==> on passe a instruction suivante

; ret   ==> fin execution     

 




 
 
 
 
 
 
 
 
 