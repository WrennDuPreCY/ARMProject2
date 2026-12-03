// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    // Save callee-saved registers and return address
    stp x29, x30, [sp, #-64]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]
    str x23, [sp, #48]

    // Preserve original arguments
    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3

    // Find insertion position
    mov x2, x22
    bl find_position
    mov x23, x0

    // Only check for duplicate if index < length
    cmp x23, x20
    b.hs .Linsert_check_capacity

    ldr x4, [x19, x23, lsl #3]
    cmp x4, x22
    b.eq .Linsert_duplicate

.Linsert_check_capacity:
    // Check whether the array is full
    cmp x20, x21
    b.hs .Linsert_full

    // Shift elements right to open a slot
    mov x0, x19
    mov x1, x23
    mov x2, x20
    bl shift_right

    // Insert the new value
    str x22, [x19, x23, lsl #3]

    // Return the new length
    add x0, x20, #1
    b .Linsert_done

.Linsert_duplicate:
    mov x0, #-1
    b .Linsert_done

.Linsert_full:
    mov x0, #-2

.Linsert_done:
    // Restore registers and stack pointer
    ldr x23, [sp, #48]
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #64
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
