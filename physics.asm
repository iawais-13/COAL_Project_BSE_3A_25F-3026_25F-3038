; MODULE 9 : PLAYER MOVEMENT AND PHYSICS - position = word of pixels + byte of fraction, speed is 8.8
; speed, jump, gravity, then move with collision
UpdateHero:
        push    ax
        mov     ax, [hero_y]
        mov     [hero_prev_y], ax
        call    HeroHorizontalSpeed
        call    HeroJumpAndGravity
        call    HeroMoveX
        call    HeroMoveY
        pop     ax
        ret

; walk/run acceleration, braking and friction
HeroHorizontalSpeed:
        push    ax
        push    bx
        push    cx
        push    dx
        mov     dx, MAX_WALK_SPEED
        cmp     byte [key_state + KEY_LSHIFT], 0
        je      .limit_ready
        mov     dx, MAX_RUN_SPEED
.limit_ready:
        mov     ax, [hero_vx]
        mov     bl, [key_state + KEY_LEFT]
        mov     bh, [key_state + KEY_RIGHT]
        cmp     bl, bh
        je      .friction
        cmp     bh, 0
        jne     .go_right
.go_left:
        mov     byte [hero_facing], FACE_LEFT
        sub     ax, WALK_ACCEL
        mov     cx, dx
        neg     cx
        cmp     ax, cx
        jge     .store
        mov     ax, cx
        jmp     .store
.go_right:
        mov     byte [hero_facing], FACE_RIGHT
        add     ax, WALK_ACCEL
        cmp     ax, dx
        jle     .store
        mov     ax, dx
        jmp     .store
.friction:
        cmp     ax, 0
        je      .store
        jg      .slow_down_right
        add     ax, FRICTION
        cmp     ax, 0
        jle     .store
        xor     ax, ax
        jmp     .store
.slow_down_right:
        sub     ax, FRICTION
        cmp     ax, 0
        jge     .store
        xor     ax, ax
.store:
        mov     [hero_vx], ax
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

; starts jumps, cuts short jumps, adds gravity
HeroJumpAndGravity:
        push    ax
        cmp     byte [key_pressed + KEY_SPACE], 0
        je      .no_new_jump
        mov     byte [key_pressed + KEY_SPACE], 0
        cmp     byte [hero_on_ground], 0
        je      .no_new_jump
        mov     word [hero_vy], JUMP_SPEED
        mov     byte [hero_on_ground], 0
        mov     ax, SOUND_JUMP
        push    ax
        call    PlaySound
.no_new_jump:
        mov     ax, [hero_vy]
        cmp     ax, 0
        jge     .gravity
        cmp     byte [key_state + KEY_SPACE], 0
        jne     .gravity
        cmp     ax, JUMP_CUTOFF
        jge     .gravity
        mov     ax, JUMP_CUTOFF
.gravity:
        add     ax, GRAVITY
        cmp     ax, MAX_FALL_SPEED
        jle     .store
        mov     ax, MAX_FALL_SPEED
.store:
        mov     [hero_vy], ax
        pop     ax
        ret

; moves hero sideways and stops him at walls
HeroMoveX:
        push    ax
        push    bx
        mov     ax, [hero_vx]
        mov     bl, al
        mov     al, ah
        cbw
        add     [hero_x_frac], bl
        adc     [hero_x], ax
        cmp     word [hero_x], HERO_MAX_X
        jle     .inside_level
        mov     word [hero_x], HERO_MAX_X
        mov     byte [hero_x_frac], 0
        mov     word [hero_vx], 0
.inside_level:
        cmp     word [hero_vx], 0
        je      .done
        jl      .moving_left
        ; moving right: test the right edge of the hitbox
        mov     ax, [hero_x]
        add     ax, HITBOX_RIGHT
        push    ax
        call    HeroSideBlocked
        cmp     ax, 0
        je      .done
        mov     ax, [hero_x]
        add     ax, HITBOX_RIGHT
        and     ax, 0xFFF0
        sub     ax, HITBOX_RIGHT+1
        mov     [hero_x], ax
        jmp     .stop
.moving_left:
        mov     ax, [hero_x]
        add     ax, HITBOX_LEFT
        push    ax
        call    HeroSideBlocked
        cmp     ax, 0
        je      .done
        mov     ax, [hero_x]
        add     ax, HITBOX_LEFT
        and     ax, 0xFFF0
        add     ax, TILE_SIZE-HITBOX_LEFT
        mov     [hero_x], ax
.stop:
        mov     byte [hero_x_frac], 0
        mov     word [hero_vx], 0
.done:
        pop     bx
        pop     ax
        ret

; moves hero up/down, lands on floors, hits blocks with head
HeroMoveY:
        push    ax
        push    bx
        push    cx
        push    dx
        mov     ax, [hero_vy]
        mov     bl, al
        mov     al, ah
        cbw
        add     [hero_y_frac], bl
        adc     [hero_y], ax
        cmp     word [hero_vy], 0
        jl      .rising

        ; falling (or standing): look at the line just below the feet
        mov     dx, [hero_y]
        add     dx, [hero_height]
        push    dx
        call    HeroRowBlocked
        cmp     ax, 0
        je      .in_the_air
        and     dx, 0xFFF0
        sub     dx, [hero_height]
        mov     [hero_y], dx
        mov     byte [hero_y_frac], 0
        mov     word [hero_vy], 0
        mov     byte [hero_on_ground], 1
        mov     byte [hero_stomp_chain], 0
        jmp     .done
.in_the_air:
        mov     byte [hero_on_ground], 0
        jmp     .done

        ; rising: look at the top line of the head
.rising:
        mov     byte [hero_on_ground], 0
        mov     dx, [hero_y]
        push    dx
        call    HeroRowBlocked
        cmp     ax, 0
        je      .done
        and     dx, 0xFFF0
        add     dx, TILE_SIZE
        mov     [hero_y], dx
        mov     byte [hero_y_frac], 0
        mov     word [hero_vy], 0
        ; hit the block above the horizontal centre of his head
        mov     ax, [hero_x]
        add     ax, 8
        mov     cl, 4
        shr     ax, cl
        push    ax
        mov     ax, dx
        shr     ax, cl
        dec     ax
        push    ax
        call    HitBlock
.done:
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

; change hero form, keeping the feet in place
MakeHeroSuper:
        cmp     byte [hero_form], FORM_SUPER
        je      .done
        mov     byte [hero_form], FORM_SUPER
        mov     byte [hero_hp], 2
        sub     word [hero_y], SUPER_HEIGHT-SMALL_HEIGHT
        mov     word [hero_height], SUPER_HEIGHT
.done:
        ret

MakeHeroSmall:
        mov     byte [hero_form], FORM_SMALL
        mov     byte [hero_hp], 1
        cmp     word [hero_height], SUPER_HEIGHT
        jne     .height_ok
        add     word [hero_y], SUPER_HEIGHT-SMALL_HEIGHT
.height_ok:
        mov     word [hero_height], SMALL_HEIGHT
        ret