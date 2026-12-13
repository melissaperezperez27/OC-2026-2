#include <stdio.h>
#include <stdint.h>

extern uint64_t ror64_val(uint64_t dato, uint8_t n);
extern void ror64_ptr(uint64_t *dato, uint8_t n);
extern uint32_t swap_endian32(uint32_t x);
extern void print_bin64(uint64_t val);
extern void print_hex64(uint64_t val);
extern void cifrar_xor(const char *pass, const char *mask, char *res);
extern void fast_mul2n_ptr(uint32_t *num, uint8_t n);
extern void fast_div2n_ptr(uint32_t *num, uint8_t n);


/*void print_bin64(const char *etiqueta, uint64_t val) {
    printf("%-10s ", etiqueta);
    for (int i = 63; i >= 0; i--) {
        printf("%llu", (val >> i) & 1ULL);
        if (i == 32) printf(" | ");        // separa EDX (alta) de EAX (baja)
        else if (i % 8 == 0 && i > 0) printf("_"); // agrupa por bytes para leer fácil
    }
    printf("\n");
}

*/

int main() {
    // extern uint64_t ror64_val(uint64_t dato, uint8_t n);

    /*
    uint64_t num_ror64 = 0x8000000300000005ULL;
    uint8_t n = 2;
    uint64_t res_ror64 = ror64_val(num_ror64, n);
    print_bin64("Original:", num_ror64);
    print_bin64("Rotado:",   res_ror64);
    print_bin64("Esperado:", 0x60000000C0000001ULL); 
    */



    // void ror64_ptr(uint64_t *dato, uint8_t n);
    /*
    uint64_t num_ror64_ptr = 0x8000000300000005ULL;
    uint8_t n_ror_ptr = 2;
    print_bin64("Original:", num_ror64_ptr);

    ror64_ptr(&num_ror64_ptr, n_ror_ptr);
    print_bin64("Rotado:",   num_ror64_ptr);
    print_bin64("Esperado:", 0x60000000C0000001ULL);
    */



    // extern uint32_t swap_endian32(uint32_t x);
    /*
    uint32_t original = 0x12345678;
    uint32_t invertido = swap_endian32(original);

    printf("Original:  0x%08X\n", original);
    printf("Invertido: 0x%08X\n", invertido);
    printf("Esperado:  0x78563412\n");
    */



    /*
    // extern void print_bin64(uint64_t val);
    // extern void print_hex64(uint64_t val);
    uint64_t num = 0x1A2B3C4D5E6F7890ULL;

    printf("HEX: ");
    fflush(stdout);      // Obliga a C a imprimir "HEX: " antes de entrar a ASM
    print_hex64(num);
    printf("\n");

    printf("BIN: ");
    fflush(stdout);      
    print_bin64(num);
    printf("\n");
    */
    


    // extern void cifrar_xor(const char *pass, const char *mask, char *res);
    /*
    char contrasena[] = "CONTRASENA";
    char mascara[] = "MASCARA";
    char cifrado[64] = {0};
    char descifrado[64] = {0};

    cifrar_xor(contrasena, mascara, cifrado);
    printf("Original  : %s\n", contrasena);
    printf("Mascara   : %s\n", mascara);
    printf("Cifrado   : %s\n", cifrado);

    cifrar_xor(cifrado, mascara, descifrado);
    printf("Descifrado: %s\n", descifrado);
    */



    // extern void fast_mul2n_ptr(uint32_t *num, uint8_t n);
    // extern void fast_div2n_ptr(uint32_t *num, uint8_t n);

    uint32_t valor = 10;
    uint8_t n = 3; // 2^3 = 8

    printf("Valor inicial : %u\n", valor);

    fast_mul2n_ptr(&valor, n);
    printf("Despues de * 2^%u : %u (esperado: 80)\n", n, valor);


    n = 2;
    fast_div2n_ptr(&valor, n);
    printf("Despues de / 2^%u : %u (esperado: 20)\n", n, valor);


    return 0;
}