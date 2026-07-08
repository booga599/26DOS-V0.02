os_start:
    call clear_screen

    ; BOOT MSG AND LOGO
    mov si, msg_logo
    call print_string
    mov si, msg_boot
    call print_string

    ; DATE/TIME
    mov si, msg_date
    call print_string
    call read_line

    mov si, msg_time
    call print_string
    call read_line

    mov si, msg_crlf
    call print_string

main_loop:
    mov si, msg_prompt
    call print_string
    call read_line

    cmp byte [buffer], 0x00
    je main_loop

    ; COM PARSING
    mov si, buffer
    mov di, cmd_ver
    call strcmp
    je do_ver

    mov si, buffer
    mov di, cmd_dir
    call strcmp
    je do_dir

    mov si, buffer
    mov di, cmd_cls
    call strcmp
    je do_cls

    mov si, buffer
    mov di, cmd_help
    call strcmp
    je do_help

    mov si, buffer
    mov di, cmd_reboot
    call strcmp
    je do_reboot

    mov si, buffer
    mov di, cmd_shutdown
    call strcmp
    je do_shutdown

    mov si, buffer
    mov di, cmd_echo
    call strncmp_4
    je do_echo

    mov si, msg_bad
    call print_string
    jmp main_loop

do_ver:
    mov si, msg_ver
    call print_string
    jmp main_loop

do_dir:
    mov si, msg_dir
    call print_string
    jmp main_loop

do_cls:
    call clear_screen
    jmp main_loop

do_help:
    mov si, msg_help
    call print_string
    jmp main_loop

do_reboot:
    cli 
    lidt [zero_idt]
    int 0x03
    jmp $
do_shutdown:
    mov dx, 0x604
    mov ax, 0x2000
    out dx, ax
    jmp main_loop

do_echo:
    mov si, buffer
    add si, 4
do_echo_skip:
    cmp byte [si], ' '
    jne do_echo_check
    inc si
    jmp do_echo_skip

do_echo_check:
    cmp byte [si], 0x00
    je do_echo_newline

    call print_string
        
do_echo_newline:
    mov si, msg_crlf
    call print_string
    jmp main_loop

%include "utils.asm"
%include "strings.asm"