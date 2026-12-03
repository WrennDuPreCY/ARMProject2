// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    // Save registers and return address
    stp x29, x30, [sp, #-32]!
    mov x29, sp
    stp x19, x20, [sp, #16]

    // Load the address of demo_array
    adrp x19, demo_array
    add x19, x19, :lo12:demo_array

    // Load the address of demo_length
    adrp x20, demo_length
    add x20, x20, :lo12:demo_length

    // Set up arguments for insert
    mov x0, x19
    ldr x1, [x20]

    adrp x2, demo_capacity
    add x2, x2, :lo12:demo_capacity
    ldr x2, [x2]

    mov x3, #5

    // Insert 5
    bl insert

    // Store updated length
    str x0, [x20]

    // Set up arguments for delete
    mov x0, x19
    ldr x1, [x20]
    mov x2, #0

    // Delete 0
    bl delete

    // Store updated length
    str x0, [x20]

    // Return success
    mov x0, #0

    // Restore registers and stack pointer
    ldp x19, x20, [sp, #16]
    ldp x29, x30, [sp], #32
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
