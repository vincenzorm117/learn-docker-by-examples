# 106: The full name of an image
#
# A registry is a server that stores images, and an image's full name says
# where it lives:
#
#   docker.io/library/alpine:3.25
#   registry  namespace repository:tag
#
# docker.io is Docker Hub, the registry Docker uses when a name does not
# start with one, and library is the namespace of Docker Hub's official
# images. So alpine:3.25 is short for docker.io/library/alpine:3.25, and the
# two are the same image. Images from other registries carry the registry's
# address at the start, as in ghcr.io/someone/tool:1.0 or
# localhost:5001/learn-alpine:3.25.
#
# Run: ./run 106

docker image inspect --format '{{.Id}}' alpine:3.25
docker image inspect --format '{{.Id}}' docker.io/library/alpine:3.25
docker run --rm docker.io/library/alpine:3.25 echo the same image

# A tag that names another registry. Nothing is sent anywhere yet.
docker tag alpine:3.25 localhost:5001/learn-alpine:3.25
docker image ls localhost:5001/learn-alpine
docker image rm localhost:5001/learn-alpine:3.25

# Repository names must be lowercase.
# docker tag alpine:3.25 Learn-Alpine  # ERROR: must be lowercase

# TRY IT: which full name does nginx:1.30-alpine stand for? Check your answer
# with docker image inspect.
