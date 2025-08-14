FROM php:8.2-apache

# Install required extensions
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    && docker-php-ext-install zip

# Enable Apache rewrite module
RUN a2enmod rewrite

# Copy application files
COPY . /var/www/html/

# Set proper permissions for data files
RUN chown -R www-data:www-data /var/www/html/ \
    && chmod -R 755 /var/www/html/ \
    && touch /var/www/html/error.log \
    && touch /var/www/html/users.json \
    && touch /var/www/html/content_db.json \
    && chmod 664 /var/www/html/*.json \
    && chmod 664 /var/www/html/error.log

# Set environment variables
ENV BOT_TOKEN=${BOT_TOKEN}
ENV INSTAGRAM_URL=${INSTAGRAM_URL}
ENV ADMIN_USERNAME=${ADMIN_USERNAME}
ENV ADMIN_PASSWORD=${ADMIN_PASSWORD}

# Expose port 80
EXPOSE 80