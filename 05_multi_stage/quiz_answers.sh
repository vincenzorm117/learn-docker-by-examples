# Worked answers for quiz 5: Multi-stage builds
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Write a Dockerfile with two stages. The first, named build, compiles
# hello.c into a program called hello. The second starts again from
# alpine:3.25, holds only the program, as /usr/local/bin/hello, and runs it
# by default. (Lesson 054)
two_stage_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
RUN gcc -O2 -o hello hello.c

FROM alpine:3.25
COPY --from=build /src/hello /usr/local/bin/hello
CMD ["hello"]
EOF
}

# 2. Write a Dockerfile that compiles hello.c with -static in one stage, and
# puts the program, as /hello, into an image that starts from scratch and
# runs it by default. (Lesson 055)
scratch_dockerfile() {
    # In scratch there is no shell, so CMD must use the exec form.
    cat <<'EOF'
FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
WORKDIR /src
COPY hello.c .
RUN gcc -O2 -static -o hello hello.c

FROM scratch
COPY --from=build /src/hello /hello
CMD ["/hello"]
EOF
}

# 3. The Dockerfile in the current folder has a stage named build. Build only
# that stage, as the image learn-quiz-builder. (Lesson 056)
build_stage_only() {
    docker build --target build -t learn-quiz-builder .
}

# 4. Write a Dockerfile, starting from alpine:3.25, that copies the file
# /etc/nginx/nginx.conf out of the image nginx:1.30-alpine, to /nginx.conf.
# (Lesson 057)
copy_from_image_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
COPY --from=nginx:1.30-alpine /etc/nginx/nginx.conf /nginx.conf
EOF
}

# 5. Write a Dockerfile with a stage named base, from alpine:3.25, that
# writes the word base into /base.txt, and a last stage that starts FROM
# base and writes the word app into /app.txt. (Lesson 059)
reuse_stage_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25 AS base
RUN echo base > /base.txt

FROM base
RUN echo app > /app.txt
EOF
}

# 6. Write a Dockerfile with a stage named test that copies number.txt and
# fails unless the file holds 42, and a last stage, from alpine:3.25, that
# copies number.txt to /number.txt. (Lesson 059)
test_stage_dockerfile() {
    # test exits with 1 when the two differ, which fails the RUN step.
    cat <<'EOF'
FROM alpine:3.25 AS test
COPY number.txt .
RUN test "$(cat number.txt)" = 42

FROM alpine:3.25
COPY number.txt /number.txt
EOF
}
