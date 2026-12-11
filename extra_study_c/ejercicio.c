#include <stdio.h>
#include <stdint.h>

extern uint64_t ror64_val(uint64_t dato, uint8_t n);
extern void ror64_ptr(uint64_t *dato, uint8_t n);


void print_bin64(const char *etiqueta, uint64_t val) {
    printf("%-10s ", etiqueta);
    for (int i = 63; i >= 0; i--) {
        printf("%llu", (val >> i) & 1ULL);
        if (i == 32) printf(" | ");        // separa EDX (alta) de EAX (baja)
        else if (i % 8 == 0 && i > 0) printf("_"); // agrupa por bytes para leer fácil
    }
    printf("\n");
}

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
    uint64_t num_ror64_ptr = 0x8000000300000005ULL;
    uint8_t n_ror_ptr = 2;
    print_bin64("Original:", num_ror64_ptr);

    ror64_ptr(&num_ror64_ptr, n_ror_ptr);
    print_bin64("Rotado:",   num_ror64_ptr);
    print_bin64("Esperado:", 0x60000000C0000001ULL);
    return 0;
}