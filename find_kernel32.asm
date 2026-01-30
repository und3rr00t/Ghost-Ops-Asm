; Project: PIC-Kernel-Hunter
; Architecture: x64
; Description: Position Independent Code to find Kernel32.dll and GetProcAddress

[BITS 64]

section .text
global _start

_start:

    push rbp
    mov rbp, rsp
    and rsp, -16
    sub rsp, 32

    xor rsi, rsi
    mov rsi, [gs:0x60]
    mov rsi, [rsi + 0x18]
    mov rsi, [rsi + 0x20]

    mov rsi, [rsi]
    mov rsi, [rsi]
    mov rbx, [rsi + 0x20]

    mov eax, [rbx + 0x3c]
    add rax, rbx
    mov eax, [rax + 0x88]
    add rax, rbx

    mov rsp, rbp
    pop rbp
    ret
