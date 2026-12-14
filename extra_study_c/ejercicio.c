#include <stdio.h>
#include <stdint.h>

extern uint32_t validar_password(const char *pass, uint8_t mascara_req);

int main() {
    /// --- Ejercicio 10: uint16_t[] (Arreglo de 16 bits) ---
    // Impares (*5): 3->15, 7->35, 9->45 (total impares = 3)
    // Pares (/4):   8->2,  16->4
    uint16_t muestras[] = {3, 8, 7, 16, 9};
    uint32_t len16 = 5;
    uint32_t impares = procesar_muestras16(muestras, len16);
    printf("10. Procesar muestras16 -> Impares: %u (esperado: 3)\n", impares);
    printf("    Arreglo resultante: [ ");
    for (uint32_t i = 0; i < len16; i++) {
        printf("%u ", muestras[i]);
    }
    printf("] (esperado: [ 15 2 35 4 45 ])\n\n");
    return 0;
}