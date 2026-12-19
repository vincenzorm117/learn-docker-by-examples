# 117: What a container changed
#
# `docker diff` lists the files a container has added (A), changed (C) or
# deleted (D) compared with its image. A folder shows up as changed when
# something inside it was added or removed. It is a quick way to find out
# where a program writes its files, and so what may need a volume.
#
# Run: ./run 117

docker run --name learn-changes alpine:3.25 sh -c 'echo hi > /hello.txt; rm /etc/motd; mkdir /newdir'
docker diff learn-changes
docker rm learn-changes

# Even a web server that only serves files writes a few of its own.
docker run -d --name learn-web nginx:1.30-alpine
sleep 1
docker diff learn-web
docker rm -f learn-web

# TRY IT: run `docker exec learn-web touch /tmp/new` before the second
# `docker diff`, and find the new file in the list.
