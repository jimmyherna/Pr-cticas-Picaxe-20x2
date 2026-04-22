servo b.7, 75    ; Inicializa el servo en el pin b.7 en la posici?n 75
b2 = 75          ; Establece el valor inicial de la variable b2

main:
    if b2 < 225 then
        servopos b.7, b2    ; Mueve el servo a la posici?n actual de b2
        pause 200           ; Espera para que el motor alcance la posici?n
        b2 = b2 + 10        ; Incrementa la posici?n en 10 unidades
    endif

    if b2 >= 225 then       ; Si llega al l?mite (o lo supera)
        servopos b.7, 75    ; Regresa el servo al inicio
        pause 200
        b2 = 75             ; Reinicia la variable b2
    endif

    goto main              ; Regresa al ciclo principal