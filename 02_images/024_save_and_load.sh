# 024: Moving an image as a file: docker save and docker load
#
# `docker save` writes images, with all their layers, into one tar file, and
# `docker load` reads them back in. It is a way to move an image to a machine
# that cannot reach a registry. The file holds the layers and a small index
# of the images in it.
#
# Here the image is removed between the two steps, to show that the loaded
# copy comes back with its name.
#
# Run: ./run 24

docker tag alpine:3.25 learn-saved:v1
docker save -o learn-saved.tar learn-saved:v1
tar -tf learn-saved.tar
docker rmi learn-saved:v1
docker image ls learn-saved
docker load -i learn-saved.tar
docker image ls learn-saved

docker rmi learn-saved:v1
rm learn-saved.tar

# TRY IT: save two images into one file, by listing both names after the
# file name.
