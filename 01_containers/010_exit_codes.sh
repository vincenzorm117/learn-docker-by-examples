# 010: Exit codes
#
# A container stops when its main program exits, and keeps the program's
# exit code: 0 means success, anything else failure. `docker run` exits with
# that same code, so scripts can check it with $?. If Docker cannot start the
# program at all, the code is 127 (not found) or 126 (not runnable).
#
# `docker wait` waits for a container to stop, and prints its exit code.
#
# Run: ./run 10

docker run --rm alpine:3.25 sh -c 'exit 3'
echo "exit code: $?"

# This one fails on purpose: there is no such program in the image.
docker run --rm alpine:3.25 nosuchprogram
echo "exit code: $?"

docker run -d --name learn-slow alpine:3.25 sh -c 'sleep 2; exit 7'
docker wait learn-slow
docker rm learn-slow

# TRY IT: run `docker run --rm alpine:3.25 true` and `false`, and check $?
# after each.
