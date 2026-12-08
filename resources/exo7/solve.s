section .data
    message db "Hello, World!", 10
    len equ $ - message

section .text
    global _start

; void print_str(const char *msg, size_t len)
; rdi = address of string
; rsi = length of string
print_str:
    mov rdx, rsi        ; syscall write expects length in rdx
    mov rsi, rdi        ; syscall write expects buffer pointer in rsi
    mov rdi, 1          ; fd = 1 (stdout)
    mov rax, 1          ; sys_write
    syscall
    ret

; void exit_prog(int status)
; rdi = exit status code
exit_prog:
    mov rax, 60         ; sys_exit (rdi already holds status)
    syscall
    ret

_start:
    mov rdi, message    ; arg1: string address
    mov rsi, len        ; arg2: string length
    call print_str

    mov rdi, 0          ; arg1: exit code 0
    call exit_prog