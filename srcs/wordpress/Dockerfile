FROM debian:bookworm


RUN apt-get update && apt-get install -y php-fpm php-mysql php-xml php-gd php-curl php-mbstring unzip wget curl default-mysql-client && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/www/wordpress/

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

COPY ./tools/config_wordpress.sh /bin/config_wordpress.sh

RUN chmod +x /bin/config_wordpress.sh

RUN if [ -f /etc/php/8.2/fpm/pool.d/www.conf ]; then \
      sed -i 's|^listen = .*|listen = 0.0.0.0:9000|' /etc/php/8.2/fpm/pool.d/www.conf || true; \
    fi

    EXPOSE 9000

ENTRYPOINT ["/bin/config_wordpress.sh"]

#ENTRYPOINT ["tail", "-f", "/dev/null"]


