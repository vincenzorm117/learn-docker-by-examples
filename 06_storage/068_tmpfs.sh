# 068: tmpfs: files kept only in memory
#
# A tmpfs mount is a folder held in memory. It is fast, it is never written
# to disk, and it disappears when the container stops. That suits scratch
# files and anything secret that should not end up on disk.
#
# Run: ./run 68

docker run --rm --tmpfs /scratch alpine:3.25 df -h /scratch
docker run --rm --tmpfs /scratch alpine:3.25 sh -c 'echo temporary > /scratch/file.txt; cat /scratch/file.txt'

# Each container gets its own, empty tmpfs.
docker run --rm --tmpfs /scratch alpine:3.25 ls -a /scratch

# TRY IT: limit its size with --mount type=tmpfs,target=/scratch,tmpfs-size=1m
# and see what df says.
