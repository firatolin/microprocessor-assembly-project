; ===========================
; PROGRAM 2: INSTRUCTION SET 
; ===========================

ORG 100h

; Clear screen
MOV AX, 0003h
INT 10h

; Display title
MOV AH, 09h
LEA DX, TITLE_MSG
INT 21h

; ========== DATA TRANSFER INSTRUCTIONS ==========
MOV AH, 09h
LEA DX, DATA_TRANSFER_MSG
INT 21h

; MOV instruction examples
MOV AX, 1234h          ; Immediate to register
MOV BX, AX             ; Register to register
MOV [0200h], AX        ; Register to memory

; LEA instruction
LEA SI, TEST_DATA      ; Load effective address

; XCHG instruction
MOV AX, 0ABCDh
MOV BX, 1234h
XCHG AX, BX            ; Exchange AX and BX

; ========== ARITHMETIC INSTRUCTIONS ==========
MOV AH, 09h
LEA DX, ARITHMETIC_MSG
INT 21h

; ADD instruction
MOV AX, 1000h
ADD AX, 2000h          ; AX = 1000h + 2000h = 3000h

; SUB instruction
MOV AX, 5000h
SUB AX, 2000h          ; AX = 5000h - 2000h = 3000h

; MUL instruction
MOV AL, 10
MOV BL, 5
MUL BL                 ; AX = 10 * 5 = 50

; DIV instruction
MOV AX, 100
MOV BL, 3
DIV BL                 ; AL = 33, AH = 1

; ========== LOGICAL INSTRUCTIONS ==========
MOV AH, 09h
LEA DX, LOGICAL_MSG
INT 21h

; AND instruction
MOV AX, 0F0F0h
AND AX, 00FFh          ; AX = 0F0F0h AND 00FFh = 00F0h

; OR instruction
MOV AX, 0101h
OR AX, 1010h           ; AX = 0101h OR 1010h = 1111h

; XOR instruction
MOV AX, 0FFFFh
XOR AX, AX             ; Clear AX to 0000h

; NOT instruction
MOV AX, 0AAAAh
NOT AX                 ; AX = NOT 0AAAAh = 5555h

; Shift instructions
MOV AX, 0001h
SHL AX, 3              ; Shift left 3 bits = 0008h
SHR AX, 2              ; Shift right 2 bits = 0002h

; ========== CONTROL TRANSFER INSTRUCTIONS ==========
MOV AH, 09h
LEA DX, CONTROL_MSG
INT 21h

; CALL instruction
CALL DEMO_SUBROUTINE

; JMP instruction
JMP SKIP_AREA

; Conditional jump
MOV AX, 10
MOV BX, 20
CMP AX, BX
JL LESS_THAN           ; Jump if less than

; LOOP instruction
MOV CX, 3
MOV AX, 0
SUM_LOOP:
    ADD AX, CX
    LOOP SUM_LOOP      ; Loop 3 times

SKIP_AREA:
LESS_THAN:

; ========== PROGRAM COMPLETE ==========
MOV AH, 09h
LEA DX, COMPLETE_MSG
INT 21h

; Exit program
MOV AH, 4Ch
INT 21h

; SUBROUTINES

DEMO_SUBROUTINE PROC
    ; Simple subroutine demonstration
    PUSH AX
    MOV AX, 9999h
    POP AX
    RET
DEMO_SUBROUTINE ENDP

; DATA SECTION

TITLE_MSG DB 'INSTRUCTION SET DEMONSTRATION', 0Dh, 0Ah
          DB '================================', 0Dh, 0Ah, '$'
          
DATA_TRANSFER_MSG DB '1. Data Transfer Instructions:', 0Dh, 0Ah
                  DB '   • MOV - Move data', 0Dh, 0Ah
                  DB '   • LEA - Load effective address', 0Dh, 0Ah
                  DB '   • XCHG - Exchange registers', 0Dh, 0Ah, '$'
                  
ARITHMETIC_MSG DB 0Dh, 0Ah, '2. Arithmetic Instructions:', 0Dh, 0Ah
               DB '   • ADD - Addition', 0Dh, 0Ah
               DB '   • SUB - Subtraction', 0Dh, 0Ah
               DB '   • MUL - Multiplication', 0Dh, 0Ah
               DB '   • DIV - Division', 0Dh, 0Ah, '$'
               
LOGICAL_MSG DB 0Dh, 0Ah, '3. Logical Instructions:', 0Dh, 0Ah
            DB '   • AND - Logical AND', 0Dh, 0Ah
            DB '   • OR - Logical OR', 0Dh, 0Ah
            DB '   • XOR - Exclusive OR', 0Dh, 0Ah
            DB '   • NOT - Logical complement', 0Dh, 0Ah
            DB '   • SHL - Shift left', 0Dh, 0Ah
            DB '   • SHR - Shift right', 0Dh, 0Ah, '$'
            
CONTROL_MSG DB 0Dh, 0Ah, '4. Control Transfer Instructions:', 0Dh, 0Ah
            DB '   • CALL - Call subroutine', 0Dh, 0Ah
            DB '   • JMP - Unconditional jump', 0Dh, 0Ah
            DB '   • Conditional jumps (JL, JG, JE)', 0Dh, 0Ah
            DB '   • LOOP - Loop counter', 0Dh, 0Ah, '$'
            
COMPLETE_MSG DB 0Dh, 0Ah, '================================', 0Dh, 0Ah
             
TEST_DATA DW 55AAh

END