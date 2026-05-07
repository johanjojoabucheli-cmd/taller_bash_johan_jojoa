#!/bin/bash

typeset -i intentos=0
typeset A=$((RANDOM % 100))
typeset B=$((RANDOM % 100))

typeset respuesta
typeset pregunta

if (( A > B )) 
 then
	((respuesta = A - B))
	pregunta="¿Cuánto es $A - $B?"
 else
	((respuesta = B - A))
	pregunta="¿Cuánto es $B - $A?"
fi

echo -e $pregunta

until (( intentos >= 3 ))
 do
	read -p "Escribe tu respuesta " x
	if (( x == respuesta ))
	 then
		echo "Felicidades!!"
		break
	 else
		((intentos++))
		echo -e "intentos restantes $((3-intentos))"
	fi
 done

if (( intentos >= 3 ))
 then
	echo -e "Fallaste, la respuesta era $respuesta"
fi

read -p "Presiona enter para continuar"
./taller.sh
