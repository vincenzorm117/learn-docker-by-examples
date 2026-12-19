# 125: A whole application with Compose
#
# compose.yaml describes two services. proxy is nginx: it serves a page and
# passes requests for /api/ on to api, a Python service that counts visits in
# a named volume. Only proxy publishes a port. Both have health checks, and
# proxy starts only once api is healthy (lesson 091).
#
# --build builds api's image first, and --wait waits until every service is
# running and healthy. `down` removes the containers and the network but
# keeps the volume, so the count carries on; `down --volumes` removes that
# too. The logs show only the new api container's request, because the
# first two went to a container that `down` removed.
#
# Run: ./run 125

docker compose up -d --build --wait
docker compose ps --format 'table {{.Service}}\t{{.Status}}\t{{.Ports}}'
curl -s http://localhost:8080/
curl -s http://localhost:8080/api/visits
curl -s http://localhost:8080/api/visits
docker compose down

docker compose up -d --wait
curl -s http://localhost:8080/api/visits
docker compose logs api
docker compose down --volumes

# TRY IT: start the stack again, stop only the api with
# `docker compose stop api`, and fetch /api/visits. What does nginx answer
# now? Finish with `docker compose down --volumes`.
