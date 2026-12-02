#!/bin/bash
# Rôle   : Relever l'état système et réseau du Raspberry Pi dans un rapport horodaté
#tchek if 1  argument detected
if [ "$#" -ne 1 ]; then
    echo "Erreur : veuillez indiquer un dossier de destination." >&2
    echo "Usage : $0 <dossier_destination>" >&2
    exit 1
fi

DOSSIER="$1"
#verif if folder exist and accesible 
if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'existe pas." >&2
    exit 1
fi

if [ ! -w "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'est pas accessible en écriture." >&2
    exit 1
fi

#create  path to horodated file
HORODATAGE=$(date +"%Y%m%d_%H%M%S")
RAPPORT="${DOSSIER%/}/etat_${HORODATAGE}.txt"

echo "$RAPPORT"
exit 0
