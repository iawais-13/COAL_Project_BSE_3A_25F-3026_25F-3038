; MODULE 7 : KEYBOARD INTERRUPT HANDLER
; saves the old INT 9 vector and installs KeyboardISR
InstallKeyboardHandler:
        push    ax
        push    bx
        push    dx
        push    es
        mov     ax, 0x3509
        int     0x21
        mov     [old_keyboard_isr], bx
        mov     [old_keyboard_isr+2], es
        mov     dx, KeyboardISR
        mov     ax, 0x2509
        int     0x21
        pop     es
        pop     dx
        pop     bx
        pop     ax
        ret

; gives INT 9 back to the BIOS so DOS can read the keyboard again.
RestoreKeyboardHandler:
        push    ax
        push    dx
        push    ds
        mov     dx, [old_keyboard_isr]
        mov     ax, [old_keyboard_isr+2]
        mov     ds, ax
        mov     ax, 0x2509
        int     0x21
        pop     ds
        pop     dx
        pop     ax
        ret

; reads the scan code and updates key_state / key_pressed
KeyboardISR:
        push    ax
        push    bx
        push    ds
        mov     ax, cs
        mov     ds, ax
        in      al, 0x60
        cmp     al, 0xE0
        jne     .not_prefix
        mov     byte [key_extended], 1
        jmp     .finish
.not_prefix:
        mov     bl, al
        and     bl, 0x7F
        xor     bh, bh
        cmp     byte [key_extended], 0
        je      .normal_key
        mov     byte [key_extended], 0
        cmp     bl, KEY_LSHIFT
        je      .finish
.normal_key:
        test    al, 0x80
        jnz     .released
        cmp     byte [key_state + bx], 0
        jne     .still_held
        mov     byte [key_pressed + bx], 1
.still_held:
        mov     byte [key_state + bx], 1
        jmp     .finish
.released:
        mov     byte [key_state + bx], 0
.finish:
        mov     al, 0x20
        out     0x20, al
        pop     ds
        pop     bx
        pop     ax
        iret

; clears all key_pressed flags
ClearKeyPresses:
        push    ax
        push    cx
        push    di
        push    es
        push    ds
        pop     es
        mov     di, key_pressed
        mov     cx, 128
        xor     al, al
        cld
        rep     stosb
        pop     es
        pop     di
        pop     cx
        pop     ax
        ret