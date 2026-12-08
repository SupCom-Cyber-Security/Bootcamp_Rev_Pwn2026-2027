global _start

section .text
_start:
    mov rax, 0

_boucle:
    add rax, 1000
    jmp _loop






global _start

section .text
_start:
    mov rax, 0
    mov rcx, 10

_boucle:
    add rax, 1000
    loop _boucle