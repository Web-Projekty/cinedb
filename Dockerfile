FROM php:8.3-apache

# install dependencies
WORKDIR /var/www/html

RUN a2enmod rewrite actions

# configure PHP
#COPY php.ini /usr/local/etc/php/php.ini

# The app only needs the MySQL drivers at runtime (no system packages needed).
RUN docker-php-ext-install pdo_mysql mysqli

# --chown sets ownership in the same layer, instead of a separate `chown -R`
# layer that stores every file a second time. www-data must own the files
# because profile picture uploads write into the app directory.
COPY --chown=www-data:www-data ./ ./

# set open ports
#EXPOSE 9000

# set environment variables
#ENV COMPOSER_HOME=/app/vendor/composer
#ENV COMPOSER_CACHE_DIR=/app/vendor/composer/cache

# prod
CMD ["bash", "-c", "apache2-foreground" ]

# dev
#CMD ["bash", "-c", "composer install && apache2-foreground" ]
