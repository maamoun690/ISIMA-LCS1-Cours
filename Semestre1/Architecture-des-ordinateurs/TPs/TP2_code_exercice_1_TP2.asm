

org 100h  
;============================================
;   1er PARTIE
;appuyer sur emulate et avant l'execution 
;de la premiere instruction a l'aide de single step,
;faire un clic sur le bouton "aux" puis choisir "memoire" 
;puis selectionner "list" afin de visualiser les etats initiaux 
;des cases memoires a partir de l'adresse 0700:0000
mov AX,0x563A
mov [000h],AX
mov BX,0x3F6E
mov [002h],BX  
mov CX,0x48B6
mov [004h],CX 
mov DX,0x7C9D
mov [006h], DX  
mov AH, 0xFD
mov [008h], AH
mov BL,42
mov [009h],BL
mov AX, 0x12EF  
mov [009h],AX 
mov BX,0x1B2F
mov [003h],BX
mov [005h],AL

;  a la fin des ces instruction ,schematiser les cases 
; memoires d'adresses  [0700:0000]jusqu'a [0700:000A] 
; dans l'odre croissante c'est a dire de l'adresse [0700:0000] en bas 
; et l'adresse [7000:000A] en haut

;=============================================
;  2ieme PARTIE 
; pour chacune instruction des instructions qui suit, indiquer 
; le mode d'adressage et determiner le continu du premier 
; operande ( soit registre ou case(s) memoires) 
;  

mov SI,3
mov DI,5 
mov BP,0xA
mov BX,word ptr [0004h]
mov AH,byte ptr[0003h]  
add AL,BL  
mov [0008], AL 
Xchg BH,AL
mov [DI], AX
mov [BP],BL
mov DX, [0005h]
mov cL, [0006h] 
mov AX, 0x3BC5
mov [BP], AL
mov Cx, 0x87DF
mov [BP+DI], Cx
mov [SI], BX  
mov [BP+ SI], AH
mov BL, [BP + SI]
mov DX, [SI]

; De nouveau, Schematiser les cases 
; memoires d'adresses  [0700:0000]jusqu'a [0700:0010] 
; dans l'odre croissante c'est a dire l'adresse [0700:0000] en bas 
; et l'adresse [7000:0010] en haut
 

ret




