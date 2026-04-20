[BITS 64]                    ; Declare 64 bits code.

section .text
global _start                ; Export _start to linker.

_start:
	mov rax, 1           ; Write.
	mov rdi, 1           ; Standard Output.
	lea rsi, [rel msg]   ; msg pointer.
	mov rdx, 14          ; msg height.
	syscall              ; write(1, msg, 14).

	mov rax, 60          ; System exit function.
	xor rdi, 0           ; Error code.
	syscall              ; exit(code).

section .rodata
msg: db "Hello, world!", 10  ; Message variable.
