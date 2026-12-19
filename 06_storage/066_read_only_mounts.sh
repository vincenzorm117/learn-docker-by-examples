# 066: Read-only mounts
#
# Adding :ro to a mount makes it read-only inside the container. The
# container can read the files but not change them, which protects data that
# it only needs to look at. The same volume can be read-only in one container
# and writable in another.
#
# Run: ./run 66

docker run --rm -v learn-data:/data alpine:3.25 sh -c 'echo original > /data/file.txt'
docker run --rm -v learn-data:/data:ro alpine:3.25 cat /data/file.txt

# docker run --rm -v learn-data:/data:ro alpine:3.25 sh -c 'echo changed > /data/file.txt'  # ERROR: Read-only file system

docker volume rm learn-data

# TRY IT: give the lesson's own folder to a container read-only, with
# -v "$PWD:/lessons:ro", and try to delete a file in it.
