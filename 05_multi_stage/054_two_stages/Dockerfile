# Stage 1: everything needed to compile the program.
FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
RUN gcc -O2 -o hello hello.c

# Stage 2: only what is needed to run it.
FROM alpine:3.25
COPY --from=build /src/hello /usr/local/bin/hello
CMD ["hello"]
