#!/bin/sh

sleep 10

mkdir -p /run/php

# Read secrets from files
if [ -f "$WP_ADMIN_PASSWORD_FILE" ]; then
    WP_ADMIN_PASSWORD=$(cat "$WP_ADMIN_PASSWORD_FILE")
fi

if [ -f "$WP_ADMIN_EMAIL_FILE" ]; then
    WP_ADMIN_EMAIL=$(cat "$WP_ADMIN_EMAIL_FILE")
fi

# Read DB password from secret
if [ ! -f /var/www/wordpress/wp-config.php ]; then
    DB_PASSWORD=$(cat /run/secrets/db_password)
    
    wp config create --allow-root \
            --dbname=$SQL_DATABASE \
            --dbuser=$SQL_USER \
            --dbpass="$DB_PASSWORD" \
            --dbhost="mariadb:3306" \
            --path="/var/www/wordpress"

    wp core install --allow-root \
        --url="$DOMAIN_NAME" \
        --title="Mon Site WordPress" \
        --admin_user="$WP_ADMIN" \
        --admin_password="$WP_ADMIN_PASSWORD" \
        --admin_email="$WP_ADMIN_EMAIL" \
        --path="/var/www/wordpress"
    
    # Create a second user with a different username
    wp user create "contributor" "$WP_USER_EMAIL" \
        --role=author \
        --user_pass="$WP_USER_PASSWORD" \
        --allow-root \
        --path="/var/www/wordpress" || true
fi

exec php-fpm83 -F