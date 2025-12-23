#!/bin/sh

set -e

mkdir -p /run/mysqld /var/lib/mysql /var/log/mysql
chown -R mysql:mysql /run/mysqld /var/lib/mysql /var/log/mysql

SQL_ROOT_PASSWORD=$(cat "$SQL_ROOT_PASSWORD_FILE" 2>/dev/null || echo "root")
SQL_PASSWORD=$(cat "$SQL_PASSWORD_FILE" 2>/dev/null || echo "password")

if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing MariaDB database..."
    
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql --skip-test-db --no-defaults
    
    mariadbd --user=mysql --datadir=/var/lib/mysql --bind-address=127.0.0.1 --skip-grant-tables &
    DB_PID=$!
    
    sleep 3
    
    mariadb -u root -h 127.0.0.1 << EOF
FLUSH PRIVILEGES;
ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';
CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${SQL_USER}'@'%' IDENTIFIED BY '${SQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO '${SQL_USER}'@'%';
FLUSH PRIVILEGES;
EOF
    
    echo "Database initialization complete"
    
    kill $DB_PID 2>/dev/null || true
    wait $DB_PID 2>/dev/null || true
fi

echo "Starting MariaDB server..."
exec mariadbd --user=mysql --datadir=/var/lib/mysql --bind-address=0.0.0.0