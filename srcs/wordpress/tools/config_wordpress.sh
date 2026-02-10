#!/bin/sh

set -e

cd /var/www/wordpress/

if [ ! -f wp-settings.php ]; then
  wp core download --allow-root
  wp config create \
    --dbname="$MARIADB_DATABASE" \
    --dbuser="$MARIADB_USER" \
    --dbpass="$MARIADB_PASSWORD" \
    --dbhost="$WORDPRESS_DB_HOST" \
    --allow-root
else
	 echo "wp-aready instaled"
fi

if ! wp db query "SHOW TABLES LIKE 'wp_options';" --allow-root | grep wp_options > /dev/null 2>&1; then
  wp core install --url="tgastelu.42.fr" --title="${WP_TITLE}" --admin_user="${WP_ADMIN_NAME}" --admin_password="${WP_ADMIN_PASS}" --admin_email="${WP_ADMIN_MAIL}" --allow-root
  wp user create "${WP_USER_NAME}" "${WP_USER_MAIL}" --user_pass="${WP_USER_PASS}" --role="${WP_USER_ROLE}" --allow-root
else
  echo "WordPress déjà installé, démarrage du service..."
fi

php-fpm8.2 -F -R
