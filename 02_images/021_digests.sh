# 021: Digests: names that never move
#
# A tag can move to a new image, but every image also has a digest: a hash of
# its contents, such as sha256:deacde40... Change one byte, and the digest
# changes, so a digest always means exactly the same image. Write it after
# an @ instead of a tag: alpine@sha256:...
#
# `docker image ls --digests` shows the digest of each image, and the
# RepoDigests setting holds the full name to use. The lesson stores that name
# in a shell variable and runs the image by it.
#
# Run: ./run 21

docker image ls --digests alpine
docker image inspect --format '{{json .RepoDigests}}' alpine:3.25

pinned=$(docker image inspect --format '{{index .RepoDigests 0}}' alpine:3.25)
docker run --rm "$pinned" cat /etc/alpine-release

# TRY IT: what changes if you replace the last character of the digest with
# another one?
