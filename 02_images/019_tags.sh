# 019: Tags
#
# An image's full name is repository:tag, such as alpine:3.25. The tag picks
# one version of the repository. If you leave the tag out, Docker uses
# latest, so `docker run hello-world` in lesson 001 really used
# hello-world:latest.
#
# A tag is a movable label, not a fixed version. When Alpine releases 3.25.2,
# the alpine:3.25 tag will move to it, and latest moves to each new release.
# Choosing a precise tag, as this course does, keeps your results the same
# from day to day.
#
# Run: ./run 19

docker image ls hello-world
docker run --rm alpine:3.25 cat /etc/alpine-release

# A tag that does not exist cannot be found in the registry.
# docker pull alpine:no-such-tag  # ERROR: not found

# TRY IT: look up the alpine repository on hub.docker.com, and find which
# tags currently point at the same image as alpine:3.25.
