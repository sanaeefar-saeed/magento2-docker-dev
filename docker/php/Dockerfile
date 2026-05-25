ARG PHP_VERSION=8.2
FROM php:${PHP_VERSION}-fpm

# System deps required to build the Magento PHP extension set.
RUN apt-get update && apt-get install -y --no-install-recommends \
        libfreetype6-dev libjpeg62-turbo-dev libpng-dev libwebp-dev \
        libxml2-dev libxslt1-dev libzip-dev libicu-dev libonig-dev \
        zip unzip git cron default-mysql-client \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j"$(nproc)" \
        bcmath gd intl mbstring pdo_mysql soap sockets xsl zip opcache \
    && pecl install redis \
    && docker-php-ext-enable redis \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Composer (pinned major version).
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Run as a non-root user matching the host to avoid permission pain.
ARG UID=1000
ARG GID=1000
RUN groupadd -g ${GID} app && useradd -u ${UID} -g app -m app \
    && chown -R app:app /var/www/html
USER app

CMD ["php-fpm"]
