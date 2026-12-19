# Worked answers for quiz 12: Troubleshooting
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print only the version of the Docker daemon (the server), such as
# 29.10.1, using docker version and --format. (Lesson 115)
server_version() {
    docker version --format '{{.Server.Version}}'
}

# 2. The container learn-quiz-web is running. Print a line like
# "learn-quiz-web uses nginx:1.30-alpine" for it, using docker ps and
# --format. (Lesson 115)
name_and_image() {
    docker ps --filter name=^learn-quiz-web --format '{{.Names}} uses {{.Image}}'
}

# 3. Print the environment variables of the container learn-quiz-web, one
# per line, using docker inspect and {{range}}. (Lesson 115)
env_lines() {
    docker inspect --format '{{range .Config.Env}}{{println .}}{{end}}' learn-quiz-web
}

# 4. Print the names of the containers, running or stopped, whose names start
# with learn-quiz- and that have the label tier=back, one per line.
# (Lesson 116)
back_tier() {
    docker ps -a --filter name=^learn-quiz- --filter label=tier=back --format '{{.Names}}'
}

# 5. Print the names of the containers whose names start with learn-quiz-
# and that were made from the image nginx:1.30-alpine, one per line.
# (Lesson 116)
made_from_nginx() {
    docker ps -a --filter name=^learn-quiz- --filter ancestor=nginx:1.30-alpine --format '{{.Names}}'
}

# 6. Print the images whose names start with learn-quiz-, as
# repository:tag, one per line, using a reference filter. (Lesson 116)
quiz_images() {
    docker image ls --filter reference='learn-quiz-*' --format '{{.Repository}}:{{.Tag}}'
}

# 7. Print the files that the stopped container learn-quiz-changed added,
# changed or deleted, compared with its image. (Lesson 117)
changes() {
    docker diff learn-quiz-changed
}

# 8. Print the actions (such as create or start) of the events for the
# container learn-quiz-ev, one per line, between the times "$1" and "$2"
# (seconds since 1970). The command must stop by itself. (Lesson 118)
events_between() {
    docker events --since "$1" --until "$2" --filter container=learn-quiz-ev --format '{{.Action}}'
}

# 9. The image learn-quiz-broken stops at once, because its entrypoint script
# fails. Print the names of the files in its /app folder, by running `ls /app`
# in place of the entrypoint. (Lesson 119)
list_app_folder() {
    docker run --rm --entrypoint ls learn-quiz-broken /app
}

# 10. Print only the exit code of the stopped container learn-quiz-crashed,
# using docker inspect. (Lesson 119)
crash_code() {
    docker inspect --format '{{.State.ExitCode}}' learn-quiz-crashed
}

# 11. Print only the TYPE column of docker system df: one kind of thing per
# line, such as Images. (Lesson 120)
usage_types() {
    docker system df --format '{{.Type}}'
}

# 12. Start nginx:1.30-alpine in the background in a container named
# learn-quiz-labelled, with the label owner=quiz. (Lesson 121)
start_labelled() {
    docker run -d --name learn-quiz-labelled --label owner=quiz nginx:1.30-alpine
}

# 13. Remove every stopped container with the label owner=quiz in one prune
# command, without asking for confirmation. Be careful: without the filter,
# this removes every stopped container on your machine. (Lesson 121)
prune_owned() {
    docker container prune --force --filter label=owner=quiz
}
