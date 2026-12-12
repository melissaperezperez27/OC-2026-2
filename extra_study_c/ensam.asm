section .text
    global ror64_val
    global ror64_ptr
    global swap_endian32
    global print_bin64
    global print_hex64

    global my_putchar


my_putchar:
    pushad                  ; salvar todos los registros
    push eax                ; salvar EAX -- meter el caracter a la pila
    mov eax,4               ; seleccionar el tipo llamada al sistema
    mov ebx,1               ;  seleccionar la salida a pantalla 
    mov ecx,esp             ; ECX debe apuntar a la cadena
    mov edx,1               ; EDX debe tener la longitud de la cadena
    int 80h                 ; llamar al sistema 
    pop eax                 ; recuperar EXA 
    popad                   ; recuperar todos los registros
    ret

ror64_val:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8] ; parte baja
    mov edx, [ebp+12] ; parte alta
    mov cl, [ebp+16] ; n
    push ebx

    rotaciones_ror:
        mov ebx, 0
        shr eax, 1
        jnc sig_ror
        mov bh, 1
    
        sig_ror:
            shr edx, 1
            jnc mover_ror
            mov bl, 1

        mover_ror:
            cmp bh, 1
            jne mover_sig
            or edx, 0x80000000

        mover_sig:
            cmp bl, 1
            jne fin_ror
            or eax, 0x80000000

        fin_ror:
        loop rotaciones_ror

    pop ebx
    mov esp, ebp
    pop ebp
    ret


ror64_ptr:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]
    mov cl, [ebp+12]

    rotaciones_ror_ptr:
        mov edx, 0
        shr dword [eax], 1
        jnc sig_ror_ptr
        mov dh, 1

        sig_ror_ptr:
            shr dword [eax+4], 1
            jnc mover_ror_ptr
            mov dl, 1
        
        mover_ror_ptr:
            cmp dh, 1
            jne sig_mover_ror_ptr
            or dword [eax+4], 0x80000000

        sig_mover_ror_ptr:
            cmp dl, 1
            jne fin_ror_ptr
            or dword [eax], 0x80000000

        fin_ror_ptr:
        loop rotaciones_ror_ptr

    mov esp, ebp
    pop ebp
    ret


swap_endian32:
    push ebp
    mov ebp, esp
    mov edx, [ebp+8]
    mov ecx, 4
    swap_endian:        
        shl eax, 8                  
        or al, dl 
        shr edx, 8            
        loop swap_endian
    mov esp, ebp
    pop ebp
    ret

; sudo apt update
; sudo apt install gcc-multilib nasm -y
; cd extra_study_c
; nasm -f elf32 ensam.asm -o ensam.o
; gcc -m32 -c ejercicio.c -o ejercicio.o
; gcc -m32 ejercicio.o ensam.o -o ejercicio
; ./ejercicio