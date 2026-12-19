# Worked answers for quiz 10: Sharing images
#
# There is often more than one good answer. If the checks pass, yours is fine.

# 1. Print the full name, with registry and namespace, that the short name
# alpine:3.25 stands for. (Lesson 106)
full_name() {
    echo docker.io/library/alpine:3.25
}

# 2. The image learn-quiz-app exists. Give it a second name, so that it can
# be pushed to the registry at localhost:5001 as learn-quiz-app:1.0. (Lesson
# 106)
name_for_registry() {
    docker tag learn-quiz-app localhost:5001/learn-quiz-app:1.0
}

# 3. Start a registry from registry:3 in the background, in a container named
# learn-quiz-registry, reachable on port 5001 of your machine. (Lesson 107)
start_registry() {
    # The registry listens on port 5000 inside its container.
    docker run -d --name learn-quiz-registry -p 5001:5000 registry:3
}

# 4. Push the image localhost:5001/learn-quiz-app:1.0 to its registry.
# (Lesson 107)
push_app() {
    docker push localhost:5001/learn-quiz-app:1.0
}

# 5. Print, as JSON, the list of tags the registry at localhost:5001 holds
# for the repository learn-quiz-app, using its HTTP API. (Lesson 108)
list_tags() {
    curl -s http://localhost:5001/v2/learn-quiz-app/tags/list
}

# 6. The images localhost:5001/learn-quiz-app:1.0 and
# localhost:5001/learn-quiz-app:latest exist. Push both with one command.
# (Lesson 108)
push_all_tags() {
    docker push --all-tags localhost:5001/learn-quiz-app
}

# 7. The image localhost:5001/learn-quiz-app:1.0 has been pushed. Print the
# name with its digest, NAME@sha256:..., that docker image inspect records
# for it. (Lesson 109)
pushed_digest() {
    docker image inspect --format '{{index .RepoDigests 0}}' localhost:5001/learn-quiz-app:1.0
}

# 8. Run the image whose name with digest is in "$1". (Lesson 109)
run_by_digest() {
    docker run --rm "$1"
}
