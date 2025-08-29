FROM debian:bullseye

RUN apt-get update&& apt-get install -y nginx openssl && mkdir -p /etc/nginx/ssl && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY conf/nginx.conf /etc/nginx/nginx.conf
COPY tools/nginx-start.sh /nginx-start.sh

RUN mkdir -p /var/www/wordpress
RUN chown -R www-data:www-data /var/www/wordpress
RUN chmod +x /nginx-start.sh

ENTRYPOINT ["/nginx-start.sh"]