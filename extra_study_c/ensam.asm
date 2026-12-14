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
    mov esi, [ebp+8]    ; arr
    mov cl, [ebp+12]    ; len 

    and ecx, 0x000000FF
    cmp cl, 0
    je terminar

    mov dx, [esi+ecx*2]

    procesar:
        test dx, 1
        jnz par
        ; impar

        
        par:
        
        loop procesar

    terminar:

    pop esi
    pop esp, ebp  
    pop ebp 
    ret

; sudo apt update
; sudo apt install gcc-multilib nasm -y
; cd extra_study_c
; nasm -f elf32 ensam.asm -o ensam.o
; gcc -m32 -c ejercicio.c -o ejercicio.o
; gcc -m32 ejercicio.o ensam.o -o ejercicio
; ./ejercicio