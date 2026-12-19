# 093: Layering compose files
#
# Compose can merge several files: each later one adds to, or replaces,
# settings of the ones before. Without -f, Compose reads compose.yaml and
# then compose.override.yaml, if there is one; it is the usual place for
# settings you want only on your own machine. With -f, it reads exactly the
# files you name, in order.
#
# Run: ./run 93

docker compose run --rm app
docker compose -f compose.yaml run --rm app
docker compose -f compose.yaml -f compose.production.yaml run --rm app
docker compose down

# TRY IT: run `docker compose -f compose.yaml -f compose.production.yaml
# config` to see the merged result.
