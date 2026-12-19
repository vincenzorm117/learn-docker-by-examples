# 065: Containers can write into a bind mount
#
# A bind mount works in both directions: files the container writes appear
# in the folder on your machine.
#
# Who owns the new files depends on the setup. On Linux they belong to the
# user the container ran as, here root, so you may need sudo to change them.
# Docker Desktop on macOS and Windows makes them yours. -v would create a
# missing folder itself, but on Linux root would then own the folder too, so
# the lesson makes it first.
#
# Run: ./run 65

mkdir learn-output
docker run --rm -v "$PWD/learn-output:/out" alpine:3.25 sh -c 'echo "written by a container" > /out/result.txt'
ls learn-output
cat learn-output/result.txt
rm -r learn-output

# TRY IT: add -u "$(id -u):$(id -g)" to the docker run, so that the container
# writes as your own user and group numbers, on Linux too.
