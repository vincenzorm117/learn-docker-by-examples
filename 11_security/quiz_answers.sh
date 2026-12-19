# Worked answers for quiz 11: Security
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print the user number that `id -u` gives in an alpine:3.25 container
# when you choose no user. (Lesson 110)
default_user_number() {
    docker run --rm alpine:3.25 id -u
}

# 2. Write a Dockerfile, based on alpine:3.25, whose container runs as the
# user nobody and runs `id -un`. (Lessons 039 and 110)
not_root_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
USER nobody
CMD ["id", "-un"]
EOF
}

# 3. Start an alpine:3.25 container named learn-quiz-box in the background,
# running `sleep 300`, with every capability taken away. (Lesson 111)
start_without_capabilities() {
    docker run -d --name learn-quiz-box --cap-drop ALL alpine:3.25 sleep 300
}

# 4. In an alpine:3.25 container with every capability taken away except
# CHOWN, run `chown nobody /tmp`, so that it works. (Lesson 111)
only_chown() {
    docker run --rm --cap-drop ALL --cap-add CHOWN alpine:3.25 chown nobody /tmp
}

# 5. Print the exit code that `docker run` gives back when an alpine:3.25
# container without the CHOWN capability runs `chown nobody /tmp`.
# (Lesson 111)
chown_without_capability() {
    docker run --rm --cap-drop CHOWN alpine:3.25 chown nobody /tmp
    echo $?
}

# 6. Start an alpine:3.25 container named learn-quiz-locked in the
# background, running `sleep 300`, whose own files are read-only, but which
# can write in /tmp. (Lesson 112)
start_read_only() {
    docker run -d --name learn-quiz-locked --read-only --tmpfs /tmp alpine:3.25 sleep 300
}

# 7. The image learn-quiz-leaky was built with a secret in an ENV line.
# Print its environment variables from the image's settings, without
# running it. (Lesson 113)
leaky_env() {
    docker image inspect --format '{{.Config.Env}}' learn-quiz-leaky
}

# 8. The image learn-quiz-leaky was built with a secret passed as a build
# argument. Print the full history of how it was built, without shortening
# any lines. (Lesson 113)
leaky_history() {
    docker history --no-trunc learn-quiz-leaky
}

# 9. Print the number of entries in /dev of a privileged alpine:3.25
# container, using `ls /dev | wc -l` inside it. (Lesson 114)
privileged_devices() {
    docker run --rm --privileged alpine:3.25 sh -c 'ls /dev | wc -l'
}
