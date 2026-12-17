
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
            

;       ABFA + 10C7 

mov ax,0xABFA
mov bx,0x10C7
Add ax,bx

;      36FA +  A4C7   

mov ax,0x36FA
mov bx,0xA4C7
Add ax,bx
 
 

;      84DF + 786A    

mov ax,0x84DF
mov bx,0x786A
Add ax,bx
 
 
;     786A - DE03  =  786A + CV(DE03)

mov ax,0x786A
mov bx,0xDE03 
neg bx
add ax,bx

 
;    D48C - EE03  =  D48C + CV(EE03) 
 
mov ax,0xD48C
mov bx,0xEE03
neg bx
add ax,bx


;    1EF2 - 7E5D  =  1EF2 + CV(7E5D) 
 
mov ax,0x1EF2
mov bx,0x7E5D
neg bx
add ax,bx






ret




