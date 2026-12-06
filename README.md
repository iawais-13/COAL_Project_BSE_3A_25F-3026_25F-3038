# PIXEL PLUMBER - Super Mario Engine in 8086 Assembly

A side-scrolling platform game written in 16-bit x86 assembly (NASM) for DOS.
It runs in VGA mode 13h (320 x 200, 256 colours) inside DOSBox, with its own
keyboard and timer interrupt handlers, a 64,000-byte frame buffer, enemies,
power-ups, a HUD and PC-speaker sound.

This is the semester project for **EL2003 - Computer Organization and Assembly
Language (COAL)**.

---

## Team (Group #19, BSE-3A)

| Member | Roll No. | GitHub | Modules |
|---|---|---|---|
| M. Awais | 25F-3026 | [@iawais-13](https://github.com/iawais-13) | 1 - 8 |
| Zain ul Abideen | 25F-3038 | [@khannainu94-code](https://github.com/khannainu94-code) | 9 - 15 |

---

## Modules and files

`mario.asm` is the main file. It joins all the other files with `%include`,
so NASM builds them into one `MARIO.COM`.

| # | Module | File(s) | By |
|---|---|---|---|
| 1 | Program start, main loop and clean exit | `mario.asm`, `consts.asm`, `vars.asm`, `tables.asm`, `mainloop.asm`, `build.bat` | M. Awais |
| 2 | Video mode, colours and basic drawing | `palette.asm`, `video.asm` | M. Awais |
| 3 | Level map and tile drawing | `tiles.asm`, `level.asm`, `tilemap.asm` | M. Awais |
| 4 | Sprites | `sprites.asm`, `drawspr.asm` | M. Awais |
| 5 | Frame buffer and block operations | `framebuf.asm` | M. Awais |
| 6 | Camera and scrolling | `camera.asm` | M. Awais |
| 7 | Keyboard interrupt handler | `keyboard.asm` | M. Awais |
| 8 | Timer and game clock | `timer.asm` | M. Awais |
| 9 | Player movement and physics | `physics.asm` | Zain ul Abideen |
| 10 | Collision detection | `collide.asm` | Zain ul Abideen |
| 11 | Enemies and shells | `enemies.asm` | Zain ul Abideen |
| 12 | Blocks, coins and power-ups | `blocks.asm` | Zain ul Abideen |
| 13 | Score, health, lives, text and HUD | `hud.asm` | Zain ul Abideen |
| 14 | Game states, screens and menus | `states.asm` | Zain ul Abideen |
| 15 | Win, lose, restart and clean exit | `gameflow.asm` | Zain ul Abideen |

`MARIO.COM` is the ready-to-run game.

---

## Build and run (DOSBox)

**You need:** DOSBox 0.74 and the DOS version of `nasm.exe`.

In our setup `nasm.exe` is in `E:\Assembly` and the project files are in
`E:\Assembly\MARIO`. Type these commands in DOSBox, pressing Enter after each one:

```
mount e e:\assembly
e:
cd MARIO
set path=Z:\;E:\
build
mario
```

- `set path=Z:\;E:\` lets DOSBox find `nasm.exe` from inside the `MARIO` folder.
- `build` runs `build.bat`, which contains:
  ```
  nasm mario.asm -f bin -o mario.com -l mario.lst
  ```
  It creates `MARIO.COM` (the game) and `MARIO.LST` (the listing file).
- To only play the game (no code changes), skip `set path` and `build` and type `mario`.
- Assembling at the default 3000 cycles is slow. Press **Ctrl + F12** a few times to make DOSBox faster.

---

## Controls

| Key | Action |
|---|---|
| Left / Right arrow | Walk |
| Left Shift (hold) | Run |
| Space | Jump (hold for a high jump, tap for a short one) |
| P | Pause / resume |
| Esc | In game or paused: back to the title screen. On the title screen: exit to DOS |
| Up / Down + Enter | Choose START GAME or EXIT on the title screen |
| T | Colour and sprite test screen (from the title screen) |
| Enter | Leave the Game Over or Level Complete screen |

### Debug keys (only while playing)

| Key | Effect |
|---|---|
| 1 | Time left becomes 5 seconds (to test time-out) |
| 2 | Coins become 99 (the next coin gives an extra life) |
| 3 | The hero becomes Super |

---

## Gameplay and scoring

- 3 lives at the start, 300 seconds per level. The timer flashes red below 100.
- Small hero = 1 heart. After a mushroom the hero is Super = 2 hearts.
- Hit while Super: the hero becomes Small and blinks for 2 seconds (cannot be hurt).
- Hit while Small, falling into a pit, or time 0: the hero dies.

| Event | Points |
|---|---|
| Coin | +200 |
| Every 100 coins | +1 life (coins reset to 0) |
| Mushroom | +1000 |
| Super hero breaks a brick | +50 |
| Stomps in one jump | 100, 200, 400, 500, 800, 1000, 2000, 4000, 5000, 8000, then 1UP |
| Kick a shell | +400 |
| Sliding shell hits an enemy | +500 |
| Flag pole | 5000 at the top, down to 100 at the bottom |
| Time bonus | seconds left x 50 |

The score is a 32-bit number, capped at 999,999. Lives are capped at 99.

---

## Memory: where the frame buffer is

`MARIO.COM` is a `.COM` program, so its code, data and stack share one 64 KB
segment. The frame buffer does not fit in that segment, so it gets its own:

1. At start-up `SetupMemory` calls **INT 21h, AH = 4Ah** to shrink the program's
   memory block to 64 KB (4096 paragraphs). This gives the rest back to DOS.
2. It then calls **INT 21h, AH = 48h** to allocate **4000 paragraphs (64,000 bytes
   = 320 x 200)** for the frame buffer. The segment is saved in `frame_buffer_seg`.
3. Every frame is drawn into this buffer (sky, map, enemies, hero, effects, HUD).
   `PresentFrame` then copies it to video memory at **A000h** with `rep movsw`
   (32,000 words). Drawing off-screen first stops the picture from flickering.
4. On exit `FreeFrameBuffer` returns the buffer with **INT 21h, AH = 49h**.

If DOS cannot give the memory, the game prints
"Not enough memory for the frame buffer." and exits.

---

## Game states

`game_state` holds the current state. Each tick the main loop calls that state's
procedure through `state_table`. `SetState` changes the state, resets its timer
and clears old key presses.

| State | What happens |
|---|---|
| Title | Menu with START GAME and EXIT. T opens the colour test |
| Playing | One frame of the game: input, physics, enemies, items, collisions, clock, camera, drawing |
| Paused | The game picture is frozen with a PAUSED box. P resumes, Esc goes to the title |
| Dying | The hero hops up and falls off the screen (or just falls, after a pit) |
| Life Lost | "WORLD 1-1" and the lives left, then the level restarts |
| Win | The hero slides down the flag pole and walks into the castle |
| Level Done | Score, coins, time bonus and final score. Enter goes to the title |
| Game Over | Final score, coins and time. Enter goes to the title |
| Exit | The main loop sees it and calls `ExitGame` |
| Colour Test | Shows all 20 colours and every sprite, normal, mirrored and clipped |

### Clean exit

`ExitGame` turns the speaker off, puts the original timer (INT 8) and keyboard
(INT 9) handlers back, sets the PIT back to 18.2 Hz, frees the frame buffer,
returns to text mode and prints "Thanks for playing PIXEL PLUMBER!".

---

## Technical notes

- **Timer:** the PIT runs at 30 Hz (divisor 39772). Our INT 8 handler counts ticks
  and still calls the BIOS clock about 18.2 times a second, so the DOS time stays correct.
  The game speed does not depend on DOSBox's speed.
- **Keyboard:** our INT 9 handler reads scan codes from port 60h into two tables:
  `key_state` (key is held) and `key_pressed` (key was just pressed).
- **Physics:** positions and speeds are 8.8 fixed point (high byte = pixels,
  low byte = 1/256 pixel) for smooth acceleration, friction and gravity.
- **Level:** 60 x 12 tiles of 16 x 16 pixels (960 pixels wide). The original map is
  never changed; it is copied to a working map at every level start.
- **Camera:** follows the hero after x = 160, only scrolls forward, and the left edge
  of the screen works as a wall.
- **Text:** the BIOS 8 x 8 font is copied once and drawn at any scale.

---

## Design choices and bonus features

- All pictures are our own pixel art. The enemies are named **Walker** (the manual's
  Goomba) and **Shellback** (the manual's Koopa).
- Floating score pop-ups, a coin that jumps out of "?" blocks, and brick pieces that fly.
- Stomp chain with growing points and a 1UP from the 11th stomp.
- PC-speaker sound effects (jump, coin, stomp, bump, break, power-up, hurt, die, 1UP, flag, kick, menu).
- Flag pole win animation: the flag comes down, the hero slides and walks into the castle.
- A colour and sprite test screen (key T) to check the palette, mirroring and clipping.

---

## Known limitations

- There is only one level (World 1-1).
- The PC speaker plays one beep at a time; a new sound cuts off the old one.
- At most 8 enemies, 2 items and 10 effects can be active at the same time (fixed-size tables).
- There is no high-score table; nothing is saved after the game is closed.
- Assembling in DOSBox is slow at the default speed (use Ctrl + F12).
