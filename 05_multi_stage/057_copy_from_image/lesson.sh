# 057: Copying from another image
#
# COPY --from also takes the name of any image, not only a stage. Docker
# gets the image, as it would for FROM, and copies the files out of it. This
# Dockerfile borrows nginx's list of file types, without the rest of nginx.
#
# Run: ./run 57

docker build -t learn-copy-from .
docker run --rm learn-copy-from

# TRY IT: copy /usr/sbin/nginx too, and try to run it with `nginx -v`. Why
# does it fail? (Hint: lesson 055.)
