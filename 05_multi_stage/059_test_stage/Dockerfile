FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY add.c .
RUN gcc -O2 -o add add.c

# Runs the program and fails the build if the answer is wrong.
FROM build AS test
ARG EXPECTED=5
RUN test "$(./add 2 3)" = "$EXPECTED" && echo "test passed"

FROM alpine:3.25 AS release
COPY --from=build /src/add /usr/local/bin/add
ENTRYPOINT ["add"]
