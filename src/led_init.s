.syntax unified
.thumb

.include "src/led_hw.inc"

@ ─────────────────────────────────────────────────────────────
@ void led_init(void)
@   Sets all LED pins as outputs and turns all LEDs off
@ ─────────────────────────────────────────────────────────────
.global led_init
.thumb_func
led_init:
    @ Set pin directions
    LDR r0, =P0_DIRSET
    LDR r1, =P0_ALL_LEDS
    STR r1, [r0]
    LDR r0, =P1_DIRSET
    LDR r1, =P1_ALL_LEDS
    STR r1, [r0]

    @ All cols HIGH (off)
    LDR r0, =P0_OUTSET
    LDR r1, =(COL1|COL2|COL3|COL5)
    STR r1, [r0]
    LDR r0, =P1_OUTSET
    LDR r1, =COL4
    STR r1, [r0]

    @ All rows LOW (off)
    LDR r0, =P0_OUTCLR
    LDR r1, =(ROW1|ROW2|ROW3|ROW4|ROW5)
    STR r1, [r0]

    BX lr
