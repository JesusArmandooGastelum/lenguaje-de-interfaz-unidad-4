; Lenguajes de Interfaz - Jesús Armando Gastelum Medina - Grupo 9-10 - Prof. Jose Luis Medina Jimenez
; Práctica: Posición y color
; Descripción: cambia el color de la consola, posiciona el cursor con Gotoxy
; y sobrescribe parte de un texto escrito antes.
INCLUDE Irvine32.inc

.data
Aviso       BYTE "presione una tecla para continuar ", 0
Msg_inicio  BYTE "ABCD", 0              ; texto inicial
reemplazo   BYTE "XY", 0                ; texto que sobrescribe parte del anterior

.code
main PROC

    ; Color a la consola y texto inicial
    mov eax, green + (blue * 16)        ; color de texto verde sobre fondo azul
    call SetTextColor
    call Clrscr                         ; limpia la pantalla con el nuevo color

    mov edx, OFFSET Aviso
    call WriteString                    ; muestra el aviso
    call ReadChar                       ; espera una tecla

    mov dl, 67                          ; DL = columna
    mov dh, 76                          ; DH = fila
    call Gotoxy                         ; coloca el cursor en (67, 76)

    mov edx, OFFSET Msg_inicio
    call WriteString                    ; escribe "ABCD" en esa posición
    call ReadChar                       ; espera una tecla

    mov dl, 68                          ; columna 68 (un carácter a la derecha)
    mov dh, 76                          ; misma fila
    call Gotoxy

    mov edx, OFFSET reemplazo
    call WriteString                    ; "XY" sobrescribe "BC" -> queda "AXYD"
    call ReadChar                       ; espera una tecla

    mov eax, red + (black * 16)         ; restaura color: texto rojo sobre fondo negro
    call SetTextColor
    call Clrscr
    exit
main ENDP

END main
