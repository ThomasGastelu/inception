FROM debian:bookworm


RUN apt-get update && apt-get install -y nginx openssl curl

RUN rm -rf /etc/nginx/sites-enabled/* && \
    rm -rf /etc/nginx/conf.d/*

COPY ./conf/default.conf /etc/nginx/conf.d

COPY ./tool/generate_cert.sh /usr/local/bin/generate_cert.sh

RUN chmod +x /usr/local/bin/generate_cert.sh && ./usr/local/bin/generate_cert.sh

RUN mkdir -p /var/www/wordpress


CMD ["nginx", "-g", "daemon off;"]
