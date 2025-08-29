FROM debian:bullseye

RUN apt-get  update &&  apt-get install -y mariadb-server netcat && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY tools/mariadb-conf.sh /mariadb-conf.sh

RUN chmod +x /mariadb-conf.sh

ENTRYPOINT ["./mariadb-conf.sh"]