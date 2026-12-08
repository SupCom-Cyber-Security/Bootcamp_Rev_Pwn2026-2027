section .data
    numbers dq 12, 45, 7, 89, 23, 56
    count   dq 6

section .bss
    result resq 1

section .text
    global _start

_start:
    mov rax, [numbers]    ; Current maximum = first element
    mov rbx, 1            ; Array index = 1
    mov rcx, [count]      ; Number of elements

    dec rcx               ; Remaining elements = count - 1

check:
    cmp rcx, 0
    je finish

    mov rdx, [numbers + rbx*8]

    cmp rdx, rax
    jg update_max

continue:
    inc rbx
    dec rcx
    jmp check

update_max:
    mov rax, rdx
    jmp continue

finish:
    mov [result], rax

    mov rax, 60
    xor rdi, rdi
    syscall