# 027: Removing images
#
# `docker rmi` removes an image when its last name is taken away. Docker
# refuses while a container, even a stopped one, still uses the image,
# because the container's files are built on it. Remove the container first,
# or force it with -f.
#
# `docker image prune` removes every image without a name, and with -a every
# image no container uses. Both act on your whole machine, not only on this
# course's images, so look at `docker image ls` before you use them.
#
# Run: ./run 27

docker run --name learn-temp alpine:3.25 touch /made-here
docker commit learn-temp learn-temp-image
docker rm learn-temp

docker run --name learn-user learn-temp-image ls /made-here

# docker rmi learn-temp-image  # ERROR: is using its referenced image

docker rm learn-user
docker rmi learn-temp-image

# docker rmi learn-temp-image  # ERROR: No such image: learn-temp-image

# TRY IT: run `docker system df` to see how much disk space images,
# containers and volumes use.
