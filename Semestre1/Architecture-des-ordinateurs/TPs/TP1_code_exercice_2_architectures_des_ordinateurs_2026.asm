
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

mov AX, 323;Charger le registre AX par le nombre décimal 323
mov BX, 0xAF23;Charger le registre BX par le nombre hexadécimal AF23
mov AH, 'C';Charger le registre AH par le code ASCII du caractère 'C'
mov BL, 'c';Charger le registre BL par le code ASCII du caractère 'c'
mov AH, BL; Charger le registre AH par le contenu du registre BL
mov BH, AL;Charger le registre BH par le contenu du registre AL
MOV AL, 1110100b;Charger le registre AL par le nombre binaire 11101001
Xchg AH, AL;Permuter les contenus des registres AH et BL
Xchg BH, AL;Permuter les contenus des registres BH et AL
ADD BX, AX;Faire la somme des registres AX et BX et le résultat sera mis dans BX
ADD AH, BH;Faire la somme des registres AH et BH et le résultat sera mis dans AH
Xchg AL, BH;Permuter les contenus des registres AL et BH
mov BX, 0x5C4D;Charger le registre BX par le nombre hexadécimal 5C4D
mov AX, 0x6F3A;Charger le registre AX par le nombre hexadécimal 6F3A
Xchg BH, AL;Permuter les contenus des registres BH et AL
Xchg AH, BL;Permuter les contenus des registres AH et BL
ADD BL, AH;Faire la somme des registres AH et BL et le résultat sera mis dans BL
add BH, AL;Faire la somme des registres AL et BH et le résultat sera mis dans BH
ADD Ah, 0x2C;Faire ajouter le registre AH la valeur 2C
ADD BH, 6D;Faire ajouter le registre BH la valeur 6D
ADD BX, AX;Faire la somme des registres AX et BX et le résultat sera mis dans BX
ADD AH, BH;Faire la somme des registres AH et BH et le résultat sera mis dans AH
Xchg AH, BH;Permuter les contenus des registres AH et BH


ret




