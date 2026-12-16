%include "../LIB/pc_iox.inc"

section .text
    global _start
    extern getche
    extern puts
    extern pHex_b
    extern pHex_w
    extern pHex_dw
    extern putchar

    global capturarTrama
    global limpiarYNormalizarTrama
    global decodificarBloques16

section .bss
    cadena resb 65
    hexa resw 16
    

section .data

_start:

    mov edi, cadena
    call capturarTrama

    mov eax, 10
    call putchar

    mov esi, cadena
    call limpiarYNormalizarTrama
    ; se retorno eax
    push eax
    call putchar
    mov eax, 10
    call putchar
    mov edx, cadena
    call puts

    pop eax
    mov esi, cadena
    mov edi, hexa
    call decodificarBloques16
    

    


    

    mov eax, 10
    call putchar

    
    mov eax, 1
    mov ebx, 0
    int 0x80

capturarTrama:
    push edi
    push esi

    mov esi, 0
    mov ecx, 64
        
    capturar:
        push edi
        push ecx
        call getche
        pop ecx
        pop edi

        cmp al, '-'
        jne capturar
        jmp guardar

        cmp al, 13
        je terminar
        
        cmp al, '0'
        jb capturar
        cmp al, '9'
        ja mayusculas
        jmp guardar

        mayusculas:
        cmp al, 'A'
        jb capturar
        cmp al, 'F'
        ja minusculas
        jmp guardar

        minusculas:
        cmp al, 'a'
        jb capturar
        cmp al, 'f'
        ja capturar
        
        guardar:
            mov [edi+esi], al
            inc esi
        loop capturar
    terminar:
        mov [edi+esi], 0

    pop esi
    pop edi 
    ret


limpiarYNormalizarTrama:
    push esi
    push edi
    push ebx
    mov edi, 0
    mov ebx, 0
    mov al, [esi+edi]
    @@While:
        cmp al, 0
        je @@End_While

        cmp al, '-'
        je eliminar

        cmp al, 'a'
        jb avanzar
        cmp al, 'f'
        ja avanzar
        sub al, 32

        avanzar:
        mov [esi+ebx], al
        inc ebx 

        eliminar:
        inc edi
        mov al, [esi+edi]

        jmp @@While
    @@End_While:
    mov byte [esi+ebx], 0
    mov eax, ebx

    pop ebx
    pop edi
    pop esi
    ret


decodificarBloques16:
    push esi
    push edi
    push ebx
    mov ebx, 0
    mov edx, 0

    mo


    pop ebx
    pop edi
    pop esi 
    ret
; sudo apt-get update
; sudo apt-get install nasm
; cd extra_study_e
; nasm -f elf ejercicios.asm
; ld -m elf_i386 -o extra_study_e ejercicios.o ../LIB/libpc_iox.a
; ./extra_study_e