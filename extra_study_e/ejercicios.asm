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
    N equ 5
    arreglo resd 5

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



    mov eax, 1
    mov ebx, 0
    int 0x80



capturarArreglo32:
    push ebx
    push ecx
    push esi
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
                shr edx, 4
                mov dl, al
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
    mov eax, '['
    call putchar
    desplegar:
        

        loop desplegar
    mov eax, ']'
    call putchar
    pop ecx
    pop ebx
    ret

ordenarAscendente32:
    ret

compactarYCalcularFirma:
    ret
; sudo apt-get update
; sudo apt-get install nasm
; cd extra_study_e
; nasm -f elf ejercicios.asm
; ld -m elf_i386 -o extra_study_e ejercicios.o ../LIB/libpc_iox.a
; ./extra_study_e