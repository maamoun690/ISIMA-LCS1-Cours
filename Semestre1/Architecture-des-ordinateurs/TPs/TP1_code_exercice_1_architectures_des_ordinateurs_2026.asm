
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h
Mov AL, 5
Mov AH, 15
Mov BL, 15h
Mov AH, 0x3F
Mov AX, 15h  
Mov BL, 01101011b 
Mov AL, 'a'
Mov AH, 'b'
Mov AX, 'a'
Mov AH, 'c'
Mov AX, 'ab'
Mov BH, 'e'
Mov BX ,'t'
Mov BX ,'et'
Mov AX, BX
Mov BH, AL
MOV AX, 0A243h
Mov AX,0xA2F5 
Mov BX, 0x24CA
Xchg AX, BX
Mov BH, 40
Mov AL, 40h
Xchg BX, AX
ADD AL, BH
Mov BH, AH
ADD BX, AX
Xchg BX, AX






ret




