section .text
    global ror64_val

ror64_val:
    push ebp
    push ebx
    push esi
    mov ebp, esp
    mov eax, [ebp+8] ; parte baja
    mov edx, [ebp+12] ; parte alta
    mov cl, [ebp+16] ; n

    rotaciones:
        


        pop ecx
        loop rotaciones


    mov esp, ebp
    push esi
    pop ebx
    pop ebp


; sudo apt update
; sudo apt install gcc-multilib nasm -y
; cd extra_study_c
; nasm -f elf32 ensam.asm -o ensam.o
; gcc -m32 -c ejercicio.c -o ejercicio.o
; gcc -m32 ejercicio.o ensam.o -o ejercicio
; ./ej