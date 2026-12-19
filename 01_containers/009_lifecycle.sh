# 009: The life of a container
#
# `docker run` is really two steps: `docker create` makes a container from
# an image, and `docker start` starts its program. A container can then be
# stopped and started again as often as you like, until it is removed.
#
# `docker stop` asks the program to finish, and only forces it after ten
# seconds. `docker kill` forces it at once. A program that was forced to stop
# exits with code 137.
#
# Run: ./run 9

docker create --name learn-life nginx:1.30-alpine
docker ps -a --filter name=^learn-life --format '{{.Status}}'
docker start learn-life
docker ps -a --filter name=^learn-life --format '{{.Status}}'
docker stop learn-life
docker ps -a --filter name=^learn-life --format '{{.Status}}'
docker restart learn-life
docker ps -a --filter name=^learn-life --format '{{.Status}}'
docker kill learn-life
docker ps -a --filter name=^learn-life --format '{{.Status}}'
docker rm learn-life

# TRY IT: add `docker pause learn-life` and `docker unpause learn-life` while
# it runs, and look at the status in between.
