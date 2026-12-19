# 064: Bind mounts: using a folder from your machine
#
# A bind mount puts a folder from your own machine into the container. The
# container sees the real files, not a copy, so it always sees their latest
# version. The folder on your side must be given as a full path, which is
# why it starts with $PWD, the folder the lesson runs in.
#
# This lesson's folder holds a notes folder with two files.
#
# Run: ./run 64

docker run --rm -v "$PWD/notes:/notes" alpine:3.25 ls -l /notes
docker run --rm -v "$PWD/notes:/notes" alpine:3.25 cat /notes/todo.txt
docker run --rm -v "$PWD/notes:/notes" -w /notes alpine:3.25 wc -l todo.txt ideas.txt

# TRY IT: edit notes/todo.txt in your editor and run the lesson again. Bind
# mounts are how you let a container work on code you are still changing.
