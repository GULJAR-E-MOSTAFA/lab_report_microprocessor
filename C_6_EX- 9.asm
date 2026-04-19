.model small
.stack 100h
.code
main proc
    mov cx,128      ; 128 chars (80h-FFh)
    mov bl,10       ; 10 chars per line
    mov al,80h      ; start at 80h

loop1:
    mov dl,al
    mov ah,02h
    int 21h
    
    mov dl,' '      ; blank separator
    mov ah,02h
    int 21h
    
    inc al
    dec bl
    jnz loop2
    
    mov bl,10       ; reset counter
    mov dl,13       ; carriage return
    mov ah,02h
    int 21h
    mov dl,10       ; line feed
    int 21h

loop2:
    loop loop1
    
    mov ah,4Ch
    int 21h
main endp
end main
