# Prácticas de Lenguaje Ensamblador – Programación híbrida, posición/color y detección USB

**Materia:** Lenguajes de Interfaz
**Alumno:** Jesús Armando Gastelum Medina
**Grupo:** 9-10
**Profesor:** Jose Luis Medina Jimenez

Programas en ensamblador x86 (MASM). Los dos últimos usan la biblioteca `Irvine32`.

## Programas

### 1. Programación híbrida – `Programacion_hibrida.asm` y `Programacion_hibrida.c`
Combina ensamblador y C. El procedimiento `Sumar` (ensamblador, `stdcall`, declarado `PUBLIC`) recibe dos enteros con signo por la pila y devuelve la suma en `EAX`. El programa en C lo declara con `_stdcall`, lo llama con `30` y `-25` e imprime el resultado.
**Qué se comprobó:** el programa imprime `Resultado : 5`, lo que confirma que los parámetros se pasan bien y que el valor se regresa en `EAX`, incluso con un número negativo.
**Nota:** se debe compilar en 32 bits (x86), con ambos archivos en el mismo proyecto y MASM habilitado.

### 2. Posición y color – `Posicion_y_color.asm`
Cambia el color de la consola con `SetTextColor` (verde sobre azul), espera teclas con `ReadChar` y posiciona el cursor con `Gotoxy` (`DL` = columna, `DH` = fila). Escribe `ABCD`, luego se mueve una columna a la derecha y escribe `XY`, que sobrescribe parte del texto. Al final restaura el color (rojo sobre negro) y limpia la pantalla.
**Qué se comprobó:** el color cambia al iniciar, el texto aparece en la posición indicada y tras la segunda escritura queda `AXYD`; al final la consola se limpia con el nuevo color.

### 3. Detección USB – `Deteccion_USB.asm`
Llama a la función de Windows `GetLogicalDrives`, que devuelve una máscara de bits donde cada bit es una unidad (bit 0 = `A:`, bit 1 = `B:`, etc.). El programa recorre la máscara, imprime las letras de las unidades presentes y espera una tecla: cualquier tecla actualiza la lista y `ESC` termina el programa.
**Qué se comprobó:** se muestran las unidades del equipo (por ejemplo `C:\`); al conectar o retirar una USB y presionar una tecla, la lista se actualiza, y con `ESC` el programa termina.

## Cómo ejecutarlos
Se ensamblan y ejecutan con Visual Studio y la configuración de Irvine32 (o el entorno equivalente usado en clase).
