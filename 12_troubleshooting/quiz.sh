# Quiz 12: Troubleshooting (lessons 115-121)
#
# Replace each todo with your own commands, then run: ./quiz 12
# Check just one challenge, such as number 3: ./quiz 12 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" and "$2" are the values the check hands to the function, where a
# challenge mentions them.
#
# Give every container you make a name that starts with learn-quiz. The
# checks remove all of those once they are done.

# 1. Print only the version of the Docker daemon (the server), such as
# 29.10.1, using docker version and --format. (Lesson 115)
server_version() {
    todo
}

# 2. The container learn-quiz-web is running. Print a line like
# "learn-quiz-web uses nginx:1.30-alpine" for it, using docker ps and
# --format. (Lesson 115)
name_and_image() {
    todo
}

# 3. Print the environment variables of the container learn-quiz-web, one
# per line, using docker inspect and {{range}}. (Lesson 115)
env_lines() {
    todo
}

# 4. Print the names of the containers, running or stopped, whose names start
# with learn-quiz- and that have the label tier=back, one per line.
# (Lesson 116)
back_tier() {
    todo
}

# 5. Print the names of the containers whose names start with learn-quiz-
# and that were made from the image nginx:1.30-alpine, one per line.
# (Lesson 116)
made_from_nginx() {
    todo
}

# 6. Print the images whose names start with learn-quiz-, as
# repository:tag, one per line, using a reference filter. (Lesson 116)
quiz_images() {
    todo
}

# 7. Print the files that the stopped container learn-quiz-changed added,
# changed or deleted, compared with its image. (Lesson 117)
changes() {
    todo
}

# 8. Print the actions (such as create or start) of the events for the
# container learn-quiz-ev, one per line, between the times "$1" and "$2"
# (seconds since 1970). The command must stop by itself. (Lesson 118)
events_between() {
    todo
}

# 9. The image learn-quiz-broken stops at once, because its entrypoint script
# fails. Print the names of the files in its /app folder, by running `ls /app`
# in place of the entrypoint. (Lesson 119)
list_app_folder() {
    todo
}

# 10. Print only the exit code of the stopped container learn-quiz-crashed,
# using docker inspect. (Lesson 119)
crash_code() {
    todo
}

# 11. Print only the TYPE column of docker system df: one kind of thing per
# line, such as Images. (Lesson 120)
usage_types() {
    todo
}

# 12. Start nginx:1.30-alpine in the background in a container named
# learn-quiz-labelled, with the label owner=quiz. (Lesson 121)
start_labelled() {
    todo
}

# 13. Remove every stopped container with the label owner=quiz in one prune
# command, without asking for confirmation. Be careful: without the filter,
# this removes every stopped container on your machine. (Lesson 121)
prune_owned() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_server_version() {
    expect "$(server_version)" "$(docker info --format '{{.ServerVersion}}')"
}

c02_name_and_image() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    expect "$(name_and_image)" "learn-quiz-web uses nginx:1.30-alpine"
}

c03_env_lines() {
    docker run -d --name learn-quiz-web -e COLOR=red nginx:1.30-alpine > /dev/null
    lines=$(env_lines)
    expect "$(printf '%s\n' "$lines" | grep -c '=')" "$(docker inspect --format '{{len .Config.Env}}' learn-quiz-web)"
    expect "$(printf '%s\n' "$lines" | grep '^COLOR=')" "COLOR=red"
}

c04_back_tier() {
    docker run -d --name learn-quiz-front --label tier=front nginx:1.30-alpine > /dev/null
    docker run -d --name learn-quiz-api --label tier=back nginx:1.30-alpine > /dev/null
    docker run --name learn-quiz-job --label tier=back alpine:3.25 true
    expect "$(back_tier | sort)" "learn-quiz-api
learn-quiz-job"
}

c05_made_from_nginx() {
    docker run -d --name learn-quiz-n1 nginx:1.30-alpine > /dev/null
    docker run --name learn-quiz-n2 nginx:1.30-alpine true
    docker run --name learn-quiz-a1 alpine:3.25 true
    expect "$(made_from_nginx | sort)" "learn-quiz-n1
learn-quiz-n2"
}

c06_quiz_images() {
    docker tag alpine:3.25 learn-quiz-one:1.0
    docker tag alpine:3.25 learn-quiz-two:latest
    expect "$(quiz_images | sort)" "learn-quiz-one:1.0
learn-quiz-two:latest"
}

c07_changes() {
    docker run --name learn-quiz-changed alpine:3.25 sh -c 'echo hi > /hello.txt; rm /etc/motd'
    output=$(changes)
    expect_contains "$output" "A /hello.txt"
    expect_contains "$output" "D /etc/motd"
}

c08_events_between() {
    start=$(date +%s)
    docker run --rm --name learn-quiz-ev alpine:3.25 true
    sleep 1
    end=$(date +%s)
    output=$(events_between "$start" "$end")
    expect_contains "$output" "start"
    expect_contains "$output" "die"
    expect "$(printf '%s\n' "$output" | grep -c learn-quiz)" "0"
}

c09_list_app_folder() {
    mkdir broken
    printf 'echo "no config" >&2\nexit 1\n' > broken/start.sh
    printf 'settings\n' > broken/config.example
    printf 'FROM alpine:3.25\nCOPY . /app/\nENTRYPOINT ["sh", "/app/start.sh"]\n' > Dockerfile
    docker build --quiet --file Dockerfile --tag learn-quiz-broken broken > /dev/null || fail "the check could not build its image"
    expect "$(list_app_folder)" "config.example
start.sh"
}

c10_crash_code() {
    docker run --name learn-quiz-crashed alpine:3.25 sh -c 'exit 42'
    expect "$(crash_code)" "42"
}

c11_usage_types() {
    expect "$(usage_types)" "Images
Containers
Local Volumes
Build Cache"
}

c12_start_labelled() {
    start_labelled > /dev/null
    expect "$(docker inspect --format '{{.State.Running}} {{index .Config.Labels "owner"}}' learn-quiz-labelled)" "true quiz"
}

c13_prune_owned() {
    docker run --name learn-quiz-p1 --label owner=quiz alpine:3.25 true
    docker run --name learn-quiz-p2 --label owner=other alpine:3.25 true
    docker run -d --name learn-quiz-p3 --label owner=quiz nginx:1.30-alpine > /dev/null
    prune_owned > /dev/null
    expect "$(docker ps -a --format '{{.Names}}' | grep '^learn-quiz-p' | sort)" "learn-quiz-p2
learn-quiz-p3"
}
