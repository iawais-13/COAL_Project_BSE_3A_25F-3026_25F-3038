; PART A - CONSTANTS
; screen
SCREEN_WIDTH        equ 320
SCREEN_HEIGHT       equ 200
PLAY_BOTTOM         equ 192
VIDEO_SEGMENT       equ 0xA000
FRAME_BUFFER_PARAS  equ 4000
PROGRAM_PARAS       equ 0x1000

; tiles and map
TILE_SIZE           equ 16
MAP_COLS            equ 60
MAP_ROWS            equ 12
MAP_SIZE            equ MAP_COLS*MAP_ROWS
LEVEL_WIDTH         equ MAP_COLS*TILE_SIZE
VISIBLE_COLS        equ 21

TILE_SKY            equ 0
TILE_GROUND         equ 1
TILE_BRICK          equ 2
TILE_QCOIN          equ 3
TILE_QMUSHROOM      equ 4
TILE_EMPTY          equ 5
TILE_PIPE_TL        equ 6
TILE_PIPE_TR        equ 7
TILE_PIPE_BL        equ 8
TILE_PIPE_BR        equ 9
TILE_STAIR          equ 10
TILE_COIN           equ 11
TILE_POLE           equ 12
TILE_POLE_TOP       equ 13
TILE_CLOUD_L        equ 14
TILE_CLOUD_R        equ 15
TILE_BUSH_L         equ 16
TILE_BUSH_R         equ 17
TILE_CASTLE         equ 18
TILE_DOOR_TOP       equ 19
TILE_BATTLEMENT     equ 20
TILE_DOOR           equ 21
TILE_COUNT          equ 22

; level landmarks
GROUND_TOP          equ 160
FLAG_POLE_COL       equ 54
FLAG_TOP_Y          equ 33
FLAG_BOTTOM_Y       equ 128
POLE_BASE_TOP       equ 144
CASTLE_DOOR_X       equ 57*TILE_SIZE

; hero
HERO_START_X        equ 32
HERO_START_Y        equ GROUND_TOP-16
HERO_MAX_X          equ LEVEL_WIDTH-16
HITBOX_LEFT         equ 2
HITBOX_RIGHT        equ 13
HITBOX_WIDTH        equ 12
SMALL_HEIGHT        equ 16
SUPER_HEIGHT        equ 32

FORM_SMALL          equ 0
FORM_SUPER          equ 1
FACE_RIGHT          equ 0
FACE_LEFT           equ 1
POSE_STAND          equ 0
POSE_RUN            equ 1
POSE_JUMP           equ 2

; camera
CAMERA_FOLLOW_X     equ 160
CAMERA_MAX          equ LEVEL_WIDTH-SCREEN_WIDTH

; fixed point 8.8: high byte = pixels, low byte = 1/256
WALK_ACCEL          equ 0x0020
FRICTION            equ 0x0010
MAX_WALK_SPEED      equ 0x0180
MAX_RUN_SPEED       equ 0x0280
GRAVITY             equ 0x0040
JUMP_SPEED          equ -0x0580
JUMP_CUTOFF         equ -0x0200
MAX_FALL_SPEED      equ 0x0400
STOMP_BOUNCE        equ -0x0300
DEATH_HOP_SPEED     equ -0x0500
WALKER_SPEED        equ 0x0080
SHELLBACK_SPEED     equ 0x00C0
SHELL_SPEED         equ 0x0300
MUSHROOM_SPEED      equ 0x0100

; timer
PIT_DIVISOR         equ 39772
TICKS_PER_SECOND    equ 30

; game rules and limits
START_LIVES         equ 3
MAX_LIVES           equ 99
LEVEL_TIME          equ 300
HURRY_TIME          equ 100
COINS_FOR_LIFE      equ 100
MAX_SCORE_HI        equ 0x000F
MAX_SCORE_LO        equ 0x423F
INVULN_FRAMES       equ 60
FLAT_FRAMES         equ 30
KICK_GRACE_FRAMES   equ 8
DEATH_PAUSE_FRAMES  equ 6
DEATH_FRAMES        equ 45
LIFE_LOST_FRAMES    equ 60
TIME_BONUS_PER_SEC  equ 50

; game states
STATE_TITLE         equ 0
STATE_PLAYING       equ 1
STATE_PAUSED        equ 2
STATE_DYING         equ 3
STATE_LIFE_LOST     equ 4
STATE_WIN           equ 5
STATE_LEVEL_DONE    equ 6
STATE_GAME_OVER     equ 7
STATE_EXIT          equ 8
STATE_COLOUR_TEST   equ 9

DEATH_BY_ENEMY      equ 0
DEATH_BY_PIT        equ 1

; keyboard scan codes
KEY_ESC             equ 0x01
KEY_1               equ 0x02
KEY_2               equ 0x03
KEY_3               equ 0x04
KEY_T               equ 0x14
KEY_P               equ 0x19
KEY_ENTER           equ 0x1C
KEY_LSHIFT          equ 0x2A
KEY_SPACE           equ 0x39
KEY_UP              equ 0x48
KEY_LEFT            equ 0x4B
KEY_RIGHT           equ 0x4D
KEY_DOWN            equ 0x50

; enemy and item records (16 bytes each)
EN_TYPE             equ 0
EN_STATE            equ 1
EN_X                equ 2
EN_XFRAC            equ 4
EN_DIR              equ 5
EN_Y                equ 6
EN_YFRAC            equ 8
EN_TIMER            equ 9
EN_VY               equ 10
EN_SPEED            equ 12
EN_ONGROUND         equ 14
EN_SIZE             equ 16

ENEMY_NONE          equ 0
ENEMY_WALKER        equ 1
ENEMY_SHELLBACK     equ 2
ITEM_MUSHROOM       equ 1

ES_SLEEP            equ 0
ES_WALK             equ 1
ES_FLAT             equ 2
ES_SHELL            equ 3
ES_SLIDE            equ 4

DIR_LEFT            equ 0
DIR_RIGHT           equ 1
MOVE_TURN_AT_LEDGES equ 1

MAX_ENEMIES         equ 8
MAX_ITEMS           equ 2

; visual effects: score pop-ups, block coins, brick pieces
FX_TYPE             equ 0
FX_TIMER            equ 1
FX_X                equ 2
FX_Y                equ 4
FX_VX               equ 6
FX_VY               equ 8
FX_VALUE            equ 10
FX_SIZE             equ 12
MAX_EFFECTS         equ 10

FX_NONE             equ 0
FX_POPUP            equ 1
FX_COIN             equ 2
FX_PIECE            equ 3
POPUP_ONE_UP        equ 0xFFFF

; sprite drawing flags
SPR_MIRROR          equ 1
SPR_TALL            equ 2
SPR_BLINK           equ 4

; sounds
SOUND_JUMP          equ 0
SOUND_COIN          equ 1
SOUND_STOMP         equ 2
SOUND_BUMP          equ 3
SOUND_BREAK         equ 4
SOUND_POWER         equ 5
SOUND_HURT          equ 6
SOUND_DIE           equ 7
SOUND_ONE_UP        equ 8
SOUND_FLAG          equ 9
SOUND_KICK          equ 10
SOUND_MENU          equ 11

; colours
COL_BLACK           equ 0
COL_SKY             equ 1
COL_WHITE           equ 2
COL_OUTLINE         equ 3
COL_RED             equ 4
COL_DARKRED         equ 5
COL_SKIN            equ 6
COL_BROWN           equ 7
COL_BLUE            equ 8
COL_YELLOW          equ 9
COL_ORANGE          equ 10
COL_DARKBROWN       equ 11
COL_GREEN           equ 12
COL_DARKGREEN       equ 13
COL_LIGHTGREEN      equ 14
COL_TAN             equ 15
COL_GREY            equ 16
COL_NAVY            equ 17
COL_GOLD            equ 18
COL_LIGHTGREY       equ 19
PALETTE_COLOURS     equ 20

; One letter names for the colours
_                   equ COL_BLACK
C                   equ COL_SKY
W                   equ COL_WHITE
K                   equ COL_OUTLINE
R                   equ COL_RED
M                   equ COL_DARKRED
S                   equ COL_SKIN
N                   equ COL_BROWN
B                   equ COL_BLUE
Y                   equ COL_YELLOW
O                   equ COL_ORANGE
D                   equ COL_DARKBROWN
G                   equ COL_GREEN
E                   equ COL_DARKGREEN
L                   equ COL_LIGHTGREEN
T                   equ COL_TAN
A                   equ COL_GREY
V                   equ COL_NAVY
U                   equ COL_GOLD
Z                   equ COL_LIGHTGREY