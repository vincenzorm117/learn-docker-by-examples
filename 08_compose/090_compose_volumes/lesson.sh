# 090: Volumes in Compose
#
# A top-level volumes: section declares named volumes (lesson 061), and a
# service's volumes: mounts them. Each run of the counter adds a line to a
# file on the volume, so the count goes up across containers.
#
# `docker compose down` removes the containers and the network, but keeps
# the volumes, so the data survives. `docker compose down -v` (--volumes)
# removes them as well.
#
# Run: ./run 90

docker compose run --rm counter
docker compose run --rm counter
docker compose down
docker volume ls --filter name=^learn-volumes
docker compose run --rm counter
docker compose down -v
docker volume ls --filter name=^learn-volumes

# TRY IT: mount the lesson folder instead, with - ./:/data, and look for
# visits.txt next to compose.yaml afterwards. Delete it when you are done.
