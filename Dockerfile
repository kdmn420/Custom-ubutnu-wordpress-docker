FROM ubuntu

#ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /var/www/html

# Install Nginx, curl, unzip
RUN apt-get update && apt-get install -y \
    nginx \
    curl unzip \
    && rm -rf /var/lib/apt/lists/*


# Copy Nginx config
COPY default.conf /etc/nginx/sites-available/default
COPY ./wordpress/ .

RUN chown -R www-data:www-data /var/www/html

EXPOSE 80

# Run Nginx in foreground (no daemon)
CMD ["nginx", "-g", "daemon off;"]
