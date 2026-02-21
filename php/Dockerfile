FROM php:5.6-fpm

# Instalar extensões necessárias para MySQL
RUN docker-php-ext-install mysql mysqli pdo pdo_mysql

# Configurar PHP para melhor compatibilidade
RUN echo "short_open_tag = On" >> /usr/local/etc/php/conf.d/custom.ini && \
    echo "display_errors = On" >> /usr/local/etc/php/conf.d/custom.ini && \
    echo "error_reporting = E_ERROR" >> /usr/local/etc/php/conf.d/custom.ini && \
    echo "memory_limit = 512M" >> /usr/local/etc/php/conf.d/custom.ini
