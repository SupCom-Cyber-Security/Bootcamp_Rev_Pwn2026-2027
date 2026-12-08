global _start

section .data
    message db "Hello, World!", 10

section .text
_start:
    ; write(stdout, message, len)
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, message    ; String address
    mov rdx, 14       ; String length
    syscall

    ; exit(0)
    mov rax, 60
    mov rdi, 0
    syscall



