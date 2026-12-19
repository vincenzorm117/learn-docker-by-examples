# 084: One-off commands with run and exec
#
# `docker compose exec SERVICE COMMAND` runs a command in a service's
# container that is already running, like `docker exec`.
#
# `docker compose run SERVICE COMMAND` starts a new, extra container for the
# service just for that command, with the service's settings. --rm removes
# it afterwards. It is handy for tasks such as database migrations or tests.
# The tools service here has no command of its own, so it is only ever used
# this way.
#
# Run: ./run 84

docker compose up -d web
docker compose exec web nginx -v
docker compose run --rm tools cat /etc/alpine-release
docker compose ps -a
docker compose down

# docker compose exec tools ls  # ERROR: service "tools" is not running

# TRY IT: run `docker compose run --rm tools ls /` twice. Each run is a fresh
# container.
