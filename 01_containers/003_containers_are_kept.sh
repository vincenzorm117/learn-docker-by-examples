# 003: Containers stay after they exit
#
# Without --rm, a container is not deleted when its program exits. It is
# stopped, but keeps its files and its output until you remove it with
# `docker rm`. --name gives it a name to use in other commands; without one,
# Docker makes up a name such as "eager_turing".
#
# `docker ps -a` lists containers, including stopped ones. --filter
# name=^learn-kept shows only those whose name starts with learn-kept.
#
# Run: ./run 3

docker run --name learn-kept alpine:3.25 echo I am still here
docker ps -a --filter name=^learn-kept

# A stopped container can be started again. -a shows its output.
docker start -a learn-kept

# Names are unique, so a second container cannot take the same one.
# docker run --name learn-kept alpine:3.25 echo again  # ERROR: is already in use

docker rm learn-kept

# TRY IT: run `docker ps -a` with no filter to see every container on your
# machine. Remove the ones you made yourself with `docker rm` and their names.
