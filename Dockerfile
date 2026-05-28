# nginxinc/nginx-unprivileged: runs as non-root (uid 101), listens on 8080, pid in /tmp
FROM nginxinc/nginx-unprivileged:1.31.1-alpine3.23

COPY --chown=nginx:nginx index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 8080
