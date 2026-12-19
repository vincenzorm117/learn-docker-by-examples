# 102: Choosing the stop signal and the timeout
#
# Some programs expect another signal than SIGTERM to shut down cleanly.
# The image can say which with the STOPSIGNAL instruction, as nginx's image
# does with SIGQUIT, and --stop-signal overrides it for one container.
# --stop-timeout sets how many seconds `docker stop` waits before it sends
# SIGKILL, for programs that need longer (or shorter) to finish.
#
# Run: ./run 102

docker image inspect --format '{{.Config.StopSignal}}' nginx:1.30-alpine

docker run -d --name learn-signal --stop-signal SIGUSR1 alpine:3.25 sh -c 'trap "echo got SIGUSR1, finishing up; exit 0" USR1; sleep 300 & wait'
sleep 1
docker stop learn-signal
docker logs learn-signal

docker run -d --name learn-timeout --stop-timeout 2 alpine:3.25 sleep 300
docker stop learn-timeout
docker inspect --format 'exit code: {{.State.ExitCode}}' learn-timeout

docker rm learn-signal learn-timeout

# TRY IT: send a signal yourself, without stopping, with
# `docker kill --signal SIGUSR1 learn-signal`.
