# 114: --privileged turns off the protection
#
# --privileged gives a container every capability and every device of the
# machine it runs on, and lifts most other limits. A privileged container can
# take over that machine, so use it only for tools that truly need it, and
# never for an ordinary app. When a program needs one particular power, add
# just that capability (lesson 111) instead.
#
# The number of entries in /dev shows the difference: a normal container
# sees a handful of devices, a privileged one sees all of them.
#
# Run: ./run 114

docker run --rm alpine:3.25 sh -c 'ls /dev | wc -l'
docker run --rm --privileged alpine:3.25 sh -c 'ls /dev | wc -l'
docker run --rm --privileged alpine:3.25 grep CapEff /proc/self/status

# docker run --rm alpine:3.25 ip link set lo mtu 1000  # ERROR: Operation not permitted
docker run --rm --privileged alpine:3.25 ip link set lo mtu 1000

# TRY IT: list /dev in both kinds of container and compare.
