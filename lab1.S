.global lab1
.syntax unified
.cpu cortex-m4
.thumb

@ Додайте цей рядок, щоб лінкер знав, що це Thumb-функція
.type lab1, %function 

#define A #14
#define B #11
#define C #5

lab1:
    push {r4, lr}        @ Зберігаємо r4 та lr
    mov r0, A
    mov r1, B
    mov r2, C
    
    mul r3, r0, r1       @ r3 = 14 * 11 = 154
    cmp r3, #10          @ Порівняння
    
    ite ge               @ Блок If-Then-Else
    orrge r4, r0, r1     @ Якщо >= 10: ORR
    andlt r4, r0, r1     @ Якщо < 10: AND
    
    mul r4, r4, r2       @ Множення на C
    mov r0, r4           @ Результат в r0 для повернення
    
    pop {r4, pc}         @ Відновлення та повернення
