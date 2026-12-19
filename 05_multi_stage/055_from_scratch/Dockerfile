FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
# -static puts everything the program needs into the one file.
RUN gcc -O2 -static -o hello hello.c

# scratch is an empty image: no shell, no files at all.
FROM scratch
COPY --from=build /src/hello /hello
CMD ["/hello"]
