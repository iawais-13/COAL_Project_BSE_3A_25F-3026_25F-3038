; MODULE 13 : SCORE, HEALTH, LIVES, TEXT AND HUD
; adds points to the 32-bit score, max 999,999
AddScore:
        push    bp
        mov     bp, sp
        push    ax
        mov     ax, [bp+4]
        add     [score_lo], ax
        adc     word [score_hi], 0
        cmp     word [score_hi], MAX_SCORE_HI
        jb      .done
        ja      .clamp
        cmp     word [score_lo], MAX_SCORE_LO
        jbe     .done
.clamp:
        mov     word [score_hi], MAX_SCORE_HI
        mov     word [score_lo], MAX_SCORE_LO
.done:
        pop     ax
        pop     bp
        ret     2

; AddScore plus a small number that rises from where it happened.
AddScoreWithPopup:
        push    bp
        mov     bp, sp
        push    ax
        push    word [bp+8]
        call    AddScore
        mov     ax, FX_POPUP
        push    ax
        push    word [bp+6]
        push    word [bp+4]
        push    word [bp+8]
        call    SpawnEffect
        pop     ax
        pop     bp
        ret     6

; one more life, but never more than 99.
AddLife:
        push    ax
        cmp     word [lives], MAX_LIVES
        jae     .done
        inc     word [lives]
        mov     ax, SOUND_ONE_UP
        push    ax
        call    PlaySound
.done:
        pop     ax
        ret

; copies the BIOS 8x8 font into font_data
CopyBiosFont:
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        push    bp
        push    ds
        push    es
        mov     ax, 0x1130
        mov     bh, 0x03
        int     0x10
        mov     si, bp
        mov     ax, es
        mov     ds, ax
        mov     ax, cs
        mov     es, ax
        mov     di, font_data
        mov     cx, 128*8
        cld
        rep     movsb
        pop     es
        pop     ds
        pop     bp
        pop     di
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

; draws one 8x8 character at any scale
DrawGlyph:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        push    es
        mov     si, [bp+8]
        cmp     word [bp+4], 1
        jne     .scaled

        ; scale 1: the whole letter must be on the screen
        cmp     word [bp+12], SCREEN_WIDTH-8
        ja      .done
        cmp     word [bp+10], SCREEN_HEIGHT-8
        ja      .done
        push    word [bp+12]
        push    word [bp+10]
        call    CalcOffset
        mov     di, ax
        mov     es, [frame_buffer_seg]
        mov     al, [bp+6]
        mov     dx, 8
.fast_row:
        mov     bl, [si]
        inc     si
        mov     cx, di
.fast_pixel:
        or      bl, bl
        jz      .fast_row_done
        shl     bl, 1
        jnc     .fast_skip
        mov     [es:di], al
.fast_skip:
        inc     di
        jmp     .fast_pixel
.fast_row_done:
        mov     di, cx
        add     di, SCREEN_WIDTH
        dec     dx
        jnz     .fast_row
        jmp     .done

        ; bigger scale: FillRect for every set bit (it clips)
.scaled:
        mov     dx, [bp+10]
        mov     bh, 8
.big_row:
        mov     bl, [si]
        inc     si
        mov     ax, [bp+12]
        mov     ch, 8
.big_pixel:
        shl     bl, 1
        jnc     .big_skip
        push    ax
        push    dx
        push    word [bp+4]
        push    word [bp+4]
        push    word [bp+6]
        call    FillRect
.big_skip:
        add     ax, [bp+4]
        dec     ch
        jnz     .big_pixel
        add     dx, [bp+4]
        dec     bh
        jnz     .big_row
.done:
        pop     es
        pop     di
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     10

; draws a 0-ended text
DrawText:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    si
        mov     si, [bp+8]
        mov     bx, [bp+12]
        mov     cl, 3
.next_char:
        mov     al, [si]
        cmp     al, 0
        je      .done
        and     ax, 0x007F
        shl     ax, cl
        add     ax, font_data
        push    bx
        push    word [bp+10]
        push    ax
        push    word [bp+6]
        push    word [bp+4]
        call    DrawGlyph
        mov     ax, [bp+4]
        shl     ax, cl
        add     bx, ax
        inc     si
        jmp     .next_char
.done:
        pop     si
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     10

; counts the characters of a 0 ended text.
StringLength:
        push    bp
        mov     bp, sp
        push    si
        mov     si, [bp+4]
        xor     ax, ax
.count:
        cmp     byte [si], 0
        je      .done
        inc     ax
        inc     si
        jmp     .count
.done:
        pop     si
        pop     bp
        ret     2

; draws text centred on the screen
DrawTextCentered:
        push    bp
        mov     bp, sp
        push    ax
        push    cx
        push    dx
        push    word [bp+8]
        call    StringLength
        mov     cl, 3
        shl     ax, cl
        mul     word [bp+4]
        mov     dx, SCREEN_WIDTH
        sub     dx, ax
        sar     dx, 1
        push    dx
        push    word [bp+10]
        push    word [bp+8]
        push    word [bp+6]
        push    word [bp+4]
        call    DrawText
        pop     dx
        pop     cx
        pop     ax
        pop     bp
        ret     8

; converts a 32-bit number to decimal text
NumberToText:
        push    bp
        mov     bp, sp
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        mov     si, [bp+8]
        mov     di, [bp+6]
        mov     bx, 10
        xor     cx, cx
.divide:
        mov     ax, di
        xor     dx, dx
        div     bx
        mov     di, ax
        mov     ax, si
        div     bx
        mov     si, ax
        push    dx
        inc     cx
        mov     ax, si
        or      ax, di
        jnz     .divide
        cmp     cx, [bp+4]
        jb      .divide
        mov     di, number_buffer
.store:
        pop     ax
        add     al, '0'
        mov     [di], al
        inc     di
        loop    .store
        mov     byte [di], 0
        mov     ax, number_buffer
        pop     di
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     bp
        ret     6

; NumberToText followed by DrawText at scale 1.
DrawNumber:
        push    bp
        mov     bp, sp
        push    ax
        push    word [bp+10]
        push    word [bp+8]
        push    word [bp+6]
        call    NumberToText
        push    word [bp+14]
        push    word [bp+12]
        push    ax
        push    word [bp+4]
        mov     ax, 1
        push    ax
        call    DrawText
        pop     ax
        pop     bp
        ret     12

; draws HUD labels once and saves them
PrepareHudLabels:
        push    ax
        push    cx
        push    si
        push    di
        push    ds
        push    es
        mov     ax, COL_BLACK
        push    ax
        call    ClearFrameBuffer
        mov     ax, 8
        push    ax
        mov     ax, str_hud_score
        push    ax
        call    DrawHudLabel
        mov     ax, 64
        push    ax
        mov     ax, str_hud_coins
        push    ax
        call    DrawHudLabel
        mov     ax, 120
        push    ax
        mov     ax, str_hud_world
        push    ax
        call    DrawHudLabel
        mov     ax, 176
        push    ax
        mov     ax, str_hud_time
        push    ax
        call    DrawHudLabel
        mov     ax, 216
        push    ax
        mov     ax, str_hud_lives
        push    ax
        call    DrawHudLabel
        mov     ax, 264
        push    ax
        mov     ax, str_hud_health
        push    ax
        call    DrawHudLabel
        mov     ax, cs
        mov     es, ax
        mov     di, hud_labels_image
        mov     ax, [frame_buffer_seg]
        mov     ds, ax
        xor     si, si
        mov     cx, (SCREEN_WIDTH*8)/2
        cld
        rep     movsw
        pop     es
        pop     ds
        pop     di
        pop     si
        pop     cx
        pop     ax
        ret

; draws the HUD labels and values
DrawHud:
        push    ax
        push    cx
        push    si
        push    di
        push    es
        mov     es, [frame_buffer_seg]
        xor     di, di
        mov     si, hud_labels_image
        mov     cx, (SCREEN_WIDTH*8)/2
        cld
        rep     movsw
        pop     es
        pop     di
        pop     si
        xor     ax, ax
        push    ax
        mov     ax, 8
        push    ax
        mov     ax, SCREEN_WIDTH
        push    ax
        mov     ax, 8
        push    ax
        mov     ax, COL_BLACK
        push    ax
        call    FillRect

        ; values on the second line (y = 8)
        mov     ax, 8
        push    ax
        push    ax
        push    word [score_lo]
        push    word [score_hi]
        mov     ax, 6
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 64
        push    ax
        mov     ax, str_x
        push    ax
        call    DrawHudValue
        mov     ax, 72
        push    ax
        mov     ax, 8
        push    ax
        push    word [coins]
        xor     ax, ax
        push    ax
        mov     ax, 2
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 128
        push    ax
        mov     ax, str_world_number
        push    ax
        call    DrawHudValue

        mov     cx, COL_WHITE
        cmp     word [time_left], HURRY_TIME
        jae     .time_colour_ok
        test    word [frame_counter], 8
        jz      .time_colour_ok
        mov     cx, COL_RED
.time_colour_ok:
        mov     ax, 176
        push    ax
        mov     ax, 8
        push    ax
        push    word [time_left]
        xor     ax, ax
        push    ax
        mov     ax, 3
        push    ax
        push    cx
        call    DrawNumber

        mov     ax, 216
        push    ax
        mov     ax, str_x
        push    ax
        call    DrawHudValue
        mov     ax, 224
        push    ax
        mov     ax, 8
        push    ax
        push    word [lives]
        xor     ax, ax
        push    ax
        mov     ax, 1
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 272
        push    ax
        mov     ax, 1
        push    ax
        call    DrawHeart
        mov     ax, 284
        push    ax
        mov     ax, 2
        push    ax
        call    DrawHeart
        pop     cx
        pop     ax
        ret

; HUD text in yellow on line 0 (labels) or white on line 8 (values).
DrawHudLabel:
        push    bp
        mov     bp, sp
        push    ax
        push    word [bp+6]
        xor     ax, ax
        push    ax
        push    word [bp+4]
        mov     ax, COL_YELLOW
        push    ax
        mov     ax, 1
        push    ax
        call    DrawText
        pop     ax
        pop     bp
        ret     4

DrawHudValue:
        push    bp
        mov     bp, sp
        push    ax
        push    word [bp+6]
        mov     ax, 8
        push    ax
        push    word [bp+4]
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawText
        pop     ax
        pop     bp
        ret     4

; draws a full or empty HUD heart
DrawHeart:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        mov     bx, glyph_heart_full
        mov     cx, COL_RED
        mov     al, [hero_hp]
        cmp     al, [bp+4]
        jae     .picked
        mov     bx, glyph_heart_empty
        mov     cx, COL_GREY
.picked:
        push    word [bp+6]
        mov     ax, 8
        push    ax
        push    bx
        push    cx
        mov     ax, 1
        push    ax
        call    DrawGlyph
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     4