FROM nginx:stable-perl

# Remove default nginx website
RUN rm -rf /usr/share/nginx/html/*

# Copy custom Nginx config
COPY default.conf /etc/nginx/conf.d/default.conf

# Copy frontend files into nginx web directory
COPY ./index.html /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
