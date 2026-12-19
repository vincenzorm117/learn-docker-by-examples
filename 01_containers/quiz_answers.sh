# Worked answers for quiz 1: Running containers
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Run a command in an alpine:3.25 container that prints: hello docker
# (Lesson 002)
hello_docker() {
    docker run --rm alpine:3.25 echo hello docker
}

# 2. Print the contents of /etc/alpine-release, as found inside an
# alpine:3.25 container. (Lesson 002)
alpine_release() {
    docker run --rm alpine:3.25 cat /etc/alpine-release
}

# 3. Print the name of the kernel a container runs on, using `uname -s` in an
# alpine:3.25 container. (Lesson 002)
kernel_name() {
    docker run --rm alpine:3.25 uname -s
}

# 4. Send the text in "$1" into an alpine:3.25 container, where
# `tr a-z A-Z` turns it into capitals. (Lesson 004)
shout() {
    echo "$1" | docker run --rm -i alpine:3.25 tr a-z A-Z
}

# 5. Count the lines your function receives as input, with `wc -l` in an
# alpine:3.25 container. (Lesson 004)
count_lines() {
    # -i passes on the function's own input.
    docker run --rm -i alpine:3.25 wc -l
}

# 6. Start nginx:1.30-alpine in the background, in a container named
# learn-quiz-web. (Lesson 005)
start_web() {
    docker run -d --name learn-quiz-web nginx:1.30-alpine
}

# 7. Print the names of the stopped containers whose names start with
# learn-quiz-, one per line, and nothing else. (Lesson 006)
stopped_names() {
    docker ps -a --filter name=^learn-quiz- --filter status=exited --format '{{.Names}}'
}

# 8. The container learn-quiz-talker has printed three lines. Print only the
# last two. (Lesson 007)
last_two_lines() {
    docker logs --tail 2 learn-quiz-talker
}

# 9. The container learn-quiz-web is running. Print its host name, by running
# `hostname` inside it. (Lesson 008)
web_hostname() {
    docker exec learn-quiz-web hostname
}

# 10. Print the exit code that `docker run` gives back when the program in the
# container is `false`. (Lesson 010)
exit_code_of_false() {
    docker run --rm alpine:3.25 false
    echo $?
}

# 11. Start a container named learn-quiz-done in the background that runs
# `sh -c 'sleep 1; exit 4'` in alpine:3.25. Wait for it to finish, and print
# only its exit code. Do not remove it. (Lesson 010)
wait_for_exit() {
    # -d prints the container's ID, which is not wanted here.
    docker run -d --name learn-quiz-done alpine:3.25 sh -c 'sleep 1; exit 4' > /dev/null
    docker wait learn-quiz-done
}

# 12. Print the value of SHAPE inside an alpine:3.25 container, where you set
# SHAPE to circle. (Lesson 011)
shape() {
    docker run --rm -e SHAPE=circle alpine:3.25 printenv SHAPE
}

# 13. Print the user name that `id -un` gives inside an alpine:3.25 container
# running as the user named in "$1". (Lesson 012)
run_as() {
    docker run --rm -u "$1" alpine:3.25 id -un
}

# 14. Print the folder that `pwd` gives inside an alpine:3.25 container whose
# working folder is /srv/app. (Lesson 012)
app_folder() {
    docker run --rm -w /srv/app alpine:3.25 pwd
}

# 15. Print only the name of the image that the container learn-quiz-web was
# made from, using docker inspect. (Lesson 013)
web_image() {
    docker inspect --format '{{.Config.Image}}' learn-quiz-web
}

# 16. Start a container named learn-quiz-retry in the background that runs
# `exit 1` with sh in alpine:3.25, and that Docker restarts after a failure,
# at most 3 times. (Lesson 015)
start_retrying() {
    docker run -d --name learn-quiz-retry --restart on-failure:3 alpine:3.25 sh -c 'exit 1'
}

# 17. Copy the file /data.txt out of the container learn-quiz-box, into the
# current folder. (Lesson 016)
copy_data_out() {
    docker cp learn-quiz-box:/data.txt .
}

# 18. Remove the containers learn-quiz-a, which is running, and learn-quiz-b,
# which has stopped, with one command. (Lesson 017)
remove_both() {
    docker rm -f learn-quiz-a learn-quiz-b
}
