# 061: Keeping data in a named volume
#
# A volume is storage that Docker manages, apart from any container.
# -v learn-data:/data mounts the volume called learn-data at the folder /data
# inside the container, and creates the volume first if it does not exist.
# What a container writes there stays in the volume after the container is
# gone, so the next container can read it.
#
# Run: ./run 61

docker run --rm -v learn-data:/data alpine:3.25 sh -c 'echo "saved at $(date)" > /data/note.txt'
docker run --rm -v learn-data:/data alpine:3.25 cat /data/note.txt
docker run --rm -v learn-data:/data alpine:3.25 sh -c 'echo "and again" >> /data/note.txt'
docker run --rm -v learn-data:/data alpine:3.25 cat /data/note.txt

docker volume rm learn-data

# TRY IT: mount the same volume at /other instead of /data. The files do not
# depend on where they are mounted.
