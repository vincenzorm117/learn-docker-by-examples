# 100: Process 1 and stopping cleanly
#
# `docker stop` sends the signal SIGTERM to the container's main program,
# which has process ID 1 (PID 1) inside the container. If it has not exited
# after the timeout (10 seconds, or -t), Docker sends SIGKILL, which ends it
# at once, without any chance to clean up, and the exit code is 137.
#
# PID 1 is special: a signal that it has not set up a handler for is simply
# ignored, instead of ending the program. `sleep` has no handler, so here it
# ignores SIGTERM, and `docker stop -t 3` waits the full 3 seconds. The second
# container's shell traps SIGTERM, prints a message and exits at once, with
# code 0. Servers such as nginx handle the signal themselves.
#
# This is also why the exec form of CMD (lesson 033) matters: with the shell
# form, PID 1 may be the shell instead of your program, and the shell does
# not pass SIGTERM on to the program it is waiting for.
#
# Run: ./run 100

docker run -d --name learn-deaf alpine:3.25 sleep 300
docker stop -t 3 learn-deaf
docker inspect --format 'exit code: {{.State.ExitCode}}' learn-deaf

docker run -d --name learn-polite alpine:3.25 sh -c 'trap "echo got SIGTERM; exit 0" TERM; sleep 300 & wait'
sleep 1
docker stop learn-polite
docker logs learn-polite
docker inspect --format 'exit code: {{.State.ExitCode}}' learn-polite

docker rm learn-deaf learn-polite

# TRY IT: run `docker stop learn-deaf` without -t, and count the seconds.
