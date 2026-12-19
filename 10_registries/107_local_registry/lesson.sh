# 107: Pushing to a registry, and pulling back
#
# A registry is itself just a program, and the registry:3 image runs one.
# This lesson starts one on your machine, at localhost:5001, so you can
# share images without an account anywhere.
#
# To push an image, its name must start with the registry's address (lesson
# 106). `docker push` uploads it, and anyone who can reach the registry can
# then `docker pull` it, or simply `docker run` it, which pulls it if it is
# missing. Docker allows plain, unencrypted HTTP only for registries on
# localhost; others must use HTTPS.
#
# The registry keeps its images in a volume. -v on `docker rm` removes that
# volume along with the container.
#
# Run: ./run 107

docker run -d --name learn-registry -p 5001:5000 registry:3
docker build -t localhost:5001/learn-hello:1.0 .
docker push localhost:5001/learn-hello:1.0

# Delete the local copy, then run it again: Docker pulls it from the registry.
docker image rm localhost:5001/learn-hello:1.0
docker run --rm localhost:5001/learn-hello:1.0

# Only tags that were pushed can be pulled.
# docker pull localhost:5001/learn-hello:2.0  # ERROR: not found

docker rm -f -v learn-registry

# TRY IT: registries such as Docker Hub want to know who you are before you
# push. Read `docker login --help`; `docker login` alone signs in to Docker
# Hub, and then you can push images named yourname/something.
