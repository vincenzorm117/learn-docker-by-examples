# 038: Notes on an image with LABEL
#
# LABEL attaches key=value notes to an image, such as its version, its
# source, or the team that owns it. They change nothing about how it runs,
# but tools can read them, and filters can find images by them. A \ at the
# end of a line continues the instruction on the next line.
#
# Run: ./run 38

docker build -t learn-labels .
docker image inspect --format '{{json .Config.Labels}}' learn-labels
docker image inspect --format '{{index .Config.Labels "team"}}' learn-labels
docker image ls --filter label=team=docs

# TRY IT: run a container from the image and look for the labels in
# `docker inspect` of the container.
