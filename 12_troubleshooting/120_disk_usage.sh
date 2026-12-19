# 120: How much disk Docker uses
#
# Images, containers, volumes and the build cache all take disk space.
# `docker system df` sums it up for your whole machine, and the RECLAIMABLE
# column shows how much is not in use. `docker ps -s` shows the size of each
# container's own changes; the "virtual" size includes its image. The
# commands count and round sizes in slightly different ways, so treat them as
# rough guides.
#
# Run: ./run 120

docker system df
docker run --name learn-big alpine:3.25 sh -c 'head -c 20000000 /dev/zero > /big.file'
docker ps -a -s --filter name=^learn-big --format '{{.Names}}: {{.Size}}'
docker image ls --format '{{.Repository}}:{{.Tag}} is {{.Size}}' alpine
docker rm learn-big

# TRY IT: run `docker system df -v` to see the space used by each image,
# container and volume.
