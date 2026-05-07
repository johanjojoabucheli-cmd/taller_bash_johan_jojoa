#!/bin/bash

typeset -i intentos=0
typeset A=$((RANDOM % 20 + 1))
typeset B=$((RANDOM % 10 + 1))

((A = A * B))

typeset respuesta=$((A / B))

echo -e "¿Cuánto es $A / $B?"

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
