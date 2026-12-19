# Worked answers for quiz 7: Networking
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, with its port 80 published on port 8090 of your machine.
# (Lesson 071)
publish_web() {
    docker run -d --name learn-quiz-web -p 8090:80 nginx:1.30-alpine
}

# 2. Write a Dockerfile, based on python:3.14-alpine, that says the program
# listens on port 8000, and runs `python -m http.server 8000`. (Lesson 072)
expose_dockerfile() {
    cat <<'EOF'
FROM python:3.14-alpine
EXPOSE 8000
CMD ["python", "-m", "http.server", "8000"]
EOF
}

# 3. The container learn-quiz-web was started with -P. Print where its port
# 80 is published on your machine, as `docker port` shows it. (Lesson 072)
published_address() {
    docker port learn-quiz-web 80
}

# 4. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, with its port 80 published on port 8091, but only for
# programs on your own machine. (Lesson 073)
publish_locally() {
    docker run -d --name learn-quiz-web -p 127.0.0.1:8091:80 nginx:1.30-alpine
}

# 5. Print the IP address that the container learn-quiz-web has on the
# default bridge network. (Lesson 074)
bridge_address() {
    docker inspect --format '{{.NetworkSettings.Networks.bridge.IPAddress}}' learn-quiz-web
}

# 6. Create a network named learn-quiz-net. (Lesson 075)
create_network() {
    docker network create learn-quiz-net
}

# 7. The container learn-quiz-web runs nginx on the network learn-quiz-net.
# Print its home page, fetched with wget from an alpine:3.25 container on the
# same network, using the name learn-quiz-web. (Lesson 075)
fetch_by_name() {
    docker run --rm --network learn-quiz-net alpine:3.25 wget -qO- http://learn-quiz-web
}

# 8. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web, on the network learn-quiz-net, where other containers can
# also reach it by the name api. (Lesson 076)
start_with_alias() {
    docker run -d --name learn-quiz-web --network learn-quiz-net --network-alias api nginx:1.30-alpine
}

# 9. The container learn-quiz-web is running on the default network. Connect
# it to the network learn-quiz-net as well. (Lesson 077)
connect_web() {
    docker network connect learn-quiz-net learn-quiz-web
}

# 10. Start an alpine:3.25 container named learn-quiz-alone in the
# background, running `sleep 300`, with no network. (Lesson 078)
start_without_network() {
    docker run -d --name learn-quiz-alone --network none alpine:3.25 sleep 300
}

# 11. The container learn-quiz-web runs nginx. Print its home page, fetched
# with wget from http://localhost in an alpine:3.25 container that shares
# learn-quiz-web's network. (Lesson 079)
fetch_from_localhost() {
    docker run --rm --network container:learn-quiz-web alpine:3.25 wget -qO- http://localhost
}

# 12. Create a network named learn-quiz-private, whose containers cannot
# reach anything outside it. (Lesson 080)
create_internal_network() {
    docker network create --internal learn-quiz-private
}

# 13. nginx is published on port 8093 of your machine. Print its home page,
# fetched with wget in an alpine:3.25 container through the name
# host.docker.internal, in a way that also works on Linux. (Lesson 081)
fetch_from_host() {
    docker run --rm --add-host host.docker.internal:host-gateway alpine:3.25 wget -qO- http://host.docker.internal:8093
}
