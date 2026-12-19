# 096: Secrets and configs
#
# configs: and secrets: put the contents of a file into a container, at a
# path you choose. They are a tidier way to hand over settings than
# environment variables, and for passwords also a safer one: environment
# variables show up in `docker inspect`, and are passed on to every program
# the container starts. A secret appears only as a file under /run/secrets.
#
# With plain Docker Compose both are files from your machine, mounted into
# the container. Keep real secret files out of Git; this one is a stand-in.
#
# Run: ./run 96

docker compose run --rm app
docker compose run --rm app ls -l /run/secrets
docker compose down

# TRY IT: add an environment: variable holding a password to the app service,
# run `docker compose run -d app sleep 60`, and find the password with
# `docker inspect`.
