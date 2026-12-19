# 016: Copying files in and out
#
# `docker cp` copies files between your machine and a container, in either
# direction. The container's side is written as name:path. It works with
# stopped containers too.
#
# Run: ./run 16

docker run -d --name learn-web nginx:1.30-alpine

docker cp learn-web:/etc/nginx/nginx.conf learn-nginx.conf
head -n 3 learn-nginx.conf

docker cp 016_copying_files.sh learn-web:/tmp/lesson.sh
docker exec learn-web head -n 1 /tmp/lesson.sh

rm learn-nginx.conf
docker rm -f learn-web

# TRY IT: copy a whole folder, such as /etc/nginx, out of the container.
