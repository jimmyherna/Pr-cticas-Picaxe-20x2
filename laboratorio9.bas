main:
    output b.0, b.1, b.2, b.3   ; Configura los pines B.0 a B.3 como salidas

do                              ; Inicia un bucle infinito
    for b1 = 0 to 15            ; Inicia un conteo desde 0 hasta 15 usando la variable b1
        pinsb = b1              ; Env?a el valor de b1 al puerto B (esto activa los pines en binario)
        pause 750               ; Espera 750 milisegundos (0.75 segundos) antes de seguir
    next b1                     ; Incrementa b1 y vuelve al inicio del for
loop                            ; Regresa al 'do' para reiniciar el conteo desde 0