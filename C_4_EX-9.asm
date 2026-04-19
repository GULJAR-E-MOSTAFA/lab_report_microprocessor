.MODEL SMALL
.STACK 100H

.DATA
PROMPT DB 'ENTER THREE INITIALS: $'

.CODE
MAIN PROC

    MOV AX, @DATA
    MOV DS, AX

    ; print prompt
    LEA DX, PROMPT
    MOV AH, 9
    INT 21H

    ; input 3 initials
    MOV AH, 1
    INT 21H
    MOV BL, AL

    MOV AH, 1
    INT 21H
    MOV BH, AL

    MOV AH, 1
    INT 21H
    MOV CL, AL

    ; newline (correct way)
    MOV DL, 0DH
    MOV AH, 2
    INT 21H

    MOV DL, 0AH
    MOV AH, 2
    INT 21H

    ; print 1st
    MOV DL, BL
    MOV AH, 2
    INT 21H

    ; newline
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    MOV AH, 2
    INT 21H

    ; print 2nd
    MOV DL, BH
    MOV AH, 2
    INT 21H

    ; newline
    MOV DL, 0DH
    MOV AH, 2
    INT 21H
    MOV DL, 0AH
    MOV AH, 2
    INT 21H

    ; print 3rd
    MOV DL, CL
    MOV AH, 2
    INT 21H

    ; exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN



