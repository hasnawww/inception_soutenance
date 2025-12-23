FROM	alpine:3.22

RUN	apk	update && apk upgrade && apk add \
	nginx \
	openssl \
	vim \
	curl

RUN	mkdir -p /etc/nginx/ssl \
	mkdir -p /var/run/nginx \
	mkdir -p /var/www/html

RUN openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt \
	-keyout /etc/nginx/ssl/inception.key -subj "/C=FR/ST=IDF/L=Paris\
	/0=42/OU/42/CN/ilhasnao.42.fr/UID=ilhasnao"

RUN chmod 755 /var/www/html

RUN chown -R nginx:nginx /var/www/html

CMD [ "nginx", "-g", "daemon off;" ]

COPY conf/nginx.conf /etc/nginx/http.d/default.conf
