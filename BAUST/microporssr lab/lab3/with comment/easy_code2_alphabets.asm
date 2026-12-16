; ==========================================
; Code 02: Print A to Z, each letter on a new line
; ==========================================
.MODEL SMALL
.STACK 100H
.CODE

MAIN PROC

    MOV CX, 26          ; there are 26 letters, so repeat 26 times
    MOV BL, 'A'         ; BL stores the current letter (start with 'A')
    MOV AH, 2           ; AH = 2 means "print the character in DL"

PRINT_LETTER:
    ; ---- Print the current letter ----
    MOV DL, BL          ; copy the letter into DL
    INT 21H

    ; ---- Go to a new line ----
    MOV DL, 0DH         ; carriage return
    INT 21H
    MOV DL, 0AH         ; line feed
    INT 21H

    ; ---- Move to the next letter ----
    INC BL              ; 'A' becomes 'B', 'B' becomes 'C', ...

    LOOP PRINT_LETTER   ; repeat until CX = 0

    ; ---- End the program ----
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
