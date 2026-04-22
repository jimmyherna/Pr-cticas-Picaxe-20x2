setfreq m16               ; Aumenta la frecuencia del reloj a 16 MHz (procesa m?s r?pido)

main:                     ; Etiqueta que marca el inicio del programa principal
    for b1 = 0 to 2       ; Inicia un bucle que se repetir? 3 veces (0, 1, 2)
        sound B.7,(110,30) ; Emite un tono en el pin B.7 (Nota 110, Duraci?n 30)
        pause 50           ; Pausa de 50 milisegundos
        sound B.7,(110,30) ; Emite otro tono igual en el pin B.7
        pause 150          ; Pausa de 150 milisegundos
    next b1               ; Cierra el bucle y regresa al "for" hasta completar las 3 vueltas

    sound B.7,(110,35)    ; Emite un tono ligeramente m?s largo tras salir del bucle
    pause 250             ; Pausa de 250 milisegundos

    sound B.7,(110,80)    ; Emite un tono final mucho m?s largo (duraci?n 80)
    pause 250             ; Pausa de 250 milisegundos antes de reiniciar

    goto main             ; Regresa a la etiqueta "main" para repetir todo el proceso