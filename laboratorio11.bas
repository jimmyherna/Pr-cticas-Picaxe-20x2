#picaxe 20x2

; --- CONFIGURACI?N INICIAL ---
main:
    ; Configura la interrupci?n: activa cuando el pin C.2 pasa a nivel alto (1)
    setint %00000100, %00000100, C 
    
    input c.2           ; Configura C.2 como entrada (donde va el bot?n o sensor)
    output b.6          ; Configura B.6 como salida (LED principal)
    output c.7          ; Configura C.7 como salida (LED de "alarma")
    low c.7             ; Asegura que el LED de alarma empiece apagado

; --- BUCLE PRINCIPAL ---
do
    toggle b.6          ; Cambia el estado del LED en B.6 (si est? ON pasa a OFF y viceversa)
    pause 150           ; Espera 150ms (parpadeo constante)
loop                    ; Repite el parpadeo indefinidamente

; --- SUBRUTINA DE INTERRUPCI?N ---
interrupt:
    pause 10            ; Peque?a pausa para evitar rebotes el?ctricos
    
    for b0 = 0 to 5     ; Inicia un ciclo que se repetir? 6 veces
        high c.7        ; Enciende el LED de alarma en C.7
        pause 50        ; Espera 50ms (parpadeo r?pido)
        low c.7         ; Apaga el LED de alarma
        pause 50        ; Espera 50ms
    next b0             ; Repite el ciclo del for
    
    ; Reactiva la interrupci?n antes de salir, de lo contrario solo funcionar?a una vez
    setint %00000100, %00000100, C 
    
    return              ; Regresa al punto exacto donde se qued? el bucle principal