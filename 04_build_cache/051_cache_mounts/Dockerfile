FROM alpine:3.25
ARG BUILD
RUN --mount=type=cache,target=/cache \
    echo "build $BUILD" >> /cache/builds.txt && \
    echo "builds so far:" && cat /cache/builds.txt
