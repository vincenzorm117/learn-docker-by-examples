# Worked answers for quiz 8: Docker Compose
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Write a compose.yaml with one service, hello, that runs the command
# `echo hello compose` in alpine:3.25. (Lesson 082)
hello_compose() {
    cat <<'EOF'
services:
  hello:
    image: alpine:3.25
    command: echo hello compose
EOF
}

# 2. The folder holds a compose.yaml. Start all of its services in the
# background. (Lesson 083)
start_in_background() {
    docker compose up -d
}

# 3. The project in this folder is running. Stop its containers, without
# removing them. (Lesson 083)
stop_project() {
    docker compose stop
}

# 4. The compose.yaml in this folder has a service called tools, which uses
# alpine:3.25. Run `cat /etc/alpine-release` once in a new container of that
# service, and remove the container afterwards. (Lesson 084)
release_from_tools() {
    docker compose run --rm tools cat /etc/alpine-release
}

# 5. The web service of the project in this folder is running. Print the host
# name of its container, by running `hostname` inside it. (Lesson 084)
web_hostname() {
    docker compose exec web hostname
}

# 6. Write a compose.yaml with two services: web, running nginx:1.30-alpine,
# and client, running alpine:3.25 with the command
# `wget -q -O - http://web`. (Lesson 085)
two_services() {
    cat <<'EOF'
services:
  web:
    image: nginx:1.30-alpine
  client:
    image: alpine:3.25
    command: wget -q -O - http://web
EOF
}

# 7. Write a compose.yaml with a service web, running nginx:1.30-alpine,
# whose port 80 is published on port 8090 of your machine. (Lesson 086)
published_web() {
    cat <<'EOF'
services:
  web:
    image: nginx:1.30-alpine
    ports:
      - "8090:80"
EOF
}

# 8. Write a compose.yaml with a service app, running alpine:3.25, that sets
# the variable COLOR to teal, and whose command is
# sh -c 'echo "$COLOR"', with the $ written so that it reaches the
# container's shell. (Lesson 087)
color_app() {
    # $$ in a compose file stands for a single $.
    cat <<'EOF'
services:
  app:
    image: alpine:3.25
    command: sh -c 'echo "$$COLOR"'
    environment:
      COLOR: teal
EOF
}

# 9. Write a compose.yaml with a service app, running `printenv LEVEL` in
# alpine:3.25, whose variables are read from the file levels.env. (Lesson
# 087)
env_file_app() {
    cat <<'EOF'
services:
  app:
    image: alpine:3.25
    command: printenv LEVEL
    env_file:
      - levels.env
EOF
}

# 10. Write a compose.yaml with a service app, running alpine:3.25, whose
# command is echo followed by the value of WORD from your shell, filled in by
# Compose, or the word quiet when WORD is not set. (Lesson 088)
word_app() {
    cat <<'EOF'
services:
  app:
    image: alpine:3.25
    command: echo ${WORD:-quiet}
EOF
}

# 11. Write a compose.yaml with a service app whose image is built from the
# Dockerfile in the same folder. (Lesson 089)
built_app() {
    cat <<'EOF'
services:
  app:
    build: .
EOF
}

# 12. Write a compose.yaml with a service counter, running alpine:3.25 with
# this command:
#     sh -c 'echo visit >> /data/visits; wc -l < /data/visits'
# and with a named volume called store mounted at /data. (Lesson 090)
counter_with_volume() {
    cat <<'EOF'
services:
  counter:
    image: alpine:3.25
    command: sh -c 'echo visit >> /data/visits; wc -l < /data/visits'
    volumes:
      - store:/data

volumes:
  store:
EOF
}

# 13. Remove everything the project in this folder made: its containers, its
# network, and its volumes. (Lesson 090)
remove_everything() {
    docker compose down -v
}

# 14. Write a compose.yaml with two services. api runs
# `python -m http.server 8000` in python:3.14-alpine, with a healthcheck that
# runs `wget -q -O /dev/null http://127.0.0.1:8000`, every second. client runs
# `wget -q -O - http://api:8000` in alpine:3.25, and starts only once api is
# healthy. (Lesson 091)
healthy_api() {
    cat <<'EOF'
services:
  api:
    image: python:3.14-alpine
    command: python -m http.server 8000
    healthcheck:
      test: ["CMD", "wget", "-q", "-O", "/dev/null", "http://127.0.0.1:8000"]
      interval: 1s

  client:
    image: alpine:3.25
    command: wget -q -O - http://api:8000
    depends_on:
      api:
        condition: service_healthy
EOF
}

# 15. Write a compose.yaml with a service web, running nginx:1.30-alpine, and
# a service tools, running `sleep 300` in alpine:3.25, that starts only when
# the profile extra is chosen. (Lesson 092)
extra_tools() {
    cat <<'EOF'
services:
  web:
    image: nginx:1.30-alpine
  tools:
    image: alpine:3.25
    command: sleep 300
    profiles: [extra]
EOF
}

# 16. The check writes a compose.yaml whose service app prints the variable
# MODE, which it sets to base. Write a compose.override.yaml that changes MODE
# to dev. (Lesson 093)
override_file() {
    # Only the settings that change are needed.
    cat <<'EOF'
services:
  app:
    environment:
      MODE: dev
EOF
}

# 17. The compose.yaml in this folder has a service web. Start three copies
# of it in the background. (Lesson 094)
three_webs() {
    docker compose up -d --scale web=3
}

# 18. Write a compose.yaml with two networks, front and back, and three
# services: web (nginx:1.30-alpine) on both networks, db (nginx:1.30-alpine)
# on back only, and visitor (alpine:3.25) on front only. (Lesson 095)
split_networks() {
    cat <<'EOF'
services:
  web:
    image: nginx:1.30-alpine
    networks: [front, back]
  db:
    image: nginx:1.30-alpine
    networks: [back]
  visitor:
    image: alpine:3.25
    networks: [front]

networks:
  front:
  back:
EOF
}

# 19. Write a compose.yaml with a service app that runs
# `cat /run/secrets/token` in alpine:3.25, and a secret called token whose
# contents come from the file token.txt. (Lesson 096)
token_secret() {
    cat <<'EOF'
services:
  app:
    image: alpine:3.25
    command: cat /run/secrets/token
    secrets:
      - token

secrets:
  token:
    file: ./token.txt
EOF
}

# 20. Print only the names of the services in the compose.yaml in this
# folder, one per line. (Lesson 097)
service_names() {
    docker compose config --services
}
