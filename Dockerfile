FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
COPY criativos/ /usr/share/nginx/html/criativos/
EXPOSE 80
