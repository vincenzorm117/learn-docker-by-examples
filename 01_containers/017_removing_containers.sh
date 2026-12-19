# 017: Removing many containers
#
# `docker rm` takes several names at once. It refuses to remove a running
# container unless you add -f. To remove a whole group, let `docker ps -a -q`
# list their IDs, and hand that list to `docker rm` with $(...).
#
# Be careful with filters here: `docker container prune` removes every
# stopped container on your machine, not only yours from this course.
#
# Run: ./run 17

docker run -d --name learn-one nginx:1.30-alpine
docker run -d --name learn-two nginx:1.30-alpine
docker run --name learn-three alpine:3.25 true

# docker rm learn-one  # ERROR: container is running

docker rm learn-three
docker ps -a -q --filter name=^learn-
docker rm -f $(docker ps -a -q --filter name=^learn-)

# TRY IT: run the three containers again, and remove only the stopped one
# with a filter on status=exited.
