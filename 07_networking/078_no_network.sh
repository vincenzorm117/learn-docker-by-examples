# 078: No network at all
#
# --network none gives a container no network apart from loopback, which only
# reaches the container itself. A program that needs no network, such as one
# that only transforms files, is safer without one.
#
# `ip -4 addr` lists the network interfaces that have an address. Without a
# network, only lo (loopback) has one.
#
# Run: ./run 78

docker run --rm alpine:3.25 ip -4 addr
docker run --rm --network none alpine:3.25 ip -4 addr

# docker run --rm --network none alpine:3.25 wget -qO- http://example.com  # ERROR: bad address

# TRY IT: check that a program still works when it does not need the
# network: `echo hello | docker run --rm -i --network none alpine:3.25 rev`.
