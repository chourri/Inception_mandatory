#!/bin/bash

curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

cd /var/www/wordpress
chmod -R 755 /var/www/wordpress/
chown -R www-data:www-data /var/www/wordpress
mkdir -p /run/php

sleep 15

#-------------------------------wordpress installation------------------------------------
echo "downloading core ..."
wp core download --allow-root
echo "core downloaded..."

echo "configuration start..."
wp core config \
    --dbhost=mariadb:3306 \
    --dbuser="$MYSQL_ROOT_USER" \
    --dbpass="$(cat /run/secrets/mysql_root_pass)" \
    --dbname="$MYSQL_DATABASE" \
    --allow-root
echo "configuration end..."

echo "admin start ..."
wp core install \
    --url="$DOMAIN_NAME" \
    --title="Inception" \
    --admin_user="$WP_ADMIN" \
    --admin_password="$(cat /run/secrets/wp_admin_pass)" \
    --admin_email="$WP_ADMIN_EMAIL" \
    --allow-root 
echo "admin created..."

echo "regular start ..."
wp user create "$WP_REGULAR" "$WP_REGULAR_EMAIL" \
    --allow-root \
    --role=author \
    --user_pass="$(cat /run/secrets/wp_regular_pass)"

echo "regular created ..."
#---------------------------wordpress configuration-------------------------------
sed -i '36 s@/run/php/php7.4-fpm.sock@9000@' /etc/php/7.4/fpm/pool.d/www.conf


/usr/sbin/php-fpm7.4 -F