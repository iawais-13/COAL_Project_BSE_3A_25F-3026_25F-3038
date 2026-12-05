; MODULE 3 : LEVEL MAP AND TILE DRAWING
; AX = row * 60 + column, using shifts
MapIndex:
        push    bp
        mov     bp, sp
        push    cx
        push    dx
        mov     ax, [bp+4]
        mov     cl, 2
        shl     ax, cl
        mov     dx, ax
        mov     cl, 4
        shl     ax, cl
        sub     ax, dx
        add     ax, [bp+6]
        pop     dx
        pop     cx
        pop     bp
        ret     4

; tile under a pixel; outside left/right = wall, above/below = sky
GetTile:
        push    bp
        mov     bp, sp
        push    bx
        push    cx
        mov     ax, [bp+6]
        cmp     ax, 0
        jl      .wall
        cmp     ax, LEVEL_WIDTH
        jge     .wall
        mov     ax, [bp+4]
        cmp     ax, 0
        jl      .sky
        cmp     ax, PLAY_BOTTOM
        jge     .sky
        mov     cl, 4
        shr     ax, cl
        mov     bx, [bp+6]
        shr     bx, cl
        push    bx
        push    ax
        call    MapIndex
        mov     bx, ax
        mov     al, [level_working + bx]
        xor     ah, ah
        jmp     .done
.wall:
        mov     ax, TILE_GROUND
        jmp     .done
.sky:
        mov     ax, TILE_SKY
.done:
        pop     cx
        pop     bx
        pop     bp
        ret     4

; 1 if the tile under the pixel is solid, otherwise 0.
IsSolidAt:
        push    bp
        mov     bp, sp
        push    bx
        push    word [bp+6]
        push    word [bp+4]
        call    GetTile
        mov     bx, ax
        mov     al, [tile_is_solid + bx]
        xor     ah, ah
        pop     bx
        pop     bp
        ret     4

; changes one tile of the WORKING map (the original never changes).
SetTile:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    word [bp+8]
        push    word [bp+6]
        call    MapIndex
        mov     bx, ax
        mov     al, [bp+4]
        mov     [level_working + bx], al
        pop     bx
        pop     ax
        pop     bp
        ret     6

; copies the original map to the working map
ResetMap:
        push    cx
        push    si
        push    di
        push    es
        push    ds
        pop     es
        mov     si, level_original
        mov     di, level_working
        mov     cx, MAP_SIZE/2
        cld
        rep     movsw
        pop     es
        pop     di
        pop     si
        pop     cx
        ret

; draws one clipped 16x16 tile
DrawTile:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        push    di
        push    es

        mov     bx, [bp+4]
        cmp     bx, TILE_SKY
        je      .nothing
        cmp     bx, TILE_COUNT
        jb      .known_tile
.nothing:
        jmp     .done
.known_tile:
        mov     dl, [tile_is_opaque + bx]
        shl     bx, 1
        mov     si, [tile_graphics + bx]
        cmp     dl, 0
        jne     .opaque

        ; see-through tile: let DrawSprite skip colour 0
        push    word [bp+8]
        push    word [bp+6]
        push    si
        xor     ax, ax
        push    ax
        call    DrawSprite
        jmp     .done

.opaque:
        mov     ax, [bp+8]
        mov     cx, TILE_SIZE
        cmp     ax, 0
        jge     .left_ok
        add     cx, ax
        sub     si, ax
        xor     ax, ax
.left_ok:
        mov     dx, SCREEN_WIDTH
        sub     dx, ax
        cmp     cx, dx
        jle     .right_ok
        mov     cx, dx
.right_ok:
        cmp     cx, 0
        jle     .done
        mov     bx, cx
        push    ax
        push    word [bp+6]
        call    CalcOffset
        mov     di, ax
        mov     es, [frame_buffer_seg]
        mov     dx, TILE_SIZE
        cld
        cmp     bx, TILE_SIZE
        jne     .row
.full_row:
        mov     cx, TILE_SIZE/2
        rep     movsw
        add     di, SCREEN_WIDTH-TILE_SIZE
        dec     dx
        jnz     .full_row
        jmp     .done
.row:
        push    si
        push    di
        mov     cx, bx
        shr     cx, 1
        rep     movsw
        jnc     .even
        movsb
.even:
        pop     di
        pop     si
        add     si, TILE_SIZE
        add     di, SCREEN_WIDTH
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
        pop     bp
        ret     6

; draws the visible part of the level with pixel scrolling
DrawMap:
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        push    di

        mov     bx, [camera_x]
        mov     cl, 4
        shr     bx, cl
        mov     dx, TILE_SIZE
.row_loop:
        ; SI -> first visible tile of this row in the working map
        mov     ax, dx
        mov     cl, 4
        shr     ax, cl
        push    bx
        push    ax
        call    MapIndex
        mov     si, ax
        add     si, level_working
        ; DI = screen x of the first column
        mov     di, [camera_x]
        and     di, 15
        neg     di
        ; CX = number of columns: 21, or fewer near the end of the level
        mov     cx, MAP_COLS
        sub     cx, bx
        cmp     cx, VISIBLE_COLS
        jbe     .col_loop
        mov     cx, VISIBLE_COLS
.col_loop:
        mov     al, [si]
        xor     ah, ah
        cmp     al, TILE_SKY
        je      .next_col
        push    di
        push    dx
        push    ax
        call    DrawTile
.next_col:
        inc     si
        add     di, TILE_SIZE
        loop    .col_loop
        add     dx, TILE_SIZE
        cmp     dx, PLAY_BOTTOM
        jb      .row_loop

        pop     di
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret