FROM nginx:alpine

# Enable Gzip compression and prevent stale browser caching for live CI/CD updates
RUN printf 'server {\n\
    listen 80;\n\
    server_name localhost;\n\
    gzip on;\n\
    gzip_types text/plain text/css application/javascript;\n\
    location / {\n\
        root /usr/share/nginx/html;\n\
        index index.html;\n\
        add_header Cache-Control "no-store, no-cache, must-revalidate";\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q --spider http://localhost:80/ || exit 1
