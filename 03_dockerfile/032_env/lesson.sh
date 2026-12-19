# 032: Settings in the image with ENV
#
# ENV sets an environment variable in the image. It is there during the rest
# of the build, where instructions such as WORKDIR can use it as $NAME, and
# in every container made from the image. -e at `docker run` (lesson 011)
# replaces the value for one container.
#
# The CMD runs `sh -c` so that a shell fills in the variables when the
# container starts. Lesson 033 explains why that is needed.
#
# Run: ./run 32

docker build -t learn-env .
docker run --rm learn-env
docker run --rm -e NAME=Ada learn-env
docker image inspect --format '{{json .Config.Env}}' learn-env

# TRY IT: add `ENV NAME=builder` before WORKDIR and another `ENV NAME=final`
# after it. Which one do containers see?
