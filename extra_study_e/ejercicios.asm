%include "../LIB/pc_iox.inc"

section .text
    global _start
    extern getche
    extern puts
    extern pHex_b
    extern putchar

    global capturarPassword
    global desplegarBufferHex
    global cifrarConMascara

section .bss
    N equ 8
    mascara equ 0xA5
    contra resb 8

section .data
    

_start:
    mov ebx, contra
    mov ecx, N

    call capturarPassword

    mov eax, 10
    call putchar
    
    mov ebx, contra
    mov ecx, N
    call desplegarBufferHex

    mov eax, 10
    call putchar

    mov ebx, contra
    mov ecx, N
    mov edx, mascara
    call cifrarConMascara
    call pHex_b

    mov eax, 10
    call putchar

    mov ebx, contra
    mov ecx, N
    call desplegarBufferHex

    mov eax, 10 
    call putchar

    mov ebx, contra
    mov ecx, N
    mov edx, mascara
    call cifrarConMascara

    mov eax, 10
    call putchar

    mov ebx, contra
    mov ecx, N
    call desplegarBufferHex

    mov eax, 10
    call putchar
    
    mov eax, 1
    mov ebx, 0
    int 0x80

capturarPassword:
    push ebx
    push ecx
    push esi

    mov eax, 0
    mov esi, 0
    capturar:
        push ebx
        push ecx
        call getche
        pop ecx
        pop ebx
        
        ; verificar numero
        cmp al, '0'
        jb capturar
        cmp al, '9'
        jbe correcto

        ; verificar mayuscula
        cmp al, 'A'
        jb capturar
        cmp al, 'Z'
        jbe correcto

        ; verificar minuscula
        cmp al, 'a'
        jb capturar
        cmp al, 'z'
        ja capturar

        correcto:
            mov [ebx+esi], al
            inc esi

        loop capturar

    pop esi
    pop ecx
    pop ebx
    ret


desplegarBufferHex:
    push ebx
    push ecx
    push esi

    mov esi, 0
    desplegar:
        mov al, [ebx+esi]
        call pHex_b
        mov al, ' '
        call putchar
        inc esi
        loop desplegar

    pop esi
    pop ecx
    pop ebx
    ret    


cifrarConMascara:
    push ebx
    push ecx
    push edx
    push esi
    mov esi, 0
    mov eax, 0
    cifrar:
        xor byte [ebx+esi], dl
        test byte [ebx+esi], 0x80
        jz siguiente
        inc eax
        siguiente:
        inc esi
        loop cifrar
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
; sudo apt-get update
; sudo apt-get install nasm
; cd extra_study_e
; nasm -f elf ejercicios.asm
; ld -m elf_i386 -o extra_study_e ejercicios.o ../LIB/libpc_iox.a
; ./extra_study_e