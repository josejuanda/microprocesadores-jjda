

        AREA |.data|, DATA, READWRITE, ALIGN=2
n_value     DCD 9
MAX_N       EQU 47
STORAGE_BASE EQU 0x20001000

        AREA |.text|, CODE, READONLY, ALIGN=2
        EXPORT __main
        ENTRY

__main
        LDR  R0, =n_value
        LDR  R1, [R0]
        CMP  R1, #MAX_N
        BLS  L0
        MOV  R1, #MAX_N
L0
        LDR  R3, =STORAGE_BASE
        MOV  R4, #0
        STR  R4, [R3], #4
        CMP  R1, #0
        BEQ  E
        MOV  R5, #1
        STR  R5, [R3], #4
        CMP  R1, #1
        BEQ  E
        MOV  R6, #2
L1
        ADDS R7, R4, R5
        STR  R7, [R3], #4
        MOV  R4, R5
        MOV  R5, R7
        ADDS R6, R6, #1
        CMP  R6, R1
        BLS  L1
E
        LTORG
S       B    S
        END