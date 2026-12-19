# 060: A container's files belong to that container
#
# Each container gets its own writable copy of the image's files. Changes
# stay in that one container: a new container from the same image starts
# from the image again, and when a container is removed, its changes are
# gone. That is why data you want to keep needs a volume, as the next
# lessons show.
#
# Run: ./run 60

docker run --name learn-writer alpine:3.25 sh -c 'echo important > /note.txt'

# A new container from the same image has no note.
docker run --rm alpine:3.25 ls /note.txt

# The first container still has it, as long as it exists.
docker cp learn-writer:/note.txt learn-note.txt
cat learn-note.txt
rm learn-note.txt

docker rm learn-writer

# TRY IT: run `docker diff learn-writer` before it is removed. It lists the
# files the container added (A) or changed (C) compared to its image.
