section .text
    global _start

_start:
    ; Push values onto the stack
    mov rax, 10
    push rax
    mov rax, 20
    push rax

    ; Retrieve values
    pop rsi             ; 20
    pop rdi             ; 10

    ; Calculate sum
    add rsi, rdi        ; rsi = 30

    ; Push result
    push rsi

    ; Exit, i will remove it
    mov rax, 60
    xor rdi, rdi
    syscall