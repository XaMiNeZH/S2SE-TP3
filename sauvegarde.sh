#!/bin/bash

# Vérification et création du répertoire OLD
if [ ! -d "OLD" ]; then
    mkdir OLD
fi

DATE=$(date +%Y-%m-%d)

# Copie des fichiers avec le nouveau format de nom
for fichier in *; do
    # On évite de copier le répertoire OLD lui-même ou le script
    if [ -f "$fichier" ]; then
        cp "$fichier" "OLD/${fichier}#${DATE}" 
    fi
done

echo "Sauvegarde terminée dans le dossier OLD."
