; ############################################################
; Proyecto: Alarma Sonora con PICAXE 20X2
; Salida: Pin B.7 (Pata f?sica 11)
; ############################################################

setfreq m16             ; Aumenta la velocidad a 16MHz (Timbres m?s agudos)

main:
    ; --- Bucle de "Beeps" ra56pidos ---
    for b1 = 0 to 2     ; Repite 3 veces (0, 1, 2)
        sound B.7, (110, 30) ; Sonido corto (Nota 110, Duraci?n 30)
        pause 50             ; Pausa muy breve (aprox. 12.5ms a 16MHz)
        
        sound B.7, (110, 30) ; Segundo sonido corto
        pause 150            ; Pausa entre repeticiones del bucle
    next b1             ; Fin del bucle for

    ; --- Notas de cierre de la secuencia ---
    sound B.7, (110, 35)     ; Una nota ligeramente m?s larga
    pause 250                ; Pausa de espera

    sound B.7, (110, 80)     ; Nota final sostenida (Alerta)
    pause 250                ; Pausa final antes de reiniciar todo

    goto main                ; Reinicia el ciclo de la alarma