; ============================================
; PROGRAM 3: ADDRESS OPERATIONS DEMONSTRATION
; ============================================

ORG 100h

; Clear screen
MOV AX, 0003h
INT 10h

; Display title
MOV AH, 09h
LEA DX, TITLE_MSG
INT 21h

; ========== DIRECT ADDRESSING ==========
MOV AH, 09h
LEA DX, DIRECT_MSG
INT 21h

MOV [1000h], 1234h     ; Store directly at memory address 1000h
MOV AX, [1000h]        ; Load from address 1000h to AX

; ========== REGISTER INDIRECT ADDRESSING ==========
MOV AH, 09h
LEA DX, INDIRECT_MSG
INT 21h

MOV SI, 2000h          ; SI contains address
MOV [SI], 5678h        ; Store using SI as pointer
MOV BX, [SI]           ; Load using SI as pointer

; ========== INDEXED ADDRESSING ==========
MOV AH, 09h
LEA DX, INDEXED_MSG
INT 21h

MOV BX, 3000h          ; Base address in BX
MOV DI, 0010h          ; Index in DI
MOV [BX+DI], 9ABCh     ; Store at address BX+DI (3010h)
MOV CX, [BX+DI]        ; Load from address BX+DI

; ========== BASED ADDRESSING ==========
MOV AH, 09h
LEA DX, BASED_MSG
INT 21h

MOV BP, 4000h          ; Base pointer
MOV [BP+0020h], 0DEADh ; Store at BP+20h (4020h)

; ========== ARRAY PROCESSING EXAMPLE ==========
MOV AH, 09h
LEA DX, ARRAY_MSG
INT 21h

; Initialize array with values
LEA SI, NUMBER_ARRAY   ; SI points to array start
MOV CX, 5              ; Array size = 5
MOV AL, 1              ; Starting value

INIT_ARRAY:
    MOV [SI], AL       ; Store value in array
    ADD AL, 2          ; Increment by 2 for next value
    INC SI             ; Move to next array element
    LOOP INIT_ARRAY    ; Repeat for all elements

; Process array: double each element
LEA SI, NUMBER_ARRAY   ; Reset to array start
MOV CX, 5              ; Array size

PROCESS_ARRAY:
    MOV AL, [SI]       ; Get array element
    ADD AL, AL         ; Double the value
    MOV [SI], AL       ; Store back
    INC SI             ; Next element
    LOOP PROCESS_ARRAY ; Process all elements

; Display array contents
MOV AH, 09h
LEA DX, ARRAY_CONTENTS
INT 21h

LEA SI, NUMBER_ARRAY   ; Point to array start
MOV CX, 5              ; Number of elements

DISPLAY_ARRAY:
    MOV AL, [SI]       ; Get array element
    CALL PRINT_BYTE    ; Display value
    MOV DL, ' '        ; Space between numbers
    MOV AH, 02h
    INT 21h
    INC SI             ; Next element
    LOOP DISPLAY_ARRAY ; Display all elements

; ========== STRING OPERATIONS ==========
MOV AH, 09h
LEA DX, STRING_MSG
INT 21h

; Copy string using string instructions
CLD                    ; Clear direction flag (forward operation)
LEA SI, SOURCE_STRING  ; Source string address
LEA DI, DEST_STRING    ; Destination address
MOV CX, 11             ; String length
REP MOVSB              ; Copy CX bytes from SI to DI

; Display copied string
MOV AH, 09h
LEA DX, COPIED_MSG
INT 21h
LEA DX, DEST_STRING
INT 21h

; ========== PROGRAM COMPLETE ==========
MOV AH, 09h
LEA DX, COMPLETE_MSG
INT 21h

; Exit program
MOV AH, 4Ch
INT 21h

; ============================================
; SUBROUTINES
; ============================================

; Print 8-bit number in AL as decimal
PRINT_BYTE PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    XOR AH, AH          ; Clear AH to use AX
    MOV CX, 0
    MOV BX, 10
    
DIV_LOOP:
    XOR DX, DX
    DIV BX
    ADD DL, '0'
    PUSH DX
    INC CX
    CMP AX, 0
    JNE DIV_LOOP
    
PRINT_LOOP:
    POP DX
    MOV AH, 02h
    INT 21h
    LOOP PRINT_LOOP
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_BYTE ENDP

; ============================================
; DATA SECTION
; ============================================

TITLE_MSG DB 'ADDRESS OPERATIONS DEMONSTRATION', 0Dh, 0Ah
          DB '==================================', 0Dh, 0Ah, '$'
          
DIRECT_MSG DB '1. Direct Addressing:', 0Dh, 0Ah
           DB '   MOV [1000h], 1234h', 0Dh, 0Ah, '$'
           
INDIRECT_MSG DB 0Dh, 0Ah, '2. Register Indirect Addressing:', 0Dh, 0Ah
             DB '   MOV [SI], 5678h', 0Dh, 0Ah, '$'
             
INDEXED_MSG DB 0Dh, 0Ah, '3. Indexed Addressing:', 0Dh, 0Ah
            DB '   MOV [BX+DI], 9ABCh', 0Dh, 0Ah, '$'
            
BASED_MSG DB 0Dh, 0Ah, '4. Based Addressing:', 0Dh, 0Ah
          DB '   MOV [BP+0020h], 0DEADh', 0Dh, 0Ah, '$'
          
ARRAY_MSG DB 0Dh, 0Ah, '5. Array Processing Example:', 0Dh, 0Ah, '$'
ARRAY_CONTENTS DB '   Array values (after doubling): $'

STRING_MSG DB 0Dh, 0Ah, '6. String Operations:', 0Dh, 0Ah, '$'
COPIED_MSG DB '   Copied string: $'

COMPLETE_MSG DB 0Dh, 0Ah, '==================================', 0Dh, 0Ah
             DB 'Address Operations Demo Completed!', 0Dh, 0Ah, '$'

; Array data
NUMBER_ARRAY DB 5 DUP(?)      ; 5-byte array

; String data
SOURCE_STRING DB 'Hello World', '$'
DEST_STRING DB 20 DUP(?)      ; Destination for string copy

END