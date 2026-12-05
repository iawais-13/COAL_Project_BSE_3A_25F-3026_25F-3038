; MODULE 6 : CAMERA AND SCROLLING - screen_x = world_x - camera_x
; scrolls right only, keeps hero at x 160, left edge is a wall
UpdateCamera:
        push    ax
        mov     ax, [hero_x]
        sub     ax, [camera_x]
        cmp     ax, CAMERA_FOLLOW_X
        jle     .left_wall
        mov     ax, [hero_x]
        sub     ax, CAMERA_FOLLOW_X
        cmp     ax, CAMERA_MAX
        jle     .limit_ok
        mov     ax, CAMERA_MAX
.limit_ok:
        cmp     ax, [camera_x]
        jle     .left_wall
        mov     [camera_x], ax
.left_wall:
        mov     ax, [camera_x]
        cmp     [hero_x], ax
        jge     .done
        mov     [hero_x], ax
        mov     byte [hero_x_frac], 0
        mov     word [hero_vx], 0
.done:
        pop     ax
        ret