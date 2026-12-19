# An ARG before FROM can only be used in FROM lines.
ARG ALPINE_VERSION=3.25
FROM alpine:${ALPINE_VERSION}

# To use it after FROM, declare it again, without a value.
ARG ALPINE_VERSION
ARG NOTE="no note"

RUN echo "built from alpine:${ALPINE_VERSION}, note: ${NOTE}" > /build-info.txt

CMD ["sh", "-c", "cat /build-info.txt; echo \"NOTE when the container runs: '$NOTE'\""]
