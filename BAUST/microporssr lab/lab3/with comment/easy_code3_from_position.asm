; ==========================================
; Code 03: Print letters from a given position to Z
; Enter a digit (1-9).
; Example: 3 prints C to Z, 5 prints E to Z
; (1 = A, 2 = B, 3 = C, 4 = D, 5 = E, ...)
; ==========================================
.MODEL SMALL
.STACK 100H
.CODE

MAIN PROC

    ; ---- Step 1: Take input from the user ----
    MOV AH, 1           ; read one character
    INT 21H             ; typed character is in AL

    ; ---- Step 2: Convert the character to a number ----
    SUB AL, 30H         ; AL = position (for example 3)

    ; ---- Step 3: Find the starting letter ----
    ; 'A' is 41H. Position 1 should give 'A', so the letter is 40H + position.
    MOV BL, 40H
    ADD BL, AL          ; BL = starting letter (3 gives 'C')

    ; ---- Step 4: Find how many letters to print ----
    ; From position 3 to 26 there are 26 - 3 + 1 = 24 letters.
    ; This is the same as 27 - position.
    MOV CL, 27
    SUB CL, AL          ; CL = number of letters
    MOV CH, 0

    ; ---- Step 5: Go to a new line ----
    MOV AH, 2           ; print character function
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

PRINT_LETTER:
    ; ---- Print the current letter ----
    MOV DL, BL
    INT 21H

    ; ---- Go to a new line ----
    MOV DL, 0DH
    INT 21H
    MOV DL, 0AH
    INT 21H

    ; ---- Move to the next letter ----
    INC BL

    LOOP PRINT_LETTER   ; repeat until all letters are printed

    ; ---- End the program ----
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
