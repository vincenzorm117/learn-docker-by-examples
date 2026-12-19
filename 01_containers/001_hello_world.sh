# 001: Hello, world
#
# `docker run` starts a container: a program that runs in its own isolated
# space, with its own files, processes and network. The files come from an
# image, here one called hello-world, whose program prints a message and then
# exits. If the image is not on your machine yet, Docker downloads it first.
#
# --rm deletes the container as soon as it exits. Lesson 003 shows what
# happens without it.
#
# Run: ./run 1

docker run --rm hello-world

# TRY IT: read the message. It lists the steps Docker just took, from the
# docker command to the Docker daemon (the background service that does the
# work) to Docker Hub, where the image came from.
