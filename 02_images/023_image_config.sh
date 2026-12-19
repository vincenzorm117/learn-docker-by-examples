# 023: An image's settings
#
# Besides files, an image holds settings that every container made from it
# starts with: the command to run (Cmd), a program to run it with
# (Entrypoint), environment variables (Env), the working folder and user,
# and the processor type it was built for. `docker image inspect` shows them,
# and --format picks them out, as it did for containers in lesson 013.
#
# Run: ./run 23

docker image inspect --format '{{json .Config.Cmd}}' alpine:3.25
docker image inspect --format '{{json .Config.Cmd}}' nginx:1.30-alpine
docker image inspect --format '{{json .Config.Entrypoint}}' nginx:1.30-alpine
docker image inspect --format '{{json .Config.Env}}' nginx:1.30-alpine
docker image inspect --format '{{.Os}}/{{.Architecture}}' nginx:1.30-alpine

# TRY IT: run `docker image inspect nginx:1.30-alpine` and find the
# StopSignal setting.
