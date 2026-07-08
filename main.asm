[BITS 16]
[ORG 0x7C00]

%include "boot.asm"

%include "kernel.asm"

; DISK PADDING
times 1474560-($-$$) db 0