FROM ubuntu:latest

RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx \
    && rm -rf /var/lib/apt/lists/* /etc/nginx/sites-enabled/default

COPY index.html /var/www/html/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf

RUN nginx -t
EXPOSE 80
ENTRYPOINT ["nginx", "-g", "daemon off;"]
