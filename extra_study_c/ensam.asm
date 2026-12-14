section .text
    global procesar_muestras16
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


procesar_muestras16:
    push ebp  
    mov ebp, esp
    push esi
    push ebx
    mov esi, [ebp+8]    ; arr
    mov ecx, [ebp+12]    ; len 

    mov eax, 0
    mov ebx, 0
    cmp ecx, 0
    je terminar
    
    procesar:
        mov edx, [esi+ebx*2]
        test edx, 1
        jz par
        ; impar
        lea edx, [edx+edx*4]
        inc eax
        jmp realizado
        par:
        shr dx, 2
        realizado:
        mov [esi+ebx*2], dx
        inc ebx
        loop procesar
    terminar:

    pop ebx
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