# 029: Running commands at build time with RUN
#
# RUN runs a command during the build, inside a temporary container, and
# saves the files it changes into the image. It is how you install programs:
# here, `apk add` (Alpine's package manager) installs figlet, which draws big
# letters. --no-cache stops apk from keeping its package list in the image.
#
# CMD, by contrast, does nothing during the build. It only says what to run
# when a container starts. So running the image twice installs nothing: the
# program is already in the image.
#
# Run: ./run 29

docker build -t learn-figlet .
docker run --rm learn-figlet
docker run --rm learn-figlet figlet Docker

# TRY IT: add a second RUN line that writes a file with
# `echo built > /built.txt`, and check that the file is in the image.
