; ground tile (opaque)
gfx_ground:
        db L,L,L,L,L,L,L,L,L,L,L,L,L,L,L,L
        db L,G,L,L,L,G,L,L,L,L,G,L,L,L,G,L
        db G,G,G,G,G,G,G,G,G,G,G,G,G,G,G,G
        db E,G,E,G,G,E,G,G,E,G,G,E,G,E,G,E
        db D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D
        db N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N
        db N,N,D,N,N,N,N,N,N,N,D,N,N,N,N,N
        db N,N,N,N,N,N,N,T,N,N,N,N,N,N,N,N
        db N,N,N,N,D,N,N,N,N,N,N,N,N,D,N,N
        db N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N
        db N,T,N,N,N,N,N,N,D,N,N,N,N,N,N,N
        db N,N,N,N,N,N,N,N,N,N,N,N,N,T,N,N
        db N,N,N,D,N,N,N,N,N,N,N,N,N,N,N,N
        db N,N,N,N,N,N,N,T,N,N,N,D,N,N,N,N
        db N,N,N,N,N,N,N,N,N,N,N,N,N,N,N,N
        db D,D,D,D,D,D,D,D,D,D,D,D,D,D,D,D

; coin tile (same coin on a sky background)
gfx_coin_tile:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,K,K,K,K,C,C,C,C,C,C
        db C,C,C,C,C,K,Y,Y,Y,Y,K,C,C,C,C,C
        db C,C,C,C,K,Y,Y,W,Y,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,Y,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,W,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,Y,Y,U,Y,U,K,C,C,C,C
        db C,C,C,C,K,Y,Y,Y,Y,Y,U,K,C,C,C,C
        db C,C,C,C,C,K,U,U,U,U,K,C,C,C,C,C
        db C,C,C,C,C,C,K,K,K,K,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C

; brick tile (opaque)
gfx_brick:
        db O,O,O,O,O,O,O,M,O,O,O,O,O,O,O,M
        db O,R,R,R,R,R,R,M,O,R,R,R,R,R,R,M
        db O,R,R,R,R,R,R,M,O,R,R,R,R,R,R,M
        db M,M,M,M,M,M,M,M,M,M,M,M,M,M,M,M
        db O,O,O,M,O,O,O,O,O,O,O,M,O,O,O,O
        db R,R,R,M,O,R,R,R,R,R,R,M,O,R,R,R
        db R,R,R,M,O,R,R,R,R,R,R,M,O,R,R,R
        db M,M,M,M,M,M,M,M,M,M,M,M,M,M,M,M
        db O,O,O,O,O,O,O,M,O,O,O,O,O,O,O,M
        db O,R,R,R,R,R,R,M,O,R,R,R,R,R,R,M
        db O,R,R,R,R,R,R,M,O,R,R,R,R,R,R,M
        db M,M,M,M,M,M,M,M,M,M,M,M,M,M,M,M
        db O,O,O,M,O,O,O,O,O,O,O,M,O,O,O,O
        db R,R,R,M,O,R,R,R,R,R,R,M,O,R,R,R
        db R,R,R,M,O,R,R,R,R,R,R,M,O,R,R,R
        db M,M,M,M,M,M,M,M,M,M,M,M,M,M,M,M

; "?" block tile (opaque)
gfx_question:
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db K,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,Y,U,K
        db K,Y,K,O,O,O,O,O,O,O,O,O,O,K,U,K
        db K,Y,O,O,O,O,K,K,K,K,O,O,O,O,U,K
        db K,Y,O,O,O,K,W,W,W,W,K,O,O,O,U,K
        db K,Y,O,O,K,W,W,K,K,W,W,K,O,O,U,K
        db K,Y,O,O,O,K,K,O,O,K,W,W,K,O,U,K
        db K,Y,O,O,O,O,O,O,K,W,W,K,O,O,U,K
        db K,Y,O,O,O,O,O,K,W,W,K,O,O,O,U,K
        db K,Y,O,O,O,O,O,K,W,W,K,O,O,O,U,K
        db K,Y,O,O,O,O,O,O,K,K,O,O,O,O,U,K
        db K,Y,O,O,O,O,O,K,W,W,K,O,O,O,U,K
        db K,Y,O,O,O,O,O,K,W,W,K,O,O,O,U,K
        db K,Y,K,O,O,O,O,O,K,K,O,O,O,K,U,K
        db K,U,U,U,U,U,U,U,U,U,U,U,U,U,U,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K

; empty block tile (opaque)
gfx_empty_block:
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,N,K
        db K,N,K,N,N,N,N,N,N,N,N,N,N,K,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,N,N,N,N,N,N,N,N,N,N,N,N,D,K
        db K,N,K,N,N,N,N,N,N,N,N,N,N,K,D,K
        db K,D,D,D,D,D,D,D,D,D,D,D,D,D,D,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K

; stair block tile (opaque)
gfx_stair:
        db W,W,W,W,W,W,W,W,W,W,W,W,W,W,W,T
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db W,T,T,T,T,T,T,T,T,T,T,T,T,T,T,N
        db T,N,N,N,N,N,N,N,N,N,N,N,N,N,N,D

; pipe top, left half
gfx_pipe_tl:
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db K,L,L,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,W,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,L,L,L,G,G,G,G,G,G,G,G,G,G,G,G
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db C,C,K,L,L,L,G,G,G,G,G,G,G,G,G,G

; pipe top, right half
gfx_pipe_tr:
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db G,G,G,G,G,G,G,G,G,E,E,G,E,E,E,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C

; pipe body, left half
gfx_pipe_bl:
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G
        db C,C,K,L,W,L,G,G,G,G,G,G,G,G,G,G

; pipe body, right half
gfx_pipe_br:
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C
        db G,G,G,G,G,G,G,E,E,G,E,E,E,K,C,C

; flag pole tile
gfx_pole:
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C

; ball on top of the flag pole
gfx_pole_top:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,K,K,K,K,C,C,C,C,C,C
        db C,C,C,C,C,K,L,L,G,G,K,C,C,C,C,C
        db C,C,C,C,K,L,W,L,G,G,G,K,C,C,C,C
        db C,C,C,C,K,L,L,G,G,G,G,K,C,C,C,C
        db C,C,C,C,K,G,G,G,G,G,E,K,C,C,C,C
        db C,C,C,C,C,K,G,G,G,E,K,C,C,C,C,C
        db C,C,C,C,C,C,K,K,K,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C
        db C,C,C,C,C,C,K,L,G,K,C,C,C,C,C,C

; cloud, left half (decoration)
gfx_cloud_l:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,K,K,K,K,C,C,C,C
        db C,C,C,C,C,C,K,K,W,W,W,W,K,C,C,C
        db C,C,C,C,C,K,W,W,W,W,W,W,W,K,C,C
        db C,C,C,K,K,W,W,W,W,W,W,W,W,W,K,K
        db C,C,K,W,W,W,W,W,W,W,W,W,W,W,W,W
        db C,K,W,W,W,W,W,W,W,W,W,W,W,W,W,W
        db C,K,W,W,W,W,W,W,W,W,W,W,W,W,W,W
        db K,W,W,W,W,W,W,W,W,W,W,W,W,W,W,W
        db K,W,W,Z,W,W,W,W,W,W,W,W,W,W,W,W
        db K,Z,W,Z,Z,W,W,W,W,W,W,W,W,Z,W,W
        db C,K,Z,Z,Z,Z,Z,W,W,W,Z,Z,Z,Z,Z,Z
        db C,C,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C

; cloud, right half (decoration)
gfx_cloud_r:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,K,K,K,K,C,C,C,C,C,C,C,C,C
        db C,C,K,W,W,W,W,K,K,C,C,C,C,C,C,C
        db K,K,W,W,W,W,W,W,W,K,C,C,C,C,C,C
        db W,W,W,W,W,W,W,W,W,W,K,K,C,C,C,C
        db W,W,W,W,W,W,W,W,W,W,W,W,K,C,C,C
        db W,W,W,W,W,W,W,W,W,W,W,W,W,K,C,C
        db W,W,W,W,W,W,W,W,W,W,W,W,W,W,K,C
        db W,W,W,W,W,W,W,W,W,W,W,Z,W,W,K,C
        db W,W,W,W,Z,W,W,W,W,W,Z,Z,W,Z,K,C
        db Z,Z,Z,Z,Z,Z,W,W,W,Z,Z,Z,Z,K,C,C
        db K,K,K,K,K,K,K,K,K,K,K,K,K,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C

; bush, left half (decoration)
gfx_bush_l:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,K,K,K,K,C,C,C,C
        db C,C,C,C,C,C,K,K,L,L,G,G,K,C,C,C
        db C,C,C,C,C,K,L,L,L,G,G,G,G,K,C,C
        db C,C,C,K,K,L,L,G,G,G,G,G,G,G,K,K
        db C,C,K,L,L,G,G,G,G,G,G,G,G,G,G,G
        db C,K,L,L,G,G,G,G,G,G,G,E,G,G,G,G
        db C,K,L,G,G,G,G,G,E,G,G,G,G,G,G,G
        db K,L,G,G,G,E,G,G,G,G,G,G,G,E,G,G
        db K,G,G,G,G,G,G,G,G,E,G,G,G,G,G,G
        db K,G,G,E,G,G,G,G,G,G,G,G,G,G,G,E

; bush, right half (decoration)
gfx_bush_r:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db C,C,C,K,K,K,K,C,C,C,C,C,C,C,C,C
        db C,C,K,L,L,G,G,K,K,C,C,C,C,C,C,C
        db K,K,L,L,G,G,G,G,G,K,C,C,C,C,C,C
        db G,G,G,G,G,G,G,G,G,G,K,K,C,C,C,C
        db G,G,G,G,E,G,G,G,G,G,G,G,K,C,C,C
        db G,G,G,G,G,G,G,G,G,E,G,G,G,K,C,C
        db G,E,G,G,G,G,G,G,G,G,G,G,G,G,K,C
        db G,G,G,G,G,E,G,G,G,G,E,G,G,G,K,C
        db G,G,G,G,G,G,G,G,G,G,G,G,G,E,G,K

; castle stone wall (decoration, opaque)
gfx_castle:
        db Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K

; castle door, upper half with the arch (opaque)
gfx_door_top:
        db Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db Z,A,A,A,A,K,K,K,K,K,K,A,A,A,A,K
        db K,K,K,K,K,V,V,V,V,V,V,K,K,K,K,K
        db Z,Z,Z,K,V,V,V,V,V,V,V,V,K,Z,Z,Z
        db A,A,K,V,V,V,V,V,V,V,V,V,V,K,A,A
        db A,A,K,V,V,V,V,V,V,V,V,V,V,K,A,A
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,Z
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K

; castle door, lower half (opaque)
gfx_door:
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,Z
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K
        db Z,K,V,V,V,V,V,V,V,V,V,V,V,V,K,Z
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db A,K,V,V,V,V,V,V,V,V,V,V,V,V,K,A
        db K,K,V,V,V,V,V,V,V,V,V,V,V,V,K,K

; castle top with gaps (decoration)
gfx_battlement:
        db C,C,C,C,C,C,C,C,C,C,C,C,C,C,C,C
        db K,K,K,K,K,K,C,C,K,K,K,K,K,K,C,C
        db K,Z,Z,Z,Z,K,C,C,K,Z,Z,Z,Z,K,C,C
        db K,Z,A,A,A,K,C,C,K,Z,A,A,A,K,C,C
        db K,Z,A,A,A,K,C,C,K,Z,A,A,A,K,C,C
        db K,Z,A,A,A,K,K,K,K,Z,A,A,A,K,K,K
        db K,Z,A,A,A,Z,Z,Z,Z,Z,A,A,A,Z,Z,Z
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db A,A,A,K,Z,A,A,A,A,A,A,K,Z,A,A,A
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K
        db Z,Z,Z,Z,Z,Z,Z,K,Z,Z,Z,Z,Z,Z,Z,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db Z,A,A,A,A,A,A,K,Z,A,A,A,A,A,A,K
        db K,K,K,K,K,K,K,K,K,K,K,K,K,K,K,K