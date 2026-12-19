# 080: Networks with no way out
#
# A network made with --internal connects its containers to each other, but
# not to anything outside, such as the internet. It suits services that
# should only ever be reached by other containers, and should never send data
# out.
#
# Run: ./run 80

docker network create --internal learn-private
docker run -d --name learn-web --network learn-private nginx:1.30-alpine
docker run --rm --network learn-private alpine:3.25 wget -qO- http://learn-web | grep '<title>'

# docker run --rm --network learn-private alpine:3.25 wget -qO- http://example.com  # ERROR: bad address

docker rm -f learn-web
docker network rm learn-private

# TRY IT: run `docker network inspect --format '{{.Internal}}'` on
# learn-private and on a network made without --internal.
