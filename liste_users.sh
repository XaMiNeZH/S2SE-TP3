#!/bin/bash

echo "1. Afficher les utilisateurs (UID > 1000)"
echo "2. Vérifier l'existence d'un utilisateur"
echo "3. Créer un utilisateur"
read -p "Choix : " choix

case $choix in
    1)
        # Liste des logins avec UID > 1000
        awk -F: '$3 > 1000 {print $1}' /etc/passwd
        ;;
    2)
        read -p "Entrez le login ou l'UID : " id
        if getent passwd "$id" > /dev/null; then
            getent passwd "$id"
        else
            echo "L'utilisateur n'existe pas."
        fi
        ;;
    3)
        # Vérification root
        if [ "$(id -u)" -ne 0 ]; then
            echo "Erreur : ce script doit être exécuté par root."
            exit 1
        fi
        
        read -p "Nom du nouvel utilisateur : " nom
        # Vérifier si l'utilisateur existe déjà
        if id "$nom" &>/dev/null; then
            echo "L'utilisateur existe déjà."
        else
            # Vérifier le répertoire home
            if [ -d "/home/$nom" ]; then
                echo "Le répertoire /home/$nom existe déjà."
            else
                useradd -m "$nom"
                echo "Utilisateur créé avec son répertoire personnel."
            fi
        fi
        ;;
esac
