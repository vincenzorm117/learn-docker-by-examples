# Worked answers for quiz 4: Layers and the build cache
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print the history of the image learn-quiz-img, showing only the
# instruction behind each step, one per line. (Lesson 044)
history_steps() {
    docker history --format '{{.CreatedBy}}' learn-quiz-img
}

# 2. Build the Dockerfile in the current folder as learn-quiz-plain, with
# plain progress output, so that every step is printed as text. (Lesson 045)
plain_build() {
    docker build --progress=plain -t learn-quiz-plain .
}

# 3. Write a Dockerfile that copies deps.txt into /app, then "installs" the
# dependencies with this step:
#     RUN cat /app/deps.txt > /app/installed.txt && date >> /app/installed.txt
# and only then copies app.txt into /app. Changing app.txt must not make
# the install step run again. (Lessons 046 and 047)
ordered_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
COPY deps.txt /app/
RUN cat /app/deps.txt > /app/installed.txt && date >> /app/installed.txt
COPY app.txt /app/
EOF
}

# 4. Write a Dockerfile that creates a 10000000-byte file /tmp/big with
# `head -c 10000000 /dev/zero`, writes its size, from `wc -c < /tmp/big`, into
# /size.txt, and deletes /tmp/big again, without the big file being stored in
# any layer. (Lesson 048)
lean_dockerfile() {
    # All in one RUN, so no layer ever holds the big file.
    cat <<'EOF'
FROM alpine:3.25
RUN head -c 10000000 /dev/zero > /tmp/big && \
    wc -c < /tmp/big > /size.txt && \
    rm /tmp/big
EOF
}

# 5. The image learn-quiz-fresh was built from the Dockerfile in the current
# folder. Build it again under the same name, running every step again
# instead of using the cache. (Lesson 049)
fresh_build() {
    docker build --no-cache -t learn-quiz-fresh .
}

# 6. Write a Dockerfile whose single RUN step uses a heredoc to create the
# folder /app and the empty files /app/a.txt and /app/b.txt. (Lesson 050)
heredoc_run_dockerfile() {
    # The inner heredoc needs its own word, since EOF ends the outer one.
    cat <<'EOF'
FROM alpine:3.25
RUN <<SCRIPT
mkdir /app
touch /app/a.txt
touch /app/b.txt
SCRIPT
EOF
}

# 7. Write a Dockerfile that creates the file /etc/motd with COPY and a
# heredoc, holding the two lines `line one` and `line two`. Use another word
# than EOF to end it, such as TEXT: here EOF already ends the outer text.
# (Lesson 050)
heredoc_copy_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
COPY <<TEXT /etc/motd
line one
line two
TEXT
EOF
}

# 8. Write a Dockerfile whose RUN step writes the word cached into
# /cache/note.txt, where /cache is a cache mount, so that the file does not
# end up in the image. (Lesson 051)
cache_mount_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25
RUN --mount=type=cache,target=/cache echo cached > /cache/note.txt
EOF
}

# 9. Write a Dockerfile whose RUN step reads the build secret with the id
# pin, and creates the file /checked.txt holding the word ok only if the
# secret is 1234 (otherwise the step must fail). (Lesson 052)
secret_dockerfile() {
    # If the test fails, && stops there, and the step fails with it.
    cat <<'EOF'
FROM alpine:3.25
RUN --mount=type=secret,id=pin \
    test "$(cat /run/secrets/pin)" = 1234 && echo ok > /checked.txt
EOF
}

# 10. Build the Dockerfile in the current folder as learn-quiz-secret,
# passing it the build secret with the id pin, taken from the environment
# variable PIN. (Lesson 052)
build_with_secret() {
    docker build --secret id=pin,env=PIN -t learn-quiz-secret .
}

# 11. Build the Dockerfile in the current folder, writing the files of the
# result into a folder called result instead of making an image.
# (Lesson 053)
export_build() {
    docker build --output type=local,dest=result .
}
