FROM php:8.1-apache

# Installer les extensions PHP nécessaires pour MySQL
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Activer le module rewrite d'Apache
RUN a2enmod rewrite

# Définir le répertoire de travail
WORKDIR /var/www/html

# Copier le projet
COPY . /var/www/html/

# Copier la configuration destinée au déploiement
COPY assets/config.deploy.php /var/www/html/assets/config.deploy.php

# Vérifier que le fichier de configuration existe
RUN test -f /var/www/html/assets/config.deploy.php

# Donner les permissions nécessaires
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80

