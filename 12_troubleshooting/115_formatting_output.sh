# 115: Choosing what docker prints
#
# Most listing commands take --format, with the Go templates you met in
# lesson 013. Starting the template with `table` keeps the column headings
# and lines the columns up, and \t separates the columns. `--format json`
# prints each item as one line of JSON, handy for other programs to read.
# {{range}} ... {{end}} repeats its middle part for every item in a list, and
# {{println .}} prints one item and a line break.
#
# Run: ./run 115

docker run -d --name learn-web nginx:1.30-alpine
docker ps --filter name=^learn-web --format '{{.Names}} is {{.Status}}'
docker ps --filter name=^learn-web --format 'table {{.Names}}\t{{.Image}}\t{{.Status}}'
docker ps --filter name=^learn-web --format json
docker image ls --format '{{.Repository}}:{{.Tag}} is {{.Size}}' alpine
docker version --format 'client {{.Client.Version}}, server {{.Server.Version}}'
docker inspect --format '{{range .Config.Env}}{{println .}}{{end}}' learn-web
docker rm -f learn-web

# TRY IT: run `docker ps --format '{{json .}}'` to see every field a template
# can use, such as .Ports, .RunningFor and .Command.
