# 074: The default network has no names
#
# Containers started without a --network option join the default network,
# called bridge. They can reach each other there, but only by IP address:
# the name learn-web means nothing to the second container, so its first
# request fails with "bad address". IP addresses change from run to run,
# which is why the next lesson makes a network of its own.
#
# wget is a small download program that comes with alpine. -qO- prints what
# it downloads, instead of saving it.
#
# Run: ./run 74

docker run -d --name learn-web nginx:1.30-alpine
docker run --rm alpine:3.25 wget -qO- http://learn-web

docker inspect --format '{{.NetworkSettings.Networks.bridge.IPAddress}}' learn-web
ip=$(docker inspect --format '{{.NetworkSettings.Networks.bridge.IPAddress}}' learn-web)
docker run --rm alpine:3.25 wget -qO- "http://$ip" | grep '<title>'

docker rm -f learn-web

# TRY IT: run `docker network ls` to see bridge, and the networks Docker made
# for other programs.
