# 011: Environment variables
#
# -e sets an environment variable inside the container. It is the usual way
# to give a program in a container its settings. -e NAME with no value copies
# the variable from your own shell.
#
# In the second command the text is in single quotes, so your shell passes
# $GREETING on unchanged, and the shell inside the container fills it in.
#
# Run: ./run 11

docker run --rm -e GREETING=hello alpine:3.25 printenv GREETING
docker run --rm -e GREETING=hello -e NAME=Ada alpine:3.25 sh -c 'echo "$GREETING, $NAME"'

COLOR=blue
export COLOR
docker run --rm -e COLOR alpine:3.25 printenv COLOR

# Docker sets a few variables of its own.
docker run --rm alpine:3.25 env

# TRY IT: write two lines like LEVEL=3 into a file called settings.env, and
# pass them all at once with `--env-file settings.env`.
