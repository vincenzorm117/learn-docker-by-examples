FROM alpine:3.25
COPY --from=nginx:1.30-alpine /etc/nginx/mime.types /etc/mime.types
CMD ["grep", "-m", "3", "text/", "/etc/mime.types"]
