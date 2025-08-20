FROM nginx:alpine
RUN apk add --no-cache curl
COPY html/ /usr/share/nginx/html

HEALTHCHECK --interval=30s --timeout=3s --retries=3 CMD curl -fsS http://localhost/ || exit 1

