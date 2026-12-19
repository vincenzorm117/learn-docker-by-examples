# Quiz 1: Running containers (lessons 001-017)
#
# Replace each todo with your own commands, then run: ./quiz 1
# Check just one challenge, such as number 3: ./quiz 1 3
# Worked answers: quiz_answers.sh, next to this file
#
# Each challenge is a shell function. When the check calls it, the commands
# between { and } run, and the check looks at what they print or what they
# did. "$1" is the first value the check hands to the function, where a
# challenge mentions one.
#
# Give every container you make a name that starts with learn-quiz. The
# checks remove all of those once they are done.

# 1. Run a command in an alpine:3.25 container that prints: hello docker
# (Lesson 002)
hello_docker() {
    todo
}

# 2. Print the contents of /etc/alpine-release, as found inside an
# alpine:3.25 container. (Lesson 002)
alpine_release() {
    todo
}

# 3. Print the name of the kernel a container runs on, using `uname -s` in an
# alpine:3.25 container. (Lesson 002)
kernel_name() {
    todo
}

# 4. Send the text in "$1" into an alpine:3.25 container, where
# `tr a-z A-Z` turns it into capitals. (Lesson 004)
shout() {
    todo
}

# 5. Count the lines your function receives as input, with `wc -l` in an
# alpine:3.25 container. (Lesson 004)
count_lines() {
    todo
}

# 6. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web. (Lesson 005)
start_web() {
    todo
}

# 7. Print the names of the stopped containers whose names start with
# learn-quiz-, one per line, and nothing else. (Lesson 006)
stopped_names() {
    todo
}

# 8. The container learn-quiz-talker has printed three lines. Print only the
# last two. (Lesson 007)
last_two_lines() {
    todo
}

# 9. The container learn-quiz-web is running. Print its host name, by running
# `hostname` inside it. (Lesson 008)
web_hostname() {
    todo
}

# 10. Print the exit code that `docker run` gives back when the program in the
# container is `false`. (Lesson 010)
exit_code_of_false() {
    todo
}

# 11. Start a container named learn-quiz-done in the background that runs
# `sh -c 'sleep 1; exit 4'` in alpine:3.25. Wait for it to finish, and print
# only its exit code. Do not remove it. (Lesson 010)
wait_for_exit() {
    todo
}

# 12. Print the value of SHAPE inside an alpine:3.25 container, where you set
# SHAPE to circle. (Lesson 011)
shape() {
    todo
}

# 13. Print the user name that `id -un` gives inside an alpine:3.25 container
# running as the user named in "$1". (Lesson 012)
run_as() {
    todo
}

# 14. Print the folder that `pwd` gives inside an alpine:3.25 container whose
# working folder is /srv/app. (Lesson 012)
app_folder() {
    todo
}

# 15. Print only the name of the image that the container learn-quiz-web was
# made from, using docker inspect. (Lesson 013)
web_image() {
    todo
}

# 16. Start a container named learn-quiz-retry in the background that runs
# `exit 1` with sh in alpine:3.25, and that Docker restarts after a failure,
# at most 3 times. (Lesson 015)
start_retrying() {
    todo
}

# 17. Copy the file /data.txt out of the container learn-quiz-box, into the
# current folder. (Lesson 016)
copy_data_out() {
    todo
}

# 18. Remove the containers learn-quiz-a, which is running, and learn-quiz-b,
# which has stopped, with one command. (Lesson 017)
remove_both() {
    todo
}

# ---------------------------------------------------------------------------
# The checks for your answers. There is nothing to change below.
# ---------------------------------------------------------------------------

c01_hello_docker() {
    expect "$(hello_docker)" "hello docker"
}

c02_alpine_release() {
    expect_contains "$(alpine_release)" "3.25."
}

c03_kernel_name() {
    expect "$(kernel_name)" "Linux"
}

c04_shout() {
    expect "$(shout hello)" "HELLO"
    expect "$(shout 'quiet please')" "QUIET PLEASE"
}

c05_count_lines() {
    expect "$(printf 'a\nb\nc\n' | count_lines)" "3"
    expect "$(printf 'one line\n' | count_lines)" "1"
}

c06_start_web() {
    start_web > /dev/null
    expect "$(docker inspect --format '{{.State.Running}} {{.Config.Image}}' learn-quiz-web)" "true nginx:1.30-alpine"
}

c07_stopped_names() {
    docker run --name learn-quiz-x1 alpine:3.25 true
    docker run --name learn-quiz-x2 alpine:3.25 false
    docker run -d --name learn-quiz-x3 nginx:1.30-alpine > /dev/null
    expect "$(stopped_names | sort)" "learn-quiz-x1
learn-quiz-x2"
}

c08_last_two_lines() {
    docker run --name learn-quiz-talker alpine:3.25 sh -c 'echo one; echo two; echo three' > /dev/null
    expect "$(last_two_lines)" "two
three"
}

c09_web_hostname() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    expect "$(web_hostname)" "$(docker inspect --format '{{.Config.Hostname}}' learn-quiz-web)"
}

c10_exit_code_of_false() {
    expect "$(exit_code_of_false)" "1"
}

c11_wait_for_exit() {
    expect "$(wait_for_exit)" "4"
    expect "$(docker inspect --format '{{.State.Status}}' learn-quiz-done)" "exited"
}

c12_shape() {
    expect "$(shape)" "circle"
}

c13_run_as() {
    expect "$(run_as nobody)" "nobody"
    expect "$(run_as guest)" "guest"
}

c14_app_folder() {
    expect "$(app_folder)" "/srv/app"
}

c15_web_image() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine > /dev/null
    expect "$(web_image)" "nginx:1.30-alpine"
}

c16_start_retrying() {
    start_retrying > /dev/null
    sleep 4
    expect "$(docker inspect --format '{{.RestartCount}}' learn-quiz-retry)" "3"
}

c17_copy_data_out() {
    docker run --name learn-quiz-box alpine:3.25 sh -c 'echo secret > /data.txt'
    copy_data_out
    expect "$(cat data.txt)" "secret"
}

c18_remove_both() {
    docker run -d --name learn-quiz-a nginx:1.30-alpine > /dev/null
    docker run --name learn-quiz-b alpine:3.25 true
    remove_both > /dev/null
    expect "$(docker ps -a --format '{{.Names}}' | grep '^learn-quiz-[ab]$')" ""
}
