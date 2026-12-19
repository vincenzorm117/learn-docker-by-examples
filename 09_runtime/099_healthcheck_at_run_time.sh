# 099: Health checks with docker run
#
# docker run can add a health check to any container, or replace the one in
# the image: --health-cmd is the command, and --health-interval and
# --health-retries work like the HEALTHCHECK options. --no-healthcheck turns
# off the image's check.
#
# This check passes once the file /tmp/ready exists. It fails at first, so
# the container becomes unhealthy, until `docker exec` creates the file.
#
# Run: ./run 99

docker run -d --name learn-ready --health-cmd 'test -f /tmp/ready' --health-interval 1s --health-retries 1 nginx:1.30-alpine
sleep 3
docker inspect --format '{{.State.Health.Status}}' learn-ready
docker exec learn-ready touch /tmp/ready
sleep 2
docker inspect --format '{{.State.Health.Status}}' learn-ready
docker rm -f learn-ready

# TRY IT: list only the healthy containers with
# `docker ps --filter health=healthy`.
