FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
RUN gcc -O2 -static -o hello hello.c

FROM alpine:3.25 AS on-alpine
COPY --from=build /src/hello /hello
CMD ["/hello"]

FROM scratch AS on-scratch
COPY --from=build /src/hello /hello
CMD ["/hello"]
