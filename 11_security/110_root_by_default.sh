# 110: Containers run as root unless told otherwise
#
# Unless an image or `docker run -u` chooses another user, the program in a
# container runs as root, user number 0. Containers keep it apart from your
# machine, but it is the same kernel's user 0 all the same: `docker top`
# shows the process running as root outside the container too. If a bug ever
# let it break out, or if you mount a folder of your machine into it, it acts
# with root's power. Running as an ordinary user is a cheap way to limit what
# a mistake or an attack can do.
#
# Many popular images, such as python and nginx, leave the user empty, which
# means root. Lesson 039 shows how an image can choose its own user.
#
# Run: ./run 110

docker run --rm alpine:3.25 id
docker run -d --name learn-sleeper alpine:3.25 sleep 300
docker top learn-sleeper
docker rm -f learn-sleeper

docker image inspect --format 'user: [{{.Config.User}}]' python:3.14-alpine

docker run --rm -u 1000:1000 alpine:3.25 id

# TRY IT: run `docker run --rm -u 1000:1000 alpine:3.25 touch /etc/test`, and
# see what an ordinary user is no longer allowed to do.
