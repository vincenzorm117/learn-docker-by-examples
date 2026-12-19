# Quiz 13: Putting it together (lessons 122-125)
#
# Replace each TODO with your own answer, then run: ./quiz 13
# Check just one challenge, such as number 3: ./quiz 13 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge asks for a whole file. Write its lines between cat <<'EOF'
# and EOF, in place of TODO. The checks build and run what you write, so
# these take a little longer than earlier quizzes. Each challenge combines
# several earlier lessons, so look back at the project lessons and the
# lessons they mention.

# 1. Write a Dockerfile for app.py, a small web app that listens on port 8000
# and answers pong at /ping. The image must use python:3.14-alpine, run
# `python app.py` when started, run as a user other than root, and have a
# HEALTHCHECK that fetches http://localhost:8000/ping. Copy app.py from the
# build context. (Lesson 122)
app_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 2. Write a Dockerfile for rev.py, a tool that reverses every line of its
# input, and capitalizes them too when given --upper. Copy rev.py from the
# build context into a python:3.14-alpine image, so that
# `docker run --rm -i IMAGE` runs it, and `docker run --rm -i IMAGE --upper`
# passes --upper on to it. (Lesson 123)
rev_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 3. Write a Dockerfile with two stages. The first, based on alpine:3.25,
# runs a command that writes <h1>built in stage one</h1> into a file called
# index.html. The second, based on nginx:1.30-alpine, copies that file in as
# /usr/share/nginx/html/index.html, so nginx serves it. (Lesson 124)
site_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 4. Write a compose.yaml with two services:
#   api: the image python:3.14-alpine, running the command
#        python -m http.server 8000 --directory /srv
#        with a named volume called files mounted at /srv, and a health
#        check that fetches http://localhost:8000/ with Python.
#   web: the image nginx:1.30-alpine, with its port 80 published on port
#        8090 of your machine, starting only once api is healthy.
# (Lesson 125)
compose_file() {
    cat <<'EOF'
TODO
EOF
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

# Waits up to 60 seconds for a container's health check to pass.
wait_until_healthy() {
    for second in $(seq 60); do
        status=$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{else}}no health check{{end}}' "$1")
        case $status in
            healthy) return 0 ;;
            "no health check") fail "$1 has no health check" ;;
        esac
        sleep 1
    done
    fail "$1 did not become healthy within 60 seconds (status: $status)"
}

c01_app_dockerfile() {
    cat > app.py <<'EOF'
import signal, sys
from http.server import BaseHTTPRequestHandler, HTTPServer

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        body = b"pong\n" if self.path == "/ping" else b"not found\n"
        self.send_response(200 if self.path == "/ping" else 404)
        self.end_headers()
        self.wfile.write(body)

signal.signal(signal.SIGTERM, lambda signum, frame: sys.exit(0))
HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
EOF
    build_image learn-quiz-app app_dockerfile
    user=$(docker run --rm --entrypoint id learn-quiz-app -u)
    [ "$user" != 0 ] || fail "the app runs as root"
    docker run -d --name learn-quiz-app learn-quiz-app > /dev/null
    wait_until_healthy learn-quiz-app
    expect "$(docker exec learn-quiz-app python -c 'import urllib.request; print(urllib.request.urlopen("http://localhost:8000/ping").read().decode(), end="")')" "pong"
}

c02_rev_dockerfile() {
    cat > rev.py <<'EOF'
import sys
upper = "--upper" in sys.argv[1:]
for line in sys.stdin:
    line = line.rstrip("\n")[::-1]
    print(line.upper() if upper else line)
EOF
    build_image learn-quiz-rev rev_dockerfile
    expect "$(printf 'abc\nhello\n' | docker run --rm -i learn-quiz-rev)" "cba
olleh"
    expect "$(echo docker | docker run --rm -i learn-quiz-rev --upper)" "REKCOD"
}

c03_site_dockerfile() {
    build_image learn-quiz-site site_dockerfile
    expect "$(docker run --rm learn-quiz-site cat /usr/share/nginx/html/index.html)" "<h1>built in stage one</h1>"
    expect_contains "$(docker image inspect --format '{{json .Config.Cmd}}' learn-quiz-site)" "nginx"
    docker run -d --name learn-quiz-site learn-quiz-site > /dev/null
    sleep 1
    expect "$(docker exec learn-quiz-site wget -q -O - http://127.0.0.1/)" "<h1>built in stage one</h1>"
}

c04_compose_file() {
    text_of compose_file > compose.yaml
    docker compose -p learn-quiz-stack up -d --wait --wait-timeout 60 > output.txt 2>&1 || {
        cat output.txt
        docker compose -p learn-quiz-stack down -v > /dev/null 2>&1
        fail "docker compose up did not finish with every service running and healthy"
    }
    api_health=$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{end}}' learn-quiz-stack-api-1)
    port=$(docker compose -p learn-quiz-stack port web 80)
    listing=$(docker compose -p learn-quiz-stack exec -T web wget -q -O - http://api:8000/)
    volume=$(docker volume ls --format '{{.Name}}' --filter name=^learn-quiz-stack_files$)
    depends=$(docker compose -p learn-quiz-stack config --format json | grep -c service_healthy)
    docker compose -p learn-quiz-stack down -v > /dev/null 2>&1
    expect "$api_health" "healthy"
    expect_contains "$port" ":8090"
    expect_contains "$listing" "Directory listing"
    expect "$volume" "learn-quiz-stack_files"
    [ "$depends" -gt 0 ] || fail "web does not wait for api to be healthy"
}
