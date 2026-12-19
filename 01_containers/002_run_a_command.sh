# 002: Running a command in a container
#
# Anything after the image name is the command to run inside the container.
# alpine is a very small Linux system, and 3.25 is a tag: it picks one version
# of the image. Lesson 019 has more on tags.
#
# The command runs inside the container, so it sees the files of the image,
# not the files of your machine. /etc/alpine-release exists there, even if
# your machine has no such file.
#
# Run: ./run 2

docker run --rm alpine:3.25 echo hello from a container
docker run --rm alpine:3.25 cat /etc/alpine-release
docker run --rm alpine:3.25 ls /

# docker run --rm alpine:3.25 nosuchprogram  # ERROR: executable file not found in $PATH

# TRY IT: run `docker run --rm alpine:3.25 uname -a`. Containers use the
# kernel of the Linux machine they run on. On macOS and Windows, Docker
# Desktop runs a small Linux virtual machine for them, so even there the
# answer starts with Linux.
