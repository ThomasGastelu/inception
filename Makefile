
all: create_dirs
	docker compose -f srcs/docker-compose.yaml build
up:
	docker compose -f srcs/docker-compose.yaml up -d 
down:
	docker compose -f srcs/docker-compose.yaml down
clean: clean_dirs down 	
	docker system prune -a -f --volumes

create_dirs:
	mkdir -p ~/data/
	mkdir -p ~/data/mariadb
	mkdir -p ~/data/wordpress
clean_dirs:
	sudo rm -rf ~/data/mariadb
	sudo rm -rf ~/data/wordpress
	sudo rm -rf ~/data
re: clean all 
