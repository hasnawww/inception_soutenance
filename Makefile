volumes:
	sudo mkdir -p /home/ilhasnao/data/wordpress
	sudo mkdir -p /home/ilhasnao/data/mariadb
	sudo chown -R $(USER):$(USER) /home/ilhasnao/data/

all: volumes build up

up: 
	cd srcs && sudo docker-compose up -d

build: volumes
	cd srcs && sudo docker-compose up --build -d

down:
	cd srcs && sudo docker-compose down

sql:
	sudo docker exec -it mariadb mysql -u root -p 

clean:
	cd srcs && sudo docker-compose down -v

fclean: clean
	sudo rm -rf /home/ilhasnao/data/mariadb/*
	sudo rm -rf /home/ilhasnao/data/wordpress/*
	sudo rm -rf /home/ilhasnao/data/
	sudo mkdir -p /home/ilhasnao/data/wordpress
	sudo mkdir -p /home/ilhasnao/data/mariadb
	sudo chown -R $(USER):$(USER) /home/ilhasnao/data/

re: clean build

.PHONY: volumes

# volumes:
#     sudo mkdir -p /home/ilhasnao/data/wordpress
#     sudo mkdir -p /home/ilhasnao/data/mariadb
#     sudo chown -R $(USER):$(USER) /home/ilhasnao/data/

# build:
#     cd srcs && docker-compose build

# up:
#     cd srcs && docker-compose up -d

# down:
#     cd srcs && docker-compose down

# clean: down
#     docker volume rm srcs_wordpress srcs_mariadb 2>/dev/null || true
#     sudo rm -rf /home/ilhasnao/data/wordpress/*
#     sudo rm -rf /home/ilhasnao/data/mariadb/*

# logs:
#     cd srcs && docker-compose logs -f

# .PHONY: volumes build up down clean all logs