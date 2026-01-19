; ============================================
; COMPLETE ARITHMETIC OPERATIONS DEMO
; ============================================

ORG 100h

; Display title
MOV AH, 09h
LEA DX, TITLE_MSG
INT 21h

; ========== ADDITION ==========
MOV AH, 09h
LEA DX, ADD_MSG
INT 21h

MOV AX, 10      ; First number
MOV BX, 5       ; Second number
ADD AX, BX      ; AX = 10 + 5 = 15
CALL PRINT_DECIMAL

; ========== SUBTRACTION ==========
MOV AH, 09h
LEA DX, SUB_MSG
INT 21h

MOV AX, 40      ; First number
MOV BX, 12      ; Second number
SUB AX, BX      ; AX = 40 - 12 = 28
CALL PRINT_DECIMAL

; ========== MULTIPLICATION ==========
MOV AH, 09h
LEA DX, MUL_MSG
INT 21h

MOV AL, 6       ; First number (use AL for byte multiplication)
MOV BL, 8       ; Second number
MUL BL          ; AX = AL * BL = 6 * 8 = 48
CALL PRINT_DECIMAL

; ========== DIVISION ==========
MOV AH, 09h
LEA DX, DIV_MSG
INT 21h

MOV AX, 50      ; Dividend
MOV BL, 6       ; Divisor
DIV BL          ; AL = AX / BL = 50 / 6 = 8, AH = remainder = 2

; Print quotient
PUSH AX
MOV AL, AL      ; Move quotient to AL
CALL PRINT_DECIMAL_BYTE
POP AX

; Print remainder
MOV AH, 09h
LEA DX, REM_MSG
INT 21h

MOV AL, AH      ; Move remainder to AL
CALL PRINT_DECIMAL_BYTE

; ========== INCREMENT/DECREMENT ==========
MOV AH, 09h
LEA DX, INC_DEC_MSG
INT 21h

MOV AX, 7
MOV AH, 09h
LEA DX, BEFORE_INC
INT 21h
CALL PRINT_DECIMAL

INC AX          ; AX = 7 + 1 = 8
MOV AH, 09h
LEA DX, AFTER_INC
INT 21h
CALL PRINT_DECIMAL

DEC AX          ; AX = 8 - 1 = 7
MOV AH, 09h
LEA DX, AFTER_DEC
INT 21h
CALL PRINT_DECIMAL

; Exit program
MOV AH, 4Ch
INT 21h

; ============================================
; SUBROUTINES
; ============================================

; Print AX as decimal (16-bit)
PRINT_DECIMAL PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV CX, 0
    MOV BX, 10
    
DIV_LOOP:
    XOR DX, DX
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE DIV_LOOP
    
PRINT_LOOP:
    POP DX
    ADD DL, '0'
    MOV AH, 02h
    INT 21h
    LOOP PRINT_LOOP
    
    ; Print new line
    MOV DL, 0Dh
    INT 21h
    MOV DL, 0Ah
    INT 21h
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_DECIMAL ENDP

; Print AL as decimal (8-bit)
PRINT_DECIMAL_BYTE PROC
    PUSH AX
    XOR AH, AH      ; Clear AH to use full AX
    CALL PRINT_DECIMAL
    POP AX
    RET
PRINT_DECIMAL_BYTE ENDP

; ============================================
; DATA SECTION
; ============================================

TITLE_MSG DB 'MICROPROCESSOR ARITHMETIC OPERATIONS', 0Dh, 0Ah
          DB '====================================', 0Dh, 0Ah, '$'
          
ADD_MSG DB '1. Addition (10 + 5) = $'
SUB_MSG DB '2. Subtraction (40 - 12) = $'
MUL_MSG DB '3. Multiplication (6 * 8) = $'
DIV_MSG DB '4. Division (50 / 6): Quotient = $'
REM_MSG DB ', Remainder = $'
INC_DEC_MSG DB 0Dh, 0Ah, '5. Increment/Decrement Demo:', 0Dh, 0Ah, '$'
BEFORE_INC DB '   Initial value: 7', 0Dh, 0Ah, '   After INC: $'
AFTER_INC DB 0Dh, 0Ah, '   After DEC: $'
AFTER_DEC DB 0Dh, 0Ah, '   Final value: $'

END