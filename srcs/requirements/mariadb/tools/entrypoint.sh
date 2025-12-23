#!/bin/sh

set -e

# Préparation des répertoires
mkdir -p /run/mysqld /var/lib/mysql /var/log/mysql
chown -R mysql:mysql /run/mysqld /var/lib/mysql /var/log/mysql

# Lire les mots de passe depuis les secrets
SQL_ROOT_PASSWORD=$(cat "$SQL_ROOT_PASSWORD_FILE" 2>/dev/null || echo "root")
SQL_PASSWORD=$(cat "$SQL_PASSWORD_FILE" 2>/dev/null || echo "password")

# Vérifier si la base est déjà initialisée
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing MariaDB database..."
    
    # Initialiser la base de données
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql --skip-test-db --no-defaults
    
    # Démarrer MariaDB temporairement pour configurer
    mariadbd --user=mysql --datadir=/var/lib/mysql --bind-address=127.0.0.1 --skip-grant-tables &
    DB_PID=$!
    
    # Attendre que MariaDB soit prêt
    sleep 3
    
    # Configurer la base et les utilisateurs
    mariadb -u root -h 127.0.0.1 << EOF
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${SQL_USER}'@'%' IDENTIFIED BY '${SQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO '${SQL_USER}'@'%';
FLUSH PRIVILEGES;
EOF
    
    echo "Database initialization complete"
    
    # Arrêter l'instance temporaire
    kill $DB_PID 2>/dev/null || true
    wait $DB_PID 2>/dev/null || true
fi

echo "Starting MariaDB server..."
exec mariadbd --user=mysql --datadir=/var/lib/mysql --bind-address=0.0.0.0