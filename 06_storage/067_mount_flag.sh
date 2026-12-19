# 067: The longer --mount syntax
#
# --mount does the same as -v, but every part is named, which is easier to
# read: type (volume, bind or tmpfs), source, target, and options such as
# readonly. There is one real difference: for a bind mount, -v creates a
# missing folder, while --mount stops with an error, which catches typos.
#
# Run: ./run 67

docker run --rm --mount type=volume,source=learn-data,target=/data alpine:3.25 sh -c 'echo hello > /data/file.txt'
docker run --rm --mount type=volume,source=learn-data,target=/data,readonly alpine:3.25 cat /data/file.txt
docker run --rm --mount type=bind,source="$PWD",target=/lessons,readonly alpine:3.25 ls /lessons/067_mount_flag.sh

# docker run --rm --mount type=bind,source="$PWD/no-such-folder",target=/x alpine:3.25 true  # ERROR: bind source path does not exist

docker volume rm learn-data

# TRY IT: find the mounts of a container with
# `docker inspect --format '{{json .Mounts}}'` and the container's name.
