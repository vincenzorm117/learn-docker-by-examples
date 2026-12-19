# 033: Two ways to write CMD
#
# CMD (and RUN and ENTRYPOINT) can be written in two forms:
#
#   CMD ["echo", "hi"]   exec form: a JSON list, run directly
#   CMD echo hi          shell form: plain text, run by /bin/sh -c
#
# The shell form gets shell features, such as $VARIABLES, but it puts a
# shell between Docker and your program. Depending on the shell and the
# command, that shell can stay on as the container's main program, and then
# it does not pass on the signal that `docker stop` sends (lesson 100).
# Alpine's sh happens to hand over to a single command, but not every shell
# does. So the build warns about the shell form (JSONArgsRecommended), and
# exec form is the usual choice. When you need a shell, ask for one:
# ["sh", "-c", "..."], as lesson 032 did.
#
# The two Dockerfiles are in the folders shell and exec, so each folder is
# the build context of one image.
#
# Run: ./run 33

docker build -t learn-cmd-shell shell
docker build -t learn-cmd-exec exec
docker run --rm learn-cmd-shell
docker run --rm learn-cmd-exec
docker image inspect --format '{{json .Config.Cmd}}' learn-cmd-shell
docker image inspect --format '{{json .Config.Cmd}}' learn-cmd-exec

# TRY IT: in exec/Dockerfile, put the command in a shell with
# ["sh", "-c", "echo my home is $HOME"], and build and run it again.
