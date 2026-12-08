#!/bin/sh
set -eu

cd /app

if [ "${RUN_BOOTSTRAP:-false}" = "true" ]; then
    echo "[epae] Aplicando migraciones..."
    php artisan migrate --force --no-interaction

    if [ "${EPAE_DEMO_ENABLED:-false}" = "true" ]; then
        echo "[epae] Cargando datos de demostración..."
        php artisan db:seed --class=DemoDataSeeder --force --no-interaction
        php artisan epae:demo-day
    fi

    echo "[epae] Optimizando cachés..."
    php artisan config:cache
    php artisan route:cache
    php artisan event:cache
fi

exec "$@"