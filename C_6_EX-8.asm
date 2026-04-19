.model small
.stack 100h
.code
main proc
    mov ah,02h
    mov dl,'?'
    int 21h
    
    mov ah,01h
    int 21h
    mov bl,al     ; first letter
    int 21h
    mov cl,al     ; second letter
    
    cmp bl,cl
    jle done      ; already in order
    xchg bl,cl    ; swap if needed
    
done:
    mov dl,bl
    mov ah,02h
    int 21h
    mov dl,cl
    int 21h
    mov ah,4Ch
    int 21h
main endp
end main



