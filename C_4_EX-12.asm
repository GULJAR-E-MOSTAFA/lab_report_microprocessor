.model small
.stack 100h
.code
main proc
    mov cx,128
    mov bl,10
    mov al,80h

next:
    mov dl,al
    mov ah,02h
    int 21h

    mov dl,' '
    int 21h

    inc al
    dec bl
    jnz skip

    mov bl,10
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    int 21h

skip:
    loop next

    mov ah,4Ch
    int 21h
main endp
end main