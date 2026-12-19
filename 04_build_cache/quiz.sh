# Quiz 4: Layers and the build cache (lessons 044-053)
#
# Replace each todo with your own commands, then run: ./quiz 4
# Check just one challenge, such as number 3: ./quiz 4 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. The checks run in an empty folder of their own, and put any files a
# challenge needs there first.
#
# Some challenges ask for a Dockerfile instead of commands: write its lines
# between cat <<'EOF' and EOF, in place of TODO. Base every image on
# alpine:3.25, and name every image you build learn-quiz-something; the
# checks remove all of those once they are done.

# 1. Print the history of the image learn-quiz-img, showing only the
# instruction behind each step, one per line. (Lesson 044)
history_steps() {
    todo
}

# 2. Build the Dockerfile in the current folder as learn-quiz-plain, with
# plain progress output, so that every step is printed as text. (Lesson 045)
plain_build() {
    todo
}

# 3. Write a Dockerfile that copies deps.txt into /app, then "installs" the
# dependencies with this step:
#     RUN cat /app/deps.txt > /app/installed.txt && date >> /app/installed.txt
# and only then copies app.txt into /app. Changing app.txt must not make
# the install step run again. (Lessons 046 and 047)
ordered_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 4. Write a Dockerfile that creates a 10000000-byte file /tmp/big with
# `head -c 10000000 /dev/zero`, writes its size, from `wc -c < /tmp/big`, into
# /size.txt, and deletes /tmp/big again, without the big file being stored in
# any layer. (Lesson 048)
lean_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 5. The image learn-quiz-fresh was built from the Dockerfile in the current
# folder. Build it again under the same name, running every step again
# instead of using the cache. (Lesson 049)
fresh_build() {
    todo
}

# 6. Write a Dockerfile whose single RUN step uses a heredoc to create the
# folder /app and the empty files /app/a.txt and /app/b.txt. (Lesson 050)
heredoc_run_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 7. Write a Dockerfile that creates the file /etc/motd with COPY and a
# heredoc, holding the two lines `line one` and `line two`. Use another word
# than EOF to end it, such as TEXT: here EOF already ends the outer text.
# (Lesson 050)
heredoc_copy_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 8. Write a Dockerfile whose RUN step writes the word cached into
# /cache/note.txt, where /cache is a cache mount, so that the file does not
# end up in the image. (Lesson 051)
cache_mount_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 9. Write a Dockerfile whose RUN step reads the build secret with the id
# pin, and creates the file /checked.txt holding the word ok only if the
# secret is 1234 (otherwise the step must fail). (Lesson 052)
secret_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 10. Build the Dockerfile in the current folder as learn-quiz-secret,
# passing it the build secret with the id pin, taken from the environment
# variable PIN. (Lesson 052)
build_with_secret() {
    todo
}

# 11. Build the Dockerfile in the current folder, writing the files of the
# result into a folder called result instead of making an image.
# (Lesson 053)
export_build() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_history_steps() {
    printf 'FROM alpine:3.25\nRUN touch /made\nENV MODE=quiz\n' | docker build -q -t learn-quiz-img - > /dev/null
    steps=$(history_steps)
    expect "$(printf '%s\n' "$steps" | head -n 2)" "ENV MODE=quiz
RUN /bin/sh -c touch /made # buildkit"
}

c02_plain_build() {
    printf 'FROM alpine:3.25\nRUN echo plain-step-ran\n' > Dockerfile
    output=$(plain_build 2>&1)
    expect_contains "$output" "[internal] load build definition from Dockerfile"
    expect_contains "$output" "plain-step-ran"
    docker image inspect learn-quiz-plain > /dev/null 2>&1 || fail "there is no image learn-quiz-plain"
}

c03_ordered_dockerfile() {
    printf 'curl\n' > deps.txt
    echo 'version 1' > app.txt
    build_image learn-quiz-ordered ordered_dockerfile
    first=$(docker run --rm learn-quiz-ordered cat /app/installed.txt)
    expect_contains "$first" "curl"
    sleep 1
    echo 'version 2' > app.txt
    build_image learn-quiz-ordered ordered_dockerfile
    expect "$(docker run --rm learn-quiz-ordered cat /app/app.txt)" "version 2"
    expect "$(docker run --rm learn-quiz-ordered cat /app/installed.txt)" "$first"
}

c04_lean_dockerfile() {
    build_image learn-quiz-lean lean_dockerfile
    expect "$(docker run --rm learn-quiz-lean cat /size.txt)" "10000000"
    docker run --rm learn-quiz-lean test ! -e /tmp/big || fail "/tmp/big is still in the image"
    biggest=$(docker history --no-trunc --human=false --format '{{.Size}} {{.CreatedBy}}' learn-quiz-lean |
        grep -v 'alpine-minirootfs' | sort -n | tail -n 1 | cut -d ' ' -f 1)
    [ "$biggest" -lt 1000000 ] || fail "a layer of the image holds $biggest bytes"
}

c05_fresh_build() {
    printf 'FROM alpine:3.25\nRUN date +%%s > /stamp && head -c 8 /dev/urandom | od -An -tx1 >> /stamp\n' > Dockerfile
    docker build -q -t learn-quiz-fresh . > /dev/null
    before=$(docker run --rm learn-quiz-fresh cat /stamp)
    fresh_build > /dev/null 2>&1
    after=$(docker run --rm learn-quiz-fresh cat /stamp)
    [ "$before" != "$after" ] || fail "the RUN step was taken from the cache"
}

c06_heredoc_run_dockerfile() {
    build_image learn-quiz-heredoc heredoc_run_dockerfile
    expect "$(docker run --rm learn-quiz-heredoc ls /app)" "a.txt
b.txt"
    runs=$(docker history --format '{{.CreatedBy}}' learn-quiz-heredoc | grep -c '^RUN')
    expect "$runs RUN step(s)" "1 RUN step(s)"
}

c07_heredoc_copy_dockerfile() {
    build_image learn-quiz-motd heredoc_copy_dockerfile
    expect "$(docker run --rm learn-quiz-motd cat /etc/motd)" "line one
line two"
    expect_contains "$(docker history --format '{{.CreatedBy}}' learn-quiz-motd)" "COPY <<"
}

c08_cache_mount_dockerfile() {
    build_image learn-quiz-cachemount cache_mount_dockerfile
    expect_contains "$(text_of cache_mount_dockerfile)" "type=cache"
    docker run --rm learn-quiz-cachemount test ! -e /cache/note.txt || fail "/cache/note.txt is in the image"
}

c09_secret_dockerfile() {
    text_of secret_dockerfile > Dockerfile
    PIN=1234 docker build -q --secret id=pin,env=PIN -t learn-quiz-pin . > /dev/null || fail "the build failed with the right pin"
    expect "$(docker run --rm learn-quiz-pin cat /checked.txt)" "ok"
    docker run --rm learn-quiz-pin test ! -e /run/secrets/pin || fail "the secret is in the image"
    if PIN=9999 docker build -q --no-cache --secret id=pin,env=PIN -t learn-quiz-pin-wrong . > /dev/null 2>&1; then
        fail "the build worked with the wrong pin"
    fi
}

c10_build_with_secret() {
    printf 'FROM alpine:3.25\nRUN --mount=type=secret,id=pin,required=true cp /run/secrets/pin /copied\n' > Dockerfile
    PIN=4321
    export PIN
    build_with_secret > /dev/null 2>&1
    expect "$(docker run --rm learn-quiz-secret cat /copied)" "4321"
}

c11_export_build() {
    printf 'FROM alpine:3.25\nRUN echo exported > /note.txt\n' > Dockerfile
    export_build > /dev/null 2>&1
    expect "$(cat result/note.txt)" "exported"
}
