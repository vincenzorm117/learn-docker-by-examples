# 118: Watching what Docker does
#
# `docker events` reports everything the Docker daemon does: containers being
# created, started, stopped and destroyed, images pulled, networks connected
# and more. By itself it waits for new events until you press Ctrl-C.
# --since and --until (here as seconds since 1970, from `date +%s`) make it
# print the events of a time span and then stop.
#
# Lines starting with $$ are the commands inside $(...), which run first.
#
# Run: ./run 118

start=$(date +%s)
docker run --rm --name learn-events alpine:3.25 true
sleep 1
end=$(date +%s)
docker events --since "$start" --until "$end" --filter container=learn-events --format '{{.Type}} {{.Action}} {{.Actor.Attributes.name}}'

# TRY IT: run `docker events` in a second terminal, then run a few lessons
# here and watch the events go by.
