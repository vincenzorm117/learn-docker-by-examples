# 069: A new volume is filled from the image
#
# When an empty named volume is mounted on a folder that has files in the
# image, Docker first copies those files into the volume. nginx keeps its web
# pages in /usr/share/nginx/html, so a new volume mounted there starts with
# them. A bind mount is never filled like this: it shows the folder from your
# machine, and hides whatever the image had there.
#
# Run: ./run 69

docker run --rm -v learn-html:/usr/share/nginx/html nginx:1.30-alpine ls /usr/share/nginx/html

# The copies now live in the volume, and any container can use them.
docker run --rm -v learn-html:/html alpine:3.25 ls /html

# A bind mount of the lesson's folder hides the image's files.
docker run --rm -v "$PWD:/usr/share/nginx/html" nginx:1.30-alpine ls /usr/share/nginx/html/index.html

docker volume rm learn-html

# TRY IT: with --mount, add the option volume-nocopy to stop the copying,
# and list the folder again.
