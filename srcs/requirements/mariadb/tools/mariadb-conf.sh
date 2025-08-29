#!/bin/bash

service mariadb start

sleep 7

mariadb << EOF 
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS \`${MYSQL_ROOT_USER}\`@'%' IDENTIFIED BY '$(cat /run/secrets/mysql_root_pass)';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_ROOT_USER}\`@'%';
FLUSH PRIVILEGES;
EOF

mysqladmin -u root -p$(cat /run/secrets/mysql_root_pass) shutdown 

mysqld_safe --bind-address=0.0.0.0 