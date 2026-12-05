; MODULE 8 : TIMER AND GAME CLOCK - PIT runs at 30 Hz, BIOS clock still gets 18.2 ticks a second
; saves the old INT 8 vector, installs TimerISR, sets PIT to 30 Hz
InstallTimerHandler:
        push    ax
        push    bx
        push    dx
        push    es
        mov     ax, 0x3508
        int     0x21
        mov     [old_timer_isr], bx
        mov     [old_timer_isr+2], es
        mov     dx, TimerISR
        mov     ax, 0x2508
        int     0x21
        cli
        mov     al, 0x36
        out     0x43, al
        mov     ax, PIT_DIVISOR
        out     0x40, al
        mov     al, ah
        out     0x40, al
        sti
        pop     es
        pop     dx
        pop     bx
        pop     ax
        ret

; sets PIT back to 18.2 Hz and restores INT 8
RestoreTimerHandler:
        push    ax
        push    dx
        push    ds
        cli
        mov     al, 0x36
        out     0x43, al
        xor     al, al
        out     0x40, al
        out     0x40, al
        sti
        mov     dx, [old_timer_isr]
        mov     ax, [old_timer_isr+2]
        mov     ds, ax
        mov     ax, 0x2508
        int     0x21
        pop     ds
        pop     dx
        pop     ax
        ret

; counts ticks and chains to the BIOS about 18 times a second
TimerISR:
        push    ax
        push    ds
        mov     ax, cs
        mov     ds, ax
        inc     word [timer_ticks]
        add     word [bios_tick_acc], PIT_DIVISOR
        jc      .chain
        mov     al, 0x20
        out     0x20, al
        pop     ds
        pop     ax
        iret
.chain:
        pop     ds
        pop     ax
        jmp     far [cs:old_timer_isr]

; waits for the next timer tick
WaitForTick:
        push    ax
.wait:
        mov     ax, [timer_ticks]
        cmp     ax, [last_tick]
        je      .wait
        sub     ax, [last_tick]
        cmp     ax, 5
        jbe     .store
        mov     ax, 5
.store:
        mov     [elapsed_ticks], ax
        mov     ax, [timer_ticks]
        mov     [last_tick], ax
        pop     ax
        ret

; counts down the level clock and invulnerability timer
UpdateClock:
        push    ax
        mov     ax, [elapsed_ticks]
        add     [clock_ticks], ax
.second:
        cmp     word [clock_ticks], TICKS_PER_SECOND
        jb      .invulnerable
        sub     word [clock_ticks], TICKS_PER_SECOND
        cmp     word [time_left], 0
        je      .second
        dec     word [time_left]
        jmp     .second
.invulnerable:
        cmp     byte [hero_invuln_timer], 0
        je      .done
        dec     byte [hero_invuln_timer]
.done:
        pop     ax
        ret