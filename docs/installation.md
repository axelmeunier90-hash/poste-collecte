#1  ssh-keygen -t ed25519 crée un trousseau de 2 clés sur ton PC : une clé privée (qui ne quitte jamais ton PC) et une clé publique (comme un cadenas).
#ssh-copy-id pi@<IP_DU_PI> dépose ta clé publique sur le Raspberry Pi (il demande le mot de passe une seule et dernière fois).
#ssh pi@<IP_DU_PI> te connecte directement dans le terminal du Raspberry Pi, sans mot de passe.

#2 sudo apt update && sudo apt install -y git met à jour le catalogue de logiciels de Linux et installe Git.
#git clone https://github.com/axelmeunier90-hash/poste-collecte.git télécharge ton dépôt GitHub (script + doc) directement sur le Raspberry Pi.
#chmod +x scripts/etat_systeme.sh garantit que Linux a l'autorisation d'exécuter ton script comme un programme.
#mkdir -p ~/rapports crée le dossier où seront rangés les fichiers de collecte.

#3 test manuel: run ./scripts/etat_systeme.sh ~/rapports.Le script vérifie que ~/rapports existe et qu'il peut écrire dedans, relève les 6 blocs d'infos (système, disque/RAM, réseau, tests ping/DNS, top 5 processus), crée le fichier etat_AAAAMMJJ_HHMMSS.txt et affiche son chemin.
