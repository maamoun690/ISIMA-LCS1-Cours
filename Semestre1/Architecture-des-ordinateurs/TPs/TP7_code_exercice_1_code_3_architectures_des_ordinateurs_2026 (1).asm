
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h 

; ok verifier

.data
Tab2 db 1, -1, 2, -2, 3, -3, 4, -5, 6, -6, 7, -7
LG_tab2  EQU $-Tab2  ; 
.code  

Mov DL,-1 
Mov SI,0 
Mov CX, LG_tab2-1
Label3: 
Inc DL
Mov BL, Tab2[SI]
Inc SI
Mov BH, Tab2[SI] 
Inc SI
ADD BH,BL 
Loopz Label3  

ret

 
;=================================================
; mov Dl, -1       ===>  DL= FF    (-1)
; Mov SI,0         ===>  SI= 0000
; Mov CX, LG_tab2-1    ===>  CX = 12 - 1 = 0B (11) 
; Label 3:
;        Inc DL        ==> DL = DL + 1 = 00
;        Mov BL, Tab2[SI]    ==>  BL = 01
;        inc SI        ==> SI = SI + 1  = 1 
;        Mov BH, Tab2[SI]  ==>   BH = FF  (-1)
;        inc SI        ==> SI = SI + 1  = 2
;        ADD BH,BL     BH = BH + BL   = 01 + FF(-1) = 00  ZF = 1
; Loopz label3   ==>  CX=CX-1 =  10  
;             et puisque  FZ = 1   dans saut vers label3
; Label 3:
;        Inc DL        ==> DL = DL + 1 = 01
;        Mov BL, Tab2[SI]    ==>  BL = 02
;        inc SI        ==> SI = SI + 1  = 3 
;        Mov BH, Tab2[SI]  ==>   BH = FE  (-2)
;        inc SI        ==> SI = SI + 1  = 4
;        ADD BH,BL     BH = BH + BL   = 02 + FE(-2) = 00  ZF = 1
; Loopz label3   ==>  CX=CX-1 =  9   
;             et puisque  FZ = 1   dans saut vers label3   
; Label 3:
;        Inc DL        ==> DL = DL + 1 = 02
;        Mov BL, Tab2[SI]    ==>  BL = 03
;        inc SI        ==> SI = SI + 1  = 5 
;        Mov BH, Tab2[SI]  ==>   BH = FD  (-3)
;        inc SI        ==> SI = SI + 1  = 6
;        ADD BH,BL     BH = BH + BL   = 03 + FD(-3) = 00  ZF = 1
; Loopz label3   ==>  CX=CX-1 =  8   
;             et puisque  FZ = 1   dans saut vers label3
; Label 3:
;        Inc DL        ==> DL = DL + 1 = 03
;        Mov BL, Tab2[SI]    ==>  BL = 04
;        inc SI        ==> SI = SI + 1  = 6 
;        Mov BH, Tab2[SI]  ==>   BH = FB  (-5)
;        inc SI        ==> SI = SI + 1  = 7
;        ADD BH,BL     BH = BH + BL   = 04 + FB(-5) = FF(-1)  ZF = 0
; Loopz label3   ==>  CX=CX-1 =  7   
;            et puisque  FZ = 0   danc pas de  saut vers label3
;               et on passe a l'instruction suivante
; ret      ==> fin execution  



 
 
 
 
 
 
 
 
 
 
  