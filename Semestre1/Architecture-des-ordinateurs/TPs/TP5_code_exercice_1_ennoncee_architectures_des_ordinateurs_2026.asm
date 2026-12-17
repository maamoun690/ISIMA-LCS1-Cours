
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h 

; 1er cas
;mov ax,0xC7ED
;mov bx,0xAFB8 

; 2ieme cas
;mov ax,0xC7ED
;mov bx,0xC7ED


; 3ieme cas
mov ax,0xAFB8
mov bx,0xC7ED


cmp ax,bx
JZ label1
JG label2
jL label3
label1:
AND AH,BL
OR  BH,AL
jNP  label4
label2:
XOR AX,BX
jmp fin 
label3:
ADD BX,AX
cmp AX,BX
JNZ Label2 
label4:
mov Cx,4
   
fin:
ret

;===============================================================
;===============================================================
; 1er  cas :

; mov ax; 0xC7ED             AX = C7ED        
; mov bx, 0xAFB8             BX = AFB8
; cmp ax,bx           ax-Bx = res       
;                      1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                    - 1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0
;                     ____________________________________  

;                      1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                 + cv(1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0)
;                     ____________________________________
                                                          
;  cv(1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0) =                                                           
                                                          
;     0 1 0 1  0 0 0 0  0 1 0 0  0 1 1 1
;    +                                 1
;    ___________________________________
;     0 1 0 1  0 0 0 0  0 1 0 0  1 0 0 0    
; 
;
;                        1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                      + 0 1 0 1  0 0 0 0  0 1 0 0  1 0 0 0 
;                       ___________________________________
;                        0 0 0 1  1 0 0 0  0 0 1 1  0 1 0 1       ===>  ZF=0,  SF=0    
;
;                             
;                            donc AX > BX



; JZ label1     ZF = 0   pas saut      on passe a l'instruction suivante
; JG label2     sauter si AX > BX vers label2     oui on saute vers label2
;label2:
; XOR AX,BX    ===>    AX = AX   Xor  BX 
;                       1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1 
;         xor           1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0  
;                      ___________________________________
;                       0 1 1 0  1 0 0 0  0 1 0 1  0 1 0 1
;              AX  =       6         8       5       5

; jmp fin       saut sans condition vers etiquette fin
;           
; fin:
; ret        fin programme

;===================================================================
;===================================================================




; 2ieme  cas :

; mov ax; 0xC7ED             AX = C7ED        
; mov bx, 0xC7ED             BX = C7ED
; cmp ax,bx           ax-Bx = res       
;                      1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                    - 1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                     ____________________________________  

;                      1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                 + cv(1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1)
;                     ____________________________________
                                                          
;  cv(1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1) =                                                           
                                                          
;     0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 0
;    +                                 1
;    ___________________________________
;     0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 1   
; 
;
;                        1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                      + 0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 1 
;                       ___________________________________
;                        0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0       ===>  ZF=1,  SF=0    
;
;                             
;                            donc AX = BX
; JZ label1       oui la condition est vraie  donc on saut vers label1

;label1:
;AND AH,BL           AH = AH  AND  BL  ==>  AH = C7 . ED
                    
;                     1 1 0 0  0 1 1 1
;                .    1 1 1 0  1 1 0 1
;                 ______________________
;                     1 1 0 0  0 1 0 1
;                        C        5           ===>   AH = C5      ==> AX = C5ED
                           
; OR  BH,AL         BH = BH   OR   AL    ===>  BH =  C7  OR  ED

;                      1 1 0 0   0 1 1 1
;             or       1 1 1 0   1 1 0 1
;                     ___________________
;                      1 1 1 0   1 1 1 1     ===> BH = EF     ===> BX = EFED                                                
                                                          
                                                          
; jNP  label4      on determine PF pour la derniere operation      PF = 0 ( 7 bit 1  non paire)                                                         
;             donc la conditin est vraie et on doit sauter vers label4

;

;label4:
; mov Cx,4      ===> CX = 0004

;fin:
;ret              ===>  fin execution 

;========================================================
;========================================================


                                                          
                                                          
                                                          
                                                          
                                                          
;==========================================================
;=========================================================


; 3ieme cas 

; mov ax; 0xAFB8             AX = AFB8        
; mov bx, 0xC7ED             BX = C7ED
; cmp ax,bx           ax-Bx = res       
;                     

;                      1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0
;                    - 1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1
;                    
;                     ____________________________________  

;                      
;                      1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0
;                 + cv(1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1)
;                 
;                     ____________________________________
                                                          
;  cv(1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1) =                                                           
                                                          
;     0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 0
;    +                                 1
;    ___________________________________
;     0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 1    
; 
;
;                        1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0
;                      + 0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 1  
;                       ___________________________________
;                        1 1 1 0  0 1 1 1  1 1 0 0  1 0 1 1       ===>  ZF=0,  SF=1  


;         ===> AX < BX                                                      
                                                          
;JZ label1       condition non verifiee   donc pas saut  on passe a l'instruction suivante
;JG label2       condition non verifiee   donc pas saut  on passe a l'instruction suivante
;jL label3       condition vraie   donc  on faisant un saut vers label3

;label3:
; ADD BX,AX   ==>    BX = BX ADD AX     ==>  Bx =  C7ED ADD AFB8 

;                                                                  
                                                          
;                                1 1 0 0  0 1 1 1  1 1 1 0  1 1 0 1                          
;                 add            1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0
;                               ____________________________________
;                                0 1 1 1  0 1 1 1  1 0 1 0  0 1 0 1

;                 BX =               7       7        A         5 
                                                  


; cmp AX,BX    ===>   AX-BX = resultat      et ZF = ?  et SF = ?


;              AFB8 - 77A5 =  
;                               1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0       
;                              -0 1 1 1  0 1 1 1  1 0 1 0  0 1 0 1
;                              ____________________________________


;                               1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0       
;                          + cv(0 1 1 1  0 1 1 1  1 0 1 0  0 1 0 1)
;                              ____________________________________k
;                                    

;     cv(0 1 1 1  0 1 1 1  1 0 1 0  0 1 0 1) =
;        
;        1 0 0 0  1 0 0 0  0 1 0 1  1 0 1 0
;       +                                 1                                                       
;       _____________________________________
;        1 0 0 0  1 0 0 0  0 1 0 1  1 0 1 1
;                    
;                               1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0       
;                            +  1 0 0 0  1 0 0 0  0 1 0 1  1 0 1 1
;                              ____________________________________                         
;                               0 0 1 1  1 0 0 0  0 0 0 1  0 0 1 1    ==>  ZF = 0  et SF = 0
;   AX > BX                                                                  

; JNZ Label2    condition validee donc on saute vers label2
; label2:
; XOR AX,BX      ===>     AX =  AX   Xor  BX      ===>  AX = AFB8 XOR 77A5 

;  
;                               1 0 1 0  1 1 1 1  1 0 1 1  1 0 0 0       
;                      Xor      0 1 1 1  0 1 1 1  1 0 1 0  0 1 0 1
;                              ____________________________________                       
;                               1 1 0 1  1 0 0 0  0 0 0 1  1 1 0 1 

;                AX =               D       8        1         D 
   
; jmp fin     saut vers fin
;
; fin:
; ret      fin programme                                                          
                                                          































