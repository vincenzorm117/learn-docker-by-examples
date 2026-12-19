# 014: Processes and resource use
#
# `docker top` lists the processes running in a container, as your machine
# (or Docker's virtual machine) sees them, so the process IDs differ from the
# ones `ps` shows inside. User names are looked up outside the container too,
# so nginx's worker processes, which run as user number 101, may show up under
# whatever name that number has outside, or as just 101.
#
# `docker stats` shows how much CPU, memory, network
# and disk each container uses. It keeps updating until Ctrl-C, unless you
# give it --no-stream.
#
# Run: ./run 14

docker run -d --name learn-web nginx:1.30-alpine
docker top learn-web
docker stats --no-stream learn-web
docker rm -f learn-web

# TRY IT: run `docker stats` with no arguments to watch every running
# container, and press Ctrl-C to stop.
