%include "../LIB/pc_iox.inc"

section .text
    global _start
    extern getche
    extern puts
    extern pHex_b
    extern pHex_dw
    extern putchar

    global capturarArreglo32
    global desplegarArreglo32
    global ordenarAscendente32
    global compactarYCalcularFirma

section .bss
    N equ 3
    arreglo resd 3

section .data

_start:
    
    mov ebx, arreglo
    mov ecx, N
    call capturarArreglo32

    mov eax, 10
    call putchar

    mov ebx, arreglo
    mov ecx, N
    call desplegarArreglo32

    mov ebx, arreglo
    mov ecx, N
    call ordenarAscendente32

    mov eax, 10
    call putchar

    mov ebx, arreglo
    mov ecx, N
    call desplegarArreglo32

    mov eax, 10
    call putchar

    
    mov ebx, arreglo
    mov ecx, N
    call compactarYCalcularFirma

    call pHex_dw
    mov eax, edx
    call pHex_dw

    mov eax, 10
    call putchar

    mov ebx, arreglo
    mov ecx, N
    call desplegarArreglo32
    
    mov eax, 1
    mov ebx, 0
    int 0x80



capturarArreglo32:
    push ebx
    push ecx
    push esi
    mov esi, 0
    capturar:
        push ecx
        mov ecx, 8     
        mov edx, 0   
        elemento:
            push ebx
            push ecx
            call getche
            pop ecx
            pop ebx

            cmp al, '0'
            jb elemento
            cmp al, '9'
            ja mayusculas
            sub al, '0'
            jmp correcto

            mayusculas:
                cmp al, 'A'
                jb elemento
                cmp al, 'F'
                ja minusculas
                sub al, 55
                jmp correcto

            minusculas:
                cmp al, 'a'
                jb elemento
                cmp al, 'f'
                ja elemento
                sub al, 87

            correcto:
                shl edx, 4
                or dl, al
            loop elemento
        mov [ebx+esi*4], edx
        inc esi
        pop ecx
        loop capturar
    pop esi
    pop ecx
    pop ebx
    ret

desplegarArreglo32:
    push ebx
    push ecx
    push esi

    mov esi, 0
    mov eax, '['
    call putchar

    desplegar:
        mov eax, [ebx+esi*4]
        call pHex_dw
        cmp ecx, 1
        je saltar
        mov eax, ' '
        call putchar
        saltar:
        inc esi
        loop desplegar

    mov eax, ']'
    call putchar

    pop esi
    pop ecx
    pop ebx
    ret

ordenarAscendente32:
    push ebx
    push ecx
    push esi
    push edi
    mov edx, ecx         ; copia de N
    
    dec edx
    ordenar:
        push ecx
        mov ecx, edx
        mov esi, 0
        recorrer:
            mov eax, [ebx+esi*4]
            mov edi, [ebx+(esi+1)*4]

            cmp eax, edi
            jb siguiente2

            mov [ebx+esi*4], edi
            mov [ebx+(esi+1)*4], eax

            siguiente2:
                inc esi
            loop recorrer

  
        pop ecx
        loop ordenar
    pop edi
    pop esi
    pop ecx
    pop ebx
    ret

compactarYCalcularFirma:
    push ebx
    push ecx
    push esi
    push edi
    mov esi, 0
    mov edx, ecx
    verificar:
        test dword [ebx+esi*4], 0x80000000
        jz siguiente
        mov dword [ebx+esi*4], 0x00000000
        
        jmp fin
        siguiente:
            push ecx
            mov ecx, edx
            mov edi, 0
            buscar:
                cmp dword [ebx+edi*4], 0x00000000
                jne buscar_siguiente
                jmp encontrado
                buscar_siguiente:
                inc edi
                loop buscar
            pop ecx
            jmp fin
            encontrado:
                mov eax, [ebx+esi*4]
                mov [ebx+edi*4], eax
        fin:
            inc esi
        loop verificar

    mov ecx, edx
    mov edx, 0xFFFFFFFF
    mov esi, 0
    mov eax, 0
    calcularFirma:
        cmp dword [ebx+esi*4], 0x00000000
        je no_firma
        ror edx, 3
        xor edx, dword [ebx+esi*4]
        inc eax
        no_firma:
            inc esi
        loop calcularFirma
    pop edi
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