FROM  public.ecr.aws/docker/library/ubuntu:24.04@sha256:6015f66923d7afbc53558d7ccffd325d43b4e249f41a6e93eef074c9505d2233

ENV DEBIAN_FRONTEND=noninteractive
ENV HOST 0.0.0.0
ENV PORT 443

RUN apt-get update && apt install apache2 libapache2-mod-php -y

COPY app/* /var/www/html/
COPY 000-default.conf /etc/apache2/sites-available/
COPY default-ssl.conf /etc/apache2/sites-available/
COPY echoflux.crt /etc/ssl/certs/
COPY echoflux.key /etc/ssl/private/

RUN a2enmod ssl

WORKDIR /var/www/html

CMD ["apachectl", "-D", "FOREGROUND"]
