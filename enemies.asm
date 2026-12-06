; MODULE 11 : ENEMIES AND SHELLS - walkers and shellbacks live in enemy_table, 16 bytes each
; refills enemy_table from enemy_spawn_list
ResetEnemies:
        push    ax
        push    bx
        push    cx
        push    si
        push    di
        push    es
        push    ds
        pop     es
        mov     di, enemy_table
        mov     cx, MAX_ENEMIES*EN_SIZE
        xor     al, al
        cld
        rep     stosb
        mov     si, enemy_spawn_list
        mov     bx, enemy_table
        mov     cl, 4
.next_enemy:
        mov     al, [si]
        cmp     al, ENEMY_NONE
        je      .done
        mov     [bx + EN_TYPE], al
        mov     byte [bx + EN_STATE], ES_SLEEP
        mov     byte [bx + EN_DIR], DIR_LEFT
        mov     al, [si+1]
        xor     ah, ah
        shl     ax, cl
        mov     [bx + EN_X], ax
        mov     al, [si+2]
        xor     ah, ah
        shl     ax, cl
        mov     [bx + EN_Y], ax
        mov     word [bx + EN_SPEED], WALKER_SPEED
        cmp     byte [bx + EN_TYPE], ENEMY_SHELLBACK
        jne     .speed_ok
        mov     word [bx + EN_SPEED], SHELLBACK_SPEED
.speed_ok:
        add     si, 3
        add     bx, EN_SIZE
        jmp     .next_enemy
.done:
        pop     es
        pop     di
        pop     si
        pop     cx
        pop     bx
        pop     ax
        ret

; updates every active enemy
UpdateEnemies:
        push    bx
        push    cx
        mov     bx, enemy_table
        mov     cx, MAX_ENEMIES
.next:
        cmp     byte [bx + EN_TYPE], ENEMY_NONE
        je      .skip
        push    bx
        call    UpdateOneEnemy
.skip:
        add     bx, EN_SIZE
        loop    .next
        pop     cx
        pop     bx
        ret

; wakes, moves and removes one enemy
UpdateOneEnemy:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        mov     bx, [bp+4]
        mov     al, [bx + EN_STATE]

        cmp     al, ES_SLEEP
        jne     .awake
        ; waits until it is within one tile of the right edge of the screen
        mov     ax, [camera_x]
        add     ax, SCREEN_WIDTH+TILE_SIZE
        cmp     [bx + EN_X], ax
        jge     .done
        mov     byte [bx + EN_STATE], ES_WALK
        jmp     .done

.awake:
        cmp     al, ES_FLAT
        jne     .not_flat
        dec     byte [bx + EN_TIMER]
        jnz     .done
        mov     byte [bx + EN_TYPE], ENEMY_NONE
        jmp     .done

.not_flat:
        cmp     byte [bx + EN_TIMER], 0
        je      .move
        dec     byte [bx + EN_TIMER]
.move:
        xor     ax, ax
        cmp     byte [bx + EN_TYPE], ENEMY_SHELLBACK
        jne     .flags_ready
        cmp     byte [bx + EN_STATE], ES_WALK
        jne     .flags_ready
        mov     ax, MOVE_TURN_AT_LEDGES
.flags_ready:
        push    bx
        push    ax
        call    MoveEntity

        cmp     byte [bx + EN_STATE], ES_WALK
        jne     .not_walking
        push    bx
        call    EnemyBumpsOthers
        jmp     .removal
.not_walking:
        cmp     byte [bx + EN_STATE], ES_SLIDE
        jne     .removal
        push    bx
        call    ShellHitsOthers

.removal:
        cmp     word [bx + EN_Y], SCREEN_HEIGHT
        jge     .remove
        mov     ax, [camera_x]
        sub     ax, 32
        cmp     [bx + EN_X], ax
        jge     .done
.remove:
        mov     byte [bx + EN_TYPE], ENEMY_NONE
.done:
        pop     bx
        pop     ax
        pop     bp
        ret     2

; shared walk, turn, gravity and landing for 16x16 entities
MoveEntity:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        mov     si, [bp+6]

        ; sideways
        mov     ax, [si + EN_SPEED]
        cmp     byte [si + EN_DIR], DIR_LEFT
        jne     .speed_ready
        neg     ax
.speed_ready:
        mov     bl, al
        mov     al, ah
        cbw
        add     [si + EN_XFRAC], bl
        adc     [si + EN_X], ax

        ; DX = x of the front edge
        mov     dx, [si + EN_X]
        cmp     byte [si + EN_DIR], DIR_LEFT
        je      .front_ready
        add     dx, 15
.front_ready:
        push    dx
        mov     ax, [si + EN_Y]
        add     ax, 2
        push    ax
        call    IsSolidAt
        mov     cx, ax
        push    dx
        mov     ax, [si + EN_Y]
        add     ax, 14
        push    ax
        call    IsSolidAt
        or      cx, ax
        jz      .no_wall
        and     dx, 0xFFF0
        cmp     byte [si + EN_DIR], DIR_LEFT
        je      .wall_on_left
        sub     dx, 16
        jmp     .wall_fix
.wall_on_left:
        add     dx, 16
.wall_fix:
        mov     [si + EN_X], dx
        mov     byte [si + EN_XFRAC], 0
        xor     byte [si + EN_DIR], 1
        jmp     .vertical
.no_wall:
        test    word [bp+4], MOVE_TURN_AT_LEDGES
        jz      .vertical
        cmp     byte [si + EN_ONGROUND], 0
        je      .vertical
        push    dx
        mov     ax, [si + EN_Y]
        add     ax, 16
        push    ax
        call    IsSolidAt
        cmp     ax, 0
        jne     .vertical
        xor     byte [si + EN_DIR], 1

        ; up and down
.vertical:
        mov     ax, [si + EN_VY]
        add     ax, GRAVITY
        cmp     ax, MAX_FALL_SPEED
        jle     .vy_ok
        mov     ax, MAX_FALL_SPEED
.vy_ok:
        mov     [si + EN_VY], ax
        mov     bl, al
        mov     al, ah
        cbw
        add     [si + EN_YFRAC], bl
        adc     [si + EN_Y], ax
        mov     dx, [si + EN_Y]
        add     dx, 16
        mov     ax, [si + EN_X]
        add     ax, 2
        push    ax
        push    dx
        call    IsSolidAt
        mov     cx, ax
        mov     ax, [si + EN_X]
        add     ax, 13
        push    ax
        push    dx
        call    IsSolidAt
        or      cx, ax
        jz      .in_the_air
        and     dx, 0xFFF0
        sub     dx, 16
        mov     [si + EN_Y], dx
        mov     byte [si + EN_YFRAC], 0
        mov     word [si + EN_VY], 0
        mov     byte [si + EN_ONGROUND], 1
        jmp     .done
.in_the_air:
        mov     byte [si + EN_ONGROUND], 0
.done:
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     4

; do two 16 x 16 records overlap?
EntityBoxesOverlap:
        push    bp
        mov     bp, sp
        push    bx
        push    si
        mov     si, [bp+6]
        mov     bx, [bp+4]
        push    word [si + EN_X]
        push    word [si + EN_Y]
        mov     ax, 16
        push    ax
        push    ax
        push    word [bx + EN_X]
        push    word [bx + EN_Y]
        push    ax
        push    ax
        call    RectsOverlap
        pop     si
        pop     bx
        pop     bp
        ret     4

; walking enemy turns when it bumps another enemy
EnemyBumpsOthers:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    si
        mov     si, [bp+4]
        mov     bx, enemy_table
        mov     cx, MAX_ENEMIES
.next:
        cmp     bx, si
        je      .skip
        cmp     byte [bx + EN_TYPE], ENEMY_NONE
        je      .skip
        mov     al, [bx + EN_STATE]
        cmp     al, ES_SLEEP
        je      .skip
        cmp     al, ES_FLAT
        je      .skip
        cmp     al, ES_SLIDE
        je      .skip
        push    si
        push    bx
        call    EntityBoxesOverlap
        cmp     ax, 0
        je      .skip
        mov     ax, [bx + EN_X]
        cmp     byte [si + EN_DIR], DIR_RIGHT
        jne     .facing_left
        cmp     ax, [si + EN_X]
        jl      .skip
        jmp     .turn
.facing_left:
        cmp     ax, [si + EN_X]
        jg      .skip
.turn:
        xor     byte [si + EN_DIR], 1
        jmp     .done
.skip:
        add     bx, EN_SIZE
        loop    .next
.done:
        pop     si
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     2

; a sliding shell removes every enemy it touches, +500 each.
ShellHitsOthers:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        push    cx
        push    si
        mov     si, [bp+4]
        mov     bx, enemy_table
        mov     cx, MAX_ENEMIES
.next:
        cmp     bx, si
        je      .skip
        cmp     byte [bx + EN_TYPE], ENEMY_NONE
        je      .skip
        mov     al, [bx + EN_STATE]
        cmp     al, ES_SLEEP
        je      .skip
        cmp     al, ES_FLAT
        je      .skip
        push    si
        push    bx
        call    EntityBoxesOverlap
        cmp     ax, 0
        je      .skip
        mov     byte [bx + EN_TYPE], ENEMY_NONE
        mov     ax, 500
        push    ax
        push    word [bx + EN_X]
        push    word [bx + EN_Y]
        call    AddScoreWithPopup
        mov     ax, SOUND_KICK
        push    ax
        call    PlaySound
.skip:
        add     bx, EN_SIZE
        loop    .next
        pop     si
        pop     cx
        pop     bx
        pop     ax
        pop     bp
        ret     2

; handles every enemy touching the hero
ResolveHeroVsEnemies:
        push    ax
        push    bx
        push    cx
        mov     bx, enemy_table
        mov     cx, MAX_ENEMIES
.next:
        cmp     byte [game_state], STATE_PLAYING
        jne     .done
        cmp     byte [bx + EN_TYPE], ENEMY_NONE
        je      .skip
        mov     al, [bx + EN_STATE]
        cmp     al, ES_SLEEP
        je      .skip
        cmp     al, ES_FLAT
        je      .skip
        push    bx
        call    HeroTouchesEntity
        cmp     ax, 0
        je      .skip
        push    bx
        call    HeroMeetsEnemy
.skip:
        add     bx, EN_SIZE
        loop    .next
.done:
        pop     cx
        pop     bx
        pop     ax
        ret

; kick shell, stomp enemy, or hurt hero
HeroMeetsEnemy:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        mov     bx, [bp+4]

        cmp     byte [bx + EN_STATE], ES_SHELL
        jne     .not_resting_shell
        ; shell lying still: kick it
        cmp     byte [bx + EN_TIMER], 0
        je      .kick
        jmp     .done
.kick:
        mov     byte [bx + EN_STATE], ES_SLIDE
        mov     word [bx + EN_SPEED], SHELL_SPEED
        mov     byte [bx + EN_TIMER], KICK_GRACE_FRAMES
        mov     byte [bx + EN_DIR], DIR_RIGHT
        mov     ax, [hero_x]
        cmp     ax, [bx + EN_X]
        jl      .kick_dir_ok
        mov     byte [bx + EN_DIR], DIR_LEFT
.kick_dir_ok:
        mov     ax, 400
        push    ax
        push    word [bx + EN_X]
        push    word [bx + EN_Y]
        call    AddScoreWithPopup
        mov     ax, SOUND_KICK
        push    ax
        call    PlaySound
        push    bx
        call    IsStomp
        cmp     ax, 0
        je      .done
        mov     word [hero_vy], STOMP_BOUNCE
        jmp     .done

.not_resting_shell:
        push    bx
        call    IsStomp
        cmp     ax, 0
        je      .side_contact
        ; stomp
        push    word [bx + EN_X]
        push    word [bx + EN_Y]
        call    AwardStomp
        cmp     byte [bx + EN_STATE], ES_SLIDE
        je      .stop_shell
        cmp     byte [bx + EN_TYPE], ENEMY_WALKER
        jne     .make_shell
        mov     byte [bx + EN_STATE], ES_FLAT
        mov     byte [bx + EN_TIMER], FLAT_FRAMES
        jmp     .done
.make_shell:
.stop_shell:
        mov     byte [bx + EN_STATE], ES_SHELL
        mov     word [bx + EN_SPEED], 0
        mov     byte [bx + EN_TIMER], KICK_GRACE_FRAMES
        jmp     .done

.side_contact:
        cmp     byte [bx + EN_STATE], ES_SLIDE
        jne     .hurt
        cmp     byte [bx + EN_TIMER], 0
        jne     .done
.hurt:
        call    HurtHero
.done:
        pop     bx
        pop     ax
        pop     bp
        ret     2

; stomp bounce and chain points (11th stomp = 1-UP)
AwardStomp:
        push    bp
        mov     bp, sp
        push    ax
        push    bx
        mov     ax, STOMP_BOUNCE
        cmp     byte [key_state + KEY_SPACE], 0
        je      .bounce
        mov     ax, JUMP_SPEED
.bounce:
        mov     [hero_vy], ax
        mov     byte [hero_on_ground], 0
        inc     byte [hero_stomp_chain]
        mov     bl, [hero_stomp_chain]
        cmp     bl, 10
        ja      .one_up
        dec     bl
        xor     bh, bh
        shl     bx, 1
        push    word [stomp_points_table + bx]
        push    word [bp+6]
        push    word [bp+4]
        call    AddScoreWithPopup
        jmp     .sound
.one_up:
        call    AddLife
        mov     ax, FX_POPUP
        push    ax
        push    word [bp+6]
        push    word [bp+4]
        mov     ax, POPUP_ONE_UP
        push    ax
        call    SpawnEffect
.sound:
        mov     ax, SOUND_STOMP
        push    ax
        call    PlaySound
        pop     bx
        pop     ax
        pop     bp
        ret     4

; super becomes small, small dies
HurtHero:
        push    ax
        cmp     byte [hero_invuln_timer], 0
        jne     .done
        cmp     byte [hero_form], FORM_SUPER
        jne     .dies
        call    MakeHeroSmall
        mov     byte [hero_invuln_timer], INVULN_FRAMES
        mov     ax, SOUND_HURT
        push    ax
        call    PlaySound
        jmp     .done
.dies:
        mov     ax, DEATH_BY_ENEMY
        push    ax
        call    KillHero
.done:
        pop     ax
        ret

; draws every enemy on screen
DrawEnemies:
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        mov     bx, enemy_table
        mov     cx, MAX_ENEMIES
.next:
        cmp     byte [bx + EN_TYPE], ENEMY_NONE
        je      .skip
        mov     ax, [bx + EN_X]
        sub     ax, [camera_x]
        cmp     ax, -16
        jle     .skip
        cmp     ax, SCREEN_WIDTH
        jge     .skip
        xor     dx, dx
        cmp     byte [bx + EN_TYPE], ENEMY_WALKER
        jne     .shellback
        mov     si, spr_walker_flat
        cmp     byte [bx + EN_STATE], ES_FLAT
        je      .draw
        mov     si, spr_walker
        test    word [frame_counter], 8
        jz      .draw
        mov     dx, SPR_MIRROR
        jmp     .draw
.shellback:
        mov     si, spr_shell
        cmp     byte [bx + EN_STATE], ES_SHELL
        je      .draw
        cmp     byte [bx + EN_STATE], ES_SLIDE
        je      .draw
        mov     si, spr_shellback
        cmp     byte [bx + EN_DIR], DIR_LEFT
        je      .draw
        mov     dx, SPR_MIRROR
.draw:
        push    ax
        push    word [bx + EN_Y]
        push    si
        push    dx
        call    DrawSprite
.skip:
        add     bx, EN_SIZE
        loop    .next
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret