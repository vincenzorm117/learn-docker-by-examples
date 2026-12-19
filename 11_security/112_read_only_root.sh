# 112: A read-only root filesystem
#
# --read-only makes all of a container's own files read-only, so nothing,
# not even root, can change the program or plant new files. Most programs
# still need somewhere to write temporary files, so give them a tmpfs there,
# or a volume for data that must be kept.
#
# Run: ./run 112

docker run --rm --read-only alpine:3.25 cat /etc/alpine-release

# docker run --rm --read-only alpine:3.25 touch /etc/new-file  # ERROR: Read-only file system

docker run --rm --read-only --tmpfs /tmp alpine:3.25 sh -c 'echo scratch > /tmp/file.txt; cat /tmp/file.txt'

# TRY IT: run nginx:1.30-alpine with --read-only, read its logs to see where
# it wants to write, and add a --tmpfs for each such folder until it starts.
