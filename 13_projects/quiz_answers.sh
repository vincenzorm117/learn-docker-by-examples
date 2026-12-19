# Worked answers for quiz 13: Putting it together
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Write a Dockerfile for app.py, a small web app that listens on port 8000
# and answers pong at /ping. The image must use python:3.14-alpine, run
# `python app.py` when started, run as a user other than root, and have a
# HEALTHCHECK that fetches http://localhost:8000/ping. Copy app.py from the
# build context. (Lesson 122)
app_dockerfile() {
    cat <<'EOF'
FROM python:3.14-alpine
ENV PYTHONUNBUFFERED=1
WORKDIR /app
RUN adduser -D -H app
COPY app.py .
USER app
EXPOSE 8000
HEALTHCHECK --interval=10s --timeout=3s --start-period=10s --start-interval=1s \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:8000/ping')"]
CMD ["python", "app.py"]
EOF
}

# 2. Write a Dockerfile for rev.py, a tool that reverses every line of its
# input, and capitalizes them too when given --upper. Copy rev.py from the
# build context into a python:3.14-alpine image, so that
# `docker run --rm -i IMAGE` runs it, and `docker run --rm -i IMAGE --upper`
# passes --upper on to it. (Lesson 123)
rev_dockerfile() {
    # With ENTRYPOINT, arguments after the image name are added to it. With
    # CMD instead, --upper would replace the whole command.
    cat <<'EOF'
FROM python:3.14-alpine
COPY rev.py /app/rev.py
USER nobody
ENTRYPOINT ["python", "/app/rev.py"]
EOF
}

# 3. Write a Dockerfile with two stages. The first, based on alpine:3.25,
# runs a command that writes <h1>built in stage one</h1> into a file called
# index.html. The second, based on nginx:1.30-alpine, copies that file in as
# /usr/share/nginx/html/index.html, so nginx serves it. (Lesson 124)
site_dockerfile() {
    cat <<'EOF'
FROM alpine:3.25 AS build
WORKDIR /site
RUN echo '<h1>built in stage one</h1>' > index.html

FROM nginx:1.30-alpine
COPY --from=build /site/index.html /usr/share/nginx/html/index.html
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
services:
  api:
    image: python:3.14-alpine
    command: ["python", "-m", "http.server", "8000", "--directory", "/srv"]
    volumes:
      - files:/srv
    healthcheck:
      test: ["CMD", "python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:8000/')"]
      interval: 10s
      start_period: 10s
      start_interval: 1s

  web:
    image: nginx:1.30-alpine
    ports:
      - "8090:80"
    depends_on:
      api:
        condition: service_healthy

volumes:
  files:
EOF
}
