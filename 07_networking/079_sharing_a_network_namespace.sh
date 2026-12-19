# 079: Sharing another container's network
#
# --network container:learn-web puts a new container inside the network of
# an existing one, instead of giving it its own. The two share one network
# address and one set of ports, so the new container reaches nginx at
# localhost. Helpers that need to watch a server's traffic or answer on its
# behalf use this, and Kubernetes builds its pods the same way.
#
# Run: ./run 79

docker run -d --name learn-web nginx:1.30-alpine
docker run --rm --network container:learn-web alpine:3.25 wget -qO- http://localhost | grep '<title>'
docker run --rm --network container:learn-web alpine:3.25 ip -4 addr show eth0
docker inspect --format '{{.NetworkSettings.Networks.bridge.IPAddress}}' learn-web
docker rm -f learn-web

# TRY IT: run `netstat -tln` with --network container:learn-web to list the
# ports that nginx listens on.
