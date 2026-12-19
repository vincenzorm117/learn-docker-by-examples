# 063: Sharing a volume between containers
#
# Several containers can mount the same volume at the same time, and each
# sees what the others write. Here one container keeps adding lines to a
# file in the background, while others read it.
#
# Run: ./run 63

docker run -d --name learn-producer -v learn-shared:/shared alpine:3.25 sh -c 'for i in 1 2 3 4 5; do echo "line $i" >> /shared/log.txt; sleep 1; done'
sleep 2
docker run --rm -v learn-shared:/shared alpine:3.25 cat /shared/log.txt
docker wait learn-producer
docker run --rm -v learn-shared:/shared alpine:3.25 cat /shared/log.txt

docker rm learn-producer
docker volume rm learn-shared

# TRY IT: add :ro after /shared in the readers' -v, so they can only read.
# Lesson 066 explains it.
