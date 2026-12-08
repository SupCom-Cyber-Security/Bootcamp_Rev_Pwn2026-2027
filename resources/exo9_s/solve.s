global _start

section .data
    message db "Hello, World!", 10
    len equ $ - message

section .text
_start:
    xor rax, rax
    call _write_func
    xor rax, rax
    call _exit

_write_func:
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, message    ; String address
    mov rdx, len        ; String length
    syscall

_exit:
    mov rax, 60
    mov rdi, 0
    syscall