// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    mov x3, #0

.Lfind_loop:
    cmp x3, x1
    b.hs .Lfind_done

    ldr x4, [x0, x3, lsl #3]
    cmp x4, x2
    b.ge .Lfind_done

    add x3, x3, #1
    b .Lfind_loop

.Lfind_done:
    mov x0, x3
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
