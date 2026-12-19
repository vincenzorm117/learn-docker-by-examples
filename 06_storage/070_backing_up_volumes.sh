# 070: Backing up and restoring a volume
#
# A volume's files are not directly on your disk, so to back one up, run a
# container that mounts both the volume and a folder of yours, and let it
# pack the files with tar. Restoring is the same in reverse, into a new
# volume.
#
# Run: ./run 70

docker run --rm -v learn-data:/data alpine:3.25 sh -c 'echo one > /data/a.txt; echo two > /data/b.txt'

docker run --rm -v learn-data:/data -v "$PWD:/backup" alpine:3.25 tar -czf /backup/learn-backup.tar.gz -C /data .
tar -tzf learn-backup.tar.gz

docker run --rm -v learn-restored:/data -v "$PWD:/backup" alpine:3.25 tar -xzf /backup/learn-backup.tar.gz -C /data
docker run --rm -v learn-restored:/data alpine:3.25 cat /data/a.txt /data/b.txt

rm learn-backup.tar.gz
docker volume rm learn-data learn-restored

# TRY IT: copy a volume straight into another, with one container that
# mounts both and runs `cp -a /from/. /to/`.
