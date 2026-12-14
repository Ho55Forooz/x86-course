; hello.asm - x86-64 Linux, NASM syntax
section .data
    msg     db  "Hello, x86!", 10   ; the text, then a newline (10)
    msglen  equ $ - msg             ; length = current address - start

section .text
    global _start                   ; entry point the linker looks for
_start:
    mov     rax, 1                  ; system call 1 = write
    mov     rdi, 1                  ; file descriptor 1 = stdout
    mov     rsi, msg                ; address of the text
    mov     rdx, msglen             ; number of bytes
    syscall                         ; ask the kernel to do it

    mov     rax, 60                 ; system call 60 = exit
    xor     rdi, rdi                ; exit status 0
    syscall