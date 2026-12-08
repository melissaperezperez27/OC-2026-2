section .text
    global ClearBitRange
    global CountSetBits
    global SwapBytes32
    global FindMax
    global GetBitField
    global IsPalindrome
    global isPrime
    global ModificarBit
    global NotBit32b
    global XchgBits
    global str_cnt_chr
    global shr_byte
    global shr_4byte
    global shr_multibyte
    global ror_multibyte
    

ClearBitRange:
    push ebp 
    mov ebp, esp 
    push ebx
    
    mov eax, [ebp+8] ; num 
    mov cl, [ebp+12] ; inicio 1
    mov bl, [ebp+16] ; fin 4

    mov edx, 1 ; 0001
    not edx     ; 1110

    ror eax, cl ; 11111111 11111111 11111111 11111111
   
    ciclo:
    and eax, edx
    ror eax, 1
    inc cl
    cmp bl, cl ; 4 - 1
    jae ciclo
    
    rol eax, cl

    pop ebx
    pop ebp 
    ret




CountSetBits:
    push ebp
    mov ebp, esp
    mov edx, [ebp+8] ; 11111111 11111111 11111111 11111111
    mov eax, 0
    mov ecx, 32
    finCadena:
        shr edx, 1
        jc uno
        jnc nouno
    uno:
        inc eax
    nouno:
        ;dec ecx
    loop finCadena
    pop ebp 
    ret 


SwapBytes32:
    push ebp
    
    mov ebp, esp
    mov edx, [ebp+8]    ; 0x12345678    -   A B C D
                        ; 0x34567812    -   B C D A
                        ; 0x56783412    -   C D B A
                        ; 0x78563412    -   D C B A
    mov ecx, 3
    recorrimiento:
        mov al, dl  ; 000D  -   00DC    - 0DCB  -   DCBA
        rol eax, 8  ; 00D0  -   0DC0    - DCB0
        shr edx, 8  ; 0ABC  -   00AB    - 000A
    loop recorrimiento
    mov al, dl
    salir:
    pop ebp
    ret

FindMax:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    mov esi, [ebp+8]    ; { -15, 42, -3, 108, 7, -50 }
    mov ecx, [ebp+12]   ; 6
                        ; mayor actual : eax
                        ; num a comprobar ; edx
    
    mov ebx, 0
    mov eax, [esi+ebx]    ; posicion 0
    encontrarMayor:
        mov edx, [esi+ebx]
        cmp eax, edx       
        jge no_mayor
        ; en caso de que si
        mov eax, edx
        no_mayor:
        add ebx, 4
        loop encontrarMayor
    pop ebx
    pop esi
    pop ebp
    ret


GetBitField:
    push ebp
    mov ebp, esp
    push ebx
    mov eax, [ebp+8] ;  0x0000ABCD
    mov cl, [ebp+12] ; posicion de inicio (4)
    mov ebx, [ebp+16]   ; cuantos Bits (8)
    shr eax, cl    ; 0x00000ABC
    mov ecx, ebx
    mov ebx, 0
    mascara:
        rol ebx, 1
        add ebx, 1
    loop mascara
    and eax, ebx
    pop ebx
    pop ebp
    ret 

IsPalindrome:
    push ebp
    mov ebp, esp
    push esi
    push ebx
    push edi
    mov esi, [ebp+8] ; re co n oc er
    mov ebx, 0
    mov al, [esi+0]
    @@While: cmp al, 0
        je @@End_While
            mov al, [esi+ebx]
            inc ebx
        jmp @@While
    @@End_While:

    dec ebx
    mov eax, 0
    mov eax, ebx    ; eax = 9  | ebx = 9
    mov ecx, 2      ; ecx = 2   
    div ecx         ; 9 / 2 = 4
    mov cx, ax    ; ecx = 4
    
    
    ; EBX = 9 
    ; ECX = 4
    mov edi, 0
    mov eax, 0
    dec ebx
    comprobarPalindromo:
        mov al, [esi+edi] ; primero     | 0 1 2 3 
        mov dl, [esi+ebx] ; último      | 8 7 6 5
        cmp al, dl
        jne no_palindromo
        inc edi
        dec ebx
        loop comprobarPalindromo
    mov eax, 1
    jmp fin

    no_palindromo:
    mov eax, 0
    jmp fin

    fin:
    pop edi
    pop ebx
    pop esi
    pop ebp
    ret

isPrime:
    push ebp
    mov ebp, esp 
    push ebx
    push esi
    push edi 
    mov esi , [ebp+8] ; número
    
    cmp esi, 1 ; 1-1, 0-1 = -1
    jle no_primo
    mov ecx, 2
   
    mov edi, ecx   ; para ir sumando números 
     comprobarPrimo:
        mov edx, esi ; volver a cargar el num or 
        mov ebx, edi ; para multiplicar 
        imul ebx, ebx     ; n*n
        cmp edx, ebx    ; 11 - 4
        jl si_primo       ; si ya es menor
        
        mov eax, edx   ; 11
        mov edx, 0 ;limpiarlo 
        div edi            ; 11/2
        cmp esi, 0       ; 1 -0
        je no_primo     ; si el residuo es 0
        inc edi 
    jmp comprobarPrimo
    no_primo:
    mov eax, 0
    jmp finnn
    si_primo:
    mov eax, 1
    jmp finnn

    finnn:
    pop edi 
    pop esi
    pop ebx
    pop ebp
    ret

ModificarBit:
    push ebp
    mov ebp, esp
    mov edx, [ebp+8]
    mov cl, [ebp+12]
    mov eax, [ebp+16]

    cmp eax, 2
    je invertirBit
    cmp eax, 1
    je encenderBit
    cmp eax, 0
    je apagarBit

    invertirBit:
        ror edx, cl
        xor edx, 1
        rol edx, cl
        jmp finBit
    
    encenderBit:
        ror edx, cl
        or edx, 1
        rol edx, cl
        jmp finBit
    
    apagarBit:
        ror edx, cl
        mov eax, 1 ; 0001
        not eax    ; 1110
        and edx, eax
        rol edx, cl
        jmp finBit

    finBit:

    mov eax, edx
    pop ebp
    ret

NotBit32b:
    push ebp
    mov ebp, esp
    mov eax, [ebp+8]    ; numero
    mov cl, [ebp+12]   ; posicion

    ror eax, cl
    mov edx, 1
    not edx
    and eax, edx
    rol eax, cl 

    pop ebp
    ret

XchgBits:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    mov esi, [ebp+8]
    mov al, [ebp+12]    ; pos 1
    mov ah, [ebp+16]    ; pos 2

    ;   NO MODIFICAR EAX - EDX
    mov cl, al
    mov edx, esi    ; copia del num
    ror edx, cl     ; num de pos1
    and edx, 1    ; solo se deja ese bit
    mov bl, dl      ; ese bit se guarda en bl

    mov edx, esi    ; copia
    mov cl, ah      ; pos2
    ror edx, cl     ; num pos2
    and edx, 1
    mov bh, dl


    cmp bl, bh
    je sin_cambios

    mov cl, al
    ror esi, cl ; pongo el bit de la primera posicion a la derecha
    xor esi, 1 ; lo invierto
    rol esi, cl

    mov cl, ah
    ror esi, cl ; pongo el bit de la segunda posicion a la derecha
    xor esi, 1 ; lo invierto
    rol esi, cl ; lo regreso  

    sin_cambios:
    mov eax, esi
    pop esi
    pop ebx
    pop ebp
    ret
    
str_cnt_chr:
    push ebp
    mov ebp, esp
    push ebx
    push esi
    mov esi, [ebp+8] ; cadena
    mov bl, [ebp+12] ; letra

    mov ecx, 0
    mov eax, 0
    @@Do_whilee:
        mov dl, [esi+ecx]
        cmp dl, bl
        jne no_letra
        inc eax
        no_letra:
        inc ecx
        cmp dl, 0
        jne @@Do_whilee
        
    pop esi
    pop ebx
    pop ebp
    ret




shr_byte:
	push ebp
	mov ebp, esp
	mov al, [ebp+8]
	
    test al, 0x80
    jz positivo
    shr al, 1
    or al, 0x80
    jmp fin_8bit

    positivo:
    shr al, 1
	
    fin_8bit:
	mov esp, ebp
	pop ebp
	ret
	
shr_4byte:
    push ebp   
    mov ebp, esp
    mov eax, [ebp+8]

    test eax, 0x80000000
    jz positivo2
    shr eax, 1
    or eax, 0x80000000
    jmp fin_32bits


    positivo2:
        shr eax, 1

    fin_32bits:
    mov esp, ebp
    pop ebp
    ret

shr_multibyte:
    push ebp
    mov ebp, esp

    mov eax, [ebp+8]
    mov cl, [ebp+12]

    cmp cl, 1
    je uno_byte
    cmp cl, 2
    je dos_byte
    cmp cl, 4
    je cuatro_byte

    jmp fin_multibyte

    uno_byte:
        test al, 0x80
        jz positivo_multibyte_uno
        shr al, 1
        or eax, 0xffffff80
        jmp fin_multibyte

    dos_byte:
        test ax, 0x8000
        jz positivo_multibyte_dos
        shr ax, 1
        or eax, 0xffff8000
        jmp fin_multibyte

    cuatro_byte:
        test eax, 0x80000000
        jz positivo_multibyte_cuatro
        shr eax, 1
        or eax, 0x80000000
        jmp fin_multibyte

    positivo_multibyte_uno:
        shr al, 1
        mov edx, 0xFFFFFF80
        not edx
        and eax, edx
        jmp fin_multibyte
    
    positivo_multibyte_dos:
        shr ax, 1
        mov edx, 0xFFFF8000
        not edx
        and eax, edx
        jmp fin_multibyte

    positivo_multibyte_cuatro:
        shr eax, 1
        jmp fin_multibyte
    
    fin_multibyte:
    mov esp, ebp
    pop ebp
    ret

ror_multibyte:
    push ebp
    mov ebp, esp  
    push ebx

    mov eax, [ebp+8] ; numero
    mov cl, [ebp+12] ; n rotaciones
    mov ebx, eax

    
    ciclo_ror_uno:
        mov dl, 0x01
        and bl, dl
        cmp bl, 1
        je uno_r8
        shr al, 1
        jmp sig
        uno_r8:
        shr al, 1
        or al, 0x80
        sig:
        mov bl, al
        loop ciclo_ror_uno

    pop ebx
    mov esp, ebp
    pop ebp
    ret

; sudo apt update
; sudo apt install gcc-multilib nasm -y
; cd study
; nasm -f elf32 ejercicio.asm -o ejercicio.o
; gcc -m32 -c ej.c -o ej.o
; gcc -m32 ej.o ejercicio.o -o ej
; ./ej