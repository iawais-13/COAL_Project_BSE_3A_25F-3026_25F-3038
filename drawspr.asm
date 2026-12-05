; MODULE 4 : SPRITES

; draws a clipped sprite with transparency, mirror, tall and blink flags
DrawSprite:
        push    bp
        mov     bp, sp
        sub     sp, 10
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        push    es

        ; blinking: skip this frame?
        test    word [bp+4], SPR_BLINK
        jz      .no_blink
        test    word [frame_counter], 2
        jz      .no_blink
        jmp     .done
.no_blink:
        mov     dx, 16
        test    word [bp+4], SPR_TALL
        jz      .height_ok
        mov     dx, 32
.height_ok:

        ; horizontal clipping
        mov     word [bp-2], 0
        mov     cx, 16
        mov     bx, [bp+10]
        cmp     bx, 0
        jge     .x_left_ok
        mov     ax, bx
        neg     ax
        mov     [bp-2], ax
.x_left_ok:
        mov     ax, SCREEN_WIDTH
        sub     ax, bx
        cmp     ax, 16
        jge     .x_right_ok
        mov     cx, ax
.x_right_ok:
        sub     cx, [bp-2]
        cmp     cx, 0
        jg      .some_columns
        jmp     .done
.some_columns:
        mov     [bp-4], cx

        ; vertical clipping
        mov     word [bp-6], 0
        mov     cx, dx
        mov     bx, [bp+8]
        cmp     bx, 0
        jge     .y_top_ok
        mov     ax, bx
        neg     ax
        mov     [bp-6], ax
.y_top_ok:
        mov     ax, PLAY_BOTTOM
        sub     ax, bx
        cmp     ax, dx
        jge     .y_bottom_ok
        mov     cx, ax
.y_bottom_ok:
        sub     cx, [bp-6]
        cmp     cx, 0
        jle     .done
        mov     [bp-8], cx

        ; where to start reading the picture
        mov     ax, [bp-6]
        mov     cl, 4
        shl     ax, cl
        mov     si, [bp+6]
        add     si, ax
        test    word [bp+4], SPR_MIRROR
        jnz     .mirrored
        add     si, [bp-2]
        mov     bx, 1
        mov     ax, 16
        sub     ax, [bp-4]
        mov     [bp-10], ax
        jmp     .source_ready
.mirrored:
        add     si, 15
        sub     si, [bp-2]
        mov     bx, -1
        mov     ax, 16
        add     ax, [bp-4]
        mov     [bp-10], ax
.source_ready:

        ; where to start writing in the frame buffer
        mov     ax, [bp+10]
        add     ax, [bp-2]
        push    ax
        mov     ax, [bp+8]
        add     ax, [bp-6]
        push    ax
        call    CalcOffset
        mov     di, ax
        mov     es, [frame_buffer_seg]

        mov     dx, [bp-8]
.row:
        mov     cx, [bp-4]
.pixel:
        mov     al, [si]
        cmp     al, 0
        je      .see_through
        mov     [es:di], al
.see_through:
        add     si, bx
        inc     di
        loop    .pixel
        add     si, [bp-10]
        add     di, SCREEN_WIDTH
        sub     di, [bp-4]
        dec     dx
        jnz     .row
.done:
        pop     es
        pop     di
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        mov     sp, bp
        pop     bp
        ret     8