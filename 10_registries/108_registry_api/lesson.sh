# 108: Asking a registry what it holds
#
# Registries speak a standard HTTP API, so any HTTP client can ask them
# questions. /v2/_catalog lists the repositories, and
# /v2/NAME/tags/list the tags of one of them. The answers are JSON.
#
# One image can have several tags, such as 1.0 and latest. `docker push
# --all-tags` pushes every tag of a repository at once, and -q (quiet)
# leaves out the upload progress.
#
# Run: ./run 108

docker run -d --name learn-registry -p 5001:5000 registry:3
docker build -q -t localhost:5001/learn-hello:1.0 .
docker tag localhost:5001/learn-hello:1.0 localhost:5001/learn-hello:latest
docker push -q --all-tags localhost:5001/learn-hello

curl -s http://localhost:5001/v2/_catalog
curl -s http://localhost:5001/v2/learn-hello/tags/list

docker rm -f -v learn-registry

# TRY IT: push alpine:3.25 under a new name, such as
# localhost:5001/learn-base:3.25, and ask for the catalog again.
