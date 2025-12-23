# User Documentation - Inception

## Services Provided

- **MariaDB**: Database for WordPress  
- **WordPress**: PHP-FPM container serving the website  
- **NGINX**: Reverse proxy serving WordPress over HTTPS  

## Starting and Stopping the Project

- Start all services:
    make all

- Stop all services:
    make down

- Accessing the Website
    Open browser at:
    https://ilhasnao.42.fr

- Administration Panel
    WordPress admin panel:
    https://ilhasnao.42.fr/wp-admin

- Admin credentials:

    Username: stored in .env as WP_ADMIN
    Password: stored in secrets/wp_admin_password
    Email: stored in secrets/wp_admin_email

- Managing Credentials

    All secrets are stored in the secrets/ folder.

    Docker secrets ensure sensitive data is not exposed in Dockerfiles or git.

- Checking Services

    Verify running containers: docker ps
    
    View container logs: docker logs <container_name>