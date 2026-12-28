[bits 16]
[org 0x7c00]

start:
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7c00
jmp newline

backspace:
cmp dl, 0
jle io_loop
mov ah, 0x0e
mov al, 0x08
int 0x10
mov al, 0x20
int 0x10
mov al, 0x08
int 0x10
dec dl
jmp io_loop

newline:

mov ah, 0x0e


mov al, 0x0a
int 0x10
mov al, 0x0d
int 0x10
mov al, 0x3e
int 0x10
mov al, 0x20
int 0x10
mov dl, 0
jmp io_loop

io_loop:
mov ah, 0x00
int 0x16

cmp al, 0x03
je hang
cmp al, 0x0d
je newline
cmp al, 0x08
je backspace
cmp al, 0x7f
je backspace
mov ah, 0x0e
int 0x10
inc dl

jmp io_loop

hang:
cli
hlt
jmp hang
times 510 - ($ - $$) db 0
dw 0xAA55
