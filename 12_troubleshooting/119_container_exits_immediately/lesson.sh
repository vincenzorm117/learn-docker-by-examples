# 119: When a container stops at once
#
# A container started with -d that is missing from `docker ps` has usually
# stopped straight away. `docker ps -a`, its logs and its exit code tell you
# why. To look inside the image, run it again with a different program, for
# example with --entrypoint, so that the broken one does not start at all.
#
# This folder's image runs start.sh, which needs the GREETING variable.
#
# Run: ./run 119

docker build -t learn-broken .
docker run -d --name learn-broken learn-broken
docker wait learn-broken
docker ps --filter name=^learn-broken
docker ps -a --filter name=^learn-broken --format '{{.Names}}: {{.Status}}'
docker logs learn-broken
docker rm learn-broken

docker run --rm --entrypoint ls learn-broken -l /app
docker run --rm --entrypoint cat learn-broken /app/start.sh

docker run -d --name learn-broken -e GREETING=hello learn-broken
sleep 1
docker ps --filter name=^learn-broken --format '{{.Names}}: {{.Status}}'
docker logs learn-broken
docker rm -f learn-broken

# TRY IT: in your terminal, run `docker run --rm -it --entrypoint sh
# learn-broken` to get a shell inside the image and look around yourself.
