; 16 px wide pictures, one byte per pixel, letters = colour names
; small hero standing (16 x 16)
spr_hero_small_stand:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,K,R,R,R,R,R,R,K,_,_,_,_
        db _,_,_,K,R,R,R,W,W,R,R,R,K,_,_,_
        db _,_,_,K,R,R,R,R,R,R,R,R,R,K,K,_
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,K,S,K,_,_,_,_
        db _,_,_,K,N,S,S,S,S,K,S,K,K,_,_,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,K,_,_
        db _,_,_,_,_,K,K,S,S,S,S,K,K,_,_,_
        db _,_,_,_,K,R,R,B,B,B,B,R,R,K,_,_
        db _,_,_,K,S,R,K,B,Y,Y,B,K,R,S,K,_
        db _,_,_,K,S,K,B,B,B,B,B,B,K,S,K,_
        db _,_,_,_,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,N,N,N,K,_,_,K,N,N,N,K,_
        db _,_,_,K,K,K,K,K,_,_,K,K,K,K,K,_

; small hero running (16 x 16)
spr_hero_small_run:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,K,R,R,R,R,R,R,K,_,_,_,_
        db _,_,_,K,R,R,R,W,W,R,R,R,K,_,_,_
        db _,_,_,K,R,R,R,R,R,R,R,R,R,K,K,_
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,K,S,K,_,_,_,_
        db _,_,_,K,N,S,S,S,S,K,S,K,K,_,_,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,K,_,_
        db _,_,_,_,_,K,K,S,S,S,S,K,K,_,_,_
        db _,_,_,K,R,R,R,B,B,B,B,R,K,S,K,_
        db _,_,K,S,S,K,B,B,Y,Y,B,B,K,S,K,_
        db _,_,K,S,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,B,B,B,B,K,K,B,B,B,K,_,_
        db _,_,K,N,N,N,K,_,_,_,K,N,N,N,K,_
        db _,_,K,K,K,K,_,_,_,_,_,K,K,K,K,_

; small hero jumping (16 x 16)
spr_hero_small_jump:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,K,K,_
        db _,_,_,_,_,K,K,K,K,K,K,_,K,S,S,K
        db _,_,_,_,K,R,R,R,R,R,R,K,K,S,S,K
        db _,_,_,K,R,R,R,W,W,R,R,R,K,R,K,_
        db _,_,_,K,R,R,R,R,R,R,R,R,R,K,K,_
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,K,S,K,R,R,K,_
        db _,_,_,K,N,S,S,S,S,K,S,K,K,R,K,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,K,_,_
        db _,_,_,K,K,K,S,S,S,S,K,K,B,K,_,_
        db _,_,K,S,S,R,R,B,B,B,B,B,B,K,_,_
        db _,_,K,S,S,K,B,B,Y,Y,B,B,K,_,_,_
        db _,_,_,K,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,N,N,K,B,B,B,B,B,N,N,K,_
        db _,_,K,N,N,N,K,_,K,K,K,N,N,N,K,_
        db _,_,K,K,K,K,_,_,_,_,_,K,K,K,K,_

; super hero standing (16 x 32)
spr_hero_super_stand:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,K,R,R,R,R,R,R,K,_,_,_,_
        db _,_,_,K,R,R,R,R,W,W,R,R,K,_,_,_
        db _,_,_,K,R,R,R,W,W,W,W,R,R,K,_,_
        db _,_,_,K,R,R,R,R,W,W,R,R,R,R,K,K
        db _,_,_,K,R,R,R,R,R,R,R,R,R,R,R,K
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,S,K,S,K,_,_,_
        db _,_,_,K,N,S,S,S,S,S,K,S,K,_,_,_
        db _,_,_,K,N,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,_,K,S,S,S,S,S,S,K,K,_,_
        db _,_,_,_,_,_,K,K,K,K,K,K,_,_,_,_
        db _,_,_,_,K,K,R,R,S,S,R,R,K,K,_,_
        db _,_,_,K,R,R,R,R,K,K,R,R,R,R,K,_
        db _,_,K,R,R,R,R,B,B,B,B,R,R,R,R,K
        db _,_,K,R,R,R,B,B,B,B,B,B,R,R,R,K
        db _,_,K,R,R,K,B,Y,B,B,Y,B,K,R,R,K
        db _,_,K,S,S,K,B,B,B,B,B,B,K,S,S,K
        db _,_,K,S,S,K,B,B,B,B,B,B,K,S,S,K
        db _,_,_,K,K,B,B,B,B,B,B,B,B,K,K,_
        db _,_,_,_,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,_,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,_,K,B,B,B,K,K,B,B,B,K,_,_
        db _,_,_,_,K,B,B,B,K,K,B,B,B,K,_,_
        db _,_,_,_,K,B,B,K,_,_,K,B,B,K,_,_
        db _,_,_,K,K,N,N,K,_,_,K,N,N,K,K,_
        db _,_,K,N,N,N,N,K,_,_,K,N,N,N,N,K
        db _,_,K,N,N,N,N,K,_,_,K,N,N,N,N,K
        db _,_,K,K,K,K,K,K,_,_,K,K,K,K,K,K

; super hero running (16 x 32)
spr_hero_super_run:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,K,R,R,R,R,R,R,K,_,_,_,_
        db _,_,_,K,R,R,R,R,W,W,R,R,K,_,_,_
        db _,_,_,K,R,R,R,W,W,W,W,R,R,K,_,_
        db _,_,_,K,R,R,R,R,W,W,R,R,R,R,K,K
        db _,_,_,K,R,R,R,R,R,R,R,R,R,R,R,K
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,S,K,S,K,_,_,_
        db _,_,_,K,N,S,S,S,S,S,K,S,K,_,_,_
        db _,_,_,K,N,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,_,K,S,S,S,S,S,S,K,K,_,_
        db _,_,_,_,_,_,K,K,K,K,K,K,_,_,_,_
        db _,_,_,_,K,K,R,R,S,S,R,R,K,K,_,_
        db _,_,_,K,R,R,R,R,K,K,R,R,R,R,K,_
        db _,_,K,R,R,R,R,B,B,B,B,R,R,R,R,K
        db _,_,K,R,R,R,B,B,B,B,B,B,R,K,S,K
        db _,_,K,R,R,K,B,Y,B,B,Y,B,K,K,S,K
        db _,_,K,S,S,K,B,B,B,B,B,B,B,K,K,_
        db _,_,K,S,S,K,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,_,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,B,B,B,B,K,K,B,B,B,B,K,_
        db _,_,_,K,B,B,B,K,_,_,K,B,B,B,K,_
        db _,_,K,B,B,B,K,_,_,_,_,K,B,B,B,K
        db _,_,K,B,B,K,_,_,_,_,_,_,K,B,B,K
        db _,K,N,N,N,K,_,_,_,_,_,_,K,N,N,K
        db K,N,N,N,N,K,_,_,_,_,_,K,N,N,N,K
        db K,N,N,N,N,K,_,_,_,_,_,K,N,N,N,K
        db K,K,K,K,K,K,_,_,_,_,_,K,K,K,K,K

; super hero jumping (16 x 32)
spr_hero_super_jump:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,K,K
        db _,_,_,_,_,_,_,_,_,_,_,_,_,K,S,K
        db _,_,_,_,_,K,K,K,K,K,K,_,_,K,S,K
        db _,_,_,_,K,R,R,R,R,R,R,K,_,K,S,K
        db _,_,_,K,R,R,R,R,W,W,R,R,K,R,R,K
        db _,_,_,K,R,R,R,W,W,W,W,R,R,K,R,K
        db _,_,_,K,R,R,R,R,W,W,R,R,R,R,K,K
        db _,_,_,K,R,R,R,R,R,R,R,R,R,R,R,K
        db _,_,_,K,K,K,K,K,K,K,K,K,K,K,K,K
        db _,_,_,K,N,N,S,S,S,S,K,S,K,R,R,K
        db _,_,_,K,N,S,S,S,S,S,K,S,K,R,R,K
        db _,_,_,K,N,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,K,S,S,S,S,S,S,S,S,S,K,_
        db _,_,_,_,_,K,S,S,S,S,S,S,K,K,_,_
        db _,_,_,_,_,_,K,K,K,K,K,K,_,_,_,_
        db _,_,_,_,K,K,R,R,S,S,R,R,K,_,_,_
        db _,_,_,K,R,R,R,R,K,K,R,R,K,_,_,_
        db _,_,K,R,R,R,R,B,B,B,B,R,K,_,_,_
        db _,_,K,R,R,R,B,B,B,B,B,B,K,_,_,_
        db _,_,K,R,R,K,B,Y,B,B,Y,B,K,_,_,_
        db _,_,K,S,S,K,B,B,B,B,B,B,K,_,_,_
        db _,_,K,S,S,K,B,B,B,B,B,B,B,K,_,_
        db _,_,_,K,K,B,B,B,B,B,B,B,B,K,_,_
        db _,_,_,_,K,B,B,B,B,B,B,B,B,B,K,_
        db _,_,_,_,K,B,B,B,K,K,K,B,B,B,K,_
        db _,_,_,K,B,B,B,K,_,_,_,K,B,B,K,_
        db _,_,_,K,N,N,K,_,_,_,_,K,B,B,K,_
        db _,_,K,N,N,N,K,_,_,_,K,N,N,N,K,_
        db _,_,K,N,N,N,K,_,_,_,K,N,N,N,N,K
        db _,_,K,K,K,K,_,_,_,_,K,N,N,N,N,K
        db _,_,_,_,_,_,_,_,_,_,K,K,K,K,K,K
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_

; walker enemy (manual: Goomba) - grumpy acorn (16 x 16)
spr_walker:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,K,K,K,K,_,_,_,_,_,_
        db _,_,_,_,K,K,T,T,T,T,K,K,_,_,_,_
        db _,_,_,K,T,T,T,T,T,T,T,T,K,_,_,_
        db _,_,K,D,D,D,D,D,D,D,D,D,D,K,_,_
        db _,_,K,N,N,N,N,N,N,N,N,N,N,K,_,_
        db _,K,N,K,K,N,N,N,N,N,N,K,K,N,K,_
        db _,K,N,N,W,K,K,N,N,K,K,W,N,N,K,_
        db _,K,N,N,W,W,K,N,N,K,W,W,N,N,K,_
        db _,K,N,N,N,N,N,N,N,N,N,N,N,N,K,_
        db _,_,K,N,N,N,K,K,K,K,N,N,N,K,_,_
        db _,_,_,K,N,N,N,N,N,N,N,N,K,_,_,_
        db _,_,_,_,K,K,K,K,K,K,K,K,_,_,_,_
        db _,_,_,K,D,D,K,_,_,K,D,D,K,_,_,_
        db _,_,K,D,D,D,D,K,_,K,D,D,D,D,K,_
        db _,_,K,K,K,K,K,K,_,K,K,K,K,K,K,_

; walker enemy squashed flat (16 x 16)
spr_walker_flat:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,K,K,K,K,K,K,K,K,_,_,_,_
        db _,_,K,K,T,T,T,T,T,T,T,T,K,K,_,_
        db _,K,D,D,D,D,D,D,D,D,D,D,D,D,K,_
        db _,K,N,K,K,K,N,N,N,N,K,K,K,N,K,_
        db _,K,N,N,N,N,N,N,N,N,N,N,N,N,K,_
        db _,K,K,K,K,K,K,K,K,K,K,K,K,K,K,_

; shellback enemy (manual: Koopa), faces left (16 x 16)
spr_shellback:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,K,K,K,K,_,_,_,_,_,_,_,_,_,_
        db _,K,L,L,L,L,K,_,_,_,_,_,_,_,_,_
        db _,K,L,W,K,L,K,_,_,K,K,K,K,K,_,_
        db _,K,L,W,K,L,K,_,K,G,G,G,G,G,K,_
        db _,K,L,L,L,L,K,K,G,L,L,G,G,G,G,K
        db _,_,K,L,L,L,K,G,L,G,G,L,G,G,G,K
        db _,_,K,K,L,L,K,G,G,L,L,G,G,L,G,K
        db _,_,_,K,L,L,K,G,G,G,G,G,L,G,G,K
        db _,_,_,_,K,K,K,G,L,G,G,L,G,G,G,K
        db _,_,_,_,K,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,K
        db _,_,_,_,K,Y,K,K,K,K,K,K,K,K,Y,K
        db _,_,_,_,_,K,L,L,K,_,_,K,L,L,K,_
        db _,_,_,_,K,L,L,L,K,_,K,L,L,L,K,_
        db _,_,_,_,K,K,K,K,K,_,K,K,K,K,K,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_

; empty shell of the shellback (16 x 16)
spr_shell:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,K,K,G,G,G,G,G,K,K,_,_,_
        db _,_,_,K,G,G,L,L,G,L,L,G,G,K,_,_
        db _,_,K,G,L,G,G,L,G,L,G,G,L,G,K,_
        db _,_,K,G,G,L,L,G,G,G,L,L,G,G,K,_
        db _,_,K,G,G,G,G,L,L,L,G,G,G,G,K,_
        db _,_,K,K,G,G,L,G,G,G,L,G,G,K,K,_
        db _,_,K,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,K,_
        db _,_,K,Y,K,K,K,K,K,K,K,K,K,Y,K,_
        db _,_,_,K,K,K,_,_,_,_,_,K,K,K,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_

; power-up mushroom (16 x 16)
spr_mushroom:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,K,K,O,O,Y,Y,O,O,K,K,_,_,_
        db _,_,K,O,O,O,Y,Y,Y,Y,O,O,O,K,_,_
        db _,K,O,Y,Y,O,O,Y,Y,O,O,Y,Y,O,K,_
        db _,K,Y,Y,Y,Y,O,O,O,O,Y,Y,Y,Y,K,_
        db K,O,Y,Y,Y,O,O,O,O,O,O,Y,Y,Y,O,K
        db K,O,O,O,O,O,O,O,O,O,O,O,O,O,O,K
        db K,K,O,O,K,K,K,K,K,K,K,K,O,O,K,K
        db _,K,K,K,T,T,T,T,T,T,T,T,K,K,K,_
        db _,_,_,K,T,T,K,T,T,K,T,T,K,_,_,_
        db _,_,_,K,T,T,K,T,T,K,T,T,K,_,_,_
        db _,_,_,K,T,T,T,T,T,T,T,T,K,_,_,_
        db _,_,_,_,K,T,T,T,T,T,T,K,_,_,_,_
        db _,_,_,_,_,K,K,K,K,K,K,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_

; coin (16 x 16), also used as the coin tile
spr_coin:
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,K,K,K,K,_,_,_,_,_,_
        db _,_,_,_,_,K,Y,Y,Y,Y,K,_,_,_,_,_
        db _,_,_,_,K,Y,Y,W,Y,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,Y,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,W,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,Y,Y,U,Y,U,K,_,_,_,_
        db _,_,_,_,K,Y,Y,Y,Y,Y,U,K,_,_,_,_
        db _,_,_,_,_,K,U,U,U,U,K,_,_,_,_,_
        db _,_,_,_,_,_,K,K,K,K,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_

; flag on the pole, hangs to the left (16 x 16)
spr_flag:
        db _,_,_,_,_,_,_,_,_,_,_,K,K,K,K,K
        db _,_,_,_,_,_,_,_,K,K,K,W,W,W,W,K
        db _,_,_,_,_,K,K,K,W,W,W,W,W,W,W,K
        db _,_,K,K,K,W,W,W,W,G,G,W,W,W,W,K
        db K,K,W,W,W,W,W,W,G,G,G,G,W,W,W,K
        db _,_,K,K,K,W,W,W,W,G,G,W,W,W,W,K
        db _,_,_,_,_,K,K,K,W,W,W,W,W,W,W,K
        db _,_,_,_,_,_,_,_,K,K,K,W,W,W,W,K
        db _,_,_,_,_,_,_,_,_,_,_,K,K,K,K,K
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_
        db _,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_