global _start 


section .text
_start:

    mov rcx, "/bin/sh"
    push rcx

    xor rax, rax
    xor rdi, rdi


    mov al, 59
    mov rdi, rsp
    xor rsi, rsi
    xor rdx, rdx
    syscall
