# Quiz 10: Sharing images (lessons 106-109)
#
# Replace each todo with your own commands, then run: ./quiz 10
# Check just one challenge, such as number 3: ./quiz 10 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one.
#
# Where a challenge needs a registry, the check starts one at localhost:5001
# and removes it again afterwards, along with the images it pushed.

# 1. Print the full name, with registry and namespace, that the short name
# alpine:3.25 stands for. (Lesson 106)
full_name() {
    todo
}

# 2. The image learn-quiz-app exists. Give it a second name, so that it can
# be pushed to the registry at localhost:5001 as learn-quiz-app:1.0. (Lesson
# 106)
name_for_registry() {
    todo
}

# 3. Start a registry from registry:3 in the background, in a container named
# learn-quiz-registry, reachable on port 5001 of your machine. (Lesson 107)
start_registry() {
    todo
}

# 4. Push the image localhost:5001/learn-quiz-app:1.0 to its registry.
# (Lesson 107)
push_app() {
    todo
}

# 5. Print, as JSON, the list of tags the registry at localhost:5001 holds
# for the repository learn-quiz-app, using its HTTP API. (Lesson 108)
list_tags() {
    todo
}

# 6. The images localhost:5001/learn-quiz-app:1.0 and
# localhost:5001/learn-quiz-app:latest exist. Push both with one command.
# (Lesson 108)
push_all_tags() {
    todo
}

# 7. The image localhost:5001/learn-quiz-app:1.0 has been pushed. Print the
# name with its digest, NAME@sha256:..., that docker image inspect records
# for it. (Lesson 109)
pushed_digest() {
    todo
}

# 8. Run the image whose name with digest is in "$1". (Lesson 109)
run_by_digest() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

# A registry for the checks. It keeps its images in memory (tmpfs), so
# nothing is left behind when it is removed.
registry_for_check() {
    docker run -d --name learn-quiz-registry -p 5001:5000 \
        --mount type=tmpfs,destination=/var/lib/registry registry:3 > /dev/null
    sleep 1
}

# Removes the registry and every image named localhost:5001/learn-quiz...
remove_registry() {
    docker rm -f -v learn-quiz-registry > /dev/null 2>&1
    ids=$(docker image ls -q localhost:5001/learn-quiz-app)
    [ -z "$ids" ] || docker image rm -f $ids > /dev/null 2>&1
}

# build_app NAME [MESSAGE]: builds an image that prints MESSAGE when run.
build_app() {
    printf 'FROM alpine:3.25\nARG MESSAGE=hello\nRUN echo "$MESSAGE" > /message\nCMD ["cat", "/message"]\n' > Dockerfile
    docker build -q --build-arg MESSAGE="${2:-hello}" -t "$1" . > /dev/null
}

c01_full_name() {
    expect "$(full_name)" "docker.io/library/alpine:3.25"
}

c02_name_for_registry() {
    build_app learn-quiz-app
    name_for_registry > /dev/null
    wanted=$(docker image inspect --format '{{.Id}}' learn-quiz-app)
    got=$(docker image inspect --format '{{.Id}}' localhost:5001/learn-quiz-app:1.0 2>&1)
    remove_registry
    expect "$got" "$wanted"
}

c03_start_registry() {
    start_registry > /dev/null
    sleep 1
    output=$(curl -s http://localhost:5001/v2/_catalog)
    remove_registry
    expect "$output" '{"repositories":[]}'
}

c04_push_app() {
    registry_for_check
    build_app localhost:5001/learn-quiz-app:1.0
    push_app > /dev/null 2>&1
    output=$(curl -s http://localhost:5001/v2/learn-quiz-app/tags/list)
    remove_registry
    expect "$output" '{"name":"learn-quiz-app","tags":["1.0"]}'
}

c05_list_tags() {
    registry_for_check
    build_app localhost:5001/learn-quiz-app:2.5
    docker push -q localhost:5001/learn-quiz-app:2.5 > /dev/null
    output=$(list_tags)
    remove_registry
    expect "$output" '{"name":"learn-quiz-app","tags":["2.5"]}'
}

c06_push_all_tags() {
    registry_for_check
    build_app localhost:5001/learn-quiz-app:1.0
    docker tag localhost:5001/learn-quiz-app:1.0 localhost:5001/learn-quiz-app:latest
    push_all_tags > /dev/null 2>&1
    output=$(curl -s http://localhost:5001/v2/learn-quiz-app/tags/list)
    remove_registry
    expect "$output" '{"name":"learn-quiz-app","tags":["1.0","latest"]}'
}

c07_pushed_digest() {
    registry_for_check
    build_app localhost:5001/learn-quiz-app:1.0
    docker push -q localhost:5001/learn-quiz-app:1.0 > /dev/null
    output=$(pushed_digest)
    wanted="localhost:5001/learn-quiz-app@$(docker image inspect --format '{{.Id}}' localhost:5001/learn-quiz-app:1.0)"
    remove_registry
    expect "$output" "$wanted"
}

c08_run_by_digest() {
    registry_for_check
    build_app localhost:5001/learn-quiz-app:1.0 first
    docker push -q localhost:5001/learn-quiz-app:1.0 > /dev/null
    pinned=$(docker image inspect --format '{{index .RepoDigests 0}}' localhost:5001/learn-quiz-app:1.0)
    build_app localhost:5001/learn-quiz-app:1.0 second
    docker push -q localhost:5001/learn-quiz-app:1.0 > /dev/null
    output=$(run_by_digest "$pinned" 2> /dev/null)
    remove_registry
    expect "$output" "first"
}
