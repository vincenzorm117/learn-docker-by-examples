# 083: Running services in the background
#
# A web server runs until it is stopped, so `docker compose up` would keep
# your terminal busy. With -d, Compose starts the services in the background,
# just like `docker run -d`. The other commands work on the whole project:
#
#   docker compose ps     lists the project's containers
#   docker compose logs   shows their output
#   docker compose stop   stops them, and `start` starts them again
#   docker compose down   stops and removes them
#
# Run: ./run 83

docker compose up -d
docker compose ps
docker compose logs --tail 3
docker compose stop
docker compose ps -a
docker compose down

# TRY IT: run `docker ps` while the project is up. Compose's containers are
# ordinary containers, named project-service-number.
