.MODEL SMALL
.STACK 100H
.DATA
    MSG1 DB 'ENTER A HEX DIGIT: $'
    MSG2 DB 0DH, 0AH, 'IN DECIMAL IT IS 1$' ; Includes newline (0DH, 0AH)
    CHAR DB ?

.CODE
MAIN PROC
    ; Initialize data segment
    MOV AX, @DATA
    MOV DS, AX

    ; Display prompt: "ENTER A HEX DIGIT: "
    LEA DX, MSG1
    MOV AH, 09H
    INT 21H

    ; Read a single hex digit (A-F)
    MOV AH, 01H
    INT 21H
    MOV CHAR, AL

    ; Display second message: "IN DECIMAL IT IS 1"
    ; Note: For A-F, the decimal equivalent always starts with '1' (10-15)
    LEA DX, MSG2
    MOV AH, 09H
    INT 21H

    ; Calculate second digit (hex - 11H)
    ; ASCII 'A' is 41H. 'A' in decimal is 10. 
    ; To print the '0' of '10', we subtract 11H from 'A' (41H - 11H = 30H, which is '0')
    MOV DL, CHAR
    SUB DL, 11H     ; Convert 'A' to '0', 'B' to '1', etc.

    ; Display the second digit
    MOV AH, 02H
    INT 21H

    ; Exit program
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
