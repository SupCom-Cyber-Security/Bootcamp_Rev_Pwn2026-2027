section .data
    num1 dq 10
    num2 dq 20

section .text
    global _start

_start:
    ; Load values into registers
    mov rax, [num1]
    mov rbx, [num2]

    ; Swap values in memory
    mov [num1], rbx
    mov [num2], rax

