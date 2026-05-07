#!/bin/bash

clear

typeset menu

menu='QUIZ MATEMÁTICO\n
1) Problemas de Suma\n
2) Problemas de Resta\n
3) Problemas de Multiplicación\n
4) Problemas de División\n
\n
9) Salir\n
\n
Elige una opción:\n
'
echo -e  $menu

read opcion

case $opcion in
 1) ./suma.sh ;;
 2) ./resta.sh ;;
 3) ./mult.sh ;;
 4) ./div.sh ;;
 9) exit ;;
 *) echo "Opción incorrecta" ;;
esac
