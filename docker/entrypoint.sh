set -eu

cd /var/www/html

if [ -z "${APP_KEY:-}" ]; then
    key_file=storage/app/docker-app-key
    if [ ! -s "$key_file" ]; then
        php artisan key:generate --show > "$key_file"
    fi
    export APP_KEY="$(cat "$key_file")"
fi

if [ ! -s "$DB_DATABASE" ]; then
    php artisan migrate --seed --force
else
    php artisan migrate --force
fi

chown -R www-data:www-data storage bootstrap/cache "$DB_DATABASE"

exec "$@"
