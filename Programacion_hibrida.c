/* Lenguajes de Interfaz - Jesús Armando Gastelum Medina - Grupo 9-10 - Prof. Jose Luis Medina Jimenez
 * Práctica: Programación híbrida (parte en C)
 * Descripción: programa en C que usa el procedimiento Sumar escrito en
 * ensamblador (ver Programacion_hibrida.asm).
 */
#include <stdio.h>

/* Declara el procedimiento de la operación suma que está en ensamblador.
   _stdcall indica que los parámetros van por la pila y que el procedimiento los limpia. */
int _stdcall Sumar(int primero, int segundo);

int main(void)
{
    int primero = 30;                              /* primer operando */
    int segundo = -25;                             /* segundo operando (negativo) */

    int resultado = Sumar(primero, segundo);       /* llama a la rutina en ensamblador */

    printf("Resultado : %d", resultado);           /* imprime el resultado (5) */

    return 0;
}
