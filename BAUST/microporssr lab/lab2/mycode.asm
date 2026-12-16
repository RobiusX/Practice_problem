.model small
.stack 100h
.data
m1 db 'Enter a digit (0-9): $'
m2 db 0dh,0ah,'Word: $'
bad db 0dh,0ah,'Invalid input$'
s0 db 'Zero$'
s1 db 'One$'
s2 db 'Two$'
s3 db 'Three$'
s4 db 'Four$'
s5 db 'Five$'
s6 db 'Six$'
s7 db 'Seven$'
s8 db 'Eight$'
s9 db 'Nine$'
tbl dw offset s0,offset s1,offset s2,offset s3,offset s4
    dw offset s5,offset s6,offset s7,offset s8,offset s9
.code
main proc
    mov ax,@data
    mov ds,ax
    lea dx,m1
    mov ah,9
    int 21h
    mov ah,1
    int 21h
    mov bl,al
    cmp bl,'0'
    jb invalid
    cmp bl,'9'
    ja invalid
    lea dx,m2
    mov ah,9
    int 21h
    sub bl,'0'
    mov bh,0
    shl bx,1
    mov dx,tbl[bx]
    mov ah,9
    int 21h
    jmp done
invalid:
    lea dx,bad
    mov ah,9
    int 21h
done:
    mov ah,4ch
    int 21h
main endp
end main