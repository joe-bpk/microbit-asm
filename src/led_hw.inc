@ ── Registers ────────────────────────────────────────────────
.equ P0_OUTSET, 0x50000508
.equ P0_OUTCLR, 0x5000050C
.equ P0_DIRSET, 0x50000518
.equ P1_OUTSET, 0x50000808
.equ P1_OUTCLR, 0x5000080C
.equ P1_DIRSET, 0x50000818

@ ── Pin masks ────────────────────────────────────────────────
.equ ROW1, (1 << 21)
.equ ROW2, (1 << 22)
.equ ROW3, (1 << 15)
.equ ROW4, (1 << 24)
.equ ROW5, (1 << 19)

.equ COL1, (1 << 28)
.equ COL2, (1 << 11)
.equ COL3, (1 << 31)
.equ COL4, (1 <<  5)    @ Port 1!
.equ COL5, (1 << 30)

.equ P0_ALL_LEDS, (ROW1|ROW2|ROW3|ROW4|ROW5|COL1|COL2|COL3|COL5)
.equ P1_ALL_LEDS, (COL4)
