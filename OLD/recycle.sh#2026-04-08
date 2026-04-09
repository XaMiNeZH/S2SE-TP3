#!/bin/bash

CORBEILLE="$HOME/corbeille"

# Création de la corbeille si elle n'existe pas
if [ ! -d "$CORBEILLE" ]; then
    mkdir "$CORBEILLE"
fi

case $1 in
    -l) 
        ls -F  "$CORBEILLE"
        ;;
    -r) 
        rm -rf "${CORBEILLE:?}"/*
        ;;
    *) 
        if [ $# -eq 0 ]; then
            echo "Usage: recycle [-l | -r | fichier1 fichier2 ...]"
        else
            mv "$@" "$CORBEILLE/"
	    echo "Fichiers déplacés vers $CORBEILLE"
        fi
        ;;
esac
