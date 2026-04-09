#!/bin/bash

while true; do
    read -p "Saisir une note (ou 'q' pour quitter) : " note 

    if [ "$note" = "q" ]; then 
        break
    fi

    if [ "$note" -ge 16 ] && [ "$note" -le 20 ]; then
        echo "très bien"
    elif [ "$note" -ge 14 ] && [ "$note" -lt 16 ]; then
        echo "bien"
    elif [ "$note" -ge 12 ] && [ "$note" -lt 14 ]; then
        echo "assez bien" 
    elif [ "$note" -ge 10 ] && [ "$note" -lt 12 ]; then
        echo "moyen" 
    elif [ "$note" -lt 10 ]; then
        echo "insuffisant" 
    else
        echo "Note invalide (doit être entre 0 et 20)"
    fi
done
