
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h


; 1er cas           
;val1 equ 0xFE23
;val2  equ 0xCFA6            

; 2ieme cas           

val1  equ 0x4FD6 
val2 equ 0x2C7E



mov ax, val1
mov bx, val2
mov Dx, ax
add Dx, bx
Cmp Dx,0
jG label1
label2:  
mov Cl, 3
SHL BX, Cl
mov Cl, 4
SHR Ax, CL
mov cl,2
ROR BL, cl 
jmp label3
label1:
mov Cl, 4
SHR Ah, Cl
mov Cl, 5
SHL Bl, CL
mov cl,2
RCL aL, cl
label3:
mov [000Ah],AX
mov [000Ch],Bx 


ret


;==================================================================
; 1er cas           
;val1 equ 0xFE23
;val2  equ 0xCFA6 

 

;mov ax, val1             Ax = FE23
;mov bx, val2             Bx = CFA6
;mov Dx, ax               Dx = FE23
;add Dx, bx               Dx= Dx + bx 

;                        1 1 1 1  1 1 1 0  0 0 1 0  0 0 1 1
;                     +  1 1 0 0  1 1 1 1  1 0 1 0  0 1 1 0
;                      _____________________________________
;                        1 1 0 0  1 1 0 1  1 1 0 0  1 0 0 1  
;                           C       D         C       9


;Cmp Dx,0             DX- 0 = res    et ZF = ?   et  SF = ?
;                     1 1 0 0  1 1 0 1  1 1 0 0  1 0 0 1
;                    -0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0
;                    ____________________________________
                                                          
                                                          
;                     1 1 0 0  1 1 0 1  1 1 0 0  1 0 0 1
;                +cv( 0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0)
;                    ____________________________________
                                                         
;   cv( 0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0) =
;       1 1 1 1  1 1 1 1  1 1 1 1  1 1 1 1 
;     +                                  1
;     _____________________________________
;       0 0 0 0  0 0 0 0  0 0 0 0  0 0 0 0  

; res =  1 1 0 0  1 1 0 1  1 1 0 0  1 0 0 1   ZF = 0  et SF = 1
;     
;         ===>  Dx<0
                 
;jG label1       la condition n'est pas vrai donc
;                        on passe a l'instruction suivante
;label2:  
;mov Cl, 3     ==>     CX = 0003
;SHL BX, Cl ==> decalge left de Bx (deja = CFA6) de 3 position 


;      apres decalge  ==> BX = 7 D 3 0


 
;mov Cl, 4     ===>   Cx= 0004
;SHR Ax, CL ===>decalage a droite de AX(deja =FE23)de 4 position 



;     apres decalage   ==>  AX = 0FE2   

;mov cl,2  ==> Cx = 0002
;ROR BL, cl ==> rotation a droite de BL(deja=30)de 2 positions



;     apres rotation   ==>  BL = 0 C   ==>BX=7 D 0 C

;jmp label3     saut sans condition vers label3
                                                       
                                                         
; mov [000Ah],AX  ==> enregistrer AX dans la case memoire [DS:000A]
;        [0700:000A] = adresse physique  700A et 700B 
;      car AX necessite deux cases memoires 

; mov [000Ch],Bx ==> enregistrer BX dans la case memoire [DS:000C]
;        [0700:000C] = adresse physique  700C et 700D 
;      car AX necessite deux cases memoires                                                         
                                                         
                                                         
                                                         
;=======================================================

; 2ieme cas 
;val1  equ 0x4FD6 
;val2 equ 0x2C7E



;mov ax, val1          ==> AX = 4FD6
;mov bx, val2          ==> BX = 2C7E
;mov Dx, ax        ==>    DX = 4FD6
;add Dx, bx        ==>  DX = DX + BX    
; 
;                      0 1 0 0  1 1 1 1   1 1 0 1  0 1 1 0
;                    + 0 0 1 0  1 1 0 0   0 1 1 1  1 1 1 0
;                    ______________________________________
;                      0 1 1 1  1 1 0 0   0 1 0 1  0 1 0 0 
;                         7        C         5       4



;Cmp Dx,0       ==>   DX - 0 = res     et ZF= ?  et SF=? 
; 
;            apres calcul binaire ( comme le cas precedente) res = Dx
;              
;       ZF = 0    et SF = 0     donc DX > 0

;jG label1     condition vraie donc saut vers label1
;
; label1:
;mov Cl, 4 ==> CX= 0004
;SHR Ah, Cl == decalage a droite le registre AH (deja = 4F) de 4 positions 

; apres decalage  ==>  AH = 04 

;mov Cl, 5  ==>   Cx = 0005
;SHL Bl, CL ==> decalage left BL( deja = 7E) de 5 positions

; apres decalage  BL= C0   donc BX= 2CC0  


;mov cl,2   ==>  CX = 0002
;RCL aL, cl   ==> rotation a gauche a travers CF  le registre al ( deja = D6)

; avant de faire l'operation nous devons savoir la valeur du CF ( qui deja obtenu selon
;     la derniere instruction qui est SHL Bl, CL   ==> on obtient CF = 1

;  apres rotation on obtient   AL = 5B    et AX devient AX=045B                                                       
;label3:
; mov [000Ah],AX  ==> enregistrer AX dans la case memoire [DS:000A]
;        [0700:000A] = adresse physique  700A et 700B 
;      car AX necessite deux cases memoires 

; mov [000Ch],Bx ==> enregistrer BX dans la case memoire [DS:000C]
;        [0700:000C] = adresse physique  700C et 700D 
;      car AX necessite deux cases memoires                                                         
                                                      






















