; --- Configuraci?n Inicial ---
high b.5, b.6, b.7    ; Encender todas al arrancar

main:
    do
        readadc c.3, b1    ; Leer sensor (valor de 0 a 255)

        ; --- Logica de Rangos ---
        
        if b1 < 86 then
            ; Rango Bajo: Solo b.5 apagada
            low b.5
            high b.6, b.7
            
        elseif b1 >= 86 and b1 < 171 then
            ; Rango Medio: Solo b.6 apagada
            low b.6
            high b.5, b.7
            
        else
            ; Rango Alto (b1 >= 171): Solo b.7 apagada
            low b.7
            high b.5, b.6
            
        endif
        
        pause 50    ; Peque?a pausa para estabilidad del sensor
    loop