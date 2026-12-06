; MODULE 10 : COLLISION DETECTION

; AX = 1 if a solid tile is at column px beside the hero
HeroSideBlocked:
        push    bp
        mov     bp, sp
        push    bx
        push    dx
        mov     bx, [hero_y]
        push    word [bp+4]
        push    bx
        call    IsSolidAt
        cmp     ax, 0
        jne     .done
        mov     dx, [hero_height]
        shr     dx, 1
        add     dx, bx
        push    word [bp+4]
        push    dx
        call    IsSolidAt
        cmp     ax, 0
        jne     .done
        mov     dx, bx
        add     dx, [hero_height]
        dec     dx
        push    word [bp+4]
        push    dx
        call    IsSolidAt
.done:
        pop     dx
        pop     bx
        pop     bp
        ret     2

; AX = 1 if a solid tile is on line py under the hitbox
HeroRowBlocked:
        push    bp
        mov     bp, sp
        push    bx
        mov     bx, [hero_x]
        add     bx, HITBOX_LEFT
        push    bx
        push    word [bp+4]
        call    IsSolidAt
        cmp     ax, 0
        jne     .done
        mov     bx, [hero_x]
        add     bx, HITBOX_RIGHT
        push    bx
        push    word [bp+4]
        call    IsSolidAt
.done:
        pop     bx
        pop     bp
        ret     2

; AX = 1 if two rectangles overlap
RectsOverlap:
        push    bp
        mov     bp, sp
        push    bx
        xor     ax, ax
        mov     bx, [bp+10]
        add     bx, [bp+6]
        cmp     [bp+18], bx
        jge     .done
        mov     bx, [bp+18]
        add     bx, [bp+14]
        cmp     [bp+10], bx
        jge     .done
        mov     bx, [bp+8]
        add     bx, [bp+4]
        cmp     [bp+16], bx
        jge     .done
        mov     bx, [bp+16]
        add     bx, [bp+12]
        cmp     [bp+8], bx
        jge     .done
        mov     ax, 1
.done:
        pop     bx
        pop     bp
        ret     16

; AX = 1 if the hero touches an enemy or item
HeroTouchesEntity:
        push    bp
        mov     bp, sp
        push    bx
        mov     bx, [bp+4]
        mov     ax, [hero_x]
        add     ax, HITBOX_LEFT
        push    ax
        push    word [hero_y]
        mov     ax, HITBOX_WIDTH
        push    ax
        push    word [hero_height]
        mov     ax, [bx + EN_X]
        add     ax, 2
        push    ax
        mov     ax, [bx + EN_Y]
        add     ax, 3
        push    ax
        mov     ax, 12
        push    ax
        mov     ax, 13
        push    ax
        call    RectsOverlap
        pop     bx
        pop     bp
        ret     2

; AX = 1 if the hero landed on top of the enemy
IsStomp:
        push    bp
        mov     bp, sp
        push    bx
        push    cx
        push    dx
        mov     bx, [bp+4]
        xor     ax, ax
        cmp     word [hero_vy], 0
        jle     .done
        mov     dx, [hero_prev_y]
        add     dx, [hero_height]
        mov     cx, [bx + EN_Y]
        add     cx, 8
        cmp     dx, cx
        jg      .done
        mov     ax, 1
.done:
        pop     dx
        pop     cx
        pop     bx
        pop     bp
        ret     2

; checks pit, time out and flag pole
CheckDeathAndFlag:
        push    ax
        cmp     byte [game_state], STATE_PLAYING
        jne     .done
        cmp     word [hero_y], PLAY_BOTTOM
        jl      .no_pit
        mov     ax, DEATH_BY_PIT
        push    ax
        call    KillHero
        jmp     .done
.no_pit:
        cmp     word [time_left], 0
        jne     .time_ok
        mov     ax, DEATH_BY_ENEMY
        push    ax
        call    KillHero
        jmp     .done
.time_ok:
        call    CheckFlagPole
.done:
        pop     ax
        ret

; gives flag points and starts the win when the pole is touched
CheckFlagPole:
        push    ax
        push    bx
        push    cx
        push    dx
        mov     bx, [hero_x]
        add     bx, 8
        mov     dx, [hero_y]
        push    bx
        push    dx
        call    GetTile
        cmp     ax, TILE_POLE
        je      .touched
        mov     ax, [hero_height]
        shr     ax, 1
        add     dx, ax
        push    bx
        push    dx
        call    GetTile
        cmp     ax, TILE_POLE
        je      .touched
        mov     dx, [hero_y]
        add     dx, [hero_height]
        dec     dx
        push    bx
        push    dx
        call    GetTile
        cmp     ax, TILE_POLE
        jne     .done
.touched:
        mov     ax, [hero_y]
        add     ax, [hero_height]
        dec     ax
        cmp     ax, 0
        jge     .not_above
        xor     ax, ax
.not_above:
        mov     cl, 4
        shr     ax, cl
        cmp     ax, MAP_ROWS-1
        jbe     .row_ok
        mov     ax, MAP_ROWS-1
.row_ok:
        mov     bx, ax
        shl     bx, 1
        push    word [flag_points_by_row + bx]
        push    word [hero_x]
        push    word [hero_y]
        call    AddScoreWithPopup
        call    StartWinSequence
.done:
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret