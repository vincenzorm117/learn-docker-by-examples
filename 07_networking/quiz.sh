# Quiz 7: Networking (lessons 071-081)
#
# Replace each todo with your own commands, then run: ./quiz 7
# Check just one challenge, such as number 3: ./quiz 7 3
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
# Give every container and network you make a name that starts with
# learn-quiz. The checks remove all of those once they are done. The checks
# use ports 8090 to 8093 on your machine, so those must be free.

# 1. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, with its port 80 published on port 8090 of your machine.
# (Lesson 071)
publish_web() {
    todo
}

# 2. Write a Dockerfile, based on python:3.14-alpine, that says the program
# listens on port 8000, and runs `python -m http.server 8000`. (Lesson 072)
expose_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 3. The container learn-quiz-web was started with -P. Print where its port
# 80 is published on your machine, as `docker port` shows it. (Lesson 072)
published_address() {
    todo
}

# 4. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, with its port 80 published on port 8091, but only for
# programs on your own machine. (Lesson 073)
publish_locally() {
    todo
}

# 5. Print the IP address that the container learn-quiz-web has on the
# default bridge network. (Lesson 074)
bridge_address() {
    todo
}

# 6. Create a network named learn-quiz-net. (Lesson 075)
create_network() {
    todo
}

# 7. The container learn-quiz-web runs nginx on the network learn-quiz-net.
# Print its home page, fetched with wget from an alpine:3.25 container on the
# same network, using the name learn-quiz-web. (Lesson 075)
fetch_by_name() {
    todo
}

# 8. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, on the network learn-quiz-net, where other containers can
# also reach it by the name api. (Lesson 076)
start_with_alias() {
    todo
}

# 9. The container learn-quiz-web is running on the default network. Connect
# it to the network learn-quiz-net as well. (Lesson 077)
connect_web() {
    todo
}

# 10. Start an alpine:3.25 container named learn-quiz-alone in the
# background, running `sleep 300`, with no network. (Lesson 078)
start_without_network() {
    todo
}

# 11. The container learn-quiz-web runs nginx. Print its home page, fetched
# with wget from http://localhost in an alpine:3.25 container that shares
# learn-quiz-web's network. (Lesson 079)
fetch_from_localhost() {
    todo
}

# 12. Create a network named learn-quiz-private, whose containers cannot
# reach anything outside it. (Lesson 080)
create_internal_network() {
    todo
}

# 13. nginx is published on port 8093 of your machine. Print its home page,
# fetched with wget in an alpine:3.25 container through the name
# host.docker.internal, in a way that also works on Linux. (Lesson 081)
fetch_from_host() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_publish_web() {
    publish_web > /dev/null
    sleep 1
    expect_contains "$(curl -s http://localhost:8090)" "Welcome to nginx"
}

c02_expose_dockerfile() {
    build_image learn-quiz-expose expose_dockerfile
    expect "$(docker image inspect --format '{{json .Config.ExposedPorts}}' learn-quiz-expose)" '{"8000/tcp":{}}'
    docker run -d --name learn-quiz-site -p 8092:8000 learn-quiz-expose > /dev/null
    sleep 2
    expect_contains "$(curl -s http://localhost:8092)" "Directory listing"
}

c03_published_address() {
    docker run -d --name learn-quiz-web -P nginx:1.30-alpine > /dev/null
    port=$(docker inspect --format '{{(index (index .NetworkSettings.Ports "80/tcp") 0).HostPort}}' learn-quiz-web)
    expect_contains "$(published_address)" ":$port"
}

c04_publish_locally() {
    publish_locally > /dev/null
    expect "$(docker port learn-quiz-web 80)" "127.0.0.1:8091"
}

c05_bridge_address() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    address=$(bridge_address)
    expect_contains "$(docker run --rm alpine:3.25 wget -qO- "http://$address")" "Welcome to nginx"
}

c06_create_network() {
    create_network > /dev/null
    expect "$(docker network inspect --format '{{.Name}} {{.Driver}}' learn-quiz-net)" "learn-quiz-net bridge"
}

c07_fetch_by_name() {
    docker network create learn-quiz-net > /dev/null
    docker run -d --name learn-quiz-web --network learn-quiz-net nginx:1.30-alpine > /dev/null
    expect_contains "$(fetch_by_name)" "Welcome to nginx"
}

c08_start_with_alias() {
    docker network create learn-quiz-net > /dev/null
    start_with_alias > /dev/null
    expect_contains "$(docker run --rm --network learn-quiz-net alpine:3.25 wget -qO- http://api)" "Welcome to nginx"
}

c09_connect_web() {
    docker network create learn-quiz-net > /dev/null
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    connect_web
    expect "$(docker inspect --format '{{range $name, $network := .NetworkSettings.Networks}}{{$name}} {{end}}' learn-quiz-web)" "bridge learn-quiz-net "
}

c10_start_without_network() {
    start_without_network > /dev/null
    expect "$(docker inspect --format '{{.HostConfig.NetworkMode}}' learn-quiz-alone)" "none"
    expect "$(docker exec learn-quiz-alone ip -4 addr | grep -c inet)" "1"
}

c11_fetch_from_localhost() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    expect_contains "$(fetch_from_localhost)" "Welcome to nginx"
}

c12_create_internal_network() {
    create_internal_network > /dev/null
    expect "$(docker network inspect --format '{{.Internal}}' learn-quiz-private)" "true"
}

c13_fetch_from_host() {
    docker run -d --name learn-quiz-web -p 8093:80 nginx:1.30-alpine > /dev/null
    sleep 1
    expect_contains "$(fetch_from_host)" "Welcome to nginx"
}
