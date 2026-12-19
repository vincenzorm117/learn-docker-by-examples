# 071: Publishing a port
#
# A container has its own network, so a server inside it cannot be reached
# from your machine by default. -p 8080:80 publishes the container's port 80
# on port 8080 of your machine: connections to localhost:8080 are passed on
# to port 80 inside. The host port comes first, the container port second.
#
# Run: ./run 71

docker run -d --name learn-web -p 8080:80 nginx:1.30-alpine
docker ps --filter name=^learn-web --format '{{.Names}}: {{.Ports}}'

# Give nginx a moment to start, then ask it for its home page.
sleep 1
curl -s http://localhost:8080 | grep '<title>'

# Only one program at a time can use a port on your machine.
# docker run --rm -p 8080:80 nginx:1.30-alpine  # ERROR: port is already allocated

docker rm -f learn-web

# TRY IT: run the first docker run yourself and open http://localhost:8080
# in your browser. Then publish a second nginx on port 8081 next to it.
