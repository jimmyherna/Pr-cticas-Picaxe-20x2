do
	high b.5 'Encender pin b.5
	pause 3000 'Pausar por 3 mil milisegundos
	low b.5 'Apagar el pin b.5
	for b1= 1 to 5 'Bucle de 1 a 5
		high b.6 'Encender pin b.6
		pause 500 'Pausar por 500 milisegundos
		low b.6 'Apagar pin b.6
		pause 500 'Pausar por 500 milisegundos
	next b1 'Pasar a siguiente instruccion
	high b.7 'Encender pin b.7
	pause 4000 'Pausar por 4 mil milisegundos
	low b.7 'Apagar pin b.7
	pause 700 'Pausar por 7 mil milisegundos
	
loop
