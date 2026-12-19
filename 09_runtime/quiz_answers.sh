# Worked answers for quiz 9: Health, signals and limits
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Write a Dockerfile, starting from nginx:1.30-alpine, with a health check
# that runs every second and asks nginx for http://127.0.0.1/ with wget.
# (Lesson 098)
healthcheck_dockerfile() {
    cat <<'EOF'
FROM nginx:1.30-alpine
HEALTHCHECK --interval=1s CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
EOF
}

# 2. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-ready, with a health check that runs `test -f /tmp/ready` every
# second, and calls it unhealthy after one failure. (Lesson 099)
start_with_health_check() {
    docker run -d --name learn-quiz-ready --health-cmd 'test -f /tmp/ready' \
        --health-interval 1s --health-retries 1 nginx:1.30-alpine
}

# 3. The image learn-quiz-checked has a health check. Start it in the
# background, in a container named learn-quiz-unchecked, with its health
# check turned off. (Lesson 099)
start_without_health_check() {
    docker run -d --name learn-quiz-unchecked --no-healthcheck learn-quiz-checked
}

# 4. Start a container named learn-quiz-polite in the background, from
# alpine:3.25, whose shell catches SIGTERM and exits with code 0 at once,
# while it waits for `sleep 300`. (Lesson 100)
start_polite() {
    # sleep runs in the background, so the shell is free to handle the
    # signal while `wait` waits for it.
    docker run -d --name learn-quiz-polite alpine:3.25 sh -c 'trap "exit 0" TERM; sleep 300 & wait'
}

# 5. Start a container named learn-quiz-init in the background, running
# `sleep 300` in alpine:3.25, with a small init process as PID 1, so that
# `docker stop` ends it at once. (Lesson 101)
start_with_init() {
    docker run -d --name learn-quiz-init --init alpine:3.25 sleep 300
}

# 6. Start a container named learn-quiz-usr in the background, from
# alpine:3.25, running `sh -c "$1"`, so that `docker stop` sends it SIGUSR1.
# (Lesson 102)
start_with_usr1() {
    docker run -d --name learn-quiz-usr --stop-signal SIGUSR1 alpine:3.25 sh -c "$1"
}

# 7. Start a container named learn-quiz-quick in the background, running
# `sleep 300` in alpine:3.25, that `docker stop` kills after only one second.
# (Lesson 102)
start_quick_stop() {
    docker run -d --name learn-quiz-quick --stop-timeout 1 alpine:3.25 sleep 300
}

# 8. Print what /sys/fs/cgroup/memory.max holds in an alpine:3.25 container
# limited to 32MB of memory. (Lesson 103)
memory_cap() {
    docker run --rm --memory 32m alpine:3.25 cat /sys/fs/cgroup/memory.max
}

# 9. Run a container named learn-quiz-oom, and keep it after it exits, from
# python:3.14-alpine, limited to 50MB of memory and no swap, that runs
# python -c "x = 'x' * 100_000_000" (a 100MB string). (Lesson 103)
run_out_of_memory() {
    docker run --name learn-quiz-oom --memory 50m --memory-swap 50m python:3.14-alpine \
        python -c "x = 'x' * 100_000_000"
}

# 10. Print what /sys/fs/cgroup/cpu.max holds in an alpine:3.25 container
# limited to half a CPU. (Lesson 104)
cpu_cap() {
    docker run --rm --cpus 0.5 alpine:3.25 cat /sys/fs/cgroup/cpu.max
}

# 11. Print what /sys/fs/cgroup/pids.max holds in an alpine:3.25 container
# limited to 20 processes. (Lesson 105)
pids_cap() {
    docker run --rm --pids-limit 20 alpine:3.25 cat /sys/fs/cgroup/pids.max
}

# 12. Print what `ulimit -n` says in an alpine:3.25 container where the
# number of open files is limited to 100. (Lesson 105)
open_files_cap() {
    docker run --rm --ulimit nofile=100:100 alpine:3.25 sh -c 'ulimit -n'
}
