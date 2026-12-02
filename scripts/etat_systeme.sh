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
#PASSERELLE par default
PASSERELLE=$(ip route | awk '/default/ {print $3; exit}')


{
    echo "=== IDENTIFICATION ==="
    echo "Nom d'hôte   : $(hostname)"
    echo "Utilisateur  : $(whoami)"
    echo "Date         : $(date)"
    echo "Architecture : $(uname -m)"
    echo ""

    echo "=== SYSTÈME ==="
    echo "Noyau  : $(uname -r)"
    echo "Uptime : $(uptime -p)"
    echo ""

    echo "=== RESSOURCES ==="
    echo "-- Espace disque --"
    df -h
    echo ""
    echo "-- Mémoire disponible --"
    free -h
    echo ""

    echo "=== RÉSEAU ==="
    echo "-- Adresses IP --"
    ip -brief addr
    echo ""
    echo "Passerelle : ${PASSERELLE:-Aucune}"
    echo "-- Serveurs DNS --"
    grep '^nameserver' /etc/resolv.conf
    echo ""

    echo "=== CONNECTIVITÉ ==="
    if [ -n "$PASSERELLE" ] && ping -c 1 -W 2 "$PASSERELLE" >/dev/null 2>&1; then
        echo "Passerelle : OK"
    else
        echo "Passerelle : ÉCHEC"
    fi

    if ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1; then
        echo "Internet   : OK"
    else
        echo "Internet   : ÉCHEC"
    fi

    if getent hosts example.com >/dev/null 2>&1; then
        echo "DNS        : OK"
    else
        echo "DNS        : ÉCHEC"
    fi
    echo ""

    echo "=== PROCESSUS (TOP 5 MÉMOIRE) ==="
    ps aux --sort=-%mem | head -n 6
} > "$RAPPORT"

echo "$RAPPORT"
exit 0
