setfreq m16

symbol buzzer = B.7

main:

' -------- S (???) --------
gosub punto
gosub punto
gosub punto
pause 300

' -------- O (---) --------
gosub raya
gosub raya
gosub raya
pause 300

' -------- S (???) --------
gosub punto
gosub punto
gosub punto
pause 800

goto main


' -------- SUBRUTINAS --------

punto:
    sound buzzer,(110,20)   ' sonido corto
    pause 60
return

raya:
    sound buzzer,(110,60)   ' sonido largo (3x punto)
    pause 60
return