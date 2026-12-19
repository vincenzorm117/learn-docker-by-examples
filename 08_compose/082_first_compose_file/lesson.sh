# 082: A first compose.yaml
#
# Typing long `docker run` commands gets tiring, and real applications need
# several containers that work together. Docker Compose writes all of that
# down in a file, compose.yaml, that lists the services: the containers
# to run, with their images, commands and settings. Open the compose.yaml
# next to this file.
#
# `docker compose up` creates and starts the containers, and shows their
# output, each line marked with the service it came from. `docker compose
# down` removes the containers again, and the network Compose made for them.
# Both read compose.yaml from the current folder.
#
# Run: ./run 82

docker compose up
docker compose down

# TRY IT: add a second service, called world, that prints something else,
# and run `docker compose up` again.
