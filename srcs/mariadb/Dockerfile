FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server mariadb-client 


COPY ./conf/conf.cnf /etc/mysql/mariadb.conf.d/.
COPY ./tools/script.sh /bin/script.sh

RUN chmod +x /bin/script.sh

ENTRYPOINT ["/bin/script.sh"]
#ENTRYPOINT ["tail", "-f", "/dev/null"]
