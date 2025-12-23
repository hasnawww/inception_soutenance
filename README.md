*This project has been created as part of the 42 curriculum by ilhasnao.*

# Description

The **Inception project** consists of setting up a small infrastructure composed of multiple services running in Docker containers. The goal is to deploy a **secure WordPress site** with a **MariaDB database** behind an **NGINX reverse proxy**, using TLSv1.2/1.3 for HTTPS.  

The project emphasizes Docker best practices:  
- One service per container  
- Proper use of Docker networks, volumes, and secrets  
- Idempotent and secure container configuration  

**Services included:**  
- `mariadb`: stores WordPress data, uses Docker secrets for passwords  
- `wordpress`: PHP-FPM container running WordPress  
- `nginx`: reverse proxy, serves WordPress over HTTPS  

**Main features:**  
- Persistent volumes for WordPress files and database  
- Secrets management for credentials  
- Internal Docker network to connect services  

---

# Instructions

1. Clone the repository:

    bash
    git clone <repository_url>
    cd inception
2. Create a .env file with required environment variables (see .env.example).

3. Store confidential credentials in the secrets/ folder.

4. Build and start the project using the Makefile:
    make all

5. Access the website via:
    https://ilhasnao.42.fr

6. To stop the project:
    make down

# Resources

    Docker Documentation: https://docs.docker.com/
    Docker Compose: https://docs.docker.com/compose/
	WordPress CLI: https://wp-cli.org/
	MariaDB Documentation : https://mariadb.com/docs/
	AI usage: - Assistance in writing Dockerfiles;
	- Clarification and optimization of bash scripts and compose files

# Project Choices and Comparisons

1. Docker vs Virtual Machines:

	Docker is lightweight, fast to deploy, uses fewer resources, and allows easy network and volume management compared to full VMs.

2. Secrets vs Environment Variables:

	Environment variables are convenient but visible in the container environment.

	Docker secrets are encrypted and read at runtime for sensitive information.

3. Docker Network vs Host Network:

	Docker network bridge isolates services and allows container-to-container communication by service name.

	Host network exposes containers directly to host, not recommended for security.

4. Docker Volumes vs Bind Mounts:

	Bind mounts map a host folder directly → useful for persistent development files.

	Docker volumes are managed by Docker and offer better portability and isolation.