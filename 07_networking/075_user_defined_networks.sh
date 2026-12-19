# 075: Your own network: reaching containers by name
#
# `docker network create` makes a new network. Containers started on it with
# --network can reach each other by their names, because Docker runs a small
# DNS server, at 127.0.0.11, that answers with the right address. This is the
# normal way to connect containers, such as a web app and its database.
#
# Run: ./run 75

docker network create learn-net
docker network ls --filter name=^learn-

docker run -d --name learn-web --network learn-net nginx:1.30-alpine
docker run --rm --network learn-net alpine:3.25 wget -qO- http://learn-web | grep '<title>'
docker run --rm --network learn-net alpine:3.25 cat /etc/resolv.conf

docker rm -f learn-web
docker network rm learn-net

# TRY IT: run `nslookup learn-web` in a container on learn-net, to see the
# address that the name stands for.
