
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
     
;       AX=A54F    et Bx = B2C4

mov AX, 0xA54F
mov BX, 0xB2C4
cmp ax, bx


;       AX=AEF7  et Bx = 70DF

mov AX, 0xAEF7
mov BX, 0x70DF
cmp ax, bx




;       AX=605D  et Bx = C195

mov AX, 0x605D
mov BX, 0xC195
cmp ax, bx



;       AX=F004  et Bx = F189

mov AX, 0xF004
mov BX, 0xF189
cmp ax, bx


;       AX=5FF4  et Bx = 5EFF

mov AX, 0x5FF4
mov BX, 0x5EFF
cmp ax, bx 



;       AX=B54F  et Bx = B254

mov AX, 0xB54F
mov BX, 0xB254
cmp ax, bx

 
 
;       AX=5ED2  et Bx = 7FDF

mov AX, 0x5ED2
mov BX, 0x7FDF
cmp ax, bx






 
 


ret




              
              
              
              
              
              
              
              
              