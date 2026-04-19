.MODEL SMALL
.STACK 100H
.DATA
PROMPT DB 'ENTER A STRING OF CAPITAL LETTERS: $'
RESULT DB 10, 13, 'THE LONGEST CONSECUTIVELY INCREASING STRING IS: $'
BUFFER DB 80 DUP(?)
MAX_START DW 0
MAX_LEN DW 0
CUR_START DW 0
CUR_LEN DW 0
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Display Prompt
    LEA DX, PROMPT
    MOV AH, 9
    INT 21H

    ; Read characters until Carriage Return
    LEA SI, BUFFER
READ_LOOP:
    MOV AH, 1
    INT 21H
    CMP AL, 0DH          ; Is it Carriage Return?
    JE PROCESS_STR
    MOV [SI], AL
    INC SI
    JMP READ_LOOP

PROCESS_STR:
    ; SI holds total length of string now
    LEA DI, BUFFER
    CMP SI, DI           ; Was string empty?
    JE EXIT

    MOV MAX_LEN, 1       ; Initialize counts
    MOV MAX_START, DI
    MOV CUR_LEN, 1
    MOV CUR_START, DI

    INC DI               ; Start comparing from 2nd char

COMPARE_LOOP:
    CMP DI, SI
    JAE END_COMPARE      ; If end of string reached

    MOV AL, [DI]
    MOV BL, [DI-1]
    CMP AL, BL
    JG INCREASING        ; If current > previous

    ; If sequence breaks, check if current was longest
    MOV CX, CUR_LEN
    CMP CX, MAX_LEN
    JLE RESET_CUR
    MOV MAX_LEN, CX
    MOV DX, CUR_START
    MOV MAX_START, DX

RESET_CUR:
    MOV CUR_START, DI
    MOV CUR_LEN, 1
    JMP NEXT_CHAR

INCREASING:
    INC CUR_LEN

NEXT_CHAR:
    INC DI
    JMP COMPARE_LOOP

END_COMPARE:
    ; Final check if last sequence was the longest
    MOV CX, CUR_LEN
    CMP CX, MAX_LEN
    JLE DISPLAY_RES
    MOV MAX_LEN, CX
    MOV DX, CUR_START
    MOV MAX_START, DX

DISPLAY_RES:
    LEA DX, RESULT
    MOV AH, 9
    INT 21H

    ; Print longest substring
    MOV CX, MAX_LEN
    MOV SI, MAX_START
PRINT_LOOP:
    MOV DL, [SI]
    MOV AH, 2
    INT 21H
    INC SI
    LOOP PRINT_LOOP

EXIT:
    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN




