msg_logo db 0x0A, " 2222  666666 ", 0x0D, 0x0A
         db "22  22 66    ", 0x0D, 0x0A
         db "   22  666666  ", 0x0D, 0x0A
         db " 22    66  66", 0x0D, 0x0A
         db " 22222 666666 ", 0x0D, 0x0A, 0x0A, 0

msg_boot db "Statring 26dos v0.02...", 0x0D, 0x0A, 0x0D, 0x0A, 0
msg_date db "Current date is Tue 7-02-2026", 0x0D, 0x0A, "Enter new date: ", 0
msg_time db "Current time is 6:20:00.00", 0x0D, 0x0A, "Enter new time: ", 0
msg_crlf db 0x0D, 0x0A, 0
msg_prompt db "26> ", 0
msg_bad db "Bad command or file name", 0x0D, 0x0A, 0
msg_ver db "26dos Version 0.02", 0x0D, 0x0A, 0
msg_dir db "COMMAND  COM     17664", 0x0D, 0x0A
        db "   1 File(s)  184320 bytes free", 0x0D, 0x0A, 0
msg_help db "Supported: VER, DIR, CLS, ECHO, REBOOT, SHUTDOWN", 0x0D, 0x0A, 0

cmd_ver db "VER", 0
cmd_dir db "DIR", 0
cmd_cls db "CLS", 0
cmd_help db "HELP", 0
cmd_echo db "ECHO", 0
cmd_reboot db "REBOOT", 0
cmd_shutdown db "SHUTDOWN", 0

zero_idt:
    dw 0
    dd 0

buffer times 32 db 0