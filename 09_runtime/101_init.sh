# 101: A small init process with --init
#
# --init starts a tiny program, docker-init, as PID 1, which runs your
# program as its child. It passes signals such as SIGTERM on to your
# program, and it cleans up after processes that have exited (on Linux,
# finished processes stay around as "zombies" until their parent collects
# them, and that job falls to PID 1).
#
# So `sleep`, which ignored SIGTERM as PID 1 in lesson 100, now stops at
# once. It is ended by the signal, so the exit code is 128 + 15 = 143, where
# 15 is the number of SIGTERM.
#
# Run: ./run 101

docker run -d --name learn-init --init alpine:3.25 sleep 300
docker exec learn-init ps
docker stop learn-init
docker inspect --format 'exit code: {{.State.ExitCode}}' learn-init
docker rm learn-init

# TRY IT: run `docker exec learn-init kill 7` (the PID that ps shows for
# sleep) instead of `docker stop`. What does docker-init do when its child
# exits?
