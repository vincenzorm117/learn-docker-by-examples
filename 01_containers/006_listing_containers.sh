# 006: Listing containers
#
# `docker ps` shows the running containers, and -a adds the stopped ones.
# --filter picks some of them out, and can be given more than once. -q prints
# only their IDs. --format chooses what to print for each container, using Go
# template syntax: {{.Names}} is the name and {{.Status}} the status.
#
# Run: ./run 6

docker run -d --name learn-running nginx:1.30-alpine
docker run --name learn-exited alpine:3.25 true

docker ps --filter name=^learn-
docker ps -a --filter name=^learn-
docker ps -a --filter name=^learn- --filter status=exited --format '{{.Names}}: {{.Status}}'
docker ps -a -q --filter name=^learn-

# -f (force) stops a running container before removing it.
docker rm -f learn-running learn-exited

# TRY IT: print each container as `name (image)`, using {{.Image}}.
