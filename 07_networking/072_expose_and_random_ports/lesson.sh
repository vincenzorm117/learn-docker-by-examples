# 072: EXPOSE, and letting Docker pick the host port
#
# EXPOSE in a Dockerfile records which ports the program listens on. It is
# documentation for whoever runs the image: by itself it publishes nothing.
# `docker run -P` (capital P) publishes every exposed port, each on a free
# port of your machine that Docker picks. `docker port` shows which.
#
# The image here serves this folder's index.html with Python's built-in web
# server, on port 8000.
#
# Run: ./run 72

docker build -t learn-expose .
docker image inspect --format '{{json .Config.ExposedPorts}}' learn-expose

docker run -d --name learn-web learn-expose
docker ps --filter name=^learn-web --format '{{.Ports}}'
docker rm -f learn-web

docker run -d --name learn-web -P learn-expose
docker ps --filter name=^learn-web --format '{{.Ports}}'
docker port learn-web
docker rm -f learn-web

# TRY IT: start it with -P again, without the docker rm, and open the port
# that `docker port` printed in your browser. -p 8000 (a container port
# only) also lets Docker pick the host port.
