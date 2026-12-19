# 007: Reading a container's output with docker logs
#
# Docker keeps everything a container writes to its output and error streams,
# even when it runs in the background, and `docker logs` shows it. -f
# (follow) keeps showing new lines as they come, until the container stops or
# you press Ctrl-C. --tail shows only the last lines, and -t adds the time of
# each one.
#
# Run: ./run 7

docker run -d --name learn-counter alpine:3.25 sh -c 'for i in 1 2 3; do echo "tick $i"; sleep 1; done; echo finished >&2'
docker logs -f learn-counter
docker logs --tail 1 learn-counter
docker logs -t learn-counter
docker rm learn-counter

# docker logs learn-missing  # ERROR: No such container: learn-missing

# TRY IT: run the loop with 30 ticks, and run `docker logs -f learn-counter`
# in another terminal while it counts.
