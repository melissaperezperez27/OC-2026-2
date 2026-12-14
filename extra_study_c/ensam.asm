section .text
    global sumar_filtrados64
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


sumar_filtrados64:
    push ebp
    mov ebp, esp
    push esi
    push edi
    push ebx
    mov ebx, [ebp+8] ; arr
    mov ecx, [ebp+12]   ; elementos
    mov edi, [ebp+16]   ; mascara

    mov eax, 0  ; baja
    mov edx, 0  ; alta

    mov esi, 0
    cmp ecx, 0
    je terminar


    elementos:
        push ecx
        mov ecx, [ebx+esi*8] ; parte baja
        and ecx, edi
        cmp ecx, edi
        jne siguiente
        add eax, [ebx+esi*8] ; sumar la parte baja
        adc edx, [ebx+4 + esi*8] ; sumar la parte alta
        siguiente:
            pop ecx
            inc esi
        loop elementos

    terminar:
    pop ebx
    pop edi
    pop esi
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