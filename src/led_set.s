.syntax unified
.thumb

.include "src/led_hw.inc"

@ ─────────────────────────────────────────────────────────────
@ void led_set(int row, int col, int on)
@   r0 = row (1–5)
@   r1 = col (1–5)
@   r2 = on  (0 = off, nonzero = on)
@ ─────────────────────────────────────────────────────────────
.global led_set
.thumb_func
led_set:
    PUSH {r4, r5, r6, lr}

    MOV r4, r0      @ save row
    MOV r5, r1      @ save col
    MOV r6, r2      @ save on/off

    @ ── Resolve ROW mask → r0 ────────────────────────────────
    CMP r4, #1
    BNE .Lrow2
    LDR r0, =ROW1
    B   .Lrow_done
.Lrow2:
    CMP r4, #2
    BNE .Lrow3
    LDR r0, =ROW2
    B   .Lrow_done
.Lrow3:
    CMP r4, #3
    BNE .Lrow4
    LDR r0, =ROW3
    B   .Lrow_done
.Lrow4:
    CMP r4, #4
    BNE .Lrow5
    LDR r0, =ROW4
    B   .Lrow_done
.Lrow5:
    LDR r0, =ROW5
.Lrow_done:

    @ ── Resolve COL mask → r1, port flag → r2 ───────────────
    @ r2 = 0 means Port 0, r2 = 1 means Port 1
    MOV r2, #0
    CMP r5, #1
    BNE .Lcol2
    LDR r1, =COL1
    B   .Lcol_done
.Lcol2:
    CMP r5, #2
    BNE .Lcol3
    LDR r1, =COL2
    B   .Lcol_done
.Lcol3:
    CMP r5, #3
    BNE .Lcol4
    LDR r1, =COL3
    B   .Lcol_done
.Lcol4:
    CMP r5, #4
    BNE .Lcol5
    LDR r1, =COL4
    MOV r2, #1      @ COL4 is on Port 1
    B   .Lcol_done
.Lcol5:
    LDR r1, =COL5
.Lcol_done:

    @ ── Apply: on = drive ROW high + COL low ─────────────────
    @            off = drive ROW low  + COL high
    CMP r6, #0
    BEQ .Lled_off

.Lled_on:
    @ ROW HIGH (P0)
    LDR r3, =P0_OUTSET
    STR r0, [r3]

    @ COL LOW — check which port
    CMP r2, #1
    BEQ .Lcol_on_p1
    LDR r3, =P0_OUTCLR
    STR r1, [r3]
    B   .Ldone
.Lcol_on_p1:
    LDR r3, =P1_OUTCLR
    STR r1, [r3]
    B   .Ldone

.Lled_off:
    @ ROW LOW (P0)
    LDR r3, =P0_OUTCLR
    STR r0, [r3]

    @ COL HIGH — check which port
    CMP r2, #1
    BEQ .Lcol_off_p1
    LDR r3, =P0_OUTSET
    STR r1, [r3]
    B   .Ldone
.Lcol_off_p1:
    LDR r3, =P1_OUTSET
    STR r1, [r3]

.Ldone:
    POP {r4, r5, r6, lr}
    BX  lr
