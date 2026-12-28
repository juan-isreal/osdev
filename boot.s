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
mov ax, 0x0003
int 0x10
ret

newline:
mov si, prompt
call print_string
mov cl, 0
jmp io_loop

backspace:
cmp cl, 0
jle io_loop
mov si, bspace
call print_string
dec cl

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
inc cl

jmp io_loop

ctrl_c:
mov si, stop
call clear
call print_string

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
stop db 0x0d, 'Stopped CPU', 0
bspace db 0x08, ' ', 0x08, 0

times 510 - ($ - $$) db 0
dw 0xAA55
