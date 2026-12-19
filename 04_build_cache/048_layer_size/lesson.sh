# 048: Deleting a file in a later step does not shrink the image
#
# Layers are only ever added. If one step creates a big file and a later
# step deletes it, the file is still stored in the earlier layer; the later
# layer only hides it. To keep an image small, delete temporary files in
# the same RUN that created them. `&&` joins commands into one RUN, and a
# backslash at the end of a line continues it on the next.
#
# Both images end up with the same files, but the history shows the 20MB
# file kept in one of them. In `docker image ls`, the wasteful image is that
# much bigger too.
#
# Run: ./run 48

docker build -q -f Dockerfile.wasteful -t learn-wasteful .
docker build -q -f Dockerfile.lean -t learn-lean .
docker history learn-wasteful
docker history learn-lean
docker image ls --filter reference=learn-wasteful --filter reference=learn-lean

# TRY IT: in Dockerfile.wasteful, swap the RUN that deletes the file for
# `RUN truncate -s 0 /tmp/big.bin`. Does that help?
