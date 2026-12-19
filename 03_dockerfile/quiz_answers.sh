# Worked answers for quiz 3: Writing a Dockerfile
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Start from alpine:3.25, and make containers print: hi there
# (Lesson 028)
hi_there_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
CMD ["echo", "hi there"]
EOF
}

# 2. Start from alpine:3.25, and during the build, write the text built into
# the file /status.txt. Containers should print that file. (Lesson 029)
status_file_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
RUN echo built > /status.txt
CMD ["cat", "/status.txt"]
EOF
}

# 3. The build context holds message.txt. Copy it into the image as
# /message.txt, and make containers print it. (Lesson 030)
copy_message_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
COPY message.txt /message.txt
CMD ["cat", "/message.txt"]
EOF
}

# 4. Make /srv/site the folder that containers start in, and run `pwd` by
# default. (Lesson 031)
workdir_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
WORKDIR /srv/site
CMD ["pwd"]
EOF
}

# 5. Set the environment variable COLOR to green in the image, and make
# containers run `printenv COLOR`. (Lesson 032)
color_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
ENV COLOR=green
CMD ["printenv", "COLOR"]
EOF
}

# 6. Make containers print "home=" followed by the value of $HOME inside the
# container, such as home=/root. Use exec form, with a shell. (Lesson 033)
home_dockerfile() {
    # Without sh -c, echo would print $HOME as it is.
    cat <<'EOF'
FROM alpine:3.25
CMD ["sh", "-c", "echo home=$HOME"]
EOF
}

# 7. Make an image that greets: with no arguments, containers print
# "Hello, world", and `docker run IMAGE Ada` prints "Hello, Ada".
# (Lesson 034)
greeter_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
ENTRYPOINT ["echo", "Hello,"]
CMD ["world"]
EOF
}

# 8. The image learn-quiz-stubborn has ENTRYPOINT ["false"]. Run it so that
# it prints the contents of /etc/alpine-release instead. (Lesson 035)
run_instead() {
    docker run --rm --entrypoint cat learn-quiz-stubborn /etc/alpine-release
}

# 9. Declare a build argument SIZE, which is small unless --build-arg sets
# it, and save its value into /size.txt during the build. Containers should
# print that file. (Lesson 036)
size_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
ARG SIZE=small
RUN echo "$SIZE" > /size.txt
CMD ["cat", "/size.txt"]
EOF
}

# 10. Build the Dockerfile in the folder named in "$1", with the build
# argument GREETING set to hey, into an image named learn-quiz-greet.
# (Lesson 036)
build_with_greeting() {
    docker build --build-arg GREETING=hey -t learn-quiz-greet "$1"
}

# 11. Let a build argument BASE choose the image to start from, with
# alpine:3.25 as its default. Containers should print /etc/alpine-release.
# (Lesson 037)
base_dockerfile() {
    # The ARG goes before FROM, the only place where FROM can use it.
    cat <<'EOF'
ARG BASE=alpine:3.25
FROM ${BASE}
CMD ["cat", "/etc/alpine-release"]
EOF
}

# 12. Start from alpine:3.25 and give the image the label team=web.
# (Lesson 038)
label_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
LABEL team=web
EOF
}

# 13. Create a user named app, and make containers run as that user, running
# `id -un` by default. (Lesson 039)
app_user_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
RUN adduser -D app
USER app
CMD ["id", "-un"]
EOF
}

# 14. Write a .dockerignore (not a Dockerfile) that leaves every .tmp file
# and the folder cache out of the build context. (Lesson 040)
ignore_file() {
    # *.tmp alone would only match at the top; **/ matches in every folder.
    cat <<'EOF'
**/*.tmp
cache
EOF
}

# 15. Build the file called prod.Dockerfile in the current folder into an
# image named learn-quiz-prod. (Lesson 041)
build_prod() {
    docker build -f prod.Dockerfile -t learn-quiz-prod .
}

# 16. The build context holds run.sh, which is not runnable. Copy it to
# /usr/local/bin/run.sh so that it is runnable, and make containers run it
# by its path. (Lesson 043)
runnable_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
COPY --chmod=755 run.sh /usr/local/bin/run.sh
CMD ["/usr/local/bin/run.sh"]
EOF
}
