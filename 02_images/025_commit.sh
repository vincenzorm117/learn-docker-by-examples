# 025: Making an image from a container with docker commit
#
# Changes made inside a container stay in that container. `docker commit`
# turns a container's files into a new image, which you can then run.
# --change sets one of the image's settings at the same time, here its
# default command.
#
# This is handy for a quick experiment, but nobody can see how the image was
# made, or make it again. The next section writes images from a recipe, a
# Dockerfile, which is the usual way.
#
# Run: ./run 25

docker run --name learn-changed alpine:3.25 sh -c 'echo made by hand > /greeting.txt'
docker commit learn-changed learn-committed:v1
docker run --rm learn-committed:v1 cat /greeting.txt
docker history learn-committed:v1

docker commit --change 'CMD ["cat", "/greeting.txt"]' learn-changed learn-committed:v2
docker run --rm learn-committed:v2

docker rm learn-changed

# TRY IT: install a program in the container with `apk add figlet`, commit
# it, and run figlet from the new image.
