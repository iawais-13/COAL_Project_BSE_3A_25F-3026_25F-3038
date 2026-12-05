; MODULE 2 : VIDEO MODE, COLOURS AND BASIC DRAWING
; switch to mode 13h (320x200) or text mode 03h
SetGraphicsMode:
        push    ax
        mov     ax, 0x0013
        int     0x10
        pop     ax
        ret

SetTextMode:
        push    ax
        mov     ax, 0x0003
        int     0x10
        pop     ax
        ret

; loads our colours into the VGA palette
SetPalette:
        push    ax
        push    cx
        push    dx
        push    si
        mov     dx, 0x03C8
        xor     al, al
        out     dx, al
        mov     dx, 0x03C9
        mov     si, palette_data
        mov     cx, PALETTE_COLOURS*3
.next_byte:
        mov     al, [si]
        out     dx, al
        inc     si
        loop    .next_byte
        pop     si
        pop     dx
        pop     cx
        pop     ax
        ret

; AX = y * 320 + x, using shifts
CalcOffset:
        push    bp
        mov     bp, sp
        push    cx
        push    dx
        mov     ax, [bp+4]
        mov     cl, 6
        shl     ax, cl
        mov     dx, ax
        mov     cl, 2
        shl     ax, cl
        add     ax, dx
        add     ax, [bp+6]
        pop     dx
        pop     cx
        pop     bp
        ret     4

; sets one pixel, ignores pixels off screen
PutPixel:
        push    bp
        mov     bp, sp
        push    ax
        push    di
        push    es
        cmp     word [bp+8], SCREEN_WIDTH
        jae     .done
        cmp     word [bp+6], SCREEN_HEIGHT
        jae     .done
        push    word [bp+8]
        push    word [bp+6]
        call    CalcOffset
        mov     di, ax
        mov     es, [frame_buffer_seg]
        mov     al, [bp+4]
        mov     [es:di], al
.done:
        pop     es
        pop     di
        pop     ax
        pop     bp
        ret     6

; fills a clipped rectangle with one colour
FillRect:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    dx
        push    di
        push    es

        ; left/right edges (signed): AX = first column, BX = one past the last
        mov     ax, [bp+12]
        mov     bx, ax
        add     bx, [bp+8]
        cmp     ax, 0
        jge     .left_ok
        xor     ax, ax
.left_ok:
        cmp     bx, SCREEN_WIDTH
        jle     .right_ok
        mov     bx, SCREEN_WIDTH
.right_ok:
        sub     bx, ax
        jle     .done

        ; top/bottom edges: CX = first row, DX = one past the last row
        mov     cx, [bp+10]
        mov     dx, cx
        add     dx, [bp+6]
        cmp     cx, 0
        jge     .top_ok
        xor     cx, cx
.top_ok:
        cmp     dx, SCREEN_HEIGHT
        jle     .bottom_ok
        mov     dx, SCREEN_HEIGHT
.bottom_ok:
        sub     dx, cx
        jle     .done

        push    ax
        push    cx
        call    CalcOffset
        mov     di, ax
        mov     es, [frame_buffer_seg]
        mov     al, [bp+4]
        mov     ah, al
        cld
.row:
        mov     cx, bx
        shr     cx, 1
        rep     stosw
        jnc     .even_width
        stosb
.even_width:
        add     di, SCREEN_WIDTH
        sub     di, bx
        dec     dx
        jnz     .row
.done:
        pop     es
        pop     di
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     10

; a filled rectangle with a 2 pixel border (menus and messages).
DrawBox:
        push    bp
        mov     bp, sp
        push    ax
        ; whole box in the border colour
        push    word [bp+14]
        push    word [bp+12]
        push    word [bp+10]
        push    word [bp+8]
        push    word [bp+4]
        call    FillRect
        ; inside, 2 pixels smaller on every side, in the fill colour
        mov     ax, [bp+14]
        add     ax, 2
        push    ax
        mov     ax, [bp+12]
        add     ax, 2
        push    ax
        mov     ax, [bp+10]
        sub     ax, 4
        push    ax
        mov     ax, [bp+8]
        sub     ax, 4
        push    ax
        push    word [bp+6]
        call    FillRect
        pop     ax
        pop     bp
        ret     12

; only the outline of a rectangle, 3 pixels thick (end screens).
DrawFrame:
        push    bp
        mov     bp, sp
        push    ax
        ; top side
        push    word [bp+12]
        push    word [bp+10]
        push    word [bp+8]
        mov     ax, 3
        push    ax
        push    word [bp+4]
        call    FillRect
        ; bottom side
        push    word [bp+12]
        mov     ax, [bp+10]
        add     ax, [bp+6]
        sub     ax, 3
        push    ax
        push    word [bp+8]
        mov     ax, 3
        push    ax
        push    word [bp+4]
        call    FillRect
        ; left side
        push    word [bp+12]
        push    word [bp+10]
        mov     ax, 3
        push    ax
        push    word [bp+6]
        push    word [bp+4]
        call    FillRect
        ; right side
        mov     ax, [bp+12]
        add     ax, [bp+8]
        sub     ax, 3
        push    ax
        push    word [bp+10]
        mov     ax, 3
        push    ax
        push    word [bp+6]
        push    word [bp+4]
        call    FillRect
        pop     ax
        pop     bp
        ret     10