#!/bin/bash

# 1. Démarrer PHP-FPM
service php7.3-fpm start

# 2. Démarrer MySQL
service mysql start

# 3. Configurer la Base de Données
# On vérifie si la base existe déjà pour ne pas refaire les commandes
if [ ! -d "/var/lib/mysql/wordpress" ]; then
    echo "Configuration de la Base de Données..."
    
    # Création de la BDD et de l'utilisateur
    mysql -e "CREATE DATABASE wordpress;"
    mysql -e "CREATE USER 'ton_user'@'localhost' IDENTIFIED BY 'ton_password';"
    mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'ton_user'@'localhost';"
    mysql -e "FLUSH PRIVILEGES;"
fi 


# 4. Gestion de l'Auto-Index
if [ "$AUTOINDEX" == "off" ]; then
    sed -i 's/autoindex on;/autoindex off;/g' /etc/nginx/sites-available/default
else
    sed -i 's/autoindex off;/autoindex on;/g' /etc/nginx/sites-available/default
fi


# 5. Démarrer Nginx
echo "Démarrage du serveur..."
nginx -g 'daemon off;'