// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    cmp x1, x2
    b.hs .Lright_done

    mov x3, x2

.Lright_loop:
    sub x3, x3, #1

    ldr x4, [x0, x3, lsl #3]

    add x5, x3, #1
    str x4, [x0, x5, lsl #3]

    cmp x3, x1
    b.hi .Lright_loop

.Lright_done:
    ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits
