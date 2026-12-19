# Quiz 5: Multi-stage builds (lessons 054-059)
#
# Replace each todo with your own commands, then run: ./quiz 5
# Check just one challenge, such as number 3: ./quiz 5 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. The checks run in an empty folder of their own, and put any files a
# challenge needs there first, such as hello.c, a C program that prints
# "hi from C".
#
# Most challenges ask for a Dockerfile: write its lines between cat <<'EOF'
# and EOF, in place of TODO. To compile C, install the compiler in
# alpine:3.25 with `apk add --no-cache gcc musl-dev`. Name every image you
# build learn-quiz-something; the checks remove all of those once they are
# done.

# 1. Write a Dockerfile with two stages. The first, named build, compiles
# hello.c into a program called hello. The second starts again from
# alpine:3.25, holds only the program, as /usr/local/bin/hello, and runs it
# by default. (Lesson 054)
two_stage_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 2. Write a Dockerfile that compiles hello.c with -static in one stage, and
# puts the program, as /hello, into an image that starts from scratch and
# runs it by default. (Lesson 055)
scratch_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 3. The Dockerfile in the current folder has a stage named build. Build only
# that stage, as the image learn-quiz-builder. (Lesson 056)
build_stage_only() {
    todo
}

# 4. Write a Dockerfile, starting from alpine:3.25, that copies the file
# /etc/nginx/nginx.conf out of the image nginx:1.30-alpine, to /nginx.conf.
# (Lesson 057)
copy_from_image_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 5. Write a Dockerfile with a stage named base, from alpine:3.25, that
# writes the word base into /base.txt, and a last stage that starts FROM
# base and writes the word app into /app.txt. (Lesson 059)
reuse_stage_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 6. Write a Dockerfile with a stage named test that copies number.txt and
# fails unless the file holds 42, and a last stage, from alpine:3.25, that
# copies number.txt to /number.txt. (Lesson 059)
test_stage_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

write_hello_c() {
    printf '#include <stdio.h>\nint main(void) { puts("hi from C"); return 0; }\n' > hello.c
}

c01_two_stage_dockerfile() {
    write_hello_c
    build_image learn-quiz-two two_stage_dockerfile
    expect "$(docker run --rm learn-quiz-two)" "hi from C"
    expect "$(docker run --rm learn-quiz-two which hello)" "/usr/local/bin/hello"
    if docker run --rm learn-quiz-two which gcc > /dev/null 2>&1; then
        fail "gcc is still in the final image"
    fi
}

c02_scratch_dockerfile() {
    write_hello_c
    build_image learn-quiz-scratch scratch_dockerfile
    expect "$(docker run --rm learn-quiz-scratch)" "hi from C"
    if docker run --rm learn-quiz-scratch ls > /dev/null 2>&1; then
        fail "the image has ls in it, so it does not start from scratch"
    fi
}

c03_build_stage_only() {
    write_hello_c
    cat > Dockerfile <<'EOF'
FROM alpine:3.25 AS build
RUN apk add --no-cache gcc musl-dev
COPY hello.c .
RUN gcc -o /hello hello.c

FROM alpine:3.25
COPY --from=build /hello /hello
EOF
    build_stage_only > /dev/null 2>&1
    expect_contains "$(docker run --rm learn-quiz-builder gcc --version)" "gcc"
}

c04_copy_from_image_dockerfile() {
    build_image learn-quiz-copied copy_from_image_dockerfile
    expect_contains "$(docker run --rm learn-quiz-copied cat /nginx.conf)" "worker_processes"
}

c05_reuse_stage_dockerfile() {
    build_image learn-quiz-reuse reuse_stage_dockerfile
    expect "$(docker run --rm learn-quiz-reuse cat /base.txt /app.txt)" "base
app"
}

c06_test_stage_dockerfile() {
    echo 42 > number.txt
    text_of test_stage_dockerfile > Dockerfile
    docker build -q --target test -t learn-quiz-tested . > /dev/null 2>&1 || fail "the test stage failed for 42"
    docker build -q -t learn-quiz-release . > /dev/null 2>&1 || fail "the last stage did not build"
    expect "$(docker run --rm learn-quiz-release cat /number.txt)" "42"
    echo 41 > number.txt
    if docker build -q --target test -t learn-quiz-tested . > /dev/null 2>&1; then
        fail "the test stage passed for 41"
    fi
}
