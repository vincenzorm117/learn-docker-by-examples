# 020: Giving an image another name with docker tag
#
# `docker tag` adds a new name to an image you already have. Nothing is
# copied: both names point at the same image, as the matching IDs show. You
# can give your own images any name you like.
#
# `docker rmi` (remove image) on one of several names only takes that name
# away. The image stays as long as it has another name.
#
# Run: ./run 20

docker tag alpine:3.25 learn-alpine:v1
docker tag alpine:3.25 learn-alpine
docker image ls learn-alpine
docker image ls alpine
docker run --rm learn-alpine:v1 cat /etc/alpine-release

docker rmi learn-alpine:v1 learn-alpine:latest
docker image ls alpine

# TRY IT: tag alpine:3.25 as learn-base:prod, run it, and then remove the
# name again.
