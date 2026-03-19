.syntax unified
.thumb

.section .vectors, "a"
.word 0x20020000
.word reset_handler

.section .text
.global reset_handler
.thumb_func

reset_handler:
    @ ── Zero .bss ───────────────────────────────────────────
    LDR  r0, =__bss_start
    LDR  r1, =__bss_end
    MOV  r2, #0
.Lbss_loop:
    CMP  r0, r1
    BGE  .Lbss_done
    STR  r2, [r0], #4
    B    .Lbss_loop
.Lbss_done:

    @ ── Copy .data from FLASH → RAM ─────────────────────────
    LDR  r0, =__data_load   @ source (FLASH)
    LDR  r1, =__data_start  @ dest   (RAM)
    LDR  r2, =__data_end
.Ldata_loop:
    CMP  r1, r2
    BGE  .Ldata_done
    LDR  r3, [r0], #4
    STR  r3, [r1], #4
    B    .Ldata_loop
.Ldata_done:

    bl led_init
    bl run

spin:
    b spin
