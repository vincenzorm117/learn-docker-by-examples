# 015: Restarting automatically
#
# --restart tells Docker what to do when a container's program exits:
#
#   no              never restart it (the default)
#   on-failure:N    restart it after a failure, at most N times
#   always          always restart it, also when Docker itself starts
#   unless-stopped  like always, but not if you stopped it yourself
#
# Docker waits a little longer before each new attempt. RestartCount counts
# the attempts.
#
# Run: ./run 15

docker run -d --name learn-flaky --restart on-failure:2 alpine:3.25 sh -c 'echo trying; exit 1'
sleep 3
docker logs learn-flaky
docker inspect --format 'restarts: {{.RestartCount}}, exit code: {{.State.ExitCode}}' learn-flaky
docker rm -f learn-flaky

# TRY IT: change the program to `exit 0`. Why is it not restarted now?
