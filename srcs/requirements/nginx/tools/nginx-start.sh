#!/bin/bash

openssl req -x509 -nodes -days 365 \
    -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/inception.key \
    -out /etc/nginx/ssl/inception.crt \
    -subj "/C=MO/ST=KH/L=KH/O=42/OU=42/CN=chourri.42.fr/UID=chourri"

nginx -g "daemon off;"