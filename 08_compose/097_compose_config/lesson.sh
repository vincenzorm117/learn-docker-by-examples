# 097: Checking a compose file with config
#
# `docker compose config` reads the compose files, fills in the variables,
# merges the files and prints the result as Compose will use it, with the
# defaults written out. It starts nothing. It is the quickest way to see
# what a file really says, and to catch mistakes: a misspelt setting is an
# error. --services prints just the service names, and --images the images.
#
# Run: ./run 97

docker compose config
docker compose config --services
env NGINX_VERSION=1.31 docker compose config --images

# docker compose -f broken.yaml config  # ERROR: services.web.port

# TRY IT: run `docker compose -f broken.yaml config --quiet` and then
# `echo $?`. --quiet prints only errors, which suits scripts.
