; MODULE 14 : GAME STATES, SCREENS AND MENUS - game_state picks the procedure in state_table

; changes state, resets timer and key presses
SetState:
        push    bp
        mov     bp, sp
        push    ax
        mov     al, [bp+4]
        mov     [game_state], al
        mov     word [state_timer], 0
        call    ClearKeyPresses
        pop     ax
        pop     bp
        ret     2

; back to the title screen with START GAME highlighted.
GoToTitle:
        push    ax
        call    SpeakerOff
        mov     byte [menu_choice], 0
        mov     ax, STATE_TITLE
        push    ax
        call    SetState
        pop     ax
        ret

; title menu: Up/Down, Enter, Esc, T for test
TitleState:
        push    ax
        cmp     byte [key_pressed + KEY_UP], 0
        je      .not_up
        mov     byte [key_pressed + KEY_UP], 0
        mov     byte [menu_choice], 0
        mov     ax, SOUND_MENU
        push    ax
        call    PlaySound
.not_up:
        cmp     byte [key_pressed + KEY_DOWN], 0
        je      .not_down
        mov     byte [key_pressed + KEY_DOWN], 0
        mov     byte [menu_choice], 1
        mov     ax, SOUND_MENU
        push    ax
        call    PlaySound
.not_down:
        cmp     byte [key_pressed + KEY_ESC], 0
        jne     .exit
        cmp     byte [key_pressed + KEY_T], 0
        je      .not_test
        mov     ax, STATE_COLOUR_TEST
        push    ax
        call    SetState
        jmp     .draw
.not_test:
        cmp     byte [key_pressed + KEY_ENTER], 0
        je      .draw
        cmp     byte [menu_choice], 0
        jne     .exit
        call    NewGame
        mov     ax, STATE_PLAYING
        push    ax
        call    SetState
        call    DrawWorld
        jmp     .done
.exit:
        mov     ax, STATE_EXIT
        push    ax
        call    SetState
        jmp     .done
.draw:
        call    DrawTitleScreen
.done:
        pop     ax
        ret

; runs one frame of gameplay
PlayingState:
        push    ax
        cmp     byte [key_pressed + KEY_ESC], 0
        je      .no_escape
        call    GoToTitle
        jmp     .done
.no_escape:
        cmp     byte [key_pressed + KEY_P], 0
        je      .no_pause
        mov     ax, STATE_PAUSED
        push    ax
        call    SetState
        call    SpeakerOff
        call    DrawWorld
        call    DrawPausedBox
        jmp     .done
.no_pause:
        inc     word [frame_counter]
        call    DebugKeys
        call    UpdateHero
        call    UpdateEnemies
        call    UpdateItems
        call    UpdateEffects
        call    ResolveHeroVsEnemies
        cmp     byte [game_state], STATE_PLAYING
        jne     .draw
        call    ResolveHeroVsItems
        call    CollectMapCoins
        call    UpdateClock
        call    CheckDeathAndFlag
        call    UpdateCamera
.draw:
        call    DrawWorld
.done:
        pop     ax
        ret

; frozen game with PAUSED box, P resumes, Esc quits
PausedState:
        push    ax
        cmp     byte [key_pressed + KEY_ESC], 0
        je      .no_escape
        call    GoToTitle
        jmp     .done
.no_escape:
        cmp     byte [key_pressed + KEY_P], 0
        je      .still_paused
        mov     ax, STATE_PLAYING
        push    ax
        call    SetState
        call    DrawWorld
        jmp     .done
.still_paused:
        call    DrawWorld
        call    DrawPausedBox
.done:
        pop     ax
        ret

; nothing to do; main_loop sees STATE_EXIT and calls ExitGame.
ExitState:
        ret

; the Module 2 / Module 4 test screen. Enter or Esc goes back.
ColourTestState:
        cmp     byte [key_pressed + KEY_ENTER], 0
        jne     .back
        cmp     byte [key_pressed + KEY_ESC], 0
        jne     .back
        call    DrawColourTest
        ret
.back:
        call    GoToTitle
        ret

; debug keys: 1 = time 5, 2 = coins 99, 3 = super
DebugKeys:
        cmp     byte [key_pressed + KEY_1], 0
        je      .key_2
        mov     byte [key_pressed + KEY_1], 0
        mov     word [time_left], 5
.key_2:
        cmp     byte [key_pressed + KEY_2], 0
        je      .key_3
        mov     byte [key_pressed + KEY_2], 0
        mov     word [coins], 99
.key_3:
        cmp     byte [key_pressed + KEY_3], 0
        je      .done
        mov     byte [key_pressed + KEY_3], 0
        call    MakeHeroSuper
.done:
        ret

; draws the whole game picture
DrawWorld:
        push    ax
        mov     ax, COL_SKY
        push    ax
        call    ClearFrameBuffer
        call    DrawMap
        call    DrawFlag
        call    DrawItems
        call    DrawEnemies
        call    DrawHero
        call    DrawEffects
        call    DrawHud
        pop     ax
        ret

; picks the hero pose and draws him
DrawHero:
        push    ax
        push    bx
        push    cx
        push    dx
        cmp     byte [hero_hidden], 0
        jne     .done
        xor     dx, dx
        cmp     byte [hero_invuln_timer], 0
        je      .blink_ready
        mov     dx, SPR_BLINK
.blink_ready:
        mov     bx, POSE_JUMP
        cmp     byte [game_state], STATE_DYING
        je      .pose_ready
        cmp     byte [hero_on_ground], 0
        je      .pose_ready
        mov     bx, POSE_STAND
        cmp     word [hero_vx], 0
        je      .pose_ready
        test    word [frame_counter], 4
        jz      .pose_ready
        mov     bx, POSE_RUN
.pose_ready:
        cmp     byte [hero_form], FORM_SUPER
        jne     .form_ready
        add     bx, 3
        or      dx, SPR_TALL
.form_ready:
        shl     bx, 1
        mov     cx, [hero_sprite_table + bx]
        cmp     byte [hero_facing], FACE_LEFT
        jne     .facing_ready
        or      dx, SPR_MIRROR
.facing_ready:
        mov     ax, [hero_x]
        sub     ax, [camera_x]
        push    ax
        push    word [hero_y]
        push    cx
        push    dx
        call    DrawSprite
.done:
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

; draws the flag on the pole
DrawFlag:
        push    ax
        mov     ax, FLAG_POLE_COL*TILE_SIZE-10
        sub     ax, [camera_x]
        push    ax
        push    word [flag_y]
        mov     ax, spr_flag
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite
        pop     ax
        ret

; DrawText at scale 1 (used a lot by the screens below).
DrawSmallText:
        push    bp
        mov     bp, sp
        push    ax
        push    word [bp+10]
        push    word [bp+8]
        push    word [bp+6]
        push    word [bp+4]
        mov     ax, 1
        push    ax
        call    DrawText
        pop     ax
        pop     bp
        ret     8

; the PAUSED message on top of the frozen game picture.
DrawPausedBox:
        push    ax
        mov     ax, 80
        push    ax
        mov     ax, 76
        push    ax
        mov     ax, 160
        push    ax
        mov     ax, 44
        push    ax
        mov     ax, COL_OUTLINE
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawBox
        mov     ax, 84
        push    ax
        mov     ax, str_paused
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        mov     ax, 2
        push    ax
        call    DrawTextCentered
        mov     ax, 106
        push    ax
        mov     ax, str_press_p
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     ax
        ret

; draws the title screen and menu
DrawTitleScreen:
        push    ax
        push    bx
        push    cx
        push    dx
        mov     ax, COL_SKY
        push    ax
        call    ClearFrameBuffer

        ; bricks along the top, ground along the bottom
        xor     bx, bx
.top_and_bottom:
        push    bx
        xor     ax, ax
        push    ax
        mov     ax, TILE_BRICK
        push    ax
        call    DrawTile
        push    bx
        mov     ax, GROUND_TOP
        push    ax
        mov     ax, TILE_GROUND
        push    ax
        call    DrawTile
        push    bx
        mov     ax, GROUND_TOP+TILE_SIZE
        push    ax
        mov     ax, TILE_GROUND
        push    ax
        call    DrawTile
        add     bx, TILE_SIZE
        cmp     bx, SCREEN_WIDTH
        jb      .top_and_bottom

        ; bricks down both sides
        mov     dx, TILE_SIZE
.sides:
        xor     ax, ax
        push    ax
        push    dx
        mov     ax, TILE_BRICK
        push    ax
        call    DrawTile
        mov     ax, SCREEN_WIDTH-TILE_SIZE
        push    ax
        push    dx
        mov     ax, TILE_BRICK
        push    ax
        call    DrawTile
        add     dx, TILE_SIZE
        cmp     dx, GROUND_TOP
        jb      .sides

        ; two clouds
        mov     ax, 28
        push    ax
        mov     ax, 22
        push    ax
        mov     ax, TILE_CLOUD_L
        push    ax
        call    DrawTile
        mov     ax, 44
        push    ax
        mov     ax, 22
        push    ax
        mov     ax, TILE_CLOUD_R
        push    ax
        call    DrawTile
        mov     ax, 248
        push    ax
        mov     ax, 40
        push    ax
        mov     ax, TILE_CLOUD_L
        push    ax
        call    DrawTile
        mov     ax, 264
        push    ax
        mov     ax, 40
        push    ax
        mov     ax, TILE_CLOUD_R
        push    ax
        call    DrawTile

        ; game name, big letters with a dark shadow
        mov     ax, 102
        push    ax
        mov     ax, 22
        push    ax
        mov     ax, str_title_1
        push    ax
        mov     ax, COL_OUTLINE
        push    ax
        mov     ax, 3
        push    ax
        call    DrawText
        mov     ax, 100
        push    ax
        mov     ax, 20
        push    ax
        mov     ax, str_title_1
        push    ax
        mov     ax, COL_RED
        push    ax
        mov     ax, 3
        push    ax
        call    DrawText
        mov     ax, 78
        push    ax
        mov     ax, 50
        push    ax
        mov     ax, str_title_2
        push    ax
        mov     ax, COL_OUTLINE
        push    ax
        mov     ax, 3
        push    ax
        call    DrawText
        mov     ax, 76
        push    ax
        mov     ax, 48
        push    ax
        mov     ax, str_title_2
        push    ax
        mov     ax, COL_ORANGE
        push    ax
        mov     ax, 3
        push    ax
        call    DrawText
        mov     ax, 78
        push    ax
        mov     ax, str_engine
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered

        ; menu box
        mov     ax, 96
        push    ax
        mov     ax, 92
        push    ax
        mov     ax, 128
        push    ax
        mov     ax, 44
        push    ax
        mov     ax, COL_OUTLINE
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawBox
        mov     bx, str_start_on
        mov     cx, COL_YELLOW
        mov     dx, str_exit_off
        cmp     byte [menu_choice], 0
        je      .menu_texts_ready
        mov     bx, str_start_off
        mov     cx, COL_WHITE
        mov     dx, str_exit_on
.menu_texts_ready:
        mov     ax, 112
        push    ax
        mov     ax, 102
        push    ax
        push    bx
        push    cx
        call    DrawSmallText
        mov     ax, 112
        push    ax
        mov     ax, 118
        push    ax
        push    dx
        cmp     cx, COL_YELLOW
        mov     cx, COL_YELLOW
        jne     .exit_colour_ready
        mov     cx, COL_WHITE
.exit_colour_ready:
        push    cx
        call    DrawSmallText

        ; help lines
        mov     ax, 140
        push    ax
        mov     ax, str_menu_help
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        mov     ax, 150
        push    ax
        mov     ax, str_title_help
        push    ax
        mov     ax, COL_NAVY
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered

        ; the hero and an enemy standing on the ground
        mov     ax, 40
        push    ax
        mov     ax, GROUND_TOP-16
        push    ax
        mov     ax, spr_hero_small_stand
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite
        mov     ax, 264
        push    ax
        mov     ax, GROUND_TOP-16
        push    ax
        mov     ax, spr_walker
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite

        ; team details in the black strip at the bottom
        mov     ax, PLAY_BOTTOM
        push    ax
        mov     ax, str_team
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

; "WORLD 1-1", the hero, "x lives" and "LIVES LEFT" on black.
DrawLifeLostScreen:
        push    ax
        mov     ax, COL_BLACK
        push    ax
        call    ClearFrameBuffer
        mov     ax, 56
        push    ax
        mov     ax, str_world_full
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 2
        push    ax
        call    DrawTextCentered
        mov     ax, 116
        push    ax
        mov     ax, 92
        push    ax
        mov     ax, spr_hero_small_stand
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite
        mov     ax, 148
        push    ax
        mov     ax, 98
        push    ax
        mov     ax, str_x
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        push    word [lives]
        xor     ax, ax
        push    ax
        mov     ax, 1
        push    ax
        call    NumberToText
        mov     cx, ax
        mov     ax, 164
        push    ax
        mov     ax, 92
        push    ax
        push    cx
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 2
        push    ax
        call    DrawText
        mov     ax, 136
        push    ax
        mov     ax, str_lives_left
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     ax
        ret

; GAME OVER, final score, coins and time, and the Enter hint.
DrawGameOverScreen:
        push    ax
        mov     ax, COL_BLACK
        push    ax
        call    ClearFrameBuffer
        mov     ax, 24
        push    ax
        push    ax
        mov     ax, 272
        push    ax
        mov     ax, 148
        push    ax
        mov     ax, COL_RED
        push    ax
        call    DrawFrame
        mov     ax, 44
        push    ax
        mov     ax, str_game_over
        push    ax
        mov     ax, COL_RED
        push    ax
        mov     ax, 3
        push    ax
        call    DrawTextCentered
        mov     ax, 64
        push    ax
        mov     ax, 92
        push    ax
        mov     ax, str_final_score
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 168
        push    ax
        mov     ax, 92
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
        mov     ax, 112
        push    ax
        mov     ax, str_coins_colon
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        call    DrawSmallText
        mov     ax, 120
        push    ax
        mov     ax, 112
        push    ax
        push    word [coins]
        xor     ax, ax
        push    ax
        mov     ax, 2
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        call    DrawNumber
        mov     ax, 176
        push    ax
        mov     ax, 112
        push    ax
        mov     ax, str_time_colon
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        call    DrawSmallText
        mov     ax, 224
        push    ax
        mov     ax, 112
        push    ax
        push    word [time_left]
        xor     ax, ax
        push    ax
        mov     ax, 3
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        call    DrawNumber
        mov     ax, 144
        push    ax
        mov     ax, str_press_enter_t
        push    ax
        mov     ax, COL_LIGHTGREEN
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     ax
        ret

; draws the level complete screen with time bonus
DrawLevelDoneScreen:
        push    ax
        mov     ax, COL_NAVY
        push    ax
        call    ClearFrameBuffer
        mov     ax, 16
        push    ax
        mov     ax, 12
        push    ax
        mov     ax, 288
        push    ax
        mov     ax, 172
        push    ax
        mov     ax, COL_GOLD
        push    ax
        call    DrawFrame
        mov     ax, 28
        push    ax
        mov     ax, str_level_complete
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        mov     ax, 2
        push    ax
        call    DrawTextCentered

        mov     ax, 40
        push    ax
        mov     ax, 64
        push    ax
        mov     ax, str_score
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 152
        push    ax
        mov     ax, 64
        push    ax
        push    word [score_before_lo]
        push    word [score_before_hi]
        mov     ax, 6
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 40
        push    ax
        mov     ax, 80
        push    ax
        mov     ax, str_coins
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 152
        push    ax
        mov     ax, 80
        push    ax
        mov     ax, str_x
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 168
        push    ax
        mov     ax, 80
        push    ax
        push    word [coins]
        xor     ax, ax
        push    ax
        mov     ax, 2
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 40
        push    ax
        mov     ax, 96
        push    ax
        mov     ax, str_time_left
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 152
        push    ax
        mov     ax, 96
        push    ax
        push    word [time_left]
        xor     ax, ax
        push    ax
        mov     ax, 3
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber
        mov     ax, 176
        push    ax
        mov     ax, 96
        push    ax
        mov     ax, str_times_50
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 240
        push    ax
        mov     ax, 96
        push    ax
        push    word [time_bonus]
        xor     ax, ax
        push    ax
        mov     ax, 1
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 40
        push    ax
        mov     ax, 112
        push    ax
        mov     ax, str_time_bonus
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 152
        push    ax
        mov     ax, 112
        push    ax
        mov     ax, str_plus
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 168
        push    ax
        mov     ax, 112
        push    ax
        push    word [time_bonus]
        xor     ax, ax
        push    ax
        mov     ax, 1
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawNumber

        mov     ax, 40
        push    ax
        mov     ax, 136
        push    ax
        mov     ax, str_final
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    DrawSmallText
        mov     ax, 152
        push    ax
        mov     ax, 136
        push    ax
        push    word [score_lo]
        push    word [score_hi]
        mov     ax, 6
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        call    DrawNumber

        mov     ax, 164
        push    ax
        mov     ax, str_press_enter_c
        push    ax
        mov     ax, COL_LIGHTGREEN
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     ax
        ret

; draws the colour and sprite test screen
DrawColourTest:
        push    ax
        push    bx
        push    cx
        push    dx
        push    si
        mov     ax, COL_BLACK
        push    ax
        call    ClearFrameBuffer
        mov     ax, 4
        push    ax
        mov     ax, str_test_title
        push    ax
        mov     ax, COL_WHITE
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered

        ; one box per colour, 10 per row
        xor     cx, cx
.swatch:
        mov     ax, cx
        mov     bl, 10
        div     bl
        mov     dl, al
        mov     al, ah
        mov     bl, 30
        mul     bl
        add     ax, 10
        push    ax
        mov     al, dl
        mov     bl, 24
        mul     bl
        add     ax, 16
        push    ax
        mov     ax, 26
        push    ax
        mov     ax, 20
        push    ax
        push    cx
        mov     ax, COL_GREY
        push    ax
        call    DrawBox
        inc     cx
        cmp     cx, PALETTE_COLOURS
        jb      .swatch

        ; border of single pixels round the screen
        xor     bx, bx
.border_x:
        push    bx
        xor     ax, ax
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    PutPixel
        push    bx
        mov     ax, SCREEN_HEIGHT-1
        push    ax
        mov     ax, COL_WHITE
        push    ax
        call    PutPixel
        inc     bx
        cmp     bx, SCREEN_WIDTH
        jb      .border_x
        xor     bx, bx
.border_y:
        xor     ax, ax
        push    ax
        push    bx
        mov     ax, COL_WHITE
        push    ax
        call    PutPixel
        mov     ax, SCREEN_WIDTH-1
        push    ax
        push    bx
        mov     ax, COL_WHITE
        push    ax
        call    PutPixel
        inc     bx
        cmp     bx, SCREEN_HEIGHT
        jb      .border_y

        ; 16 x 16 sprites: normal on one line, mirrored below
        mov     si, test_sprite_list
        mov     bx, 12
.small_sprite:
        mov     ax, [si]
        cmp     ax, 0
        je      .tall_sprites
        push    bx
        mov     dx, 66
        push    dx
        push    ax
        xor     dx, dx
        push    dx
        call    DrawSprite
        push    bx
        mov     dx, 86
        push    dx
        push    ax
        mov     dx, SPR_MIRROR
        push    dx
        call    DrawSprite
        add     bx, 24
        add     si, 2
        jmp     .small_sprite

        ; 16 x 32 super hero pictures, normal and mirrored
.tall_sprites:
        mov     si, hero_sprite_table+6
        mov     bx, 60
        mov     cx, 3
.tall_sprite:
        push    bx
        mov     ax, 108
        push    ax
        push    word [si]
        mov     ax, SPR_TALL
        push    ax
        call    DrawSprite
        mov     ax, bx
        add     ax, 120
        push    ax
        mov     ax, 108
        push    ax
        push    word [si]
        mov     ax, SPR_TALL+SPR_MIRROR
        push    ax
        call    DrawSprite
        add     bx, 24
        add     si, 2
        loop    .tall_sprite

        ; clipping: sprites half off the left, right, top and bottom
        mov     ax, -8
        push    ax
        mov     ax, 150
        push    ax
        mov     ax, spr_hero_super_stand
        push    ax
        mov     ax, SPR_TALL
        push    ax
        call    DrawSprite
        mov     ax, SCREEN_WIDTH-8
        push    ax
        mov     ax, 150
        push    ax
        mov     ax, spr_hero_super_stand
        push    ax
        mov     ax, SPR_TALL+SPR_MIRROR
        push    ax
        call    DrawSprite
        mov     ax, 290
        push    ax
        mov     ax, -8
        push    ax
        mov     ax, spr_walker
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite
        mov     ax, 150
        push    ax
        mov     ax, PLAY_BOTTOM-8
        push    ax
        mov     ax, spr_walker
        push    ax
        xor     ax, ax
        push    ax
        call    DrawSprite

        mov     ax, 160
        push    ax
        mov     ax, str_test_help
        push    ax
        mov     ax, COL_YELLOW
        push    ax
        mov     ax, 1
        push    ax
        call    DrawTextCentered
        pop     si
        pop     dx
        pop     cx
        pop     bx
        pop     ax
        ret

test_sprite_list    dw spr_hero_small_stand, spr_hero_small_run
                    dw spr_hero_small_jump, spr_walker, spr_walker_flat
                    dw spr_shellback, spr_shell, spr_mushroom, spr_coin
                    dw spr_flag, gfx_question, gfx_brick, 0