# DEV_DOC

## Environnement

the .env file should be on the srcs/ folder:
 - MARIADB_DATABASE=
 - MARIADB_PASSWORD=
 - MARIADB_ROOT_PASSWORD=
 - MARIADB_USER=

 - WORDPRESS_DB_HOST=
 - WORDPRESS_DB_USER=
 - WORDPRESS_DB_PASSWORD=
 - WORDPRESS_DB_NAME=
  
 - WP_ADMIN_NAME=
 - WP_ADMIN_PASS=
 - WP_ADMIN_MAIL=
 - WP_USER_NAME=
 - WP_USER_PASS=
 - WP_USER_MAIL=
 - WP_USER_ROLE=
 - WP_TITLE=
  
## CONFIG FILE

- Mariadb:
CREATE DATABASE IF NOT EXISTS \`${MARIADB_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MARIADB_USER}'@'%' IDENTIFIED BY '${MARIADB_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MARIADB_DATABASE}\`.* TO '${MARIADB_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MARIADB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;

- Wordpress:
wp config create \
  --dbname="$MARIADB_DATABASE" \
  --dbuser="$MARIADB_USER" \
  --dbpass="$MARIADB_PASSWORD" \
  --dbhost="$WORDPRESS_DB_HOST" \
  --allow-root
wp core install --url="tgastelu.42.fr" --title="${WP_TITLE}" --admin_user="${WP_ADMIN_NAME}" --admin_password="${WP_ADMIN_PASS}" --admin_email="${WP_ADMIN_MAIL}" --allow-root
wp user create "${WP_USER_NAME}" "${WP_USER_MAIL}" --user_pass="${WP_USER_PASS}" --role="${WP_USER_ROLE}" --allow-root

## BUILD THE PROJECT

from the root of the project
- Makefile: make && make up
- Docker compose: docker compose -f srcs/docker-compose.yaml build && docker compose -f srcs/docker-compose.yaml up -d
## REVELANT COMMANDS

- docker ps — list running containers
- docker ps -a — list all containers
- docker stop <id> — stop a container
- docker start <id> — start a container
- docker restart <id> — restart a container
- docker rm <id> — remove a container
- docker logs <id> — view logs
- docker exec -it <id> /bin/sh

- docker volume ls — list volumes
- docker volume inspect myvol — inspect details

## VOLUMES

- path : ../data/
A Docker volume persists data because it lives outside the container’s writable layer.
