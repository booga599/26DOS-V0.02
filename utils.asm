clear_screen:
    mov ax, 0x0003
    int 0x10
    ret

print_string:
    lodsb
    test al, al
    jz print_string_done
    mov ah, 0x0E
    mov bx, 0x000A
    int 0x10
    jmp print_string
print_string_done:
    ret

read_line:
    mov di, buffer
    xor cx, cx
read_line_loop:
    xor ax, ax
    int 0x16

    cmp al, 'a'
    jl read_line_check
    cmp al, 'z'
    jg read_line_check
    sub al, 32

read_line_check:
    cmp al, 0x0D
    je read_line_enter
    cmp al, 0x08
    je read_line_backspace

    cmp cx, 30
    je read_line_loop

    mov [di], al
    inc di
    inc cx
    mov ah, 0x0E
    mov bx, 0x000A
    int 0x10
    jmp read_line_loop

read_line_backspace:
    cmp cx, 0
    je read_line_loop
    dec di
    dec cx
    mov byte [di], 0x00
    mov ah, 0x0E
    mov bx, 0x000A
    mov al, 0x08
    int 0x10
    mov al, ' '
    int 0x10
    mov al, 0x08
    int 0x10
    jmp read_line_loop

read_line_enter:
    mov ah, 0x0E
    mov bx, 0x000A
    mov al, 0x0D
    int 0x10
    mov al, 0x0A
    int 0x10
    mov byte [di], 0x00
    ret

; COMPARE FULL STRINGS
strcmp:
strcmp_loop:
    lodsb
    mov bl, [di]
    inc di
    cmp al, bl
    jne strcmp_noteq
    test al, al
    jnz strcmp_loop
    ret
strcmp_noteq:
    or al, 1
    ret

; COMPARES ONLY FIRST 5 BYTES
strncmp_4:
    mov cx, 4
strncmp_loop:
    lodsb
    mov bl, [di]
    inc di
    cmp al, bl
    jne strncmp_noteq
    loop strncmp_loop
    ret
strncmp_noteq:
    or al, 1
    ret