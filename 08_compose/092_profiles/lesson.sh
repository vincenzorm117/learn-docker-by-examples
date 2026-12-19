# 092: Optional services with profiles
#
# A service with profiles: is left out unless one of its profiles is
# chosen, with --profile or the COMPOSE_PROFILES variable. Services with no
# profiles: always start. This keeps helpers, such as debugging tools or
# test data loaders, in the same file without running them every time.
#
# Commands only see the services of the profiles you give them, so `down`
# needs --profile debug as well, or it leaves debugger running.
#
# Run: ./run 92

docker compose up -d
docker compose ps --format '{{.Service}}'
docker compose --profile debug up -d
docker compose ps --format '{{.Service}}'
docker compose --profile debug down

# TRY IT: set COMPOSE_PROFILES=debug with export, and run `docker compose
# up -d` and `docker compose down` without --profile.
