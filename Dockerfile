FROM php:8.2-fpm

# Install extension untuk MySQL
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    zip \
    curl \
    libzip-dev \
    && docker-php-ext-install pdo pdo_mysql zip

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Set composer timeout
ENV COMPOSER_PROCESS_TIMEOUT=2000

# Start PHP-FPM
CMD ["php-fpm"]

# Set working dir
WORKDIR /var/www/html
