# 026: Images for other kinds of processor
#
# A program is built for one kind of processor: amd64 (Intel and AMD) or
# arm64 (Apple silicon, Raspberry Pi and many servers). Most images on Docker
# Hub hold a version for each kind, and Docker picks the one that matches
# your machine. `uname -m` prints the kind: x86_64 for amd64, aarch64 for
# arm64.
#
# --platform asks for another kind. Docker Desktop can run those through an
# emulator, slowly. On Linux without Docker Desktop this needs emulation to
# be installed first, or it fails with "exec format error".
#
# Run: ./run 26

docker image inspect --format '{{.Os}}/{{.Architecture}}' alpine:3.25
docker run --rm alpine:3.25 uname -m
docker run --rm --platform linux/amd64 alpine:3.25 uname -m
docker run --rm --platform linux/arm64 alpine:3.25 uname -m

# TRY IT: if your Docker uses the containerd image store (Docker Desktop
# does), `docker image ls --tree alpine` lists the kinds alpine:3.25 has,
# and which of them you have downloaded.
