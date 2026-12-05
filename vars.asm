; PART B - VARIABLES
; system
old_keyboard_isr    dd 0
old_timer_isr       dd 0
frame_buffer_seg    dw 0

; keyboard
key_state           times 128 db 0
key_pressed         times 128 db 0
key_extended        db 0

; timer
timer_ticks         dw 0
bios_tick_acc       dw 0
last_tick           dw 0
elapsed_ticks       dw 0
frame_counter       dw 0

; game state
game_state          db STATE_TITLE
state_timer         dw 0
menu_choice         db 0
death_cause         db DEATH_BY_ENEMY
win_phase           db 0
hero_hidden         db 0
sound_timer         db 0

; hero
hero_x              dw HERO_START_X
hero_x_frac         db 0
hero_y              dw HERO_START_Y
hero_y_frac         db 0
hero_vx             dw 0
hero_vy             dw 0
hero_prev_y         dw 0
hero_height         dw SMALL_HEIGHT
hero_on_ground      db 0
hero_form           db FORM_SMALL
hero_hp             db 1
hero_facing         db FACE_RIGHT
hero_invuln_timer   db 0
hero_stomp_chain    db 0

; camera, score and clock
camera_x            dw 0
score_lo            dw 0
score_hi            dw 0
coins               dw 0
lives               dw START_LIVES
time_left           dw LEVEL_TIME
clock_ticks         dw 0
flag_y              dw FLAG_TOP_Y
time_bonus          dw 0
score_before_lo     dw 0
score_before_hi     dw 0

; tables of things in the level
enemy_table         times MAX_ENEMIES*EN_SIZE db 0
item_table          times MAX_ITEMS*EN_SIZE db 0
effect_table        times MAX_EFFECTS*FX_SIZE db 0

; work areas
number_buffer       times 8 db 0
hud_labels_image    times SCREEN_WIDTH*8 db 0
font_data           times 128*8 db 0
level_working       times MAP_SIZE db 0