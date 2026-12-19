# 018: Downloading images with docker pull
#
# An image is a packaged file system plus a few settings, such as the command
# to run. Images live in registries; the default one is Docker Hub.
# `docker run` downloads a missing image by itself, and `docker pull`
# downloads one (or checks for a newer version) without running anything.
#
# An image is made of layers, which are downloaded separately and shared
# between images, so a second image built on alpine reuses alpine's layers.
#
# `docker image ls` lists the images on your machine; give it a name to list
# only those. The columns differ a little between Docker versions: CONTENT
# SIZE is about what was downloaded, which is compressed, and DISK USAGE the
# space the image takes on your disk, unpacked layers included.
#
# Docker Hub limits how many images you may download per hour when you are
# not logged in. If a pull fails with "429 Too Many Requests", wait a while,
# or run `docker login` with a free Docker account.
#
# Run: ./run 18

docker pull alpine:3.25
docker image ls alpine

# TRY IT: run `docker image ls` with no name, to list every image on your
# machine.
