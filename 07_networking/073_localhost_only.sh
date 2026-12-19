# 073: Publishing only to your own machine
#
# -p 8080:80 listens on every network address your machine has, so other
# computers on your network can connect too, unless a firewall stops them.
# Putting an address first, as in -p 127.0.0.1:8080:80, listens on that one
# only. 127.0.0.1 is localhost, so then only programs on your machine can
# connect. That is the safer choice for anything that is not meant to be
# public, such as a database during development.
#
# Run: ./run 73

docker run -d --name learn-web -p 127.0.0.1:8080:80 nginx:1.30-alpine
docker port learn-web
sleep 1
curl -s http://127.0.0.1:8080 | grep '<title>'
docker rm -f learn-web

# TRY IT: start it with -p 8080:80 instead, and compare what `docker port`
# prints. 0.0.0.0 and [::] mean every address.
