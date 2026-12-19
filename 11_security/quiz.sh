# Quiz 11: Security (lessons 110-114)
#
# Replace each todo with your own commands, then run: ./quiz 11
# Check just one challenge, such as number 3: ./quiz 11 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one.
#
# Some challenges ask for a file, such as a Dockerfile. Write the file's
# lines between the line cat <<'EOF' and the line EOF, in place of TODO.
#
# Give every container and image you make a name that starts with
# learn-quiz. The checks remove all of those once they are done.

# 1. Print the user number that `id -u` gives in an alpine:3.25 container
# when you choose no user. (Lesson 110)
default_user_number() {
    todo
}

# 2. Write a Dockerfile, based on alpine:3.25, whose container runs as the
# user nobody and runs `id -un`. (Lessons 039 and 110)
not_root_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 3. Start an alpine:3.25 container named learn-quiz-box in the background,
# running `sleep 300`, with every capability taken away. (Lesson 111)
start_without_capabilities() {
    todo
}

# 4. In an alpine:3.25 container with every capability taken away except
# CHOWN, run `chown nobody /tmp`, so that it works. (Lesson 111)
only_chown() {
    todo
}

# 5. Print the exit code that `docker run` gives back when an alpine:3.25
# container without the CHOWN capability runs `chown nobody /tmp`.
# (Lesson 111)
chown_without_capability() {
    todo
}

# 6. Start an alpine:3.25 container named learn-quiz-locked in the
# background, running `sleep 300`, whose own files are read-only, but which
# can write in /tmp. (Lesson 112)
start_read_only() {
    todo
}

# 7. The image learn-quiz-leaky was built with a secret in an ENV line.
# Print its environment variables from the image's settings, without
# running it. (Lesson 113)
leaky_env() {
    todo
}

# 8. The image learn-quiz-leaky was built with a secret passed as a build
# argument. Print the full history of how it was built, without shortening
# any lines. (Lesson 113)
leaky_history() {
    todo
}

# 9. Print the number of entries in /dev of a privileged alpine:3.25
# container, using `ls /dev | wc -l` inside it. (Lesson 114)
privileged_devices() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_default_user_number() {
    expect "$(default_user_number)" "0"
}

c02_not_root_dockerfile() {
    build_image learn-quiz-safe not_root_dockerfile
    expect "$(docker run --rm learn-quiz-safe)" "nobody"
}

c03_start_without_capabilities() {
    start_without_capabilities > /dev/null
    expect "$(docker exec learn-quiz-box grep CapEff /proc/self/status | cut -f 2)" "0000000000000000"
}

c04_only_chown() {
    only_chown || fail "chown did not work"
    out=$(only_chown 2>&1)
    expect "$out" ""
}

c05_chown_without_capability() {
    expect "$(chown_without_capability 2> /dev/null)" "1"
}

c06_start_read_only() {
    start_read_only > /dev/null
    expect "$(docker inspect --format '{{.HostConfig.ReadonlyRootfs}}' learn-quiz-locked)" "true"
    docker exec learn-quiz-locked touch /tmp/file || fail "cannot write in /tmp"
}

c07_leaky_env() {
    printf 'FROM alpine:3.25\nENV TOKEN=t0p-s3cret\n' | docker build --quiet --tag learn-quiz-leaky - > /dev/null 2>&1
    expect_contains "$(leaky_env)" "TOKEN=t0p-s3cret"
}

c08_leaky_history() {
    printf 'FROM alpine:3.25\nARG PIN\nRUN echo "$PIN" > /dev/null\n' | docker build --quiet --build-arg PIN=4321 --tag learn-quiz-leaky - > /dev/null 2>&1
    expect_contains "$(leaky_history)" "PIN=4321"
}

c09_privileged_devices() {
    normal=$(docker run --rm alpine:3.25 sh -c 'ls /dev | wc -l')
    count=$(privileged_devices)
    [ "$count" -gt "$normal" ] 2> /dev/null || fail "expected more than $normal entries, got: $count"
}
