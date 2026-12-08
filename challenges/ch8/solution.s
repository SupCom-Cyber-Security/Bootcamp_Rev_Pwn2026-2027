global _start
section .text

_start:
    xor rdx, rdx                      
    push rdx                         
    mov rbx, 0x68732f6e69622f       ; "/bin/sh" in little endian 
    push rbx
    mov rdi, rsp                      
    mov rsi, rdx                      
    mov al, 59                       
    syscall