FROM	alpine:3.22

RUN	apk	update && apk upgrade && apk add \
    # mariadb mariadb-client \
    wget \
    # nginx \
    php83 \
    php83-fpm \
    php83-mysqli \
    php83-json \
    php83-curl \
    php83-mbstring \
    php83-zip \
    php83-gd \
    php83-session \
    php83-phar \
    tar

RUN	mkdir -p /var/www

RUN	wget https://fr.wordpress.org/wordpress-6.0-fr_FR.tar.gz -P /var/www \
    && cd /var/www && tar -xzf wordpress-6.0-fr_FR.tar.gz \
    && rm wordpress-6.0-fr_FR.tar.gz

RUN	chown -R nobody:nobody /var/www/wordpress

RUN	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar

RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

EXPOSE 9000

COPY conf/php.conf /etc/php83/php-fpm.d/www.conf

COPY conf/auto_config.sh /auto_config.sh
RUN chmod +x /auto_config.sh

ENTRYPOINT ["sh", "/auto_config.sh"]