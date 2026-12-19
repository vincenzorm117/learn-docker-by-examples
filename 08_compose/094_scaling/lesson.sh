# 094: Running several copies of a service
#
# --scale SERVICE=N runs N containers of one service, numbered 1, 2, 3.
# The service's name then stands for all of them: looking it up gives one
# address per container, and programs that connect to web are spread
# across the copies. Running the same command with a smaller number
# removes the extra containers.
#
# Run: ./run 94

docker compose up -d --scale web=3 web
docker compose ps --format '{{.Name}}'
docker compose run --rm client
docker compose up -d --scale web=1 web
docker compose ps --format '{{.Name}}'
docker compose down

# TRY IT: add `deploy: { replicas: 2 }` to the web service, which sets the
# number of copies in the file itself, and run `docker compose up -d web`.
