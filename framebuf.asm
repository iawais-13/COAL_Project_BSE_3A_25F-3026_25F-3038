; MODULE 5 : FRAME BUFFER AND BLOCK OPERATIONS  frame is drawn in a 64000 byte buffer, then copied to the screen 
; shrinks our memory to 64 KB and allocates the frame buffer
SetupMemory:
        push    ax
        push    bx
        push    dx
        push    es
        mov     ax, cs
        mov     es, ax
        mov     bx, PROGRAM_PARAS
        mov     ah, 0x4A
        int     0x21
        jc      .failed
        mov     bx, FRAME_BUFFER_PARAS
        mov     ah, 0x48
        int     0x21
        jc      .failed
        mov     [frame_buffer_seg], ax
        pop     es
        pop     dx
        pop     bx
        pop     ax
        ret
.failed:
        mov     dx, msg_no_memory
        mov     ah, 0x09
        int     0x21
        mov     ax, 0x4C01
        int     0x21

; gives the frame buffer memory back to DOS (INT 21h, AH = 49h).
FreeFrameBuffer:
        push    ax
        push    es
        mov     es, [frame_buffer_seg]
        mov     ah, 0x49
        int     0x21
        pop     es
        pop     ax
        ret

; fills play area with a colour and bottom strip with black
ClearFrameBuffer:
        push    bp
        mov     bp, sp
        push    ax
        push    cx
        push    di
        push    es
        mov     es, [frame_buffer_seg]
        xor     di, di
        mov     al, [bp+4]
        mov     ah, al
        mov     cx, (SCREEN_WIDTH*PLAY_BOTTOM)/2
        cld
        rep     stosw
        xor     ax, ax
        mov     cx, (SCREEN_WIDTH*(SCREEN_HEIGHT-PLAY_BOTTOM))/2
        rep     stosw
        pop     es
        pop     di
        pop     cx
        pop     ax
        pop     bp
        ret     2

; copies the frame buffer to video memory
PresentFrame:
        push    ax
        push    cx
        push    si
        push    di
        push    ds
        push    es
        mov     ax, VIDEO_SEGMENT
        mov     es, ax
        mov     ax, [frame_buffer_seg]
        mov     ds, ax
        xor     si, si
        xor     di, di
        mov     cx, (SCREEN_WIDTH*SCREEN_HEIGHT)/2
        cld
        rep     movsw
        pop     es
        pop     ds
        pop     di
        pop     si
        pop     cx
        pop     ax
        ret