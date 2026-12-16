; ==========================================
; Code 01: Print stars using user input
; Enter a digit (1-9). Example: 5 prints *****
; ==========================================
.MODEL SMALL
.STACK 100H
.CODE

MAIN PROC

    ; ---- Step 1: Take input from the user ----
    MOV AH, 1           ; AH = 1 means "read one character"
    INT 21H             ; the typed character is stored in AL

    ; ---- Step 2: Convert the character to a number ----
    ; Typing '5' gives ASCII 35H. Subtracting 30H gives the number 5.
    SUB AL, 30H

    ; ---- Step 3: Put the number in CX (loop counter) ----
    MOV CL, AL          ; CL = how many times to repeat
    MOV CH, 0           ; clear the upper half of CX

    ; ---- Step 4: Go to a new line ----
    MOV AH, 2           ; AH = 2 means "print the character in DL"
    MOV DL, 0DH         ; carriage return (go to start of line)
    INT 21H
    MOV DL, 0AH         ; line feed (go down one line)
    INT 21H

    ; ---- Step 5: Print '*' again and again ----
    MOV DL, '*'         ; DL = the character we want to print

PRINT_STAR:
    INT 21H             ; print '*'
    LOOP PRINT_STAR     ; CX = CX - 1, repeat until CX = 0

    ; ---- Step 6: End the program ----
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
