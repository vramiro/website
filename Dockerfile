# Non-root nginx listening on 8080 (Scaleway Serverless Containers default port).
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html style.css /usr/share/nginx/html/
COPY img/ /usr/share/nginx/html/img/
