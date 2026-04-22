main:
    input c.6          ; Conecta la pata 3 (OUT) del A3144 aqu?
    output c.2         ; Aqu? va tu LED o salida

inicio:
    b1 = pinc.6        ; Lee el sensor A3144

    if b1 = 0 then     ; Si b1 es 0 significa que detect? el im?n
        high c.2       ; Enciende la salida
    else               ; Si es 1, no hay im?n cerca
        low c.2        ; Apaga la salida
    endif

    goto inicio        ; Repite el ciclo