FROM php:8.2-fpm

# Install PHP extensions for MySQL and GD (optional)
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg-dev libfreetype6-dev zip git unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install gd mysqli pdo pdo_mysql \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /var/www/html

# Copy project files (optional — docker-compose mounts this)
COPY . /var/www/html

EXPOSE 9000
CMD ["php-fpm"]

