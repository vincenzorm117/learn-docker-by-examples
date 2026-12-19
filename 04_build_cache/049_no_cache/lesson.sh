# 049: Building without the cache
#
# The cache only looks at the instruction and its inputs, not at what the
# command would do today. `RUN date` is cached, so the time it saved stays
# the same, and a RUN that downloads something would not download it again.
# --no-cache runs every step again.
#
# A related flag, --pull, downloads the newest version of the FROM image
# before building, in case its tag now points to a new version.
#
# Run: ./run 49

docker build -q -t learn-nocache .
docker run --rm learn-nocache
sleep 2
docker build -q -t learn-nocache .
docker run --rm learn-nocache
docker build -q --no-cache -t learn-nocache .
docker run --rm learn-nocache

# TRY IT: add `ARG STAMP` before the RUN and build with
# `--build-arg STAMP=2`. A changed build argument also makes the cache miss.
