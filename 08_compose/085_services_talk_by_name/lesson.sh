# 085: Services reach each other by name
#
# Compose puts all the services of a project on one network of their own,
# called learn-talk_default here. On that network, each service's name is
# also a host name, so the client service can reach nginx at http://web
# without knowing its IP address. Lesson 075 shows the same thing without
# Compose.
#
# wget -q -O - fetches a page and prints it.
#
# Run: ./run 85

docker compose up -d web
docker compose run --rm client
docker compose down

# TRY IT: run `docker network ls --filter name=^learn-talk` while the project
# is up, and `docker network inspect learn-talk_default` to see who is on it.
