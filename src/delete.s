// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    // Save callee-saved registers and return address
    stp x29, x30, [sp, #-48]!
    mov x29, sp
    stp x19, x20, [sp, #16]
    stp x21, x22, [sp, #32]

    // Preserve original arguments
    mov x19, x0
    mov x20, x1
    mov x21, x2

    // Find the target position
    bl find_position
    mov x22, x0

    // Make sure the index is within the array
    cmp x22, x20
    b.hs .Ldelete_missing

    // Verify that the element matches the target
    ldr x3, [x19, x22, lsl #3]
    cmp x3, x21
    b.ne .Ldelete_missing

    // Shift remaining elements left
    mov x0, x19
    add x1, x22, #1
    mov x2, x20
    bl shift_left

    // Return the new length
    sub x0, x20, #1
    b .Ldelete_done

.Ldelete_missing:
    mov x0, #-1

.Ldelete_done:
    // Restore registers and stack pointer
    ldp x21, x22, [sp, #32]
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits
