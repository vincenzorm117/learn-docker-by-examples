# 086: Publishing ports in Compose
#
# ports: does what -p does for `docker run` (lesson 071): it makes a port of
# the container reachable on your machine. Write each entry in quotes, as
# "8080:80": unquoted, YAML can misread some numbers with a colon in them.
#
# `docker compose port` shows where a container port was published.
#
# Run: ./run 86

docker compose up -d
docker compose port web 80
sleep 1
curl -s http://localhost:8080 | head -n 4
docker compose down

# TRY IT: change the entry to "127.0.0.1:8080:80", so that only your own
# machine can connect, and check with `docker compose ps`.
