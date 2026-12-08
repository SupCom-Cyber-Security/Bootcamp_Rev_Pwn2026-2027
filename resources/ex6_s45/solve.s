global _start
section .data
    num1 dq 10
    num2 dq 20
    
section .bss
    result resq 1

section .text
_start:
    mov rax, [num1]
    mov rbx, [num2]

    cmp rax, rbx
    je equal

    jmp not_equal

equal:
    mov  [result], 1

not_equal:
    mov  [result], 0



    