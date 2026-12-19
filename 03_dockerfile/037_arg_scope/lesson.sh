# 037: Where an ARG can be used
#
# An ARG before FROM can choose the base image, but is forgotten after
# FROM, unless it is declared again with a plain `ARG NAME`.
#
# ARG values exist only while the image is built. Unlike ENV, they are not
# set in the containers, so $NOTE is empty when the container runs. Their
# effects stay, though: the file that RUN wrote is in the image.
#
# Run: ./run 37

docker build --build-arg NOTE="a test build" -t learn-arg-scope .
docker run --rm learn-arg-scope

# TRY IT: build with --build-arg ALPINE_VERSION=3.24, then remove the
# second `ARG ALPINE_VERSION` line, build again, and compare build-info.txt.
