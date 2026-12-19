# 008: Running a command in a running container
#
# `docker exec` runs an extra command inside a container that is already
# running, next to its main program. It is how you look inside a server
# while it works. In `ps`, the main program, nginx, has process ID 1.
#
# Run: ./run 8

docker run -d --name learn-web nginx:1.30-alpine
docker exec learn-web ls /usr/share/nginx/html
docker exec learn-web ps
docker exec learn-web sh -c 'echo "<h1>changed</h1>" > /usr/share/nginx/html/index.html'
docker exec learn-web cat /usr/share/nginx/html/index.html
docker stop learn-web

# exec needs a running container.
# docker exec learn-web ls  # ERROR: is not running

docker rm learn-web

# TRY IT: run `docker exec -it learn-web sh` in your terminal, before
# `docker stop`, to get a shell inside the running server.
