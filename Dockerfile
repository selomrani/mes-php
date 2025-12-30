FROM ubuntu:latest
LABEL authors="Youcode"

ENTRYPOINT ["top", "-b"]
FROM php:8.2-apache

# Install and enable PDO MySQL drivers
RUN docker-php-ext-install pdo pdo_mysql \
    && docker-php-ext-enable pdo_mysql