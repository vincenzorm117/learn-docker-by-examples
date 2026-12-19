# 103: Limiting memory
#
# Without limits, a container can use all the memory of the machine.
# --memory caps it. --memory-swap is the cap for memory and swap together, so
# setting both to the same value allows no swap at all. A program that goes
# over the cap is killed by the kernel (OOM: out of memory). Its exit code is
# 137, and docker inspect reports OOMKilled.
#
# Inside the container, the cap shows up in /sys/fs/cgroup/memory.max, in
# bytes: 64m is 64 * 1024 * 1024. The Python program tries to build a string
# of 200MB.
#
# The second container fails on purpose.
#
# Run: ./run 103

docker run --rm --memory 64m --memory-swap 64m alpine:3.25 cat /sys/fs/cgroup/memory.max
docker run --name learn-hungry --memory 64m --memory-swap 64m python:3.14-alpine python -c "data = 'x' * (200 * 1024 * 1024); print('got it')"
docker inspect --format 'OOMKilled: {{.State.OOMKilled}}, exit code: {{.State.ExitCode}}' learn-hungry
docker rm learn-hungry

# TRY IT: raise --memory and --memory-swap to 300m. Does it print "got it"?
