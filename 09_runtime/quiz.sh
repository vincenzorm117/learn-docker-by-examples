# Quiz 9: Health, signals and limits (lessons 098-105)
#
# Replace each todo with your own commands, then run: ./quiz 9
# Check just one challenge, such as number 3: ./quiz 9 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one.
#
# The first challenge asks for a Dockerfile: write its lines between
# cat <<'EOF' and EOF, in place of TODO. Give every container you make a
# name that starts with learn-quiz; the checks remove all of those once they
# are done.

# 1. Write a Dockerfile, starting from nginx:1.30-alpine, with a health check
# that runs every second and asks nginx for http://127.0.0.1/ with wget.
# (Lesson 098)
healthcheck_dockerfile() {
    cat <<'EOF'
TODO
EOF
}

# 2. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-ready, with a health check that runs `test -f /tmp/ready` every
# second, and calls it unhealthy after one failure. (Lesson 099)
start_with_health_check() {
    todo
}

# 3. The image learn-quiz-checked has a health check. Start it in the
# background, in a container named learn-quiz-unchecked, with its health
# check turned off. (Lesson 099)
start_without_health_check() {
    todo
}

# 4. Start a container named learn-quiz-polite in the background, from
# alpine:3.25, whose shell catches SIGTERM and exits with code 0 at once,
# while it waits for `sleep 300`. (Lesson 100)
start_polite() {
    todo
}

# 5. Start a container named learn-quiz-init in the background, running
# `sleep 300` in alpine:3.25, with a small init process as PID 1, so that
# `docker stop` ends it at once. (Lesson 101)
start_with_init() {
    todo
}

# 6. Start a container named learn-quiz-usr in the background, from
# alpine:3.25, running `sh -c "$1"`, so that `docker stop` sends it SIGUSR1.
# (Lesson 102)
start_with_usr1() {
    todo
}

# 7. Start a container named learn-quiz-quick in the background, running
# `sleep 300` in alpine:3.25, that `docker stop` kills after only one second.
# (Lesson 102)
start_quick_stop() {
    todo
}

# 8. Print what /sys/fs/cgroup/memory.max holds in an alpine:3.25 container
# limited to 32MB of memory. (Lesson 103)
memory_cap() {
    todo
}

# 9. Run a container named learn-quiz-oom, and keep it after it exits, from
# python:3.14-alpine, limited to 50MB of memory and no swap, that runs
# python -c "x = 'x' * 100_000_000" (a 100MB string). (Lesson 103)
run_out_of_memory() {
    todo
}

# 10. Print what /sys/fs/cgroup/cpu.max holds in an alpine:3.25 container
# limited to half a CPU. (Lesson 104)
cpu_cap() {
    todo
}

# 11. Print what /sys/fs/cgroup/pids.max holds in an alpine:3.25 container
# limited to 20 processes. (Lesson 105)
pids_cap() {
    todo
}

# 12. Print what `ulimit -n` says in an alpine:3.25 container where the
# number of open files is limited to 100. (Lesson 105)
open_files_cap() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_healthcheck_dockerfile() {
    build_image learn-quiz-health healthcheck_dockerfile
    expect "$(docker image inspect --format '{{.Config.Healthcheck.Interval}}' learn-quiz-health)" "1s"
    docker run -d --name learn-quiz-health learn-quiz-health > /dev/null
    sleep 4
    expect "$(docker inspect --format '{{.State.Health.Status}}' learn-quiz-health)" "healthy"
    docker exec learn-quiz-health rm /usr/share/nginx/html/index.html
    sleep 6
    expect "$(docker inspect --format '{{.State.Health.Status}}' learn-quiz-health)" "unhealthy"
}

c02_start_with_health_check() {
    start_with_health_check > /dev/null
    sleep 3
    expect "$(docker inspect --format '{{.State.Health.Status}}' learn-quiz-ready)" "unhealthy"
    docker exec learn-quiz-ready touch /tmp/ready
    sleep 2
    expect "$(docker inspect --format '{{.State.Health.Status}}' learn-quiz-ready)" "healthy"
}

c03_start_without_health_check() {
    printf 'FROM nginx:1.30-alpine\nHEALTHCHECK --interval=1s CMD true\n' | docker build -q -t learn-quiz-checked - > /dev/null
    start_without_health_check > /dev/null
    expect "$(docker inspect --format '{{.State.Running}} {{if .State.Health}}checked{{else}}unchecked{{end}}' learn-quiz-unchecked)" "true unchecked"
}

c04_start_polite() {
    start_polite > /dev/null
    sleep 1
    start=$(date +%s)
    docker stop learn-quiz-polite > /dev/null
    took=$(( $(date +%s) - start ))
    [ "$took" -le 2 ] || fail "docker stop took $took seconds"
    expect "$(docker inspect --format '{{.State.ExitCode}}' learn-quiz-polite)" "0"
}

c05_start_with_init() {
    start_with_init > /dev/null
    expect_contains "$(docker exec learn-quiz-init ps -o pid,args | grep '^ *1 ')" "docker-init"
    docker stop learn-quiz-init > /dev/null
    expect "$(docker inspect --format '{{.State.ExitCode}}' learn-quiz-init)" "143"
}

c06_start_with_usr1() {
    start_with_usr1 'trap "echo got USR1; exit 0" USR1; sleep 300 & wait' > /dev/null
    sleep 1
    docker stop learn-quiz-usr > /dev/null
    expect "$(docker logs learn-quiz-usr)" "got USR1"
}

c07_start_quick_stop() {
    start_quick_stop > /dev/null
    expect "$(docker inspect --format '{{.Config.StopTimeout}}' learn-quiz-quick)" "1"
}

c08_memory_cap() {
    expect "$(memory_cap)" "33554432"
}

c09_run_out_of_memory() {
    run_out_of_memory > /dev/null 2>&1
    expect "$(docker inspect --format '{{.State.OOMKilled}} {{.HostConfig.Memory}}' learn-quiz-oom)" "true 52428800"
}

c10_cpu_cap() {
    expect "$(cpu_cap)" "50000 100000"
}

c11_pids_cap() {
    expect "$(pids_cap)" "20"
}

c12_open_files_cap() {
    expect "$(open_files_cap)" "100"
}
