; PART F - CODE
; MODULE 1 : PROGRAM START, MAIN LOOP AND CLEAN EXIT
start:
        cld
        call    SetupMemory
        call    CopyBiosFont
        call    SetGraphicsMode
        call    SetPalette
        call    PrepareHudLabels
        call    InstallKeyboardHandler
        call    InstallTimerHandler
        call    GoToTitle

main_loop:
        call    WaitForTick
        call    RunCurrentState
        cmp     byte [game_state], STATE_EXIT
        je      .leave
        call    UpdateSound
        call    PresentFrame
        jmp     main_loop
.leave:
        call    ExitGame

; calls the current state's procedure via state_table
RunCurrentState:
        push    bx
        mov     bl, [game_state]
        xor     bh, bh
        shl     bx, 1
        call    [state_table + bx]
        pop     bx
        ret

; restores everything and returns to DOS
ExitGame:
        call    SpeakerOff
        call    RestoreTimerHandler
        call    RestoreKeyboardHandler
        call    FreeFrameBuffer
        call    SetTextMode
        mov     dx, msg_goodbye
        mov     ah, 0x09
        int     0x21
        mov     ax, 0x4C00
        int     0x21