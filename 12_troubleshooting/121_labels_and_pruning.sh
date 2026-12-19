# 121: Cleaning up safely with labels
#
# Prune commands remove in bulk: `docker container prune` removes stopped
# containers, and `docker volume prune --all` removes volumes that no
# container uses. Without a filter they remove those of every project on your
# machine. A label filter limits them to what you labelled yourself.
#
# --label adds a label when a container or volume is made. Running
# containers are never pruned.
#
# Run: ./run 121

docker run --name learn-old-1 --label learn.lesson=121 alpine:3.25 true
docker run --name learn-old-2 --label learn.lesson=121 alpine:3.25 true
docker run -d --name learn-keep --label learn.lesson=121 nginx:1.30-alpine
docker ps -a --filter label=learn.lesson=121 --format '{{.Names}}: {{.Status}}'

docker container prune --force --filter label=learn.lesson=121
docker ps -a --filter label=learn.lesson=121 --format '{{.Names}}: {{.Status}}'

docker volume create --label learn.lesson=121 learn-scratch
docker volume prune --force --all --filter label=learn.lesson=121
docker volume ls --filter label=learn.lesson=121

docker rm -f learn-keep

# TRY IT: before pruning the volume, start a container that uses it, with
# `docker run -d --name learn-user -v learn-scratch:/data nginx:1.30-alpine`.
# Does prune remove the volume now? Remove learn-user and learn-scratch after.
