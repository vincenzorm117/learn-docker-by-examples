FROM alpine:3.25

# ARG declares a value that `docker build --build-arg` can set, with a
# default for when it does not.
ARG FLAVOR=vanilla

RUN echo "built with flavor: $FLAVOR" > /flavor.txt
CMD ["cat", "/flavor.txt"]
