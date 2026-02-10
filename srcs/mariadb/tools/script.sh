#!/bin/sh
set -e

mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld


cat > /tmp/init.sql <<EOF
CREATE DATABASE IF NOT EXISTS \`${MARIADB_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MARIADB_USER}'@'%' IDENTIFIED BY '${MARIADB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MARIADB_DATABASE}\`.* TO '${MARIADB_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MARIADB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

# démarrer MariaDB avec le fichier d'initialisation
exec mysqld --user=mysql --init-file=/tmp/init.sql

