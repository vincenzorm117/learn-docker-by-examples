# 116: Picking things out with filters
#
# --filter takes a key and a value. Filters with different keys must all
# match, while filters with the same key match if any one of them does. Some
# useful keys for containers:
#
#   name=^learn-      names that start with learn- (a regular expression)
#   label=tier=back   containers with that label (--label adds one)
#   ancestor=IMAGE    containers made from that image
#   status=exited     created, running, paused, exited and so on
#   exited=0          stopped containers that exited with that code
#
# Images, volumes and networks have filters of their own, such as
# reference=, which matches image names with * wildcards.
#
# Run: ./run 116

docker run -d --name learn-web --label tier=front nginx:1.30-alpine
docker run -d --name learn-api --label tier=back nginx:1.30-alpine
docker run --name learn-job --label tier=back alpine:3.25 false

docker ps -a --filter name=^learn- --filter label=tier=back --format '{{.Names}}'
docker ps -a --filter name=^learn- --filter ancestor=nginx:1.30-alpine --format '{{.Names}}'
docker ps -a --filter name=^learn- --filter status=exited --format '{{.Names}}: {{.Status}}'
docker ps -a --filter name=^learn-web --filter name=^learn-job --format '{{.Names}}'
docker image ls --filter reference='nginx:*' --format '{{.Repository}}:{{.Tag}}'

docker rm -f learn-web learn-api learn-job

# TRY IT: list the learn- containers that exited with code 1, using exited=1.
