FROM php:8.3-apache

# Extensions PHP utiles
RUN docker-php-ext-install pdo pdo_mysql mysqli

# Active mod_rewrite Apache
RUN a2enmod rewrite

WORKDIR /var/www/html
