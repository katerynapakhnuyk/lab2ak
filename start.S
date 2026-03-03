.syntax unified
.cpu cortex-m4
.thumb
.global vtable
.global __hard_reset__

.section .vtable
vtable:
    .word __stack_start
    .word __hard_reset__ + 1   @ +1 для Thumb режиму
    .size vtable, .-vtable

.section .text
__hard_reset__:
    bl lab1                    @ Виклик вашої функції
_loop: b _loop
