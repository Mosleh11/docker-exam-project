FROM debian:buster

# 1. Installation des paquets 
RUN echo "deb http://archive.debian.org/debian/ buster main" > /etc/apt/sources.list \
    && echo "deb http://archive.debian.org/debian-security/ buster/updates main" >> /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until \
    && apt-get update && apt-get install -y \
    nginx \
    mariadb-server \
    php-fpm \
    php-mysql \
    php-mbstring \
    php-xml \
    wget \
    tar \
    vim \
    openssl \
    dos2unix \
    && rm -rf /var/lib/apt/lists/*

# 2. Génération du certificat SSL (BONUS)
# Créer un certificat valable 365 jours dans /etc/nginx/ssl/
RUN mkdir /etc/nginx/ssl && \
    openssl req -newkey rsa:4096 -x509 -sha256 -days 365 -nodes \
    -out /etc/nginx/ssl/certificate.crt \
    -keyout /etc/nginx/ssl/certificate.key \
    -subj "/C=FR/ST=Nice/L=Nice/O=IPSSI/OU=Student/CN=localhost"

# 3. Installation de WordPress
WORKDIR /var/www/html
RUN wget https://wordpress.org/latest.tar.gz && \
    tar -xvf latest.tar.gz && \
    rm latest.tar.gz && \
    mv wordpress/* . && \
    rm -rf wordpress

# 4. Installation de phpMyAdmin
RUN wget https://files.phpmyadmin.net/phpMyAdmin/5.1.1/phpMyAdmin-5.1.1-all-languages.tar.gz && \
    tar -xvf phpMyAdmin-5.1.1-all-languages.tar.gz && \
    mv phpMyAdmin-5.1.1-all-languages phpmyadmin && \
    rm phpMyAdmin-5.1.1-all-languages.tar.gz

# 5. Configuration
COPY ./src/nginx.conf /etc/nginx/sites-available/default
COPY ./src/init.sh /usr/local/bin/init.sh

# 6. Permissions
RUN chown -R www-data:www-data /var/www/html
RUN chmod +x /usr/local/bin/init.sh

# Convertir CRLF en LF
RUN sed -i 's/\r$//' /usr/local/bin/init.sh

# 7. Ports 
EXPOSE 80 443

CMD ["/usr/local/bin/init.sh"]