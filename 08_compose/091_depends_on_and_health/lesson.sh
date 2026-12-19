# 091: Waiting for a service with depends_on
#
# depends_on makes Compose start one service before another. On its own it
# only waits for the container to start, not for the program inside to be
# ready. A healthcheck (lesson 098 has more) gives Compose a command that
# says whether the service works, and condition: service_healthy makes the
# client wait until it does.
#
# Here the api takes about three seconds to start serving. `docker compose
# up -d client` starts api first, waits until it is healthy, then starts
# client, whose fetch works. `docker compose wait` waits for client to
# finish, and reports its exit code: 0, success.
#
# Run: ./run 91

docker compose up -d client
docker compose wait client
docker compose ps -a --format '{{.Service}}: {{.Status}}'
docker compose down

# TRY IT: change the condition to service_started and run the lesson again.
# What exit code does client finish with now, and why?
