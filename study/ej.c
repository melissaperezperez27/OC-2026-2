#include <stdio.h>
#include <stdint.h>

extern uint32_t ClearBitRange( uint32_t dato, uint8_t start, uint8_t end );
extern uint8_t CountSetBits( uint32_t dato );
extern uint32_t SwapBytes32( uint32_t dato );
extern int FindMax(int *arr, uint32_t len );
extern uint32_t GetBitField( uint32_t dato, uint8_t pos, uint8_t width );
extern int IsPalindrome(char *str);
extern uint8_t isPrime(uint32_t dato);
extern uint32_t ModificarBit(uint32_t num, uint8_t pos, uint8_t op);
void imprimir_binario(uint32_t n);
extern uint32_t NotBit32b(uint32_t num, uint8_t pos);
extern uint32_t XchgBits(uint32_t dato, uint8_t numbit1, uint8_t numbit2);
extern int str_cnt_chr(const char *str, char c);
// HOOOOOOOOOOOY
extern int8_t shr_byte(int8_t dato );
extern int32_t shr_4byte(int32_t dato);
extern int32_t shr_multibyte(int32_t dato, size_t tam_bytes);



void imprimir_binario(uint32_t n) {
    for (int i = 7; i >= 0; i--) {
        printf("%d", (n >> i) & 1);
        if (i == 4) printf("_"); // separador visual cada 4 bits
    }
}

int main() {

    /*
    uint32_t x = 0xFFFFFFFF;
    x = ClearBitRange(x, 4, 11); 
    printf("Resultado: 0x%08X\n", x);

    uint8_t total;
    x = 0x00123456;
    total = CountSetBits( x );
    printf("Bits en 1 de 0x%08X: %u\n", x, total); // Debe imprimir 9

    // Casos extra para verificar extremos:
    printf("Bits en 1 de 0x00000000: %u\n", CountSetBits(0x00000000)); // Debe imprimir 0
    printf("Bits en 1 de 0xFFFFFFFF: %u\n", CountSetBits(0xFFFFFFFF)); // Debe imprimir 32


    uint32_t m = 0x12345678;
    uint32_t y;
    y = SwapBytes32(m); // y resulta en 0x78563412
    printf("SwapBytes32(x): %08X\n", y);

    int numeros[] = { -15, 42, -3, 108, 7, -50 };
    int mayor;
    mayor = FindMax( numeros, 6 ); // mayor resulta con valor 108
    printf("FindMax( numeros, 6 ) = %d\n", mayor);

    uint32_t registro = 0x0000ABCD; // ... 1010 1011 1100 1101
    uint32_t campo;
    // Extrae 4 bits empezando desde la posición 4 (el nibble 'C' = 1100b = 0xC)
    campo = GetBitField( registro, 4, 4 ); // campo resulta en 0x0000000C
    printf("GetBitField( registro, 4, 8 ) %08X\n", campo);

    char palindromo[] = "reconocer";
    //char palindromo[] = "wais";
    int siono = IsPalindrome(palindromo);
    printf((siono == 1)? "Es palindromo\n" : "No es palindromo\n");

    int num_primo = 8;
    int primo = isPrime(num_primo);
    printf("Función: uint8_t isPrime(uint32_t dato)\ndato: %d\nresultado: %d\n\n", num_primo, primo);

    uint32_t numBit3 = 0b00001010; // 10 en decimal
    uint8_t pos = 1;
    printf("Original : %2u (0b", numBit3);
    imprimir_binario(numBit3);
    printf(")\n\n");
    
    // Prueba 1: Apagar bit 1 (op = 0) -> Debe dar 8 (0b0000_1000)
    uint32_t r0 = ModificarBit(numBit3, pos, 0);
    printf("op = 0 (Apagar pos %u)  -> %2u (0b", pos, r0);
    imprimir_binario(r0);
    printf(") | Esperado: 8\n");

    // 1. NotBit32b
    int dato = 15;
    int numbit1 = 1;
    int resultado1 = NotBit32b(dato, numbit1);
    printf("Función: uint32_t NotBit32b(uint32_t dato, uint8_t numbit)\ndato: %d\nnumbit: %d\nresultado: %d\n\n", dato, numbit1, resultado1);

    // 2. XchgBits
    int num = 14, n1 = 0, n2 = 1;
    int numres = XchgBits(num, n1, n2);
    printf("Función: uint32_t XchgBits(uint32_t dato, uint8_t numbit1, uint8_t numbit2)\ndato: %d\nnumbit1: %d\nnumbit2: %d\nresultado: %d\n\n", num, n1, n2, numres);

    char cadena[15] = "hola mundo";
    char letra = 'o';
    int cts = str_cnt_chr(cadena, letra);
    printf("Función: int str_cnt_chr(char *str, char letra)\nstr: \"%s\"\nletra: '%c'\nresultado: %d\n\n", cadena, letra, cts);
    */











    int8_t ocho_bits_shr;
    ocho_bits_shr = -126;
    ocho_bits_shr = shr_byte(ocho_bits_shr);
    printf("SHR 8 bits: %d\n", ocho_bits_shr); // Debe imprimir 9

    int32_t td_bits_shr;
    td_bits_shr = -126;
    td_bits_shr = shr_4byte(td_bits_shr);
    printf("SHR 32 bits: %d\n", td_bits_shr);

    int8_t  a = -126;
    int16_t b = -126;
    int32_t c = -126;

    int32_t r8  = shr_multibyte(a, sizeof(a)); // pasa dato y 1
    int32_t r16 = shr_multibyte(b, sizeof(b)); // pasa dato y 2
    int32_t r32 = shr_multibyte(c, sizeof(c)); // pasa dato y 4

    printf("8 bits:  %d\n", r8);
    printf("16 bits: %d\n", r16);
    printf("32 bits: %d\n", r32);
    return 0;

    
    return 0;
}
