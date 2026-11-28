; Lenguajes de Interfaz - Jesús Armando Gastelum Medina - Grupo 9-10 - Prof. Jose Luis Medina Jimenez
; Práctica: Programación híbrida (parte en ensamblador)
; Descripción: procedimiento Sumar que se llama desde un programa en C
; (ver Programacion_hibrida.c). Recibe dos enteros con signo y devuelve su suma en EAX.
INCLUDE Irvine32.inc
option casemap:none             ; distingue mayúsculas/minúsculas para que C encuentre el nombre "Sumar"

.data                           ; no se necesitan datos

.code
; PUBLIC hace visible el procedimiento para el enlazador (para poder llamarlo desde C)
; Los parámetros se reciben por la pila (convención stdcall)
Sumar PROC PUBLIC primero:SDWORD, segundo:SDWORD

    mov eax, primero            ; EAX = primer número
    add eax, segundo            ; EAX = primero + segundo (el resultado se devuelve en EAX)

    ret                         ; regresa a C (MASM limpia los 8 bytes de parámetros)

Sumar ENDP
END                             ; sin punto de entrada: main está en el archivo C
