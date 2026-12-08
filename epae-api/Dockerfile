# syntax=docker/dockerfile:1
FROM dunglas/frankenphp:1-php8.4

ENV COMPOSER_ALLOW_SUPERUSER=1 \
    COMPOSER_HOME=/tmp/composer

RUN install-php-extensions pdo_pgsql redis opcache zip pcntl gd

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

WORKDIR /app

# Dependencias primero (aprovecha la caché de capas de Docker).
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-interaction --no-progress --no-scripts \
    --prefer-dist --no-autoloader

COPY . .
RUN composer dump-autoload --no-dev --classmap-authoritative \
 && php artisan package:discover --ansi

RUN mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY docker/php.ini $PHP_INI_DIR/conf.d/99-epae.ini
COPY docker/Caddyfile /etc/caddy/Caddyfile
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh \
 && chmod +x /usr/local/bin/entrypoint.sh

# Ejecución sin privilegios de administrador.
ARG USER=appuser
RUN useradd --system --no-create-home ${USER} \
 && setcap CAP_NET_BIND_SERVICE=+ep /usr/local/bin/frankenphp \
 && mkdir -p storage/framework/cache storage/framework/sessions \
             storage/framework/views storage/logs bootstrap/cache \
 && chown -R ${USER}:${USER} /app/storage /app/bootstrap/cache \
             /data/caddy /config/caddy
USER ${USER}

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["frankenphp", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]