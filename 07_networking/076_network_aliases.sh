# 076: More names for a container
#
# --network-alias gives a container an extra name on a network. Several
# containers can share one alias, and the name then stands for all of their
# addresses, so the requests are spread between them. Here two nginx
# containers both answer to the name web.
#
# Run: ./run 76

docker network create learn-net
docker run -d --name learn-web-1 --network learn-net --network-alias web nginx:1.30-alpine
docker run -d --name learn-web-2 --network learn-net --network-alias web nginx:1.30-alpine

docker run --rm --network learn-net alpine:3.25 wget -qO- http://web | grep '<title>'
docker run --rm --network learn-net alpine:3.25 nslookup -type=a web

docker rm -f learn-web-1 learn-web-2
docker network rm learn-net

# TRY IT: give only one container an alias such as db, and reach it by both
# of its names.
