# 051: Keeping files between builds with a cache mount
#
# `RUN --mount=type=cache,target=/cache` gives the step a folder at /cache
# that Docker keeps between builds, even when the step itself runs again.
# It is not part of the image. Package managers use it to keep downloads
# for next time, for example pip with target=/root/.cache/pip.
#
# To make the step run again, each build passes a new value for the build
# argument BUILD (lesson 036): $$ is the process number of the shell running
# this lesson, which is different every time. Each run of the step adds a
# line to /cache/builds.txt, so the list grows with every build, also the
# next time you run the lesson. (--no-cache would not do here: it also gives
# the step an empty cache folder.) The image itself has no /cache at all.
#
# Run: ./run 51

docker build --progress=plain --build-arg BUILD=$$-a -t learn-cachemount .
docker build --progress=plain --build-arg BUILD=$$-b -t learn-cachemount .
docker run --rm learn-cachemount ls /

# TRY IT: add `id=learn-other` to the --mount options. A different id is a
# different folder, so the list starts again.
