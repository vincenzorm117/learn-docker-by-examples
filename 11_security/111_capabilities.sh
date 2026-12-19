# 111: Capabilities: taking powers away from root
#
# Linux splits root's powers into about forty capabilities, such as CHOWN
# (change who owns a file) and NET_ADMIN (change network settings). Docker
# gives a container's root only some of them. --cap-drop takes more away,
# and --cap-add gives one back. A good habit is --cap-drop ALL, adding only
# what the program needs.
#
# CapEff in /proc/self/status is the set the process has right now, as a
# number in hexadecimal, with one bit for each capability. All zeros means
# none.
#
# Run: ./run 111

docker run --rm alpine:3.25 chown nobody /tmp
docker run --rm alpine:3.25 grep CapEff /proc/self/status
docker run --rm --cap-drop ALL alpine:3.25 grep CapEff /proc/self/status

# docker run --rm --cap-drop CHOWN alpine:3.25 chown nobody /tmp  # ERROR: Operation not permitted

docker run --rm --cap-drop ALL --cap-add CHOWN alpine:3.25 chown nobody /tmp

# Changing network settings needs NET_ADMIN, which Docker does not give.
# docker run --rm alpine:3.25 ip link set lo mtu 1000  # ERROR: Operation not permitted
docker run --rm --cap-add NET_ADMIN alpine:3.25 ip link set lo mtu 1000

# TRY IT: run nginx:1.30-alpine with --cap-drop ALL and read its logs. Then
# find out, one capability at a time, which ones it needs.
