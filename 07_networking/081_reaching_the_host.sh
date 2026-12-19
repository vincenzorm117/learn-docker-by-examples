# 081: Reaching your own machine from a container
#
# Inside a container, localhost is the container itself. To reach a server
# on your own machine (the host), use the name host.docker.internal. Docker
# Desktop provides that name already. On Linux, add it with
# --add-host host.docker.internal:host-gateway, where Docker replaces
# host-gateway with the host's address. The option works on both.
#
# Here the server on the host is nginx, published on port 8080, so the second
# container reaches it the same way your browser would.
#
# Run: ./run 81

docker run -d --name learn-web -p 8080:80 nginx:1.30-alpine
sleep 1
curl -s http://localhost:8080 | grep '<title>'
docker run --rm --add-host host.docker.internal:host-gateway alpine:3.25 wget -qO- http://host.docker.internal:8080 | grep '<title>'
docker run --rm --add-host host.docker.internal:host-gateway alpine:3.25 grep host.docker.internal /etc/hosts
docker rm -f learn-web

# TRY IT: try http://localhost:8080 from inside the container instead, and
# read the error.
