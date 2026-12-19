FROM alpine:3.25
RUN adduser -D app

# Files are copied in owned by root.
COPY plain.txt /data/plain.txt

# --chown sets the owner (user:group), --chmod the permissions.
COPY --chown=app:app owned.txt /data/owned.txt
COPY --chmod=755 hello.sh /data/hello.sh

CMD ["stat", "-c", "%U:%G %a %n", "/data/plain.txt", "/data/owned.txt", "/data/hello.sh"]
