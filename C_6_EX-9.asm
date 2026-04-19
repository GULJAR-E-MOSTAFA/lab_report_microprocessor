.model small
.stack 100h
.data
msg1 db 10,13,'ENTER A HEX DIGIT:$'
msg2 db 10,13,'IN DECIMAL IS IT:$'
msg3 db 10,13,'DO YOU WANT TO DO IT AGAIN?$'
msg4 db 10,13,'ILLEGAL CHARACTER- ENTER 0-9 OR A-F:$'
.code main proc
again:
mov ax,@data
mov ds,ax

lea dx,msg1
mov ah,9
int 21h
mov ah,1
int 21h
mov bl,al

go:
cmp bl,'9'
ja hex     
jb num
je num

hex:
cmp bl,'F'
ja illegal   
lea dx,msg2
mov ah,9
int 21h
mov dl,'1'
mov ah,2
int 21h
sub bl,11h  
mov dl,bl
mov ah,2
int 21h
jmp inp

num:
cmp bl,'0'
jb illegal
lea dx,msg2
mov ah,9
int 21h
mov dl,bl
mov ah,2
int 21h
jmp inp

illegal:
lea dx,msg4
mov ah,9
int 21h
mov ah,1
int 21h
mov bl,al
jmp go

inp:
lea dx,msg3
mov ah,9
int 21h
mov ah,1
int 21h
mov cl,al
cmp cl,'y'
je again
cmp cl,'Y'
je again

exit:
mov ah,4CH
int 21h
MAIN ENDP
END MAIN



