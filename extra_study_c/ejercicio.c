#include <stdio.h>
#include <stdint.h>

extern uint64_t sumar_filtrados64(const uint64_t *arr, uint32_t len, uint32_t mascara_baja);

int main() {
    // --- Ejercicio 12: const uint64_t[] (Arreglo de 64 bits) ---
    // Filtra los que tienen los bits 0x03 encendidos en su parte baja:
    // Elemento 0: baja 0x00000003 (cumple) -> suma
    // Elemento 1: baja 0x00000001 (no cumple) -> ignora
    // Elemento 2: baja 0x00000007 (cumple) -> suma
    // Suma esperada: 0x0000000100000003 + 0x0000000200000007 = 0x000000030000000A
    uint64_t datos64[] = {
        0x0000000100000003ULL,
        0x0000000500000001ULL,
        0x0000000200000007ULL
    };
    uint64_t suma64 = sumar_filtrados64(datos64, 3, 0x00000003);
    printf("12. Sumar filtrados64 -> Total: 0x%016llX (esperado: 0x000000030000000A)\n", suma64);
    return 0;
}