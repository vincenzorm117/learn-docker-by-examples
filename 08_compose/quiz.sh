# Quiz 8: Docker Compose (lessons 082-097)
#
# Replace each todo with your own commands, then run: ./quiz 8
# Check just one challenge, such as number 3: ./quiz 8 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. Each check runs in an empty folder of its own, and some checks put a
# compose.yaml there first, for your commands to use.
#
# Most challenges here ask for a file instead of commands: a compose.yaml, or
# another file named in the challenge. Write the file's lines between
# cat <<'EOF' and EOF, in place of TODO. The check saves what you wrote under
# the right name and runs Docker Compose on it, with the project name
# learn-quiz, so you need no name: line.

# 1. Write a compose.yaml with one service, hello, that runs the command
# `echo hello compose` in alpine:3.25. (Lesson 082)
hello_compose() {
    cat <<'EOF'
TODO
EOF
}

# 2. The folder holds a compose.yaml. Start all of its services in the
# background. (Lesson 083)
start_in_background() {
    todo
}

# 3. The project in this folder is running. Stop its containers, without
# removing them. (Lesson 083)
stop_project() {
    todo
}

# 4. The compose.yaml in this folder has a service called tools, which uses
# alpine:3.25. Run `cat /etc/alpine-release` once in a new container of that
# service, and remove the container afterwards. (Lesson 084)
release_from_tools() {
    todo
}

# 5. The web service of the project in this folder is running. Print the host
# name of its container, by running `hostname` inside it. (Lesson 084)
web_hostname() {
    todo
}

# 6. Write a compose.yaml with two services: web, running nginx:1.30-alpine,
# and client, running alpine:3.25 with the command
# `wget -q -O - http://web`. (Lesson 085)
two_services() {
    cat <<'EOF'
TODO
EOF
}

# 7. Write a compose.yaml with a service web, running nginx:1.30-alpine,
# whose port 80 is published on port 8090 of your machine. (Lesson 086)
published_web() {
    cat <<'EOF'
TODO
EOF
}

# 8. Write a compose.yaml with a service app, running alpine:3.25, that sets
# the variable COLOR to teal, and whose command is
# sh -c 'echo "$COLOR"', with the $ written so that it reaches the
# container's shell. (Lesson 087)
color_app() {
    cat <<'EOF'
TODO
EOF
}

# 9. Write a compose.yaml with a service app, running `printenv LEVEL` in
# alpine:3.25, whose variables are read from the file levels.env. (Lesson
# 087)
env_file_app() {
    cat <<'EOF'
TODO
EOF
}

# 10. Write a compose.yaml with a service app, running alpine:3.25, whose
# command is echo followed by the value of WORD from your shell, filled in by
# Compose, or the word quiet when WORD is not set. (Lesson 088)
word_app() {
    cat <<'EOF'
TODO
EOF
}

# 11. Write a compose.yaml with a service app whose image is built from the
# Dockerfile in the same folder. (Lesson 089)
built_app() {
    cat <<'EOF'
TODO
EOF
}

# 12. Write a compose.yaml with a service counter, running alpine:3.25 with
# this command:
#     sh -c 'echo visit >> /data/visits; wc -l < /data/visits'
# and with a named volume called store mounted at /data. (Lesson 090)
counter_with_volume() {
    cat <<'EOF'
TODO
EOF
}

# 13. Remove everything the project in this folder made: its containers, its
# network, and its volumes. (Lesson 090)
remove_everything() {
    todo
}

# 14. Write a compose.yaml with two services. api runs
# `python -m http.server 8000` in python:3.14-alpine, with a healthcheck that
# runs `wget -q -O /dev/null http://127.0.0.1:8000`, every second. client runs
# `wget -q -O - http://api:8000` in alpine:3.25, and starts only once api is
# healthy. (Lesson 091)
healthy_api() {
    cat <<'EOF'
TODO
EOF
}

# 15. Write a compose.yaml with a service web, running nginx:1.30-alpine, and
# a service tools, running `sleep 300` in alpine:3.25, that starts only when
# the profile extra is chosen. (Lesson 092)
extra_tools() {
    cat <<'EOF'
TODO
EOF
}

# 16. The check writes a compose.yaml whose service app prints the variable
# MODE, which it sets to base. Write a compose.override.yaml that changes MODE
# to dev. (Lesson 093)
override_file() {
    cat <<'EOF'
TODO
EOF
}

# 17. The compose.yaml in this folder has a service web. Start three copies
# of it in the background. (Lesson 094)
three_webs() {
    todo
}

# 18. Write a compose.yaml with two networks, front and back, and three
# services: web (nginx:1.30-alpine) on both networks, db (nginx:1.30-alpine)
# on back only, and visitor (alpine:3.25) on front only. (Lesson 095)
split_networks() {
    cat <<'EOF'
TODO
EOF
}

# 19. Write a compose.yaml with a service app that runs
# `cat /run/secrets/token` in alpine:3.25, and a secret called token whose
# contents come from the file token.txt. (Lesson 096)
token_secret() {
    cat <<'EOF'
TODO
EOF
}

# 20. Print only the names of the services in the compose.yaml in this
# folder, one per line. (Lesson 097)
service_names() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

# Docker Compose, on the project called learn-quiz.
compose() {
    docker compose -p learn-quiz "$@"
}

c01_hello_compose() {
    text_of hello_compose > compose.yaml
    expect "$(compose run --rm hello 2> /dev/null)" "hello compose"
    compose down > /dev/null 2>&1
}

c02_start_in_background() {
    printf 'name: learn-quiz\nservices:\n  web:\n    image: nginx:1.30-alpine\n' > compose.yaml
    start_in_background > /dev/null 2>&1
    state=$(docker inspect --format '{{.State.Status}}' learn-quiz-web-1 2>&1)
    compose down > /dev/null 2>&1
    expect "$state" "running"
}

c03_stop_project() {
    printf 'name: learn-quiz\nservices:\n  web:\n    image: nginx:1.30-alpine\n' > compose.yaml
    compose up -d > /dev/null 2>&1
    stop_project > /dev/null 2>&1
    state=$(docker inspect --format '{{.State.Status}}' learn-quiz-web-1 2>&1)
    compose down > /dev/null 2>&1
    expect "$state" "exited"
}

c04_release_from_tools() {
    printf 'name: learn-quiz\nservices:\n  tools:\n    image: alpine:3.25\n' > compose.yaml
    output=$(release_from_tools 2> /dev/null)
    left=$(docker ps -a --format '{{.Names}}' | grep '^learn-quiz-tools')
    compose down > /dev/null 2>&1
    expect_contains "$output" "3.25."
    expect "$left" ""
}

c05_web_hostname() {
    printf 'name: learn-quiz\nservices:\n  web:\n    image: nginx:1.30-alpine\n' > compose.yaml
    compose up -d > /dev/null 2>&1
    output=$(web_hostname 2> /dev/null)
    wanted=$(docker inspect --format '{{.Config.Hostname}}' learn-quiz-web-1)
    compose down > /dev/null 2>&1
    expect "$output" "$wanted"
}

c06_two_services() {
    text_of two_services > compose.yaml
    compose up -d web > /dev/null 2>&1
    output=$(compose run --rm client 2> /dev/null)
    compose down > /dev/null 2>&1
    expect_contains "$output" "Welcome to nginx!"
}

c07_published_web() {
    text_of published_web > compose.yaml
    compose up -d > /dev/null 2>&1
    sleep 1
    output=$(curl -s http://localhost:8090)
    compose down > /dev/null 2>&1
    expect_contains "$output" "Welcome to nginx!"
}

c08_color_app() {
    text_of color_app > compose.yaml
    expect "$(compose run --rm app 2> /dev/null)" "teal"
    compose down > /dev/null 2>&1
}

c09_env_file_app() {
    text_of env_file_app > compose.yaml
    echo LEVEL=7 > levels.env
    expect "$(compose run --rm app 2> /dev/null)" "7"
    compose down > /dev/null 2>&1
}

c10_word_app() {
    text_of word_app > compose.yaml
    unset WORD
    expect "$(compose run --rm app 2> /dev/null)" "quiet"
    expect "$(env WORD=loud docker compose -p learn-quiz run --rm app 2> /dev/null)" "loud"
    compose down > /dev/null 2>&1
}

c11_built_app() {
    text_of built_app > compose.yaml
    printf 'FROM alpine:3.25\nCMD ["echo", "built by compose"]\n' > Dockerfile
    compose build > /dev/null 2>&1
    expect "$(compose run --rm app 2> /dev/null)" "built by compose"
    compose down > /dev/null 2>&1
}

c12_counter_with_volume() {
    text_of counter_with_volume > compose.yaml
    first=$(compose run --rm counter 2> /dev/null)
    second=$(compose run --rm counter 2> /dev/null)
    volume=$(docker volume ls --format '{{.Name}}' | grep '^learn-quiz_store$')
    compose down -v > /dev/null 2>&1
    expect "$first $second" "1 2"
    expect "$volume" "learn-quiz_store"
}

c13_remove_everything() {
    printf 'name: learn-quiz\nservices:\n  app:\n    image: alpine:3.25\n    command: sleep 300\n    volumes: [stuff:/stuff]\nvolumes:\n  stuff:\n' > compose.yaml
    compose up -d > /dev/null 2>&1
    remove_everything > /dev/null 2>&1
    left=$(docker ps -a --format '{{.Names}}' | grep '^learn-quiz')
    left="$left$(docker volume ls --format '{{.Name}}' | grep '^learn-quiz')"
    left="$left$(docker network ls --format '{{.Name}}' | grep '^learn-quiz')"
    expect "$left" ""
}

c14_healthy_api() {
    text_of healthy_api > compose.yaml
    compose up -d client > /dev/null 2>&1
    health=$(docker inspect --format '{{.State.Health.Status}}' learn-quiz-api-1 2>&1)
    compose wait client > /dev/null 2>&1
    output=$(compose logs --no-log-prefix client 2> /dev/null)
    compose down > /dev/null 2>&1
    expect "$health" "healthy"
    expect_contains "$output" "Directory listing"
}

c15_extra_tools() {
    text_of extra_tools > compose.yaml
    compose up -d > /dev/null 2>&1
    plain=$(compose ps --format '{{.Service}}' | sort | tr '\n' ' ')
    compose --profile extra up -d > /dev/null 2>&1
    extra=$(compose ps --format '{{.Service}}' | sort | tr '\n' ' ')
    compose --profile extra down > /dev/null 2>&1
    expect "$plain" "web "
    expect "$extra" "tools web "
}

c16_override_file() {
    printf 'name: learn-quiz\nservices:\n  app:\n    image: alpine:3.25\n    command: sh -c '"'"'echo "$$MODE"'"'"'\n    environment:\n      MODE: base\n' > compose.yaml
    text_of override_file > compose.override.yaml
    expect "$(compose run --rm app 2> /dev/null)" "dev"
    compose down > /dev/null 2>&1
}

c17_three_webs() {
    printf 'name: learn-quiz\nservices:\n  web:\n    image: nginx:1.30-alpine\n' > compose.yaml
    three_webs > /dev/null 2>&1
    count=$(compose ps -q web | wc -l | tr -d ' ')
    compose down > /dev/null 2>&1
    expect "$count" "3"
}

c18_split_networks() {
    text_of split_networks > compose.yaml
    compose up -d web db > /dev/null 2>&1
    compose run --rm visitor wget -q -O /dev/null http://web > /dev/null 2>&1
    visitor_web=$?
    compose exec web wget -q -O /dev/null http://db > /dev/null 2>&1
    web_db=$?
    compose run --rm visitor wget -q -O /dev/null http://db > /dev/null 2>&1
    visitor_db=$?
    compose down > /dev/null 2>&1
    expect "visitor to web: $visitor_web" "visitor to web: 0"
    expect "web to db: $web_db" "web to db: 0"
    expect "visitor to db fails: $([ "$visitor_db" -ne 0 ] && echo yes)" "visitor to db fails: yes"
}

c19_token_secret() {
    text_of token_secret > compose.yaml
    echo abc123 > token.txt
    expect "$(compose run --rm app 2> /dev/null)" "abc123"
    compose down > /dev/null 2>&1
}

c20_service_names() {
    printf 'name: learn-quiz\nservices:\n  api:\n    image: alpine:3.25\n  db:\n    image: alpine:3.25\n  web:\n    image: alpine:3.25\n' > compose.yaml
    expect "$(service_names | sort)" "api
db
web"
}
