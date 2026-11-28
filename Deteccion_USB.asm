; Lenguajes de Interfaz - Jesús Armando Gastelum Medina - Grupo 9-10 - Prof. Jose Luis Medina Jimenez
; Práctica: Detección USB
; Descripción: lista las unidades de disco disponibles usando la función de
; Windows GetLogicalDrives. Permite conectar o retirar una USB y actualizar la
; lista con cualquier tecla; termina con ESC.
INCLUDE Irvine32.inc
GetLogicalDrives PROTO STDCALL          ; función de la API de Windows: devuelve una máscara de bits de unidades

.data
Titulo   BYTE "Unidades disponibles", 0
Aviso    BYTE "Conecte o retire una usb y presione una tecla", 0
ErrorMsg BYTE "No hay unidades disponibles", 0
Salir    BYTE "Presione ESC para terminar", 0
Unidad   BYTE "A:\", 0                  ; plantilla de la unidad; la primera letra cambia de A a Z
mascara  DWORD ?                        ; copia de la máscara de unidades

.code
main PROC
Actualizar:
    call Clrscr                         ; limpia la pantalla en cada actualización

    mov edx, OFFSET Titulo
    call WriteString
    call Crlf

    INVOKE GetLogicalDrives             ; EAX = máscara (bit 0 = A:, bit 1 = B:, ...)
    cmp eax, 0                          ; si es 0 la función falló o no hay unidades
    je Errorlectura

    mov mascara, eax                    ; guarda la máscara para irla desplazando
    mov Unidad, 'A'                     ; empieza en la unidad A

Revisar:
    test mascara, 1                     ; ¿el bit 0 está encendido? (unidad presente)
    jz Siguiente                        ; si no, pasa a la siguiente letra

    mov edx, OFFSET Unidad
    call WriteString                    ; imprime la unidad existente, ej. "C:\"
    call Crlf

Siguiente:
    shr mascara, 1                      ; desplaza la máscara para revisar la siguiente unidad
    inc Unidad                          ; avanza la letra: A -> B -> C ...

    cmp Unidad, 'Z'
    jbe Revisar                         ; repite hasta pasar la Z

    jmp Esperar

Errorlectura:
    mov edx, OFFSET ErrorMsg
    call WriteString                    ; avisa que no se detectaron unidades
    call Crlf

Esperar:
    mov edx, OFFSET Aviso
    call WriteString
    call Crlf

    mov edx, OFFSET Salir
    call WriteString
    call Crlf

    call ReadChar                       ; espera una tecla (AL = código ASCII)

    cmp al, 27                          ; 27 = tecla ESC
    jne Actualizar                      ; si no es ESC, vuelve a listar las unidades

    exit
main ENDP
END main
