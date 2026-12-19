# 105: Limiting processes and open files
#
# --pids-limit caps how many processes a container can run at once, which
# stops a runaway program (or a "fork bomb") from filling the machine. Here
# the shell itself counts as one, so after four background sleeps it cannot
# start another, and fails.
#
# --ulimit sets the classic Unix per-process limits, such as nofile, the
# number of files a process may have open (soft:hard).
#
# The second container fails on purpose.
#
# Run: ./run 105

docker run --rm --pids-limit 5 alpine:3.25 cat /sys/fs/cgroup/pids.max
docker run --rm --pids-limit 5 alpine:3.25 sh -c 'for i in 1 2 3 4 5 6; do sleep 2 & done; wait'
docker run --rm --ulimit nofile=64:64 alpine:3.25 sh -c 'ulimit -n'

# TRY IT: raise --pids-limit to 7. Does the loop finish now?
