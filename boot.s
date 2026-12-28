[bits 16]
[org 0x7c00]

start:
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7c00
call clear
jmp newline

clear:
mov ax, 0x003
int 0x10
ret

ctrl_c:
mov si, stop
call clear
call print_string
jmp hang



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

mov si, prompt
call print_string
mov dl, 0
jmp io_loop

io_loop:
mov ah, 0x00
int 0x16

cmp al, 0x03
je ctrl_c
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

print_string:
mov ah, 0x0e

.loop:
lodsb
cmp al, 0
je .done
int 0x10
jmp .loop

.done:
ret

prompt db 0x0a, 0x0d, '> ', 0
stop db 0x0d, 'Stopped Kernel', 0
times 510 - ($ - $$) db 0
dw 0xAA55
