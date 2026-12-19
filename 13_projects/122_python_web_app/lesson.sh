# 122: A web app in Python
#
# This folder holds a small web app, app.py, and a Dockerfile that brings
# together much of the course: a pinned base image, a .dockerignore that lets
# only the app into the build context, a user without root's powers, a
# health check, an app that stops when asked, and output that goes straight
# to docker logs.
#
# The app listens on port 8000 inside the container, and -p makes it port
# 8080 on your machine. curl retries until the server is up.
#
# Run: ./run 122

docker build -t learn-app .
docker run -d --name learn-app -p 8080:8000 -e GREETING=Hi learn-app
curl -s --retry 10 --retry-all-errors --retry-delay 1 http://localhost:8080/
curl -s http://localhost:8080/missing
docker exec learn-app id
sleep 3
docker inspect --format '{{.State.Health.Status}}' learn-app
docker stop learn-app
docker logs learn-app
docker rm learn-app

# TRY IT: time `docker stop` with `time docker stop learn-app`. Then remove
# the signal.signal line from app.py, build again, and time it once more.
