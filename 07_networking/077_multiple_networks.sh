# 077: Containers on several networks
#
# A container can be on more than one network, and `docker network connect`
# adds one to a running container. Containers on different networks cannot
# reach each other at all. That lets you put a database on a back network that
# only the app can reach, while the web server stays on a front network.
#
# Here learn-db stands in for a database, and learn-app for the app.
#
# Run: ./run 77

docker network create learn-front
docker network create learn-back
docker run -d --name learn-db --network learn-back nginx:1.30-alpine
docker run -d --name learn-app --network learn-front alpine:3.25 sleep 300

# On the front network only, the app cannot find the database.
docker exec learn-app wget -qO- http://learn-db

docker network connect learn-back learn-app
docker exec learn-app wget -qO- http://learn-db | grep '<title>'

# {{range}} goes through each network, and $name holds each one's name.
docker inspect --format '{{range $name, $network := .NetworkSettings.Networks}}{{$name}} {{end}}' learn-app

# Other containers on the front network still cannot.
docker run --rm --network learn-front alpine:3.25 wget -qO- http://learn-db

docker rm -f learn-db learn-app
docker network rm learn-front learn-back

# TRY IT: take the app off the back network again with
# `docker network disconnect learn-back learn-app`.
