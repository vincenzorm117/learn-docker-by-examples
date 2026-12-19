# 013: Looking inside with docker inspect
#
# `docker inspect` prints everything Docker knows about a container, as JSON:
# its settings, its state, its network and more. --format picks one part out
# with a Go template. Each dot goes one level deeper, so {{.State.Status}} is
# the Status inside State. {{json ...}} prints a part as JSON.
#
# Run: ./run 13

docker run -d --name learn-web -e MODE=demo nginx:1.30-alpine
docker inspect --format '{{.State.Status}}' learn-web
docker inspect --format '{{.Config.Image}}' learn-web
docker inspect --format '{{.Config.Env}}' learn-web
docker inspect --format '{{json .Config.Cmd}}' learn-web
docker inspect --format '{{.State.Running}} since {{.State.StartedAt}}' learn-web
docker inspect learn-web | head -n 15
docker rm -f learn-web

# TRY IT: find the container's IP address in the full output, then print it
# with {{.NetworkSettings.Networks.bridge.IPAddress}}.
