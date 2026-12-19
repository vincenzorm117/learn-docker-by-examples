# 028: Your first Dockerfile
#
# A Dockerfile is a recipe for an image. Open the Dockerfile next to this
# lesson: it starts from alpine:3.25 and sets a default command. Lines that
# start with # are comments.
#
# `docker build` follows the recipe. -t names (tags) the new image, and the
# . at the end is the build context: the folder whose files the build can
# use, and where Docker looks for the file called Dockerfile.
#
# Run: ./run 28

docker build -t learn-first .
docker run --rm learn-first
docker image ls learn-first

# TRY IT: change the text in the Dockerfile, build again, and run it.
