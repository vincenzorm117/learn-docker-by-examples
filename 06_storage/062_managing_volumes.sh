# 062: Managing volumes
#
# `docker volume` has commands to create, list, inspect and remove volumes.
# Removing a container does not remove its volumes, so they pile up unless
# you remove them yourself. A volume that a container still uses, even a
# stopped one, cannot be removed.
#
# Mountpoint is where the files live on the machine that runs containers. On
# Docker Desktop that is inside its virtual machine, not on your own disk.
#
# Run: ./run 62

docker volume create learn-data
docker volume ls --filter name=^learn-
docker volume inspect learn-data

docker run --name learn-user -v learn-data:/data alpine:3.25 true
# docker volume rm learn-data  # ERROR: volume is in use

docker rm learn-user
docker volume rm learn-data

# TRY IT: run `docker volume ls` with no filter, to see the volumes other
# programs on your machine have made.
