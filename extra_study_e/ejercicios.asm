%include "../LIB/pc_iox.inc"

section .text
    global _start
    extern getche
    extern puts
    extern pHex_b
    extern pHex_w
    extern pHex_dw
    extern putchar

    global capturarBin16
    global desplegarArregloHex16
    global contarBitsEncendidos
    global filtrarParidadYRotar16
    global ordenarDescendente16

section .bss
    N equ 3
    binarios resw 3
    

section .data

_start:

    mov ebx, binarios
    mov ecx, N
    call capturarBin16

    mov eax, 10
    call putchar
    
    mov ebx, binarios
    mov ecx, N
    call desplegarArregloHex16

    mov eax, 10
    call putchar

    ;mov eax, 0
    ;mov ax, [binarios+2]
    ;call contarBitsEncendidos
    ;mov eax, ecx
    ;call putchar


    mov ebx, binarios
    mov ecx, N
    call filtrarParidadYRotar16
    push eax
    call pHex_w

    pop ecx
    cmp ecx, 0
    je salir
    mov ebx, binarios
    call desplegarArregloHex16

    
    mov ebx, binarios
    call ordenarDescendente16

    mov eax, 10
    call putchar

    mov ebx, binarios
    call desplegarArregloHex16



    salir:
    mov eax, 1
    mov ebx, 0
    int 0x80

capturarBin16:
    push ebx 
    push ecx
    push esi

    mov esi, 0

    capturar:
        push ecx
        mov ecx, 16
        mov edx, 0
        mov eax, 0
        elemento:
            push ebx
            push ecx
            push edx
            call getche
            pop edx
            pop ecx
            pop ebx

            cmp al, '0'
            jb elemento
            cmp al, '1'
            ja elemento

            sub al, '0'

            shl dx, 1
            or dl, al

            loop elemento

        mov eax, 10
        call putchar 

        mov [ebx+esi*2], dx
        inc esi
        pop ecx
        loop capturar
        
    pop esi
    pop ecx
    pop ebx
    ret

desplegarArregloHex16:
    push ebx
    push ecx
    push esi

    mov esi, 0
    mov eax, 0

    mov al, '['
    call putchar

    desplegar:
        mov ax, [ebx+esi*2]
        call pHex_w
        cmp ecx, 1
        je sin_espacio
        mov al, ' '
        call putchar
        sin_espacio:
        inc esi
        loop desplegar

    mov al, ']'
    call putchar

    pop esi
    pop ecx
    pop ebx
    ret

contarBitsEncendidos:
    mov ecx, 16
    mov edx, 0
    contar:
        ror ax, 1
        test ax, 0x0001
        jz avanzar
        inc edx
        avanzar:
    loop contar
    mov ecx, edx
    ret

filtrarParidadYRotar16:
    push ebx
    push ecx
    push esi
    push edi

    mov esi, 0
    mov edi, 0
    mov eax, 0

    filtrar:
        push ecx
        mov ax, [ebx+esi*2]
        push ecx
        call contarBitsEncendidos
        test ecx, 0x00000001
        pop ecx
        jnz impar
        ; par
        ror ax, 8
        xor ax, 0x000F
        mov [ebx+edi*2], ax
        inc edi
        impar:
        inc esi
        pop ecx
        loop filtrar

    mov eax, edi
    pop edi
    pop esi
    pop ecx
    pop ebx
    ret

ordenarDescendente16:
    push ebx
    push ecx
    push esi
    push edi
    mov edi, ecx
    cmp ecx, 1
    je fin
    dec edi
    ordenar:
        push ecx
        mov ecx, edi
        mov esi, 0
        vueltas:
            mov ax, [ebx+esi*2]
            mov dx, [ebx+(esi+1)*2]
            cmp dx, ax
            jb siguiente
            mov [ebx+esi*2], dx
            mov [ebx+(esi+1)*2], ax
            siguiente:
            inc esi
            loop vueltas
        pop ecx
        loop ordenar
    fin:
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