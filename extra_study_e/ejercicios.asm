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
    global desplegarBinario16
    global filtrarYCalcularChecksum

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
    ; EAX = longitud L
    push eax
    call pHex_b             ; Imprime L en hex
    mov eax, 10
    call putchar

    mov edx, cadena
    call puts               ; Imprime cadena limpia

    pop eax                 ; Recupera L en EAX
    mov esi, cadena
    mov edi, hexa
    call decodificarBloques16
    ; EAX = cantidad K de bloques
    push eax
    call pHex_b             ; Imprime K en hex
    mov eax, 10
    call putchar

    pop eax                 ; Recupera K en EAX
    mov esi, hexa
    call filtrarYCalcularChecksum
    ; EAX = cantidad M, DL = checksum

    push eax                ; Guarda M
    push edx                ; Guarda checksum (DL)
    call pHex_b             ; Imprime M en hex
    mov al, ' '
    call putchar
    pop eax                 ; Recupera checksum en AL
    call pHex_b             ; Imprime checksum en hex
    mov eax, 10
    call putchar

    pop ecx                 ; Recupera M en ECX
    cmp ecx, 0
    je salir

    mov esi, hexa
imprimir_binarios:
    push ecx
    mov ax, [esi]
    call desplegarBinario16
    mov eax, 10
    call putchar
    add esi, 2
    pop ecx
    loop imprimir_binarios

salir:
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
        je guardar

        cmp al, 10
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
        mov byte [edi+esi], 0

    mov ecx, esi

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
    push esi    ; cadena
    push edi    ; hex
    push ebx
    shr eax, 2
    push eax
    mov edx, 0
    mov ecx, eax
    cmp ecx, 0
    je nodecodificar
    bloquehex:
        push ecx
        mov ecx, 4
        mov ebx, 0
        formarbloque:
            mov al, [esi]
            cmp al, '0'
            jb verificarLetra
            cmp al, '9'
            ja verificarLetra
            sub al, '0'
            jmp almacenar

            verificarLetra:
                sub al, 55
            
            almacenar:
                rol bx, 4
                xor bl, al
                inc esi
            loop formarbloque
            mov [edi+edx*2], bx
            inc edx
        pop ecx
        loop bloquehex

    nodecodificar:
    pop eax
    ; para guardar el valor de eax
    pop ebx
    pop edi
    pop esi 
    ret

desplegarBinario16:
    mov dx, ax
    mov ecx, 4
    espacios:
        push ecx
        mov ecx, 4
        desplazar:
            rol dx, 1
            test dx, 0x0001
            jnz uno
            mov al, '0'
            call putchar
            jmp sig
            uno:
            mov al, '1'
            call putchar
            sig:
            loop desplazar
        pop ecx
        cmp ecx, 1
        je sin_salto
        mov al, ' '
        call putchar
        sin_salto:
        loop espacios
    ret

filtrarYCalcularChecksum:
    push esi ; arr
    push edi
    push ebx
    mov ecx, eax
    mov edi, 0 ; normal
    mov eax, 0
    mov ebx, 0  ; los que se quedan
    mov dl, 0x5A
    arreglos:
        mov ax, [esi+edi*2]
        
        and ah, 0xF0
        and al, 0x0F
        rol ah, 4
        cmp ah, al

        jbe invalido
        mov ax, [esi+edi*2]
        mov [esi+ebx*2], ax
        inc ebx
        add dl, al
        xor dl, ah
        rol dl, 1

        invalido:
            inc edi
        loop arreglos

    mov eax, ebx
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

; a1-2f-94-c0-33-f1-0a