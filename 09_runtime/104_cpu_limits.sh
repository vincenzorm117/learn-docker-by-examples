# 104: Limiting CPU
#
# --cpus caps how much processor time a container gets: 0.25 is a quarter of
# one CPU. The kernel enforces it in slices of 100 milliseconds, which is
# what /sys/fs/cgroup/cpu.max shows: 25000 microseconds of every 100000.
# Without a cap it says max. --cpuset-cpus instead pins the container to
# some CPUs, by number, so `nproc` counts only those.
#
# The Python program adds up 30 million numbers and prints how many seconds
# that took. With the cap it takes several times as long. Your numbers
# depend on your machine.
#
# Run: ./run 104

docker run --rm alpine:3.25 cat /sys/fs/cgroup/cpu.max
docker run --rm --cpus 0.25 alpine:3.25 cat /sys/fs/cgroup/cpu.max
docker run --rm python:3.14-alpine python -c "import time; t = time.time(); sum(range(30_000_000)); print(round(time.time() - t, 1))"
docker run --rm --cpus 0.25 python:3.14-alpine python -c "import time; t = time.time(); sum(range(30_000_000)); print(round(time.time() - t, 1))"
docker run --rm --cpuset-cpus 0 alpine:3.25 nproc

# docker run --rm --cpus 1000 alpine:3.25 true  # ERROR: range of CPUs is from 0.01 to

# TRY IT: run `docker stats` in another terminal while a container runs
# `sh -c 'while true; do :; done'` with --cpus 0.5. What CPU % does it show?
