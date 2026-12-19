# Quiz 3: Writing a Dockerfile (lessons 028-043)
#
# Replace each todo or TODO with your own answer, then run: ./quiz 3
# Check just one challenge, such as number 3: ./quiz 3 3
# Worked answers: quiz_answers.sh, next to this file
#
# Most challenges ask for a Dockerfile. Write its lines between
# `cat <<'EOF'` and `EOF`, in place of TODO. The check builds it in an empty
# folder of its own, into which it first puts any files the challenge
# mentions. Other challenges are shell functions, as in quiz 1: replace todo
# with the commands to run.
#
# Give every image you make a name that starts with learn-quiz. The checks
# remove all of those once they are done.

# 1. Start from alpine:3.25, and make containers print: hi there
# (Lesson 028)
hi_there_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 2. Start from alpine:3.25, and during the build, write the text built into
# the file /status.txt. Containers should print that file. (Lesson 029)
status_file_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 3. The build context holds message.txt. Copy it into the image as
# /message.txt, and make containers print it. (Lesson 030)
copy_message_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 4. Make /srv/site the folder that containers start in, and run `pwd` by
# default. (Lesson 031)
workdir_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 5. Set the environment variable COLOR to green in the image, and make
# containers run `printenv COLOR`. (Lesson 032)
color_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 6. Make containers print "home=" followed by the value of $HOME inside the
# container, such as home=/root. Use exec form, with a shell. (Lesson 033)
home_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 7. Make an image that greets: with no arguments, containers print
# "Hello, world", and `docker run IMAGE Ada` prints "Hello, Ada".
# (Lesson 034)
greeter_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 8. The image learn-quiz-stubborn has ENTRYPOINT ["false"]. Run it so that
# it prints the contents of /etc/alpine-release instead. (Lesson 035)
run_instead() {
    todo
}

# 9. Declare a build argument SIZE, which is small unless --build-arg sets
# it, and save its value into /size.txt during the build. Containers should
# print that file. (Lesson 036)
size_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 10. Build the Dockerfile in the folder named in "$1", with the build
# argument GREETING set to hey, into an image named learn-quiz-greet.
# (Lesson 036)
build_with_greeting() {
    todo
}

# 11. Let a build argument BASE choose the image to start from, with
# alpine:3.25 as its default. Containers should print /etc/alpine-release.
# (Lesson 037)
base_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 12. Start from alpine:3.25 and give the image the label team=web.
# (Lesson 038)
label_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 13. Create a user named app, and make containers run as that user, running
# `id -un` by default. (Lesson 039)
app_user_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 14. Write a .dockerignore (not a Dockerfile) that leaves every .tmp file
# and the folder cache out of the build context. (Lesson 040)
ignore_file() {
    cat <<'EOF'
TODO
EOF
}

# 15. Build the file called prod.Dockerfile in the current folder into an
# image named learn-quiz-prod. (Lesson 041)
build_prod() {
    todo
}

# 16. The build context holds run.sh, which is not runnable. Copy it to
# /usr/local/bin/run.sh so that it is runnable, and make containers run it
# by its path. (Lesson 043)
runnable_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_hi_there() {
    build_image learn-quiz-image hi_there_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "hi there"
}

c02_status_file() {
    build_image learn-quiz-image status_file_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "built"
    expect "$(docker run --rm --entrypoint cat learn-quiz-image /status.txt)" "built"
}

c03_copy_message() {
    echo "copied in" > message.txt
    build_image learn-quiz-image copy_message_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "copied in"
    expect "$(docker run --rm --entrypoint cat learn-quiz-image /message.txt)" "copied in"
}

c04_workdir() {
    build_image learn-quiz-image workdir_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "/srv/site"
}

c05_color() {
    build_image learn-quiz-image color_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "green"
    expect "$(docker run --rm -e COLOR=red learn-quiz-image)" "red"
}

c06_home() {
    build_image learn-quiz-image home_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "home=/root"
    expect "$(docker run --rm -e HOME=/elsewhere learn-quiz-image)" "home=/elsewhere"
    expect_contains "$(docker image inspect --format '{{json .Config.Cmd}}{{json .Config.Entrypoint}}' learn-quiz-image)" '"-c"'
}

c07_greeter() {
    build_image learn-quiz-image greeter_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "Hello, world"
    expect "$(docker run --rm learn-quiz-image Ada)" "Hello, Ada"
}

c08_run_instead() {
    printf 'FROM alpine:3.25\nENTRYPOINT ["false"]\n' | docker build -q -t learn-quiz-stubborn - > /dev/null
    expect "$(run_instead)" "$(docker run --rm alpine:3.25 cat /etc/alpine-release)"
}

c09_size() {
    text_of size_dockerfile > Dockerfile
    docker build -q -t learn-quiz-small . > /dev/null || fail "the image did not build"
    docker build -q --build-arg SIZE=large -t learn-quiz-large . > /dev/null || fail "the image did not build"
    expect "$(docker run --rm learn-quiz-small)" "small"
    expect "$(docker run --rm learn-quiz-large)" "large"
}

c10_build_with_greeting() {
    mkdir greeting
    printf 'FROM alpine:3.25\nARG GREETING=hello\nRUN echo "$GREETING" > /greeting.txt\nCMD ["cat", "/greeting.txt"]\n' > greeting/Dockerfile
    build_with_greeting greeting > /dev/null 2>&1
    expect "$(docker run --rm learn-quiz-greet)" "hey"
}

c11_base() {
    text_of base_dockerfile > Dockerfile
    docker build -q -t learn-quiz-default . > /dev/null || fail "the image did not build"
    docker build -q --build-arg BASE=python:3.14-alpine -t learn-quiz-python . > /dev/null || fail "the image did not build with BASE=python:3.14-alpine"
    expect "$(docker run --rm learn-quiz-default)" "$(docker run --rm alpine:3.25 cat /etc/alpine-release)"
    expect "$(docker run --rm learn-quiz-python)" "$(docker run --rm python:3.14-alpine cat /etc/alpine-release)"
}

c12_label() {
    build_image learn-quiz-image label_dockerfile
    expect "$(docker image inspect --format '{{index .Config.Labels "team"}}' learn-quiz-image)" "web"
}

c13_app_user() {
    build_image learn-quiz-image app_user_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "app"
    expect "$(docker run --rm learn-quiz-image id -u)" "$(docker run --rm learn-quiz-image sh -c 'id -u app')"
}

c14_ignore_file() {
    text_of ignore_file > .dockerignore
    mkdir cache data
    touch keep.txt scratch.tmp cache/old.txt data/new.txt data/half.tmp
    printf 'FROM alpine:3.25\nCOPY . /ctx\nCMD ["find", "/ctx", "-type", "f"]\n' > Dockerfile
    docker build -q -t learn-quiz-image . > /dev/null || fail "the image did not build"
    expect "$(docker run --rm learn-quiz-image | LC_ALL=C sort)" "/ctx/.dockerignore
/ctx/Dockerfile
/ctx/data/new.txt
/ctx/keep.txt"
}

c15_build_prod() {
    printf 'FROM alpine:3.25\nCMD ["echo", "prod"]\n' > prod.Dockerfile
    printf 'FROM alpine:3.25\nCMD ["echo", "not this one"]\n' > Dockerfile
    build_prod > /dev/null 2>&1
    expect "$(docker run --rm learn-quiz-prod)" "prod"
}

c16_runnable() {
    printf '#!/bin/sh\necho "it ran"\n' > run.sh
    chmod 644 run.sh
    build_image learn-quiz-image runnable_dockerfile
    expect "$(docker run --rm learn-quiz-image)" "it ran"
    expect "$(docker run --rm learn-quiz-image /usr/local/bin/run.sh)" "it ran"
}
