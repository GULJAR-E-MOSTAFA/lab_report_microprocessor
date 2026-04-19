.MODEL SMALL
.STACK 100H
.DATA
MSG DB 0DH,0AH,'THE SUM OF $'
MSG2 DB ' AND $'
MSG3 DB ' IS $'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ; print '?'
    MOV DL, '?'
    MOV AH, 2
    INT 21H

    ; read first digit
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV BL, AL

    ; read second digit
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV BH, AL

    ; newline + "THE SUM OF"
    LEA DX, MSG
    MOV AH, 9
    INT 21H

    ; print first digit
    MOV DL, BL
    ADD DL, 30H
    MOV AH, 2
    INT 21H

    ; print " AND "
    LEA DX, MSG2
    MOV AH, 9
    INT 21H

    ; print second digit
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 2
    INT 21H

    ; print " IS "
    LEA DX, MSG3
    MOV AH, 9
    INT 21H

    ; sum calculation
    MOV AL, BL
    ADD AL, BH
    ADD AL, 30H

    ; print sum
    MOV DL, AL
    MOV AH, 2
    INT 21H

    ; exit program
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN