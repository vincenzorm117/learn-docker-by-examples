# Quiz 2: Images (lessons 018-027)
#
# Replace each todo with your own commands, then run: ./quiz 2
# Check just one challenge, such as number 3: ./quiz 2 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one.
#
# Give every image and container you make a name that starts with
# learn-quiz. The checks remove all of those once they are done.

# 1. Print the tags that the repository learn-quiz-multi has on your machine,
# one per line, and nothing else. (Lesson 019)
multi_tags() {
    todo
}

# 2. Give the image alpine:3.25 the extra name learn-quiz-mine:v1.
# (Lesson 020)
tag_mine() {
    todo
}

# 3. Print the full name, with its digest, that runs exactly the image
# alpine:3.25 points at now, such as alpine@sha256:... (Lesson 021)
pinned_name() {
    todo
}

# 4. Print only what the newest step in the history of alpine:3.25 did,
# using docker history and --format. (Lesson 022)
newest_step() {
    todo
}

# 5. Print the default command of nginx:1.30-alpine as JSON, using docker
# image inspect. (Lesson 023)
nginx_command() {
    todo
}

# 6. Print the processor type (Architecture) that the image alpine:3.25 on
# your machine was built for, such as amd64 or arm64. (Lesson 023)
alpine_architecture() {
    todo
}

# 7. Save the image alpine:3.25 into a file called alpine.tar in the current
# folder. (Lesson 024)
save_alpine() {
    todo
}

# 8. Load the images stored in the file named in "$1". (Lesson 024)
load_from() {
    todo
}

# 9. The stopped container learn-quiz-box has a file /hello.txt that is not
# in its image. Make an image named learn-quiz-snapshot:v1 from it.
# (Lesson 025)
snapshot() {
    todo
}

# 10. Make an image named learn-quiz-reader:v1 from the container
# learn-quiz-box, whose default command is `cat /hello.txt`. (Lesson 025)
snapshot_with_command() {
    todo
}

# 11. Print what `uname -m` says in an alpine:3.25 container for the
# linux/amd64 platform, whatever your machine is. (Lesson 026)
amd64_machine() {
    todo
}

# 12. Remove the name learn-quiz-old:v1, without removing alpine:3.25,
# which is the same image. (Lesson 027)
remove_old_name() {
    todo
}

# 13. The container learn-quiz-user uses the image learn-quiz-used:v1.
# Remove that image with one command, without removing the container
# first. (Lesson 027)
force_remove() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_multi_tags() {
    docker tag alpine:3.25 learn-quiz-multi:one
    docker tag alpine:3.25 learn-quiz-multi:two
    expect "$(multi_tags | sort)" "one
two"
}

c02_tag_mine() {
    tag_mine > /dev/null
    expect "$(docker image inspect --format '{{.Id}}' learn-quiz-mine:v1)" "$(docker image inspect --format '{{.Id}}' alpine:3.25)"
}

c03_pinned_name() {
    name=$(pinned_name)
    expect_contains "$name" "alpine@sha256:"
    expect "$(docker run --rm "$name" cat /etc/alpine-release)" "$(docker run --rm alpine:3.25 cat /etc/alpine-release)"
}

c04_newest_step() {
    expect "$(newest_step)" 'CMD ["/bin/sh"]'
}

c05_nginx_command() {
    expect "$(nginx_command)" '["nginx","-g","daemon off;"]'
}

c06_alpine_architecture() {
    case $(docker run --rm alpine:3.25 uname -m) in
        x86_64) expect "$(alpine_architecture)" "amd64" ;;
        aarch64) expect "$(alpine_architecture)" "arm64" ;;
        *) expect_contains "amd64 arm64" "$(alpine_architecture)" ;;
    esac
}

c07_save_alpine() {
    save_alpine
    [ -f alpine.tar ] || fail "there is no file alpine.tar"
    expect_contains "$(tar -tf alpine.tar)" "manifest.json"
}

c08_load_from() {
    docker tag alpine:3.25 learn-quiz-loadme:v1
    docker save -o saved.tar learn-quiz-loadme:v1
    docker rmi learn-quiz-loadme:v1 > /dev/null
    load_from saved.tar > /dev/null
    expect "$(docker image ls --format '{{.Repository}}:{{.Tag}}' learn-quiz-loadme)" "learn-quiz-loadme:v1"
}

c09_snapshot() {
    docker run --name learn-quiz-box alpine:3.25 sh -c 'echo snapshot > /hello.txt'
    snapshot > /dev/null
    expect "$(docker run --rm learn-quiz-snapshot:v1 cat /hello.txt)" "snapshot"
}

c10_snapshot_with_command() {
    docker run --name learn-quiz-box alpine:3.25 sh -c 'echo read me > /hello.txt'
    snapshot_with_command > /dev/null
    expect "$(docker run --rm learn-quiz-reader:v1)" "read me"
}

c11_amd64_machine() {
    expect "$(amd64_machine)" "x86_64"
}

c12_remove_old_name() {
    docker tag alpine:3.25 learn-quiz-old:v1
    remove_old_name > /dev/null
    expect "$(docker image ls --format '{{.Repository}}' learn-quiz-old)" ""
    docker image inspect alpine:3.25 > /dev/null || fail "alpine:3.25 was removed too"
}

c13_force_remove() {
    docker run --name learn-quiz-box alpine:3.25 touch /new-file
    docker commit learn-quiz-box learn-quiz-used:v1 > /dev/null
    docker run --name learn-quiz-user learn-quiz-used:v1 true
    force_remove > /dev/null
    expect "$(docker image ls --format '{{.Repository}}' learn-quiz-used)" ""
}
