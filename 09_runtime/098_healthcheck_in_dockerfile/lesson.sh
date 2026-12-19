# 098: Health checks in a Dockerfile
#
# A running container is not necessarily a working one: a server can hang,
# or fail every request. HEALTHCHECK gives Docker a command to run inside the
# container, every --interval. Exit code 0 means healthy, 1 unhealthy.
# After --retries failures in a row, the status changes from healthy to
# unhealthy. Before the first result it is "starting".
#
# Here the check asks nginx for its home page with wget. Deleting the page
# makes nginx answer with an error, and the container turns unhealthy. On
# its own Docker only reports this; Compose (lesson 091) and orchestrators
# act on it.
#
# Run: ./run 98

docker build -q -t learn-healthy .
docker run -d --name learn-healthy learn-healthy
docker inspect --format '{{.State.Health.Status}}' learn-healthy
sleep 3
docker inspect --format '{{.State.Health.Status}}' learn-healthy
docker ps --filter name=^learn-healthy --format '{{.Names}}: {{.Status}}'

docker exec learn-healthy rm /usr/share/nginx/html/index.html
sleep 5
docker inspect --format '{{.State.Health.Status}}, failed {{.State.Health.FailingStreak}} times in a row' learn-healthy
docker rm -f learn-healthy

# TRY IT: print the results of the last checks with
# `docker inspect --format '{{json .State.Health.Log}}' learn-healthy`
# before the container is removed.
