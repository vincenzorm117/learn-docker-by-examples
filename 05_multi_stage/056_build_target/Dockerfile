FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
RUN gcc -O2 -o hello hello.c

FROM alpine:3.25 AS debug
RUN apk add --no-cache strace
COPY --from=build /src/hello /usr/local/bin/hello
CMD ["hello"]

FROM alpine:3.25 AS release
COPY --from=build /src/hello /usr/local/bin/hello
CMD ["hello"]
