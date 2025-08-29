NAME=inception

up:
	mkdir -p $(HOME)/data/wordpress
	mkdir -p $(HOME)/data/mariadb
	docker-compose -f srcs/docker-compose.yml up --build

down:
	docker-compose -f srcs/docker-compose.yml down -v

re: down up

fclean:
	docker-compose -f srcs/docker-compose.yml down -v
	docker system prune -af --volumes
	sudo rm -rfv $(HOME)/data/mariadb $(HOME)/data/wordpress