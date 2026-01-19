# Projet Examen Docker
**Auteur :** Mohammed MOSLEH
**Classe :** IPSSI Compus Nice

## Description
Ce projet lance un conteneur Docker avec :
- Nginx (Serveur Web)
- MariaDB (Base de données)
- WordPress
- phpMyAdmin
- SSL (Bonus HTTPS activé sur le port 8443)

## Comment lancer le projet
1. Construire l'image :
   `docker build -t exam-server .`
2. Lancer le conteneur :
   `docker run -d -p 8080:80 -p 8443:443 -e AUTOINDEX=on --name mon_examen exam-server`