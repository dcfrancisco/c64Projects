        * = $c000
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
        .text "Hello, World!"
        .byte 0