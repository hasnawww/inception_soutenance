# Developer Documentation - Inception

## Environment Setup

1. Install Docker and Docker Compose.  

2. Clone the repository:
    git clone <repository_url>
    cd inception
3. Copy the example environment file:

    cp .env.example .env

4. Place confidential credentials in secrets/:

    db_root_password

    db_password

    wp_admin_password

    wp_admin_email

## Building and Launching the Project

- Build and start all containers:

    make all

- Stop all containers:

    make down

- Remove all containers and volumes:

    make clean

## Managing Containers

- List running containers:

    docker ps

- Enter a container:

    docker exec -it <container_name> sh

- View logs:

    docker logs <container_name>

## Data Persistence

    WordPress files: /home/ilhasnao/data/wordpress (host)

    MariaDB data: /home/ilhasnao/data/mariadb (host)

    Volumes ensure data persists across container restarts or removal.

## Docker Compose Notes

    Services use an internal Docker network inception.

    PHP-FPM (WordPress) listens on 9000 → only NGINX can access it.

    MariaDB listens on 3306 → only WordPress can access it.

    NGINX exposes port 443 → entrypoint for HTTPS traffic.

## Docker Secrets Usage

    Secrets are mounted in /run/secrets/

    Scripts read secrets at runtime to configure WordPress and MariaDB dynamically.

    No passwords are stored in Dockerfiles or git.