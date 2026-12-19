# 109: Tags move, digests do not
#
# A tag is only a label, and pushing a new image under the same tag moves
# the label to it. Anyone who pulls 1.0 tomorrow may get something other
# than what you tested today.
#
# A digest, sha256:..., is computed from the image's contents, so it always
# names exactly one image. NAME@sha256:... pulls that image and no other.
# The RepoDigests field of docker image inspect holds the digest an image
# had in a registry, one entry for each repository the image is named in;
# here there is only one. Pinning a digest, as in
# FROM alpine:3.25@sha256:..., makes builds repeatable.
#
# Run: ./run 109

docker run -d --name learn-registry -p 5001:5000 registry:3

docker build -q --build-arg MESSAGE=first -t localhost:5001/learn-hello:1.0 .
docker push -q localhost:5001/learn-hello:1.0
first=$(docker image inspect --format '{{index .RepoDigests 0}}' localhost:5001/learn-hello:1.0)

# A different image, pushed under the same tag.
docker build -q --build-arg MESSAGE=second -t localhost:5001/learn-hello:1.0 .
docker push -q localhost:5001/learn-hello:1.0

docker image rm localhost:5001/learn-hello:1.0
docker run --rm localhost:5001/learn-hello:1.0
docker pull "$first"
docker run --rm "$first"

docker image rm "$first"
docker rm -f -v learn-registry

# TRY IT: print the digest of alpine:3.25 with
# docker image inspect --format '{{index .RepoDigests 0}}' alpine:3.25
