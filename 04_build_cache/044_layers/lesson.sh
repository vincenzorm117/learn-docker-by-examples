# 044: An image is a stack of layers
#
# Each instruction in a Dockerfile adds a step to the image. RUN, COPY and
# ADD each make a layer: the files that the step added or changed. The
# other instructions, such as ENV and CMD, only change the image's settings,
# so their size is 0B. Stacked on top of each other, the layers make up the
# files a container sees.
#
# `docker history` lists the steps, newest first, including the ones that
# built alpine:3.25 itself. Only the finished image has an ID, so the steps
# below it show <missing>.
#
# Run: ./run 44

docker build -t learn-layers .
docker history learn-layers
docker run --rm learn-layers

# TRY IT: add a third RUN that writes a bigger file, such as
# `head -c 1000000 /dev/zero > /zeros`, and look at its size in the history.
