; Configuraci?n inicial
input c.2       ; Bot?n conectado a C.2
output b.7      ; LED conectado a B.7

main:
    ; 1. Esperar a que el bot?n sea presionado (asumiendo pull-up, presionado = 0)
    if pinc.2 = 0 then
        
        pause 50        ; Anti-rebote (debouncing) para evitar falsos disparos
        
        ; 2. Esperar a que el bot?n sea SOLTADO
        ; El programa se queda aqu? "trabado" mientras mantengas el bot?n hundido
        do while pinc.2 = 0
        loop
        
        ; 3. Una vez soltado, cambiamos el estado del LED
        toggle b.7
        
    endif

    goto main ; Volver a empezar