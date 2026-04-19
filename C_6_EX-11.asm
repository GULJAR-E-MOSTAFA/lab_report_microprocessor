.MODEL SMALL
.STACK 100H
.DATA
MSG1 DB 10,13,'ENTER A HEX DIGIT: $'
MSG2 DB 10,13,'IN DECIMAL IT IS: $'
MSG3 DB 10,13,'DO YOU WANT TO DO IT AGAIN? $'
MSG4 DB 10,13,'ILLEGAL CHARACTER- TRY AGAIN: $'
FAIL_MSG DB 10,13,'TOO MANY ILLEGAL ENTRIES. PROGRAM TERMINATED.$'
TRIES DB 3
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

START:
    MOV TRIES, 3         ; Reset attempts
    LEA DX, MSG1
    MOV AH, 9
    INT 21H
    JMP GET_INPUT

ASK_AGAIN:
    LEA DX, MSG4
    MOV AH, 9
    INT 21H

GET_INPUT:
    MOV AH, 1
    INT 21H
    MOV BL, AL

    ; Check if 0-9
    CMP BL, '0'
    JB ILLEGAL
    CMP BL, '9'
    JBE NUMERAL

    ; Check if A-F
    CMP BL, 'A'
    JB ILLEGAL
    CMP BL, 'F'
    JBE HEX_LETTER

ILLEGAL:
    DEC TRIES            ; Decrement attempt counter
    JZ FAILED            ; If 0, terminate
    JMP ASK_AGAIN        ; Otherwise prompt again

FAILED:
    LEA DX, FAIL_MSG
    MOV AH, 9
    INT 21H
    JMP EXIT

NUMERAL:
    LEA DX, MSG2
    MOV AH, 9
    INT 21H
    MOV DL, BL
    MOV AH, 2
    INT 21H
    JMP REPEAT_PROMPT

HEX_LETTER:
    LEA DX, MSG2
    MOV AH, 9
    INT 21H
    MOV DL, '1'
    MOV AH, 2
    INT 21H
    SUB BL, 11H          ; Convert 'A'-'F' to '0'-'5'
    MOV DL, BL
    MOV AH, 2
    INT 21H

REPEAT_PROMPT:
    LEA DX, MSG3
    MOV AH, 9
    INT 21H
    MOV AH, 1
    INT 21H
    CMP AL, 'y'
    JE START
    CMP AL, 'Y'
    JE START

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
