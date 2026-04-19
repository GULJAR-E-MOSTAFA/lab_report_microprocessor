.MODEL SMALL
.STACK 100H

.DATA
LINE DB '**********',0DH,0AH,'$'

.CODE
MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

    MOV CX,10

PRINT:
    LEA DX,LINE
    MOV AH,9
    INT 21H
    LOOP PRINT

    MOV AH,4CH
    INT 21H

MAIN ENDP
END MAIN

