# --- Front-end dependencies (Bower) and SCSS --------------------------------
FROM node:20-bookworm AS assets
WORKDIR /build
COPY docker/assets/bower.json ./
RUN npx -y bower@1.8.14 install --allow-root --config.interactive=false
COPY docker/assets/populate-shim.js bower_components/jquery.populate/jquery.populate.js
COPY assets/scss ./scss
RUN npx -y sass@1.77.8 --no-source-map scss/main.scss main.css

# --- PHP 5.6 + Apache -------------------------------------------------------
# Kohana 3.3's MySQL driver uses the mysql_* functions, removed in PHP 7.
FROM php:5.6-apache
RUN docker-php-ext-install mysql \
 && (php -m | grep -qi mbstring || docker-php-ext-install mbstring) \
 && a2enmod rewrite \
 && echo 'date.timezone = America/Montreal' > /usr/local/etc/php/conf.d/timezone.ini
COPY docker/web/apache-ecosystems.conf /etc/apache2/conf-enabled/ecosystems.conf

WORKDIR /var/www/html
COPY --chown=www-data:www-data . .
COPY template.htaccess .htaccess
COPY docker/web/config/ application/config/
COPY docker/assets/config.js assets/js/config.js
COPY --from=assets /build/bower_components bower_components
COPY --from=assets /build/main.css assets/css/main.css
RUN mkdir -p application/cache application/logs \
 && chown -R www-data:www-data application/cache application/logs
