// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function
shift_left:
    cmp x1, x2
    b.hs .Lleft_done

    mov x3, x1

.Lleft_loop:
    ldr x4, [x0, x3, lsl #3]

    sub x5, x3, #1
    str x4, [x0, x5, lsl #3]

    add x3, x3, #1

    cmp x3, x2
    b.lo .Lleft_loop

.Lleft_done:
    ret
.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits
