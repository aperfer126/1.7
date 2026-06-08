#!/bin/bash
set -ex

# 1. Importar variables del archivo .env
source .env

# 2. Descargar e instalar WP-CLI de forma global
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
sudo mv wp-cli.phar /usr/local/bin/wp

# 3. Limpiar por completo el directorio raíz de Apache
sudo rm -rf /var/www/html/*

# 4. Descargar el código fuente de WordPress en Español
wp core download \
  --locale=es_ES \
  --path=/var/www/html \
  --allow-root

# 5. Crear la Base de Datos y el Usuario en MySQL/MariaDB
mysql -u root -p"$DB_ROOT_PASS" <<< "DROP DATABASE IF EXISTS $WORDPRESS_DB_NAME;"
mysql -u root -p"$DB_ROOT_PASS" <<< "CREATE DATABASE $WORDPRESS_DB_NAME;"
mysql -u root -p"$DB_ROOT_PASS" <<< "DROP USER IF EXISTS $WORDPRESS_DB_USER@$IP_CLIENTE_MYSQL;"
mysql -u root -p"$DB_ROOT_PASS" <<< "CREATE USER $WORDPRESS_DB_USER@$IP_CLIENTE_MYSQL IDENTIFIED BY '$WORDPRESS_DB_PASSWORD';"
mysql -u root -p"$DB_ROOT_PASS" <<< "GRANT ALL PRIVILEGES ON $WORDPRESS_DB_NAME.* TO $WORDPRESS_DB_USER@$IP_CLIENTE_MYSQL;"

# 6. Crear el archivo wp-config.php con WP-CLI
# Nota: Esto genera automáticamente las llaves de seguridad aleatorias (security keys)
wp config create \
  --dbname="$WORDPRESS_DB_NAME" \
  --dbuser="$WORDPRESS_DB_USER" \
  --dbpass="$WORDPRESS_DB_PASSWORD" \
  --dbhost="$WORDPRESS_DB_HOST" \
  --path=/var/www/html \
  --allow-root

# 7. Ejecutar la instalación interna de WordPress de forma no interactiva
wp core install \
  --url="https://$CERTIFICATE_DOMAIN" \
  --title="$WP_SITE_TITLE" \
  --admin_user="$WP_ADMIN_USER" \
  --admin_password="$WP_ADMIN_PASS" \
  --admin_email="$WP_ADMIN_EMAIL" \
  --path=/var/www/html \
  --allow-root

# 8. Configurar la estructura de enlaces permanentes (URLs amigables)
wp rewrite structure '/%postname%/' \
  --path=/var/www/html \
  --allow-root

# 9. Copiar el archivo .htaccess personalizado para asegurar las redirecciones
sudo cp ../conf/.htaccess /var/www/html/.htaccess

# 10. Asignar los permisos del directorio al usuario de Apache (www-data)
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html

echo "¡WordPress instalado y configurado al 100% mediante WP-CLI con éxito!"