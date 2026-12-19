# 089: Building images with Compose
#
# A service can say how to build its image with build:, naming the folder
# to use as the build context. `docker compose build` builds it, and `up` or
# `run` build it too if the image does not exist yet. After you change the
# code, `docker compose up --build` builds it again before starting.
#
# Run: ./run 89

docker compose build
docker image ls learn-build-app
docker compose run --rm app
docker compose down

# TRY IT: change the message in app.py, and run `docker compose run --rm app`.
# Why is the old message printed? Then run `docker compose build` first.
