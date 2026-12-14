%include "../LIB/pc_iox.inc"

section .text
    global _start
    extern getche
    extern puts
    extern pHex_b
    extern putchar

    global capturarHex32

section .bss
    N equ 4
    arreglo resd 4

section .data
    
    

_start:
    mov ebx, arreglo
    mov ecx, N
    call capturarHex32
    
    mov eax, 10
    call putchar


    mov eax, 1
    mov ebx, 0
    int 0x80


capturarHex32:
    push ebx
    push ecx
    push esi
    mov edx, 0
    mov esi, 0
    capturar:
        push ebx
        push ecx
        push edx
        call getche
        pop edx 
        pop ecx
        pop ebx

        cmp al, '0'
        jb capturar
        cmp al, '9'
        jbe correcto
        
        cmp al, 'A'
        jb capturar
        cmp al, 'Z'
        jbe correcto

        cmp al, 'a'
        jb capturar
        cmp al, 'z'
        ja capturar

        , 

        loop capturar
    pop esi
    pop ecx
    pop ebx
    ret

; sudo apt-get update
; sudo apt-get install nasm
; cd extra_study_e
; nasm -f elf ejercicios.asm
; ld -m elf_i386 -o extra_study_e ejercicios.o ../LIB/libpc_iox.a
; ./extra_study_e