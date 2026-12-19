# Worked answers for quiz 2: Images
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print the tags that the repository learn-quiz-multi has on your machine,
# one per line, and nothing else. (Lesson 019)
multi_tags() {
    docker image ls --format '{{.Tag}}' learn-quiz-multi
}

# 2. Give the image alpine:3.25 the extra name learn-quiz-mine:v1.
# (Lesson 020)
tag_mine() {
    docker tag alpine:3.25 learn-quiz-mine:v1
}

# 3. Print the full name, with its digest, that runs exactly the image
# alpine:3.25 points at now, such as alpine@sha256:... (Lesson 021)
pinned_name() {
    docker image inspect --format '{{index .RepoDigests 0}}' alpine:3.25
}

# 4. Print only what the newest step in the history of alpine:3.25 did,
# using docker history and --format. (Lesson 022)
newest_step() {
    # The newest step comes first.
    docker history --format '{{.CreatedBy}}' alpine:3.25 | head -n 1
}

# 5. Print the default command of nginx:1.30-alpine as JSON, using docker
# image inspect. (Lesson 023)
nginx_command() {
    docker image inspect --format '{{json .Config.Cmd}}' nginx:1.30-alpine
}

# 6. Print the processor type (Architecture) that the image alpine:3.25 on
# your machine was built for, such as amd64 or arm64. (Lesson 023)
alpine_architecture() {
    docker image inspect --format '{{.Architecture}}' alpine:3.25
}

# 7. Save the image alpine:3.25 into a file called alpine.tar in the current
# folder. (Lesson 024)
save_alpine() {
    docker save -o alpine.tar alpine:3.25
}

# 8. Load the images stored in the file named in "$1". (Lesson 024)
load_from() {
    docker load -i "$1"
}

# 9. The stopped container learn-quiz-box has a file /hello.txt that is not
# in its image. Make an image named learn-quiz-snapshot:v1 from it.
# (Lesson 025)
snapshot() {
    docker commit learn-quiz-box learn-quiz-snapshot:v1
}

# 10. Make an image named learn-quiz-reader:v1 from the container
# learn-quiz-box, whose default command is `cat /hello.txt`. (Lesson 025)
snapshot_with_command() {
    docker commit --change 'CMD ["cat", "/hello.txt"]' learn-quiz-box learn-quiz-reader:v1
}

# 11. Print what `uname -m` says in an alpine:3.25 container for the
# linux/amd64 platform, whatever your machine is. (Lesson 026)
amd64_machine() {
    docker run --rm --platform linux/amd64 alpine:3.25 uname -m
}

# 12. Remove the name learn-quiz-old:v1, without removing alpine:3.25,
# which is the same image. (Lesson 027)
remove_old_name() {
    # The image keeps its other name, so only this name goes.
    docker rmi learn-quiz-old:v1
}

# 13. The container learn-quiz-user uses the image learn-quiz-used:v1.
# Remove that image with one command, without removing the container
# first. (Lesson 027)
force_remove() {
    docker rmi -f learn-quiz-used:v1
}
