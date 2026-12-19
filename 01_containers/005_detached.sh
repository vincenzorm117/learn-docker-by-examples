# 005: Running in the background with -d
#
# Some programs, such as web servers, run until they are stopped. -d (detach)
# starts the container in the background and prints its ID, which leaves your
# terminal free. nginx is a web server.
#
# `docker ps` lists the containers that are running. `docker stop` asks the
# main program to shut down, and waits for it to exit.
#
# Run: ./run 5

docker run -d --name learn-web nginx:1.30-alpine
docker ps --filter name=^learn-web
docker stop learn-web
docker ps --filter name=^learn-web
docker rm learn-web

# TRY IT: before `docker stop`, add `docker ps --filter name=^learn-web
# --format '{{.Status}}'` to see how long it has been up.
