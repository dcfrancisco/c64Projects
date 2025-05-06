        BasicUpstart2(start)
        .encoding "petscii_upper"

start:
        ldx #$00
loop:
        lda message, x
        beq done
        jsr $FFD2
        inx
        jmp loop
done:
        rts
message:
        .text "HELLO WORLD"
        .byte 0