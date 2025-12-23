FROM alpine:3.22

RUN apk update && apk upgrade && apk add \
    mariadb \
    mariadb-client \
    vim

RUN mkdir -p /var/log/mysql && chown -R mysql:mysql /var/log/mysql

COPY conf/my.cnf /etc/my.cnf.d/mariadb-server.cnf

COPY tools/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
